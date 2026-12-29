require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CustomerProfiles
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ActionType, ActionType,
    {AddedProfileKey, "ADDED_PROFILE_KEY", ""},
    {DeletedProfileKey, "DELETED_PROFILE_KEY", ""},
    {Created, "CREATED", ""},
    {Updated, "UPDATED", ""},
    {Ingested, "INGESTED", ""},
    {DeletedByCustomer, "DELETED_BY_CUSTOMER", ""},
    {Expired, "EXPIRED", ""},
    {Merged, "MERGED", ""},
    {DeletedByMerge, "DELETED_BY_MERGE", ""},
  )

  class AddProfileKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # A searchable identifier of a customer profile. The predefined keys you
    # can use include: _account, _profileId, _assetId, _caseId, _orderId,
    # _fullName, _phone, _email, _ctrContactId, _marketoLeadId,
    # _salesforceAccountId, _salesforceContactId, _salesforceAssetId,
    # _zendeskUserId, _zendeskExternalId, _zendeskTicketId,
    # _serviceNowSystemId, _serviceNowIncidentId, _segmentUserId,
    # _shopifyCustomerId, _shopifyOrderId.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class AddProfileKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A searchable identifier of a customer profile.
    member key_name : ::String, "KeyName"

    # A list of key values.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # A data type pair that consists of a `KeyName` and `Values` list that is
  # used in conjunction with the
  # [KeyName](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html#customerprofiles-SearchProfiles-request-KeyName)
  # and
  # [Values](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html#customerprofiles-SearchProfiles-request-Values)
  # parameters to search for profiles using the
  # [SearchProfiles](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html)
  # API.
  class AdditionalSearchKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A searchable identifier of a customer profile.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # A generic address associated with the customer that is not mailing,
  # shipping, or billing.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first line of a customer address.
    member address1 : ::String, "Address1"

    # The second line of a customer address.
    member address2 : ::String, "Address2"

    # The third line of a customer address.
    member address3 : ::String, "Address3"

    # The fourth line of a customer address.
    member address4 : ::String, "Address4"

    # The city in which a customer lives.
    member city : ::String, "City"

    # The county in which a customer lives.
    member county : ::String, "County"

    # The state in which a customer lives.
    member state : ::String, "State"

    # The province in which a customer lives.
    member province : ::String, "Province"

    # The country in which a customer lives.
    member country : ::String, "Country"

    # The postal code of a customer address.
    member postal_code : ::String, "PostalCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address1="
      io << "[REDACTED]"
      io << ", address2="
      io << "[REDACTED]"
      io << ", address3="
      io << "[REDACTED]"
      io << ", address4="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", county="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", province="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Object that segments on Customer Profile's address object.
  class AddressDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The city belonging to the address.
    member city : AWS::CustomerProfiles::ProfileDimension, "City"

    # The country belonging to the address.
    member country : AWS::CustomerProfiles::ProfileDimension, "Country"

    # The county belonging to the address.
    member county : AWS::CustomerProfiles::ProfileDimension, "County"

    # The postal code belonging to the address.
    member postal_code : AWS::CustomerProfiles::ProfileDimension, "PostalCode"

    # The province belonging to the address.
    member province : AWS::CustomerProfiles::ProfileDimension, "Province"

    # The state belonging to the address.
    member state : AWS::CustomerProfiles::ProfileDimension, "State"

    define_shape_methods
  end

  # Details for workflow of type `APPFLOW_INTEGRATION`.
  class AppflowIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member flow_definition : AWS::CustomerProfiles::FlowDefinition, "FlowDefinition", required: true

    # Batches in workflow of type `APPFLOW_INTEGRATION`.
    member batches : ::Array(AWS::CustomerProfiles::Batch), "Batches"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_definition="
      io << "[REDACTED]"
      io << ", batches="
      @batches.inspect(io)
      io << ">"
    end
  end

  # Structure holding all `APPFLOW_INTEGRATION` specific workflow
  # attributes.
  class AppflowIntegrationWorkflowAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the source connector type, such as Salesforce, ServiceNow,
    # and Marketo. Indicates source of ingestion.
    member source_connector_type : (AWS::CustomerProfiles::SourceConnectorType | ::String), "SourceConnectorType", converter: AWS::CustomerProfiles::Converters::SourceConnectorType, required: true

    # **Required.**
    # The name of the AppFlow connector profile used for ingestion.
    member connector_profile_name : ::String, "ConnectorProfileName", required: true

    # The Amazon Resource Name (ARN) of the IAM role. Customer Profiles
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Workflow specific execution metrics for `APPFLOW_INTEGRATION` workflow.
  class AppflowIntegrationWorkflowMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Number of records processed in `APPFLOW_INTEGRATION` workflow.
    member records_processed : ::Int64, "RecordsProcessed", default: 0_i64, required: true

    # **Required.**
    # Total steps completed in `APPFLOW_INTEGRATION` workflow.
    member steps_completed : ::Int64, "StepsCompleted", default: 0_i64, required: true

    # **Required.**
    # Total steps in `APPFLOW_INTEGRATION` workflow.
    member total_steps : ::Int64, "TotalSteps", default: 0_i64, required: true

    define_shape_methods
  end

  # Workflow step details for `APPFLOW_INTEGRATION` workflow.
  class AppflowIntegrationWorkflowStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the flow created during execution of workflow step.
    # `APPFLOW_INTEGRATION` workflow type creates an appflow flow during
    # workflow step execution on the customers behalf.
    member flow_name : ::String, "FlowName", required: true

    # **Required.**
    # Workflow step status for `APPFLOW_INTEGRATION` workflow.
    member status : (AWS::CustomerProfiles::Status | ::String), "Status", converter: AWS::CustomerProfiles::Converters::Status, required: true

    # **Required.**
    # Message indicating execution of workflow step for
    # `APPFLOW_INTEGRATION` workflow.
    member execution_message : ::String, "ExecutionMessage", required: true

    # **Required.**
    # Total number of records processed during execution of workflow step
    # for `APPFLOW_INTEGRATION` workflow.
    member records_processed : ::Int64, "RecordsProcessed", default: 0_i64, required: true

    # **Required.**
    # Start datetime of records pulled in batch during execution of workflow
    # step for `APPFLOW_INTEGRATION` workflow.
    member batch_records_start_time : ::String, "BatchRecordsStartTime", required: true

    # **Required.**
    # End datetime of records pulled in batch during execution of workflow
    # step for `APPFLOW_INTEGRATION` workflow.
    member batch_records_end_time : ::String, "BatchRecordsEndTime", required: true

    # **Required.**
    # Creation timestamp of workflow step for `APPFLOW_INTEGRATION`
    # workflow.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Last updated timestamp for workflow step for `APPFLOW_INTEGRATION`
    # workflow.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class AssociateStreamForSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kinesis data stream to
    # deliver segment membership events to. For example,
    # `arn:aws:kinesis:region:account-id:stream/stream-name`.
    member destination_arn : ::String, "DestinationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that allows Customer
    # Profiles service principal to assume the role for conducting AWS Key
    # Management Service (KMS) and Amazon Kinesis operations. The role must
    # grant the following Amazon Kinesis permissions to deliver segment
    # membership events to the stream:
    #
    # - `kinesis:PutRecord`
    # - `kinesis:PutRecords`
    # - `kinesis:DescribeStream`
    member destination_role_arn : ::String, "DestinationRoleArn", required: true

    define_shape_methods
  end

  class AssociateStreamForSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a segment associated with a membership event stream.
  class AssociatedSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the segment definition.
    member segment_name : ::String, "SegmentName"

    # The subscription status of the segment. The following are valid
    # values:
    #
    # - **STARTING**: The segment is being prepared to publish membership
    #   events.
    # - **RUNNING**: The segment is actively publishing membership events to
    #   the stream.
    # - **STOPPED**: The segment has stopped publishing membership events.
    # - **FAILED**: The segment failed to publish membership events.
    member status : (AWS::CustomerProfiles::EventSubscriptionSegmentStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::EventSubscriptionSegmentStatus

    # An optional message providing context, such as a failure reason.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Mathematical expression and a list of attribute items specified in that
  # expression.
  class AttributeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of attribute items specified in the mathematical expression.
    member attributes : ::Array(AWS::CustomerProfiles::AttributeItem), "Attributes", required: true

    # **Required.**
    # Mathematical expression that is performed on attribute items provided
    # in the attribute list. Each element in the expression should follow
    # the structure of \"{ObjectTypeName.AttributeName}\".
    member expression : ::String, "Expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attributes="
      io << "[REDACTED]"
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Object that segments on various Customer Profile's fields.
  class AttributeDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to segment with.
    member dimension_type : (AWS::CustomerProfiles::AttributeDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::AttributeDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType on. To reference a calculated
    # attribute or profile attribute as a dynamic value, use handlebar
    # notation: `{{_profile.ProfileAttributeName}}` or
    # `{{_calculated_attribute.CalculatedAttributeName}}`.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::AttributeDimensionType, AttributeDimensionType,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
    {Contains, "CONTAINS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
    {Between, "BETWEEN", ""},
    {NotBetween, "NOT_BETWEEN", ""},
    {On, "ON", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {Equal, "EQUAL", ""},
    {ListContains, "LIST_CONTAINS", ""},
    {ListContainsAll, "LIST_CONTAINS_ALL", ""},
  )

  # The details of a single attribute item specified in the mathematical
  # expression.
  class AttributeItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an attribute defined in a profile object type.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::AttributeMatchingModel, AttributeMatchingModel,
    {OneToOne, "ONE_TO_ONE", ""},
    {ManyToMany, "MANY_TO_MANY", ""},
  )

  # Configuration information about the `AttributeTypesSelector`where the
  # rule-based identity resolution uses to match profiles. You can choose
  # how profiles are compared across attribute types and which attribute to
  # use for matching from each type. There are three attribute types you can
  # configure:
  #
  # - Email type You can choose from `Email`, `BusinessEmail`, and
  #   `PersonalEmail`
  #
  # Phone number type
  #
  # - You can choose from `Phone`, `HomePhone`, and `MobilePhone`
  #
  # Address type
  #
  # - You can choose from `Address`, `BusinessAddress`, `MaillingAddress`,
  #   and `ShippingAddress`
  #
  # You can either choose `ONE_TO_ONE` or `MANY_TO_MANY` as the
  # `AttributeMatchingModel`. When choosing `MANY_TO_MANY`, the system can
  # match attribute across the sub-types of an attribute type. For example,
  # if the value of the `Email` field of Profile A and the value of
  # `BusinessEmail` field of Profile B matches, the two profiles are matched
  # on the Email type. When choosing `ONE_TO_ONE` the system can only match
  # if the sub-types are exact matches. For example, only when the value of
  # the `Email` field of Profile A and the value of the `Email` field of
  # Profile B matches, the two profiles are matched on the Email type.
  class AttributeTypesSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configures the `AttributeMatchingModel`, you can either choose
    # `ONE_TO_ONE` or `MANY_TO_MANY`.
    member attribute_matching_model : (AWS::CustomerProfiles::AttributeMatchingModel | ::String), "AttributeMatchingModel", converter: AWS::CustomerProfiles::Converters::AttributeMatchingModel, required: true

    # The `Address` type. You can choose from `Address`, `BusinessAddress`,
    # `MaillingAddress`, and `ShippingAddress`.
    #
    # You only can use the Address type in the `MatchingRule`. For example,
    # if you want to match profile based on `BusinessAddress.City` or
    # `MaillingAddress.City`, you need to choose the `BusinessAddress` and
    # the `MaillingAddress` to represent the Address type and specify the
    # `Address.City` on the matching rule.
    member address : ::Array(::String), "Address"

    # The `PhoneNumber` type. You can choose from `PhoneNumber`,
    # `HomePhoneNumber`, and `MobilePhoneNumber`.
    #
    # You only can use the `PhoneNumber` type in the `MatchingRule`. For
    # example, if you want to match a profile based on `Phone` or
    # `HomePhone`, you need to choose the `Phone` and the `HomePhone` to
    # represent the `PhoneNumber` type and only specify the `PhoneNumber` on
    # the matching rule.
    member phone_number : ::Array(::String), "PhoneNumber"

    # The `Email` type. You can choose from `EmailAddress`,
    # `BusinessEmailAddress` and `PersonalEmailAddress`.
    #
    # You only can use the `EmailAddress` type in the `MatchingRule`. For
    # example, if you want to match profile based on `PersonalEmailAddress`
    # or `BusinessEmailAddress`, you need to choose the
    # `PersonalEmailAddress` and the `BusinessEmailAddress` to represent the
    # `EmailAddress` type and only specify the `EmailAddress` on the
    # matching rule.
    member email_address : ::Array(::String), "EmailAddress"

    define_shape_methods
  end

  # List containing the values for the given attribute.
  class AttributeValueItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An individual value belonging to the given attribute.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Configuration settings for how to perform the auto-merging of profiles.
  class AutoMerging
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The flag that enables the auto-merging of duplicate profiles.
    member enabled : ::Bool, "Enabled", required: true

    # A list of matching attributes that represent matching criteria. If two
    # profiles meet at least one of the requirements in the matching
    # attributes list, they will be merged.
    member consolidation : AWS::CustomerProfiles::Consolidation, "Consolidation"

    # How the auto-merging process should resolve conflicts between
    # different profiles. For example, if Profile A and Profile B have the
    # same `FirstName` and `LastName` (and that is the matching criteria),
    # which `EmailAddress` should be used?
    member conflict_resolution : AWS::CustomerProfiles::ConflictResolution, "ConflictResolution"

    # A number between 0 and 1 that represents the minimum confidence score
    # required for profiles within a matching group to be merged during the
    # auto-merge process. A higher score means higher similarity required to
    # merge profiles.
    member min_allowed_confidence_score_for_merging : ::Float64, "MinAllowedConfidenceScoreForMerging", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input you provided is invalid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Batch defines the boundaries for ingestion for each step in
  # `APPFLOW_INTEGRATION` workflow. `APPFLOW_INTEGRATION` workflow splits
  # ingestion based on these boundaries.
  class Batch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start time of batch to split ingestion.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End time of batch to split ingestion.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Error object describing why a specific profile and calculated attribute
  # failed.
  class BatchGetCalculatedAttributeForProfileError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status code for why a specific profile and calculated attribute
    # failed.
    member code : ::String, "Code", required: true

    # **Required.**
    # Message describing why a specific profile and calculated attribute
    # failed.
    member message : ::String, "Message", required: true

    # **Required.**
    # The profile id that failed.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class BatchGetCalculatedAttributeForProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatedAttributeName"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # List of unique identifiers for customer profiles to retrieve.
    member profile_ids : ::Array(::String), "ProfileIds", required: true

    # Overrides the condition block within the original calculated attribute
    # definition.
    member condition_overrides : AWS::CustomerProfiles::ConditionOverrides, "ConditionOverrides"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", profile_ids="
      @profile_ids.inspect(io)
      io << ", condition_overrides="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetCalculatedAttributeForProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of errors for calculated attribute values that could not be
    # retrieved.
    member errors : ::Array(AWS::CustomerProfiles::BatchGetCalculatedAttributeForProfileError), "Errors"

    # List of calculated attribute values retrieved.
    member calculated_attribute_values : ::Array(AWS::CustomerProfiles::CalculatedAttributeValue), "CalculatedAttributeValues"

    # Overrides the condition block within the original calculated attribute
    # definition.
    member condition_overrides : AWS::CustomerProfiles::ConditionOverrides, "ConditionOverrides"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      @errors.inspect(io)
      io << ", calculated_attribute_values="
      @calculated_attribute_values.inspect(io)
      io << ", condition_overrides="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetIntentForProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the Customer Profiles domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The intent domain of the intent definition. The only supported value
    # is `DEFAULT`.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, ignore_serialize: true, required: true, http: {location: :label, wire: "IntentDomain"}

    # **Required.**
    # A list of intent types to generate. Intent types that aren't enabled
    # in the intent definition are returned in `Errors` with the
    # `INTENT_NOT_ENABLED` error code.
    member intents : ::Array((AWS::CustomerProfiles::IntentType | ::String)), "Intents", converter: ::JSON::ArrayConverter(AWS::CustomerProfiles::Converters::IntentType), required: true

    # **Required.**
    # A searchable identifier of a customer profile. You can use a
    # predefined key, such as `_profileId`, `_phone`, or `_email`, or a
    # custom-defined key. For more information, see [Key definitions in
    # Customer Profiles object type
    # mappings](https://docs.aws.amazon.com/connect/latest/adminguide/mapping-key-definitions.html#object-type-mapping-default-search-keys).
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values. Provide one value for each field of the search
    # key.
    member key_values : ::Array(::String), "KeyValues", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", intent_domain="
      @intent_domain.inspect(io)
      io << ", intents="
      @intents.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", key_values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchGetIntentForProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the intents that were generated. The list is empty if no
    # intent could be generated.
    member intents : ::Array(AWS::CustomerProfiles::IntentResult), "Intents", required: true

    # **Required.**
    # A list of errors for the requested intent types that couldn't be
    # generated. The list is empty if every requested intent was generated.
    member errors : ::Array(AWS::CustomerProfiles::IntentError), "Errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intents="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # Error object describing why a specific profile failed.
  class BatchGetProfileError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status code for why a specific profile failed.
    member code : ::String, "Code", required: true

    # **Required.**
    # Message describing why a specific profile failed.
    member message : ::String, "Message", required: true

    # **Required.**
    # The profile id that failed.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class BatchGetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # List of unique identifiers for customer profiles to retrieve.
    member profile_ids : ::Array(::String), "ProfileIds", required: true

    define_shape_methods
  end

  class BatchGetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For information about the errors that are common to all actions, see
    # [Common
    # Errors](https://docs.aws.amazon.com/connect/latest/APIReference/CommonErrors.html).
    member errors : ::Array(AWS::CustomerProfiles::BatchGetProfileError), "Errors"

    # Array of Profile Objects.
    member profiles : ::Array(AWS::CustomerProfiles::Profile), "Profiles"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      @errors.inspect(io)
      io << ", profiles="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An item that failed to be added to the domain.
  class BatchPutProfileObjectErrorItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the item in the batch request that failed.
    member id : ::String, "Id", required: true

    # **Required.**
    # The HTTP status code for the error.
    member code : ::Int32, "Code", required: true

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  class BatchPutProfileObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # A list of items to add to the domain.
    member items : ::Array(AWS::CustomerProfiles::BatchPutProfileObjectRequestItem), "Items", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An item to add to the domain as part of a batch request.
  class BatchPutProfileObjectRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for this item in the batch request. Used to
    # correlate items in the response.
    member id : ::String, "Id", required: true

    # **Required.**
    # A string that is serialized from a JSON object.
    member object : ::String, "Object", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", object="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchPutProfileObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of items that were successfully added to the domain.
    member successful : ::Array(AWS::CustomerProfiles::BatchPutProfileObjectResponseItem), "Successful"

    # A list of items that failed to be added to the domain.
    member failed : ::Array(AWS::CustomerProfiles::BatchPutProfileObjectErrorItem), "Failed"

    define_shape_methods
  end

  # An item that was successfully added to the domain.
  class BatchPutProfileObjectResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the item in the batch request.
    member id : ::String, "Id", required: true

    # **Required.**
    # The unique identifier of the profile object generated by the service.
    member profile_object_unique_key : ::String, "ProfileObjectUniqueKey", required: true

    define_shape_methods
  end

  # Object that segments on Customer Profile's Calculated Attributes.
  class CalculatedAttributeDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to segment with.
    member dimension_type : (AWS::CustomerProfiles::AttributeDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::AttributeDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType with. To reference a calculated
    # attribute or profile attribute as a dynamic value, use handlebar
    # notation: `{{_profile.ProfileAttributeName}}` or
    # `{{_calculated_attribute.CalculatedAttributeName}}`.
    member values : ::Array(::String), "Values", required: true

    # Applies the given condition over the initial Calculated Attribute's
    # definition.
    member condition_overrides : AWS::CustomerProfiles::ConditionOverrides, "ConditionOverrides"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dimension_type="
      @dimension_type.inspect(io)
      io << ", values="
      @values.inspect(io)
      io << ", condition_overrides="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The object containing the values of a single calculated attribute value.
  class CalculatedAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # Indicates whether the calculated attribute's value is based on partial
    # data. If the data is partial, it is set to true.
    member is_data_partial : ::String, "IsDataPartial"

    # The profile id belonging to this calculated attribute value.
    member profile_id : ::String, "ProfileId"

    # The value of the calculated attribute.
    member value : ::String, "Value"

    # The timestamp of the newest object included in the calculated
    # attribute calculation.
    member last_object_timestamp : ::Time, "LastObjectTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents an item in the catalog with its complete set of attributes
  # and metadata.
  class CatalogItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the catalog item.
    member id : ::String, "Id"

    # The display name of the catalog item.
    member name : ::String, "Name"

    # The product code or SKU of the catalog item.
    member code : ::String, "Code"

    # The type classification of the catalog item.
    member type_ : ::String, "Type"

    # The category to which the catalog item belongs.
    member category : ::String, "Category"

    # A detailed description of the catalog item.
    member description : ::String, "Description"

    # Supplementary information about the catalog item beyond the basic
    # description.
    member additional_information : ::String, "AdditionalInformation"

    # The URL link to the item's image.
    member image_link : ::String, "ImageLink"

    # The URL link to the item's detailed page or external resource.
    member link : ::String, "Link"

    # The timestamp when the catalog item was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the catalog item was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The price of the catalog item.
    member price : ::String, "Price"

    # Additional attributes or properties associated with the catalog item
    # stored as key-value pairs.
    member attributes : ::Hash(::String, ::String), "Attributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", code="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", category="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", image_link="
      io << "[REDACTED]"
      io << ", link="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", price="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ComparisonOperator, ComparisonOperator,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
    {Contains, "CONTAINS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {Equal, "EQUAL", ""},
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
    {On, "ON", ""},
    {Between, "BETWEEN", ""},
    {NotBetween, "NOT_BETWEEN", ""},
  )

  # An object to override the original condition block of a calculated
  # attribute.
  class ConditionOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The relative time period over which data is included in the
    # aggregation for this override.
    member range : AWS::CustomerProfiles::RangeOverride, "Range"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " range="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The conditions including range, object count, and threshold for the
  # calculated attribute.
  class Conditions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The relative time period over which data is included in the
    # aggregation.
    member range : AWS::CustomerProfiles::Range, "Range"

    # The number of profile objects used for the calculated attribute.
    member object_count : ::Int32, "ObjectCount"

    # The threshold for the calculated attribute.
    member threshold : AWS::CustomerProfiles::Threshold, "Threshold"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " range="
      io << "[REDACTED]"
      io << ", object_count="
      io << "[REDACTED]"
      io << ", threshold="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The identifier of the resource that caused the conflict, if available.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that caused the conflict, if available.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # How the auto-merging process should resolve conflicts between different
  # profiles.
  class ConflictResolution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # How the auto-merging process should resolve conflicts between
    # different profiles.
    #
    # - `RECENCY`: Uses the data that was most recently updated.
    # - `SOURCE`: Uses the data from a specific source. For example, if a
    #   company has been aquired or two departments have merged, data from
    #   the specified source is used. If two duplicate profiles are from the
    #   same source, then `RECENCY` is used again.
    member conflict_resolving_model : (AWS::CustomerProfiles::ConflictResolvingModel | ::String), "ConflictResolvingModel", converter: AWS::CustomerProfiles::Converters::ConflictResolvingModel, required: true

    # The `ObjectType` name that is used to resolve profile merging
    # conflicts when choosing `SOURCE` as the `ConflictResolvingModel`.
    member source_name : ::String, "SourceName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ConflictResolvingModel, ConflictResolvingModel,
    {Recency, "RECENCY", ""},
    {Source, "SOURCE", ""},
  )

  # The operation to be performed on the provided source fields.
  class ConnectorOperator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operation to be performed on the provided Marketo source fields.
    member marketo : (AWS::CustomerProfiles::MarketoConnectorOperator | ::String), "Marketo", converter: AWS::CustomerProfiles::Converters::MarketoConnectorOperator

    # The operation to be performed on the provided Amazon S3 source fields.
    member s3 : (AWS::CustomerProfiles::S3ConnectorOperator | ::String), "S3", converter: AWS::CustomerProfiles::Converters::S3ConnectorOperator

    # The operation to be performed on the provided Salesforce source
    # fields.
    member salesforce : (AWS::CustomerProfiles::SalesforceConnectorOperator | ::String), "Salesforce", converter: AWS::CustomerProfiles::Converters::SalesforceConnectorOperator

    # The operation to be performed on the provided ServiceNow source
    # fields.
    member service_now : (AWS::CustomerProfiles::ServiceNowConnectorOperator | ::String), "ServiceNow", converter: AWS::CustomerProfiles::Converters::ServiceNowConnectorOperator

    # The operation to be performed on the provided Zendesk source fields.
    member zendesk : (AWS::CustomerProfiles::ZendeskConnectorOperator | ::String), "Zendesk", converter: AWS::CustomerProfiles::Converters::ZendeskConnectorOperator

    define_shape_methods
  end

  # The matching criteria to be used during the auto-merging process.
  class Consolidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of matching criteria.
    member matching_attributes_list : ::Array(::Array(::String)), "MatchingAttributesList", required: true

    define_shape_methods
  end

  # Object that defines users contact preference.
  class ContactPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A searchable, unique identifier of a customer profile.
    member key_name : ::String, "KeyName"

    # The key value used to look up profile based off the keyName.
    member key_value : ::String, "KeyValue"

    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId"

    # The contact type used for engagement. For example: HomePhoneNumber,
    # PersonalEmailAddress.
    member contact_type : (AWS::CustomerProfiles::ContactType | ::String), "ContactType", converter: AWS::CustomerProfiles::Converters::ContactType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ContactType, ContactType,
    {PhoneNumber, "PhoneNumber", ""},
    {MobilePhoneNumber, "MobilePhoneNumber", ""},
    {HomePhoneNumber, "HomePhoneNumber", ""},
    {BusinessPhoneNumber, "BusinessPhoneNumber", ""},
    {EmailAddress, "EmailAddress", ""},
    {PersonalEmailAddress, "PersonalEmailAddress", ""},
    {BusinessEmailAddress, "BusinessEmailAddress", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ContentType, ContentType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
  )

  class CreateCalculatedAttributeDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatedAttributeName"}

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # The description of the calculated attribute.
    member description : ::String, "Description"

    # **Required.**
    # Mathematical expression and a list of attribute items specified in
    # that expression.
    member attribute_details : AWS::CustomerProfiles::AttributeDetails, "AttributeDetails", required: true

    # The conditions including range, object count, and threshold for the
    # calculated attribute.
    member conditions : AWS::CustomerProfiles::Conditions, "Conditions"

    # Defines how to filter incoming objects to include part of the
    # Calculated Attribute.
    member filter : AWS::CustomerProfiles::Filter, "Filter"

    # **Required.**
    # The aggregation operation to perform for the calculated attribute.
    member statistic : (AWS::CustomerProfiles::Statistic | ::String), "Statistic", converter: AWS::CustomerProfiles::Converters::Statistic, required: true

    # Whether historical data ingested before the Calculated Attribute was
    # created should be included in calculations.
    member use_historical_data : ::Bool, "UseHistoricalData"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", attribute_details="
      io << "[REDACTED]"
      io << ", conditions="
      io << "[REDACTED]"
      io << ", filter="
      @filter.inspect(io)
      io << ", statistic="
      io << "[REDACTED]"
      io << ", use_historical_data="
      @use_historical_data.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateCalculatedAttributeDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # The description of the calculated attribute.
    member description : ::String, "Description"

    # Mathematical expression and a list of attribute items specified in
    # that expression.
    member attribute_details : AWS::CustomerProfiles::AttributeDetails, "AttributeDetails"

    # The conditions including range, object count, and threshold for the
    # calculated attribute.
    member conditions : AWS::CustomerProfiles::Conditions, "Conditions"

    # The filter that was used as part of the request.
    member filter : AWS::CustomerProfiles::Filter, "Filter"

    # The aggregation operation to perform for the calculated attribute.
    member statistic : (AWS::CustomerProfiles::Statistic | ::String), "Statistic", converter: AWS::CustomerProfiles::Converters::Statistic

    # The timestamp of when the calculated attribute definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the calculated attribute definition was most
    # recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Whether historical data ingested before the Calculated Attribute was
    # created should be included in calculations.
    member use_historical_data : ::Bool, "UseHistoricalData"

    # Status of the Calculated Attribute creation (whether all historical
    # data has been indexed.)
    member status : (AWS::CustomerProfiles::ReadinessStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::ReadinessStatus

    # Information indicating if the Calculated Attribute is ready for use by
    # confirming all historical data has been processed and reflected.
    member readiness : AWS::CustomerProfiles::Readiness, "Readiness"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", attribute_details="
      io << "[REDACTED]"
      io << ", conditions="
      io << "[REDACTED]"
      io << ", filter="
      @filter.inspect(io)
      io << ", statistic="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", use_historical_data="
      @use_historical_data.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", readiness="
      @readiness.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDomainLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayoutDefinitionName"}

    # **Required.**
    # The description of the layout
    member description : ::String, "Description", required: true

    # **Required.**
    # The display name of the layout
    member display_name : ::String, "DisplayName", required: true

    # If set to true for a layout, this layout will be used by default to
    # view data. If set to false, then the layout will not be used by
    # default, but it can be used to view data by explicitly selecting it in
    # the console.
    member is_default : ::Bool, "IsDefault"

    # **Required.**
    # The type of layout that can be used to view data under a Customer
    # Profiles domain.
    member layout_type : (AWS::CustomerProfiles::LayoutType | ::String), "LayoutType", converter: AWS::CustomerProfiles::Converters::LayoutType, required: true

    # **Required.**
    # A customizable layout that can be used to view data under a Customer
    # Profiles domain.
    member layout : ::String, "Layout", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", layout_definition_name="
      @layout_definition_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", layout_type="
      @layout_type.inspect(io)
      io << ", layout="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDomainLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", required: true

    # **Required.**
    # The description of the layout
    member description : ::String, "Description", required: true

    # **Required.**
    # The display name of the layout
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The type of layout that can be used to view data under customer
    # profiles domain.
    member layout_type : (AWS::CustomerProfiles::LayoutType | ::String), "LayoutType", converter: AWS::CustomerProfiles::Converters::LayoutType, required: true

    # **Required.**
    # A customizable layout that can be used to view data under Customer
    # Profiles domain.
    member layout : ::String, "Layout", required: true

    # **Required.**
    # The version used to create layout.
    member version : ::String, "Version", required: true

    # **Required.**
    # The timestamp of when the layout was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # If set to true for a layout, this layout will be used by default to
    # view data. If set to false, then the layout will not be used by
    # default, but it can be used to view data by explicitly selecting it in
    # the console.
    member is_default : ::Bool, "IsDefault", default: false

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The timestamp of when the layout was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " layout_definition_name="
      @layout_definition_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", layout_type="
      @layout_type.inspect(io)
      io << ", layout="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ">"
    end
  end

  class CreateDomainReplicaDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Region to replicate the domain to. If you call this API in US East
    # (N. Virginia), this must be US West (Oregon), and the other way
    # around.
    member region : ::String, "Region", required: true

    # **Required.**
    # The customer managed AWS Key Management Service key ARN in the replica
    # Region. Customer Profiles uses this key to encrypt the domain's data
    # in the replica Region. You cannot change this value after the replica
    # definition is created.
    member kms_key : ::String, "KmsKey", required: true

    # The URL of the SQS dead letter queue in the replica Region, which is
    # used for reporting errors associated with ingesting data from third
    # party applications.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    define_shape_methods
  end

  class CreateDomainReplicaDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The replica definition that was created.
    member domain_replica_definition : AWS::CustomerProfiles::DomainReplicaDefinition, "DomainReplicaDefinition", required: true

    define_shape_methods
  end

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The default number of days until the data within the domain expires.
    member default_expiration_days : ::Int32, "DefaultExpirationDays", required: true

    # The default encryption key, which is an AWS managed key, is used when
    # no specific type of encryption key is specified. It is used to encrypt
    # all data before it is placed in permanent or semi-permanent storage.
    member default_encryption_key : ::String, "DefaultEncryptionKey"

    # The URL of the SQS dead letter queue, which is used for reporting
    # errors associated with ingesting data from third party applications.
    # You must set up a policy on the DeadLetterQueue for the SendMessage
    # operation to enable Amazon Connect Customer Profiles to send messages
    # to the DeadLetterQueue.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    # The process of matching duplicate profiles. If `Matching` = `true`,
    # Amazon Connect Customer Profiles starts a weekly batch process called
    # Identity Resolution Job. If you do not specify a date and time for
    # Identity Resolution Job to run, by default it runs every Saturday at
    # 12AM UTC to detect duplicate profiles in your domains.
    #
    # After the Identity Resolution Job completes, use the
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html)
    # API to return and review the results. Or, if you have configured
    # `ExportingConfig` in the `MatchingRequest`, you can download the
    # results from S3.
    member matching : AWS::CustomerProfiles::MatchingRequest, "Matching"

    # The process of matching duplicate profiles using the Rule-Based
    # matching. If `RuleBasedMatching` = true, Connect Customer Customer
    # Profiles will start to match and merge your profiles according to your
    # configuration in the `RuleBasedMatchingRequest`. You can use the
    # `ListRuleBasedMatches` and `GetSimilarProfiles` API to return and
    # review the results. Also, if you have configured `ExportingConfig` in
    # the `RuleBasedMatchingRequest`, you can download the results from S3.
    member rule_based_matching : AWS::CustomerProfiles::RuleBasedMatchingRequest, "RuleBasedMatching"

    # Set to true to enabled data store for this domain.
    member data_store : AWS::CustomerProfiles::DataStoreRequest, "DataStore"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The default number of days until the data within the domain expires.
    member default_expiration_days : ::Int32, "DefaultExpirationDays", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default encryption key, which is an AWS managed key, is used when
    # no specific type of encryption key is specified. It is used to encrypt
    # all data before it is placed in permanent or semi-permanent storage.
    member default_encryption_key : ::String, "DefaultEncryptionKey"

    # The URL of the SQS dead letter queue, which is used for reporting
    # errors associated with ingesting data from third party applications.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    # The process of matching duplicate profiles. If `Matching` = `true`,
    # Amazon Connect Customer Profiles starts a weekly batch process called
    # Identity Resolution Job. If you do not specify a date and time for
    # Identity Resolution Job to run, by default it runs every Saturday at
    # 12AM UTC to detect duplicate profiles in your domains.
    #
    # After the Identity Resolution Job completes, use the
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html)
    # API to return and review the results. Or, if you have configured
    # `ExportingConfig` in the `MatchingRequest`, you can download the
    # results from S3.
    member matching : AWS::CustomerProfiles::MatchingResponse, "Matching"

    # The process of matching duplicate profiles using the Rule-Based
    # matching. If `RuleBasedMatching` = true, Connect Customer Customer
    # Profiles will start to match and merge your profiles according to your
    # configuration in the `RuleBasedMatchingRequest`. You can use the
    # `ListRuleBasedMatches` and `GetSimilarProfiles` API to return and
    # review the results. Also, if you have configured `ExportingConfig` in
    # the `RuleBasedMatchingRequest`, you can download the results from S3.
    member rule_based_matching : AWS::CustomerProfiles::RuleBasedMatchingResponse, "RuleBasedMatching"

    # The data store.
    member data_store : AWS::CustomerProfiles::DataStoreResponse, "DataStore"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateEventStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The StreamARN of the destination to deliver profile events to. For
    # example, arn:aws:kinesis:region:account-id:stream/stream-name
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The name of the event stream.
    member event_stream_name : ::String, "EventStreamName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventStreamName"}

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateEventStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for the event stream.
    member event_stream_arn : ::String, "EventStreamArn", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateEventTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventTriggerName"}

    # **Required.**
    # The unique name of the object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # The description of the event trigger.
    member description : ::String, "Description"

    # **Required.**
    # A list of conditions that determine when an event should trigger the
    # destination.
    member event_trigger_conditions : ::Array(AWS::CustomerProfiles::EventTriggerCondition), "EventTriggerConditions", required: true

    # The destination is triggered only for profiles that meet the criteria
    # of a segment definition.
    member segment_filter : ::String, "SegmentFilter"

    # Defines a filter on the intents of a profile. When set, the
    # destination is triggered only if the event trigger conditions are met
    # and the profile's intents also meet this filter. The intent types used
    # in the filter must be enabled in the intent definition of the domain.
    member intent_filter_definition : AWS::CustomerProfiles::IntentFilterDefinition, "IntentFilterDefinition"

    # Defines limits controlling whether an event triggers the destination,
    # based on ingestion latency and the number of invocations per profile
    # over specific time periods.
    member event_trigger_limits : AWS::CustomerProfiles::EventTriggerLimits, "EventTriggerLimits"

    # An array of key-value pairs to apply to this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", event_trigger_name="
      @event_trigger_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", event_trigger_conditions="
      io << "[REDACTED]"
      io << ", segment_filter="
      @segment_filter.inspect(io)
      io << ", intent_filter_definition="
      @intent_filter_definition.inspect(io)
      io << ", event_trigger_limits="
      @event_trigger_limits.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateEventTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName"

    # The unique name of the object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The description of the event trigger.
    member description : ::String, "Description"

    # A list of conditions that determine when an event should trigger the
    # destination.
    member event_trigger_conditions : ::Array(AWS::CustomerProfiles::EventTriggerCondition), "EventTriggerConditions"

    # The destination is triggered only for profiles that meet the criteria
    # of a segment definition.
    member segment_filter : ::String, "SegmentFilter"

    # The filter on the intents of a profile. The destination is triggered
    # only for profiles whose intents meet this filter.
    member intent_filter_definition : AWS::CustomerProfiles::IntentFilterDefinition, "IntentFilterDefinition"

    # Defines limits controlling whether an event triggers the destination,
    # based on ingestion latency and the number of invocations per profile
    # over specific time periods.
    member event_trigger_limits : AWS::CustomerProfiles::EventTriggerLimits, "EventTriggerLimits"

    # The timestamp of when the event trigger was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the event trigger was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An array of key-value pairs to apply to this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_trigger_name="
      @event_trigger_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", event_trigger_conditions="
      io << "[REDACTED]"
      io << ", segment_filter="
      @segment_filter.inspect(io)
      io << ", intent_filter_definition="
      @intent_filter_definition.inspect(io)
      io << ", event_trigger_limits="
      @event_trigger_limits.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateIntegrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The type of workflow. The only supported value is APPFLOW_INTEGRATION.
    member workflow_type : (AWS::CustomerProfiles::WorkflowType | ::String), "WorkflowType", converter: AWS::CustomerProfiles::Converters::WorkflowType, required: true

    # **Required.**
    # Configuration data for integration workflow.
    member integration_config : AWS::CustomerProfiles::IntegrationConfig, "IntegrationConfig", required: true

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Customer Profiles
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "RoleArn", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", workflow_type="
      @workflow_type.inspect(io)
      io << ", integration_config="
      io << "[REDACTED]"
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateIntegrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    # **Required.**
    # A message indicating create request was received.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # An account number that you have assigned to the customer.
    member account_number : ::String, "AccountNumber"

    # Any additional information relevant to the customer’s profile.
    member additional_information : ::String, "AdditionalInformation"

    # The type of profile used to describe the customer.
    member party_type : (AWS::CustomerProfiles::PartyType | ::String), "PartyType", converter: AWS::CustomerProfiles::Converters::PartyType

    # The name of the customer’s business.
    member business_name : ::String, "BusinessName"

    # The customer’s first name.
    member first_name : ::String, "FirstName"

    # The customer’s middle name.
    member middle_name : ::String, "MiddleName"

    # The customer’s last name.
    member last_name : ::String, "LastName"

    # The customer’s birth date.
    member birth_date : ::String, "BirthDate"

    # The gender with which the customer identifies.
    member gender : (AWS::CustomerProfiles::Gender | ::String), "Gender", converter: AWS::CustomerProfiles::Converters::Gender

    # The customer’s phone number, which has not been specified as a
    # mobile, home, or business number.
    member phone_number : ::String, "PhoneNumber"

    # The customer’s mobile phone number.
    member mobile_phone_number : ::String, "MobilePhoneNumber"

    # The customer’s home phone number.
    member home_phone_number : ::String, "HomePhoneNumber"

    # The customer’s business phone number.
    member business_phone_number : ::String, "BusinessPhoneNumber"

    # The customer’s email address, which has not been specified as a
    # personal or business address.
    member email_address : ::String, "EmailAddress"

    # The customer’s personal email address.
    member personal_email_address : ::String, "PersonalEmailAddress"

    # The customer’s business email address.
    member business_email_address : ::String, "BusinessEmailAddress"

    # A generic address associated with the customer that is not mailing,
    # shipping, or billing.
    member address : AWS::CustomerProfiles::Address, "Address"

    # The customer’s shipping address.
    member shipping_address : AWS::CustomerProfiles::Address, "ShippingAddress"

    # The customer’s mailing address.
    member mailing_address : AWS::CustomerProfiles::Address, "MailingAddress"

    # The customer’s billing address.
    member billing_address : AWS::CustomerProfiles::Address, "BillingAddress"

    # A key value pair of attributes of a customer profile.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # An alternative to `PartyType` which accepts any string as input.
    member party_type_string : ::String, "PartyTypeString"

    # An alternative to `Gender` which accepts any string as input.
    member gender_string : ::String, "GenderString"

    # The type of the profile.
    member profile_type : (AWS::CustomerProfiles::ProfileType | ::String), "ProfileType", converter: AWS::CustomerProfiles::Converters::ProfileType

    # Object that defines the preferred methods of engagement, per channel.
    member engagement_preferences : AWS::CustomerProfiles::EngagementPreferences, "EngagementPreferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", account_number="
      io << "[REDACTED]"
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", party_type="
      io << "[REDACTED]"
      io << ", business_name="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", middle_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", birth_date="
      io << "[REDACTED]"
      io << ", gender="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", mobile_phone_number="
      io << "[REDACTED]"
      io << ", home_phone_number="
      io << "[REDACTED]"
      io << ", business_phone_number="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", personal_email_address="
      io << "[REDACTED]"
      io << ", business_email_address="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", shipping_address="
      io << "[REDACTED]"
      io << ", mailing_address="
      io << "[REDACTED]"
      io << ", billing_address="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", party_type_string="
      io << "[REDACTED]"
      io << ", gender_string="
      io << "[REDACTED]"
      io << ", profile_type="
      io << "[REDACTED]"
      io << ", engagement_preferences="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class CreateRecommenderFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender filter. The name must be unique within the
    # domain.
    member recommender_filter_name : ::String, "RecommenderFilterName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderFilterName"}

    # **Required.**
    # The filter expression that defines which items to include or exclude
    # from recommendations.
    member recommender_filter_expression : ::String, "RecommenderFilterExpression", required: true

    # The name of the recommender schema to use for this recommender filter.
    # If not specified, the default schema is used.
    member recommender_schema_name : ::String, "RecommenderSchemaName"

    # A description of the recommender filter.
    member description : ::String, "Description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", recommender_filter_name="
      @recommender_filter_name.inspect(io)
      io << ", recommender_filter_expression="
      io << "[REDACTED]"
      io << ", recommender_schema_name="
      @recommender_schema_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRecommenderFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommender filter.
    member recommender_filter_arn : ::String, "RecommenderFilterArn", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRecommenderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender.
    member recommender_name : ::String, "RecommenderName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderName"}

    # **Required.**
    # The name of the recommeder recipe.
    member recommender_recipe_name : (AWS::CustomerProfiles::RecommenderRecipeName | ::String), "RecommenderRecipeName", converter: AWS::CustomerProfiles::Converters::RecommenderRecipeName, required: true

    # The recommender configuration.
    member recommender_config : AWS::CustomerProfiles::RecommenderConfig, "RecommenderConfig"

    # The description of the domain object type.
    member description : ::String, "Description"

    # The name of the recommender schema to use for this recommender. If not
    # specified, the default schema is used.
    member recommender_schema_name : ::String, "RecommenderSchemaName"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", recommender_name="
      @recommender_name.inspect(io)
      io << ", recommender_recipe_name="
      @recommender_recipe_name.inspect(io)
      io << ", recommender_config="
      @recommender_config.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", recommender_schema_name="
      @recommender_schema_name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRecommenderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the recommender
    member recommender_arn : ::String, "RecommenderArn", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRecommenderSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender schema. The name must be unique within the
    # domain.
    member recommender_schema_name : ::String, "RecommenderSchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderSchemaName"}

    # **Required.**
    # A map of dataset type to column definitions that specifies which data
    # columns to include in the schema. The `_webAnalytics` and
    # `_catalogItem` keys are supported.
    member fields : ::Hash(::String, ::Array(AWS::CustomerProfiles::RecommenderSchemaField)), "Fields", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRecommenderSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommender schema.
    member recommender_schema_arn : ::String, "RecommenderSchemaArn", required: true

    # **Required.**
    # The name of the recommender schema.
    member recommender_schema_name : ::String, "RecommenderSchemaName", required: true

    # **Required.**
    # A map of dataset type to column definitions included in the schema.
    member fields : ::Hash(::String, ::Array(AWS::CustomerProfiles::RecommenderSchemaField)), "Fields", required: true

    # **Required.**
    # The timestamp of when the recommender schema was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the recommender schema.
    member status : (AWS::CustomerProfiles::RecommenderSchemaStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderSchemaStatus, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateSegmentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    # **Required.**
    # The display name of the segment definition.
    member display_name : ::String, "DisplayName", required: true

    # The description of the segment definition.
    member description : ::String, "Description"

    # Specifies the base segments and dimensions for a segment definition
    # along with their respective relationship.
    member segment_groups : AWS::CustomerProfiles::SegmentGroup, "SegmentGroups"

    # The segment SQL query.
    member segment_sql_query : ::String, "SegmentSqlQuery"

    # The segment sort.
    member segment_sort : AWS::CustomerProfiles::SegmentSort, "SegmentSort"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", segment_definition_name="
      @segment_definition_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", segment_groups="
      io << "[REDACTED]"
      io << ", segment_sql_query="
      io << "[REDACTED]"
      io << ", segment_sort="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateSegmentDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", required: true

    # The display name of the segment definition.
    member display_name : ::String, "DisplayName"

    # The description of the segment definition.
    member description : ::String, "Description"

    # The timestamp of when the segment definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The arn of the segment definition.
    member segment_definition_arn : ::String, "SegmentDefinitionArn"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " segment_definition_name="
      @segment_definition_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", segment_definition_arn="
      @segment_definition_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateSegmentEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The segment query for calculating a segment estimate.
    member segment_query : AWS::CustomerProfiles::SegmentGroupStructure, "SegmentQuery"

    # The segment SQL query.
    member segment_sql_query : ::String, "SegmentSqlQuery"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", segment_query="
      io << "[REDACTED]"
      io << ", segment_sql_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSegmentEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique name of the domain.
    member domain_name : ::String, "DomainName"

    # A unique identifier for the resource. The value can be passed to
    # `GetSegmentEstimate` to retrieve the result of segment estimate
    # status.
    member estimate_id : ::String, "EstimateId"

    # The status code for the response.
    member status_code : ::Int32, "StatusCode", default: 0, ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  class CreateSegmentSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the segment definition used in this snapshot request.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    # **Required.**
    # The format in which the segment will be exported.
    member data_format : (AWS::CustomerProfiles::DataFormat | ::String), "DataFormat", converter: AWS::CustomerProfiles::Converters::DataFormat, required: true

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # exported segment.
    member encryption_key : ::String, "EncryptionKey"

    # The Amazon Resource Name (ARN) of the IAM role that allows Customer
    # Profiles service principal to assume the role for conducting KMS and
    # S3 operations.
    member role_arn : ::String, "RoleArn"

    # The destination to which the segment will be exported. This field must
    # be provided if the request is not submitted from the Connect Customer
    # Admin Website.
    member destination_uri : ::String, "DestinationUri"

    define_shape_methods
  end

  class CreateSegmentSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the segment snapshot.
    member snapshot_id : ::String, "SnapshotId", required: true

    define_shape_methods
  end

  class CreateUploadJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain. Domain should be exists for the upload
    # job to be created.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the upload job. Could be a file name to identify
    # the upload job.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The mapping between CSV Columns and Profile Object attributes. A map
    # of the name and ObjectType field.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields", required: true

    # **Required.**
    # The unique key columns for de-duping the profiles used to map data to
    # the profile.
    member unique_key : ::String, "UniqueKey", required: true

    # The expiry duration for the profiles ingested with the job. If not
    # provided, the system default of 2 weeks is used.
    member data_expiry : ::Int32, "DataExpiry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", unique_key="
      @unique_key.inspect(io)
      io << ", data_expiry="
      @data_expiry.inspect(io)
      io << ">"
    end
  end

  class CreateUploadJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created upload job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::DataFormat, DataFormat,
    {Csv, "CSV", ""},
    {Jsonl, "JSONL", ""},
    {Orc, "ORC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::DataPullMode, DataPullMode,
    {Incremental, "Incremental", ""},
    {Complete, "Complete", ""},
  )

  # The data store request.
  class DataStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enabled: Set to true to enabled data store for this domain.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # The data store response.
  class DataStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if data store is enabled for this domain
    member enabled : ::Bool, "Enabled"

    member readiness : AWS::CustomerProfiles::Readiness, "Readiness"

    define_shape_methods
  end

  # Object that segments on various Customer Profile's date fields.
  class DateDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to segment with.
    member dimension_type : (AWS::CustomerProfiles::DateDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::DateDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType on. To reference a calculated
    # attribute or profile attribute as a dynamic value, use handlebar
    # notation: `{{_profile.ProfileAttributeName}}` or
    # `{{_calculated_attribute.CalculatedAttributeName}}`.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::DateDimensionType, DateDimensionType,
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
    {Between, "BETWEEN", ""},
    {NotBetween, "NOT_BETWEEN", ""},
    {On, "ON", ""},
  )

  class DeleteCalculatedAttributeDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatedAttributeName"}

    define_shape_methods
  end

  class DeleteCalculatedAttributeDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayoutDefinitionName"}

    define_shape_methods
  end

  class DeleteDomainLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that indicates the delete request is done.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class DeleteDomainObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    define_shape_methods
  end

  class DeleteDomainObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that indicates the delete request is done.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class DeleteEventStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the event stream
    member event_stream_name : ::String, "EventStreamName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventStreamName"}

    define_shape_methods
  end

  class DeleteEventStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventTriggerName"}

    define_shape_methods
  end

  class DeleteEventTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that indicates the delete request is done.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class DeleteIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri", required: true

    define_shape_methods
  end

  class DeleteIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that indicates the delete request is done.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class DeleteIntentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the Customer Profiles domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The intent domain of the intent definition. The only supported value
    # is `DEFAULT`.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, ignore_serialize: true, required: true, http: {location: :label, wire: "IntentDomain"}

    define_shape_methods
  end

  class DeleteIntentDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteProfileKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # A searchable identifier of a customer profile.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteProfileKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that indicates the delete request is done.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteProfileObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The unique identifier of the profile object generated by the service.
    member profile_object_unique_key : ::String, "ProfileObjectUniqueKey", required: true

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteProfileObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that indicates the delete request is done.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteProfileObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    define_shape_methods
  end

  class DeleteProfileObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that indicates the delete request is done.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class DeleteProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that indicates the delete request is done.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteRecommenderFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender filter to delete.
    member recommender_filter_name : ::String, "RecommenderFilterName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderFilterName"}

    define_shape_methods
  end

  class DeleteRecommenderFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that indicates the delete request is done.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  class DeleteRecommenderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The recommender name.
    member recommender_name : ::String, "RecommenderName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderName"}

    define_shape_methods
  end

  class DeleteRecommenderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRecommenderSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender schema to delete.
    member recommender_schema_name : ::String, "RecommenderSchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderSchemaName"}

    define_shape_methods
  end

  class DeleteRecommenderSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSegmentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    define_shape_methods
  end

  class DeleteSegmentDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that indicates the delete request is done.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteSegmentSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    define_shape_methods
  end

  class DeleteSegmentSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A confirmation message indicating the subscription was deleted
    # successfully.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkflowId"}

    define_shape_methods
  end

  class DeleteWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Summary information about the Kinesis data stream
  class DestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The StreamARN of the destination to deliver profile events to. For
    # example, arn:aws:kinesis:region:account-id:stream/stream-name.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The status of enabling the Kinesis stream as a destination for export.
    member status : (AWS::CustomerProfiles::EventStreamDestinationStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::EventStreamDestinationStatus, required: true

    # The timestamp when the status last changed to `UNHEALHY`.
    member unhealthy_since : ::Time, "UnhealthySince", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DetectProfileObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string that is serialized from a JSON object.
    member objects : ::Array(::String), "Objects", required: true

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " objects="
      io << "[REDACTED]"
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ">"
    end
  end

  class DetectProfileObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detected `ProfileObjectType` mappings from given objects. A maximum of
    # one mapping is supported.
    member detected_profile_object_types : ::Array(AWS::CustomerProfiles::DetectedProfileObjectType), "DetectedProfileObjectTypes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " detected_profile_object_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains `ProfileObjectType` mapping information from the model.
  class DetectedProfileObjectType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of `sourceLastUpdatedTimestamp` that was detected in
    # fields.
    member source_last_updated_timestamp_format : ::String, "SourceLastUpdatedTimestampFormat"

    # A map of the name and the `ObjectType` field.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields"

    # A list of unique keys that can be used to map data to a profile.
    member keys : ::Hash(::String, ::Array(AWS::CustomerProfiles::ObjectTypeKey)), "Keys"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_last_updated_timestamp_format="
      @source_last_updated_timestamp_format.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Object that holds what profile and calculated attributes to segment on.
  module Dimension
    module Readers
      define_variant_readers(
        {as_profile_attributes, Variants::ProfileAttributes, AWS::CustomerProfiles::ProfileAttributes},
        {as_calculated_attributes, Variants::CalculatedAttributes, ::Hash(::String, AWS::CustomerProfiles::CalculatedAttributeDimension)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Object that holds the profile attributes to segment on.
      class ProfileAttributes
        getter value : AWS::CustomerProfiles::ProfileAttributes

        def initialize(@value : AWS::CustomerProfiles::ProfileAttributes)
        end

        include Readers
        override_variant_reader(as_profile_attributes, AWS::CustomerProfiles::ProfileAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CustomerProfiles::ProfileAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object that holds the calculated attributes to segment on.
      class CalculatedAttributes
        getter value : ::Hash(::String, AWS::CustomerProfiles::CalculatedAttributeDimension)

        def initialize(@value : ::Hash(::String, AWS::CustomerProfiles::CalculatedAttributeDimension))
        end

        include Readers
        override_variant_reader(as_calculated_attributes, ::Hash(::String, AWS::CustomerProfiles::CalculatedAttributeDimension))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::CustomerProfiles::CalculatedAttributeDimension
          pull.read_object do |__key|
            h[__key] = AWS::CustomerProfiles::CalculatedAttributeDimension.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProfileAttributes | Variants::CalculatedAttributes | Unknown

    define_variant_factories(
      {profile_attributes, ProfileAttributes, AWS::CustomerProfiles::ProfileAttributes},
      {calculated_attributes, CalculatedAttributes, ::Hash(::String, AWS::CustomerProfiles::CalculatedAttributeDimension)},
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
                 when "ProfileAttributes"    then Variants::ProfileAttributes.new(pull)
                 when "CalculatedAttributes" then Variants::CalculatedAttributes.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Dimension",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Dimension",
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
              in Variants::ProfileAttributes    then "ProfileAttributes"
              in Variants::CalculatedAttributes then "CalculatedAttributes"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CustomerProfiles::Dimension::Unknown"))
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
        pull.read_array { arr << ::AWS::CustomerProfiles::Dimension.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CustomerProfiles::Dimension.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CustomerProfiles::Dimension.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CustomerProfiles::Dimension.to_json(__v, json) } }
        end
      end
    end
  end

  class DisassociateStreamForSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DisassociateStreamForSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A confirmation message indicating the stream was disassociated
    # successfully.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::DiversityCapType, DiversityCapType,
    {Percentage, "PERCENTAGE", ""},
    {Value, "VALUE", ""},
  )

  # Defines a diversity constraint for a single item column, specifying a
  # cap type and a target value or placeholder that controls how many
  # recommended items may share the same column value.
  class DiversityColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the item catalog column on which to apply the diversity
    # cap. The column must be defined in the recommender schema.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of diversity cap to apply. Valid values are `PERCENTAGE`
    # (interpret `Target` as a percentage of returned items) and `VALUE`
    # (interpret `Target` as an absolute count).
    member cap_type : (AWS::CustomerProfiles::DiversityCapType | ::String), "CapType", converter: AWS::CustomerProfiles::Converters::DiversityCapType, required: true

    # **Required.**
    # The diversity cap target. Either an integer literal (for example,
    # `"25"`) or a placeholder expression of the form `$name` whose value is
    # supplied at inference time through `GetProfileRecommendations`.
    member target : ::String, "Target", required: true

    define_shape_methods
  end

  # Configuration that controls diversity of recommendation results by
  # capping the representation of specified item columns.
  class DiversityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of up to two diversity columns. Each column defines a cap on
    # the number or percentage of recommended items that share the same
    # value for that column.
    member diversity_columns : ::Array(AWS::CustomerProfiles::DiversityColumn), "DiversityColumns"

    define_shape_methods
  end

  # The standard domain object type.
  class DomainObjectTypeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression that defines how to extract the field value from the
    # source object.>
    member source : ::String, "Source", required: true

    # **Required.**
    # The expression that defines where the field value should be placed in
    # the standard domain object.
    member target : ::String, "Target", required: true

    # The content type of the field.
    member content_type : (AWS::CustomerProfiles::ContentType | ::String), "ContentType", converter: AWS::CustomerProfiles::Converters::ContentType

    # The semantic meaning of the field.
    member feature_type : (AWS::CustomerProfiles::FeatureType | ::String), "FeatureType", converter: AWS::CustomerProfiles::Converters::FeatureType

    define_shape_methods
  end

  # Represents an item in the list of domain object types, containing basic
  # information about a specific object type within a domain.
  class DomainObjectTypesListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that identifies the object type within the domain.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # A description explaining the purpose and characteristics of this
    # object type.
    member description : ::String, "Description"

    # The timestamp of when the domain object type was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain object type was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The configuration for replicating a domain to a replica Region.
  class DomainReplicaDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Region that the domain is replicated to.
    member region : ::String, "Region", required: true

    # **Required.**
    # The customer managed AWS Key Management Service key ARN in the replica
    # Region that is used to encrypt the domain's data in the replica
    # Region.
    member kms_key : ::String, "KmsKey", required: true

    # **Required.**
    # The timestamp of when the replica definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the replica definition was most recently
    # updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The URL of the SQS dead letter queue in the replica Region, which is
    # used for reporting errors associated with ingesting data from third
    # party applications.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    define_shape_methods
  end

  # Usage-specific statistics about the domain.
  class DomainStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of profiles currently in the domain.
    member profile_count : ::Int64, "ProfileCount", default: 0_i64

    # The number of profiles that you are currently paying for in the
    # domain. If you have more than 100 objects associated with a single
    # profile, that profile counts as two profiles. If you have more than
    # 200 objects, that profile counts as three, and so on.
    member metering_profile_count : ::Int64, "MeteringProfileCount", default: 0_i64

    # The total number of objects in domain.
    member object_count : ::Int64, "ObjectCount", default: 0_i64

    # The total size, in bytes, of all objects in the domain.
    member total_size : ::Int64, "TotalSize", default: 0_i64

    define_shape_methods
  end

  # Object that defines users preferred methods of engagement.
  class EngagementPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of phone-related contact preferences
    member phone : ::Array(AWS::CustomerProfiles::ContactPreference), "Phone"

    # A list of email-related contact preferences
    member email : ::Array(AWS::CustomerProfiles::ContactPreference), "Email"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::EstimateStatus, EstimateStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Configuration parameters for events in the personalization system.
  class EventParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event being tracked (e.g., 'click', 'purchase', 'view').
    member event_type : ::String, "EventType", required: true

    # The minimum value threshold that an event must meet to be considered
    # valid.
    member event_value_threshold : ::Float64, "EventValueThreshold", converter: AWS::JSON::Float64Converter

    # The weight of the event type. A higher weight means higher importance
    # of the event type for the created solution.
    member event_weight : ::Float64, "EventWeight", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Details of the destination being used for the EventStream.
  class EventStreamDestinationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The StreamARN of the destination to deliver profile events to. For
    # example, arn:aws:kinesis:region:account-id:stream/stream-name.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The status of enabling the Kinesis stream as a destination for export.
    member status : (AWS::CustomerProfiles::EventStreamDestinationStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::EventStreamDestinationStatus, required: true

    # The timestamp when the status last changed to `UNHEALHY`.
    member unhealthy_since : ::Time, "UnhealthySince", converter: AWS::JSON::EpochSecondsConverter

    # The human-readable string that corresponds to the error or success
    # while enabling the streaming destination.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::EventStreamDestinationStatus, EventStreamDestinationStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::EventStreamState, EventStreamState,
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
  )

  # An instance of EventStream in a list of EventStreams.
  class EventStreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The name of the event stream.
    member event_stream_name : ::String, "EventStreamName", required: true

    # **Required.**
    # A unique identifier for the event stream.
    member event_stream_arn : ::String, "EventStreamArn", required: true

    # **Required.**
    # The operational state of destination stream for export.
    member state : (AWS::CustomerProfiles::EventStreamState | ::String), "State", converter: AWS::CustomerProfiles::Converters::EventStreamState, required: true

    # The timestamp when the `State` changed to `STOPPED`.
    member stopped_since : ::Time, "StoppedSince", converter: AWS::JSON::EpochSecondsConverter

    # Summary information about the Kinesis data stream.
    member destination_summary : AWS::CustomerProfiles::DestinationSummary, "DestinationSummary"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::EventSubscriptionSegmentStatus, EventSubscriptionSegmentStatus,
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::EventSubscriptionState, EventSubscriptionState,
    {Running, "RUNNING", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Stopped, "STOPPED", ""},
  )

  # Specifies the circumstances under which the event should trigger the
  # destination.
  class EventTriggerCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of dimensions to be evaluated for the event.
    member event_trigger_dimensions : ::Array(AWS::CustomerProfiles::EventTriggerDimension), "EventTriggerDimensions", required: true

    # **Required.**
    # The operator used to combine multiple dimensions.
    member logical_operator : (AWS::CustomerProfiles::EventTriggerLogicalOperator | ::String), "LogicalOperator", converter: AWS::CustomerProfiles::Converters::EventTriggerLogicalOperator, required: true

    define_shape_methods
  end

  # A specific event dimension to be assessed.
  class EventTriggerDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of object attributes to be evaluated.
    member object_attributes : ::Array(AWS::CustomerProfiles::ObjectAttribute), "ObjectAttributes", required: true

    define_shape_methods
  end

  # Defines limits controlling whether an event triggers the destination,
  # based on ingestion latency and the number of invocations per profile
  # over specific time periods.
  class EventTriggerLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # In milliseconds. Specifies that an event will only trigger the
    # destination if it is processed within a certain latency period.
    member event_expiration : ::Int64, "EventExpiration"

    # A list of time periods during which the limits apply.
    member periods : ::Array(AWS::CustomerProfiles::Period), "Periods"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::EventTriggerLogicalOperator, EventTriggerLogicalOperator,
    {Any, "ANY", ""},
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  # The summary of the event trigger.
  class EventTriggerSummaryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName"

    # The description of the event trigger.
    member description : ::String, "Description"

    # The timestamp of when the event trigger was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the event trigger was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An array of key-value pairs to apply to this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Configuration settings that define how events are processed and tracked.
  class EventsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of event parameters configurations that specify how different
    # event types should be handled.
    member event_parameters_list : ::Array(AWS::CustomerProfiles::EventParameters), "EventParametersList", required: true

    define_shape_methods
  end

  # Configuration information about the S3 bucket where Identity Resolution
  # Jobs writes result files.
  #
  # **Note:**
  #
  # You need to give Customer Profiles service principal write permission to
  # your S3 bucket. Otherwise, you'll get an exception in the API response.
  # For an example policy, see [Amazon Connect Customer Profiles
  # cross-service confused deputy
  # prevention](https://docs.aws.amazon.com/connect/latest/adminguide/cross-service-confused-deputy-prevention.html#customer-profiles-cross-service).
  class ExportingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 location where Identity Resolution Jobs write result files.
    member s3_exporting : AWS::CustomerProfiles::S3ExportingConfig, "S3Exporting"

    define_shape_methods
  end

  # The S3 location where Identity Resolution Jobs write result files.
  class ExportingLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the S3 location where Identity Resolution Jobs write
    # result files.
    member s3_exporting : AWS::CustomerProfiles::S3ExportingLocation, "S3Exporting"

    define_shape_methods
  end

  # Object that segments on various Customer profile's fields that are
  # larger than normal.
  class ExtraLengthValueProfileDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to segment with.
    member dimension_type : (AWS::CustomerProfiles::StringDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::StringDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType on. To reference a calculated
    # attribute or profile attribute as a dynamic value, use handlebar
    # notation: `{{_profile.ProfileAttributeName}}` or
    # `{{_calculated_attribute.CalculatedAttributeName}}`.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::FeatureType, FeatureType,
    {Textual, "TEXTUAL", ""},
    {Categorical, "CATEGORICAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::FieldContentType, FieldContentType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {PhoneNumber, "PHONE_NUMBER", ""},
    {EmailAddress, "EMAIL_ADDRESS", ""},
    {Name, "NAME", ""},
  )

  # A duplicate customer profile that is to be merged into a main profile.
  class FieldSourceProfileIds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for the account number field to be merged.
    member account_number : ::String, "AccountNumber"

    # A unique identifier for the additional information field to be merged.
    member additional_information : ::String, "AdditionalInformation"

    # A unique identifier for the party type field to be merged.
    member party_type : ::String, "PartyType"

    # A unique identifier for the business name field to be merged.
    member business_name : ::String, "BusinessName"

    # A unique identifier for the first name field to be merged.
    member first_name : ::String, "FirstName"

    # A unique identifier for the middle name field to be merged.
    member middle_name : ::String, "MiddleName"

    # A unique identifier for the last name field to be merged.
    member last_name : ::String, "LastName"

    # A unique identifier for the birthdate field to be merged.
    member birth_date : ::String, "BirthDate"

    # A unique identifier for the gender field to be merged.
    member gender : ::String, "Gender"

    # A unique identifier for the phone number field to be merged.
    member phone_number : ::String, "PhoneNumber"

    # A unique identifier for the mobile phone number field to be merged.
    member mobile_phone_number : ::String, "MobilePhoneNumber"

    # A unique identifier for the home phone number field to be merged.
    member home_phone_number : ::String, "HomePhoneNumber"

    # A unique identifier for the business phone number field to be merged.
    member business_phone_number : ::String, "BusinessPhoneNumber"

    # A unique identifier for the email address field to be merged.
    member email_address : ::String, "EmailAddress"

    # A unique identifier for the personal email address field to be merged.
    member personal_email_address : ::String, "PersonalEmailAddress"

    # A unique identifier for the party type field to be merged.
    member business_email_address : ::String, "BusinessEmailAddress"

    # A unique identifier for the party type field to be merged.
    member address : ::String, "Address"

    # A unique identifier for the shipping address field to be merged.
    member shipping_address : ::String, "ShippingAddress"

    # A unique identifier for the mailing address field to be merged.
    member mailing_address : ::String, "MailingAddress"

    # A unique identifier for the billing type field to be merged.
    member billing_address : ::String, "BillingAddress"

    # A unique identifier for the attributes field to be merged.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # A unique identifier for the profile type field to be merged.
    member profile_type : ::String, "ProfileType"

    # A unique identifier for the engagement preferences field to be merged.
    member engagement_preferences : ::String, "EngagementPreferences"

    define_shape_methods
  end

  # Defines how to filter the objects coming in for calculated attributes.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Define whether to include or exclude objects for Calculated Attributed
    # calculation that fit the filter groups criteria.
    member include_ : (AWS::CustomerProfiles::Include | ::String), "Include", converter: AWS::CustomerProfiles::Converters::Include, required: true

    # **Required.**
    # Holds the list of Filter groups within the Filter definition.
    member groups : ::Array(AWS::CustomerProfiles::FilterGroup), "Groups", required: true

    define_shape_methods
  end

  # Object that defines how to filter the incoming objects for the
  # calculated attribute.
  class FilterAttributeDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to filter with.
    member dimension_type : (AWS::CustomerProfiles::FilterDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::FilterDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType on.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Contains the map of attribute names to attribute dimensions.
  class FilterDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Is the attribute within the FilterDimension map
    member attributes : ::Hash(::String, AWS::CustomerProfiles::FilterAttributeDimension), "Attributes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::FilterDimensionType, FilterDimensionType,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
    {Contains, "CONTAINS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
    {Between, "BETWEEN", ""},
    {NotBetween, "NOT_BETWEEN", ""},
    {On, "ON", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {Equal, "EQUAL", ""},
  )

  # Object that holds the dimensions to filter on.
  class FilterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of logical relationship between the dimensions of the Filter
    # group.
    member type_ : (AWS::CustomerProfiles::Type | ::String), "Type", converter: AWS::CustomerProfiles::Converters::Type, required: true

    # **Required.**
    # Object that holds the attributes to filter on.
    member dimensions : ::Array(AWS::CustomerProfiles::FilterDimension), "Dimensions", required: true

    define_shape_methods
  end

  # The configurations that control how Customer Profiles retrieves data
  # from the source, Amazon AppFlow. Customer Profiles uses this information
  # to create an AppFlow flow on behalf of customers.
  class FlowDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Use underscores (_) or hyphens (-)
    # only. Spaces are not allowed.
    member flow_name : ::String, "FlowName", required: true

    # **Required.**
    # The Amazon Resource Name of the AWS Key Management Service (KMS) key
    # you provide for encryption.
    member kms_arn : ::String, "KmsArn", required: true

    # **Required.**
    # The configuration that controls how Customer Profiles retrieves data
    # from the source.
    member source_flow_config : AWS::CustomerProfiles::SourceFlowConfig, "SourceFlowConfig", required: true

    # **Required.**
    # A list of tasks that Customer Profiles performs while transferring the
    # data in the flow run.
    member tasks : ::Array(AWS::CustomerProfiles::Task), "Tasks", required: true

    # **Required.**
    # The trigger settings that determine how and when the flow runs.
    member trigger_config : AWS::CustomerProfiles::TriggerConfig, "TriggerConfig", required: true

    # A description of the flow you want to create.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_name="
      io << "[REDACTED]"
      io << ", kms_arn="
      io << "[REDACTED]"
      io << ", source_flow_config="
      io << "[REDACTED]"
      io << ", tasks="
      io << "[REDACTED]"
      io << ", trigger_config="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A data type pair that consists of a `KeyName` and `Values` list that
  # were used to find a profile returned in response to a
  # [SearchProfiles](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html)
  # request.
  class FoundByKeyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A searchable identifier of a customer profile.
    member key_name : ::String, "KeyName"

    # A list of key values.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # **Deprecated.**
  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Gender, Gender,
    {Male, "MALE", ""},
    {Female, "FEMALE", ""},
    {Unspecified, "UNSPECIFIED", ""},
  )

  class GetAutoMergingPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # A list of matching attributes that represent matching criteria.
    member consolidation : AWS::CustomerProfiles::Consolidation, "Consolidation", required: true

    # **Required.**
    # How the auto-merging process should resolve conflicts between
    # different profiles.
    member conflict_resolution : AWS::CustomerProfiles::ConflictResolution, "ConflictResolution", required: true

    # Minimum confidence score required for profiles within a matching group
    # to be merged during the auto-merge process.
    member min_allowed_confidence_score_for_merging : ::Float64, "MinAllowedConfidenceScoreForMerging", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetAutoMergingPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # The number of match groups in the domain that have been reviewed in
    # this preview dry run.
    member number_of_matches_in_sample : ::Int64, "NumberOfMatchesInSample", default: 0_i64

    # The number of profiles found in this preview dry run.
    member number_of_profiles_in_sample : ::Int64, "NumberOfProfilesInSample", default: 0_i64

    # The number of profiles that would be merged if this wasn't a preview
    # dry run.
    member number_of_profiles_will_be_merged : ::Int64, "NumberOfProfilesWillBeMerged", default: 0_i64

    define_shape_methods
  end

  class GetCalculatedAttributeDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatedAttributeName"}

    define_shape_methods
  end

  class GetCalculatedAttributeDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # The description of the calculated attribute.
    member description : ::String, "Description"

    # The timestamp of when the calculated attribute definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the calculated attribute definition was most
    # recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The aggregation operation to perform for the calculated attribute.
    member statistic : (AWS::CustomerProfiles::Statistic | ::String), "Statistic", converter: AWS::CustomerProfiles::Converters::Statistic

    # The filter assigned to this calculated attribute definition.
    member filter : AWS::CustomerProfiles::Filter, "Filter"

    # The conditions including range, object count, and threshold for the
    # calculated attribute.
    member conditions : AWS::CustomerProfiles::Conditions, "Conditions"

    # Mathematical expression and a list of attribute items specified in
    # that expression.
    member attribute_details : AWS::CustomerProfiles::AttributeDetails, "AttributeDetails"

    # Whether historical data ingested before the Calculated Attribute was
    # created should be included in calculations.
    member use_historical_data : ::Bool, "UseHistoricalData"

    # Status of the Calculated Attribute creation (whether all historical
    # data has been indexed).
    member status : (AWS::CustomerProfiles::ReadinessStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::ReadinessStatus

    # Information indicating if the Calculated Attribute is ready for use by
    # confirming all historical data has been processed and reflected.
    member readiness : AWS::CustomerProfiles::Readiness, "Readiness"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", statistic="
      io << "[REDACTED]"
      io << ", filter="
      @filter.inspect(io)
      io << ", conditions="
      io << "[REDACTED]"
      io << ", attribute_details="
      io << "[REDACTED]"
      io << ", use_historical_data="
      @use_historical_data.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", readiness="
      @readiness.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetCalculatedAttributeForProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    # **Required.**
    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatedAttributeName"}

    define_shape_methods
  end

  class GetCalculatedAttributeForProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # Indicates whether the calculated attribute’s value is based on
    # partial data. If data is partial, it is set to true.
    member is_data_partial : ::String, "IsDataPartial"

    # The value of the calculated attribute.
    member value : ::String, "Value"

    # The timestamp of the newest object included in the calculated
    # attribute calculation.
    member last_object_timestamp : ::Time, "LastObjectTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetDomainLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayoutDefinitionName"}

    define_shape_methods
  end

  class GetDomainLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", required: true

    # **Required.**
    # The description of the layout
    member description : ::String, "Description", required: true

    # **Required.**
    # The display name of the layout
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The type of layout that can be used to view data under a Customer
    # Profiles domain.
    member layout_type : (AWS::CustomerProfiles::LayoutType | ::String), "LayoutType", converter: AWS::CustomerProfiles::Converters::LayoutType, required: true

    # **Required.**
    # A customizable layout that can be used to view data under a Customer
    # Profiles domain.
    member layout : ::String, "Layout", required: true

    # **Required.**
    # The version used to create layout.
    member version : ::String, "Version", required: true

    # **Required.**
    # The timestamp of when the layout was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the layout was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # If set to true for a layout, this layout will be used by default to
    # view data. If set to false, then the layout will not be used by
    # default, but it can be used to view data by explicitly selecting it in
    # the console.
    member is_default : ::Bool, "IsDefault", default: false

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " layout_definition_name="
      @layout_definition_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", layout_type="
      @layout_type.inspect(io)
      io << ", layout="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetDomainObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    define_shape_methods
  end

  class GetDomainObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # The description of the domain object type.
    member description : ::String, "Description"

    # The customer provided KMS key used to encrypt this type of domain
    # object.
    member encryption_key : ::String, "EncryptionKey"

    # A map of field names to their corresponding domain object type field
    # definitions.
    member fields : ::Hash(::String, AWS::CustomerProfiles::DomainObjectTypeField), "Fields"

    # The timestamp of when the domain object type was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain object type was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetDomainReplicaDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The replica Region of the definition to return.
    member region : ::String, "Region", ignore_serialize: true, required: true, http: {location: :label, wire: "Region"}

    define_shape_methods
  end

  class GetDomainReplicaDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The replica definition for the specified Region.
    member domain_replica_definition : AWS::CustomerProfiles::DomainReplicaDefinition, "DomainReplicaDefinition", required: true

    define_shape_methods
  end

  class GetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class GetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default number of days until the data within the domain expires.
    member default_expiration_days : ::Int32, "DefaultExpirationDays"

    # The default encryption key, which is an AWS managed key, is used when
    # no specific type of encryption key is specified. It is used to encrypt
    # all data before it is placed in permanent or semi-permanent storage.
    member default_encryption_key : ::String, "DefaultEncryptionKey"

    # The URL of the SQS dead letter queue, which is used for reporting
    # errors associated with ingesting data from third party applications.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    # Usage-specific statistics about the domain.
    member stats : AWS::CustomerProfiles::DomainStats, "Stats"

    # The process of matching duplicate profiles. If `Matching` = `true`,
    # Amazon Connect Customer Profiles starts a weekly batch process called
    # Identity Resolution Job. If you do not specify a date and time for
    # Identity Resolution Job to run, by default it runs every Saturday at
    # 12AM UTC to detect duplicate profiles in your domains.
    #
    # After the Identity Resolution Job completes, use the
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html)
    # API to return and review the results. Or, if you have configured
    # `ExportingConfig` in the `MatchingRequest`, you can download the
    # results from S3.
    member matching : AWS::CustomerProfiles::MatchingResponse, "Matching"

    # The process of matching duplicate profiles using the Rule-Based
    # matching. If `RuleBasedMatching` = true, Connect Customer Customer
    # Profiles will start to match and merge your profiles according to your
    # configuration in the `RuleBasedMatchingRequest`. You can use the
    # `ListRuleBasedMatches` and `GetSimilarProfiles` API to return and
    # review the results. Also, if you have configured `ExportingConfig` in
    # the `RuleBasedMatchingRequest`, you can download the results from S3.
    member rule_based_matching : AWS::CustomerProfiles::RuleBasedMatchingResponse, "RuleBasedMatching"

    # True if data store is enabled for this domain.
    member data_store : AWS::CustomerProfiles::DataStoreResponse, "DataStore"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetEventStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the event stream provided during create operations.
    member event_stream_name : ::String, "EventStreamName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventStreamName"}

    define_shape_methods
  end

  class GetEventStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # A unique identifier for the event stream.
    member event_stream_arn : ::String, "EventStreamArn", required: true

    # **Required.**
    # The timestamp of when the export was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The operational state of destination stream for export.
    member state : (AWS::CustomerProfiles::EventStreamState | ::String), "State", converter: AWS::CustomerProfiles::Converters::EventStreamState, required: true

    # **Required.**
    # Details regarding the Kinesis stream.
    member destination_details : AWS::CustomerProfiles::EventStreamDestinationDetails, "DestinationDetails", required: true

    # The timestamp when the `State` changed to `STOPPED`.
    member stopped_since : ::Time, "StoppedSince", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetEventTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventTriggerName"}

    define_shape_methods
  end

  class GetEventTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName"

    # The unique name of the object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The description of the event trigger.
    member description : ::String, "Description"

    # A list of conditions that determine when an event should trigger the
    # destination.
    member event_trigger_conditions : ::Array(AWS::CustomerProfiles::EventTriggerCondition), "EventTriggerConditions"

    # The destination is triggered only for profiles that meet the criteria
    # of a segment definition.
    member segment_filter : ::String, "SegmentFilter"

    # The filter on the intents of a profile. The destination is triggered
    # only for profiles whose intents meet this filter.
    member intent_filter_definition : AWS::CustomerProfiles::IntentFilterDefinition, "IntentFilterDefinition"

    # Defines limits controlling whether an event triggers the destination,
    # based on ingestion latency and the number of invocations per profile
    # over specific time periods.
    member event_trigger_limits : AWS::CustomerProfiles::EventTriggerLimits, "EventTriggerLimits"

    # The timestamp of when the event trigger was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the event trigger was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An array of key-value pairs to apply to this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_trigger_name="
      @event_trigger_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", event_trigger_conditions="
      io << "[REDACTED]"
      io << ", segment_filter="
      @segment_filter.inspect(io)
      io << ", intent_filter_definition="
      @intent_filter_definition.inspect(io)
      io << ", event_trigger_limits="
      @event_trigger_limits.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetIdentityResolutionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the Identity Resolution Job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetIdentityResolutionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the domain.
    member domain_name : ::String, "DomainName"

    # The unique identifier of the Identity Resolution Job.
    member job_id : ::String, "JobId"

    # The status of the Identity Resolution Job.
    #
    # - `PENDING`: The Identity Resolution Job is scheduled but has not
    #   started yet. If you turn off the Identity Resolution feature in your
    #   domain, jobs in the `PENDING` state are deleted.
    # - `PREPROCESSING`: The Identity Resolution Job is loading your data.
    # - `FIND_MATCHING`: The Identity Resolution Job is using the machine
    #   learning model to identify profiles that belong to the same matching
    #   group.
    # - `MERGING`: The Identity Resolution Job is merging duplicate
    #   profiles.
    # - `COMPLETED`: The Identity Resolution Job completed successfully.
    # - `PARTIAL_SUCCESS`: There's a system error and not all of the data is
    #   merged. The Identity Resolution Job writes a message indicating the
    #   source of the problem.
    # - `FAILED`: The Identity Resolution Job did not merge any data. It
    #   writes a message indicating the source of the problem.
    member status : (AWS::CustomerProfiles::IdentityResolutionJobStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::IdentityResolutionJobStatus

    # The error messages that are generated when the Identity Resolution Job
    # runs.
    member message : ::String, "Message"

    # The timestamp of when the Identity Resolution Job was started or will
    # be started.
    member job_start_time : ::Time, "JobStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the Identity Resolution Job was completed.
    member job_end_time : ::Time, "JobEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the Identity Resolution Job was most recently
    # edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the Identity Resolution Job will expire.
    member job_expiration_time : ::Time, "JobExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # Configuration settings for how to perform the auto-merging of
    # profiles.
    member auto_merging : AWS::CustomerProfiles::AutoMerging, "AutoMerging"

    # The S3 location where the Identity Resolution Job writes result files.
    member exporting_location : AWS::CustomerProfiles::ExportingLocation, "ExportingLocation"

    # Statistics about the Identity Resolution Job.
    member job_stats : AWS::CustomerProfiles::JobStats, "JobStats"

    define_shape_methods
  end

  class GetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri", required: true

    define_shape_methods
  end

  class GetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # A map in which each key is an event type from an external application
    # such as Segment or Shopify, and each value is an `ObjectTypeName`
    # (template) used to ingest the event. It supports the following event
    # types: `SegmentIdentify`, `ShopifyCreateCustomers`,
    # `ShopifyUpdateCustomers`, `ShopifyCreateDraftOrders`,
    # `ShopifyUpdateDraftOrders`, `ShopifyCreateOrders`, and
    # `ShopifyUpdatedOrders`.
    member object_type_names : ::Hash(::String, ::String), "ObjectTypeNames"

    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # Boolean that shows if the Flow that's associated with the Integration
    # is created in Amazon Appflow, or with ObjectTypeName equals
    # _unstructured via API/CLI in flowDefinition.
    member is_unstructured : ::Bool, "IsUnstructured"

    # The Amazon Resource Name (ARN) of the IAM role. The Integration uses
    # this role to make Customer Profiles requests on your behalf.
    member role_arn : ::String, "RoleArn"

    # A list of unique names for active event triggers associated with the
    # integration. This list would be empty if no Event Trigger is
    # associated with the integration.
    member event_trigger_names : ::Array(::String), "EventTriggerNames"

    # Specifies whether the integration applies to profile level data
    # (associated with profiles) or domain level data (not associated with
    # any specific profile). The default value is PROFILE.
    member scope : (AWS::CustomerProfiles::Scope | ::String), "Scope", converter: AWS::CustomerProfiles::Converters::Scope

    define_shape_methods
  end

  class GetIntentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the Customer Profiles domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The intent domain of the intent definition. The only supported value
    # is `DEFAULT`.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, ignore_serialize: true, required: true, http: {location: :label, wire: "IntentDomain"}

    define_shape_methods
  end

  class GetIntentDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the Customer Profiles domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The intent domain of the intent definition.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, required: true

    # **Required.**
    # The intent configurations of the intent definition.
    member intents : ::Array(AWS::CustomerProfiles::IntentConfig::Type), "Intents", converter: AWS::CustomerProfiles::IntentConfig::JSONArrayConverter, required: true

    # **Required.**
    # The timestamp of when the intent definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the intent definition was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetMatchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class GetMatchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The timestamp this version of Match Result generated.
    member match_generation_date : ::Time, "MatchGenerationDate", converter: AWS::JSON::EpochSecondsConverter

    # The number of potential matches found.
    member potential_matches : ::Int32, "PotentialMatches"

    # The list of matched profiles for this instance.
    member matches : ::Array(AWS::CustomerProfiles::MatchItem), "Matches"

    define_shape_methods
  end

  # Contains percentile statistics for object type attributes.
  class GetObjectTypeAttributeStatisticsPercentiles
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 5th percentile value of the attribute.
    member p5 : ::Float64, "P5", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The 25th percentile value of the attribute.
    member p25 : ::Float64, "P25", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The 50th percentile (median) value of the attribute.
    member p50 : ::Float64, "P50", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The 75th percentile value of the attribute.
    member p75 : ::Float64, "P75", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The 95th percentile value of the attribute.
    member p95 : ::Float64, "P95", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  class GetObjectTypeAttributeStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    # **Required.**
    # The attribute name.
    member attribute_name : ::String, "AttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "AttributeName"}

    define_shape_methods
  end

  class GetObjectTypeAttributeStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The statistics.
    member statistics : AWS::CustomerProfiles::GetObjectTypeAttributeStatisticsStats, "Statistics", required: true

    # **Required.**
    # Time when this statistics was calculated.
    member calculated_at : ::Time, "CalculatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Statistical measurements for object type attributes including basic
  # statistics and percentiles.
  class GetObjectTypeAttributeStatisticsStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum value found in the attribute dataset.
    member maximum : ::Float64, "Maximum", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The minimum value found in the attribute dataset.
    member minimum : ::Float64, "Minimum", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The arithmetic mean of the attribute values.
    member average : ::Float64, "Average", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The standard deviation of the attribute values, measuring their spread
    # around the mean.
    member standard_deviation : ::Float64, "StandardDeviation", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Percentile distribution statistics for the attribute values.
    member percentiles : AWS::CustomerProfiles::GetObjectTypeAttributeStatisticsPercentiles, "Percentiles", required: true

    define_shape_methods
  end

  class GetProfileHistoryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain for which to return a profile history
    # record.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the profile for which to return a history
    # record.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    # **Required.**
    # The unique identifier of the profile history record to return.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetProfileHistoryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile history record.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # The timestamp of when the profile history record was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The action type of the profile history record.
    member action_type : (AWS::CustomerProfiles::ActionType | ::String), "ActionType", converter: AWS::CustomerProfiles::Converters::ActionType, required: true

    # The timestamp of when the profile history record was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The unique identifier of the profile object generated by the service.
    member profile_object_unique_key : ::String, "ProfileObjectUniqueKey"

    # A string containing the customer profile, profile object, or profile
    # key content.
    member content : ::String, "Content"

    # The Amazon Resource Name (ARN) of the person or service principal who
    # performed the action.
    member performed_by : ::String, "PerformedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", action_type="
      @action_type.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", profile_object_unique_key="
      @profile_object_unique_key.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", performed_by="
      @performed_by.inspect(io)
      io << ">"
    end
  end

  class GetProfileObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    define_shape_methods
  end

  class GetProfileObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # The description of the profile object type.
    member description : ::String, "Description", required: true

    # A unique identifier for the object template.
    member template_id : ::String, "TemplateId"

    # The number of days until the data in the object expires.
    member expiration_days : ::Int32, "ExpirationDays"

    # The customer-provided key to encrypt the profile object that will be
    # created in this profile object type.
    member encryption_key : ::String, "EncryptionKey"

    # Indicates whether a profile should be created when data is received if
    # one doesn’t exist for an object of this type. The default is
    # `FALSE`. If the AllowProfileCreation flag is set to `FALSE`, then the
    # service tries to fetch a standard profile and associate this object
    # with the profile. If it is set to `TRUE`, and if no match is found,
    # then the service creates a new standard profile.
    member allow_profile_creation : ::Bool, "AllowProfileCreation", default: false

    # The format of your `sourceLastUpdatedTimestamp` that was previously
    # set up.
    member source_last_updated_timestamp_format : ::String, "SourceLastUpdatedTimestampFormat"

    # The amount of provisioned profile object max count available.
    member max_available_profile_object_count : ::Int32, "MaxAvailableProfileObjectCount"

    # The amount of profile object max count assigned to the object type.
    member max_profile_object_count : ::Int32, "MaxProfileObjectCount"

    # An integer that determines the priority of this object type when data
    # from multiple sources is ingested. Lower values take priority. Object
    # types without a specified source priority default to the lowest
    # priority.
    member source_priority : ::Int32, "SourcePriority"

    # A map of the name and ObjectType field.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields"

    # A list of unique keys that can be used to map data to the profile.
    member keys : ::Hash(::String, ::Array(AWS::CustomerProfiles::ObjectTypeKey)), "Keys"

    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", template_id="
      @template_id.inspect(io)
      io << ", expiration_days="
      @expiration_days.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", allow_profile_creation="
      @allow_profile_creation.inspect(io)
      io << ", source_last_updated_timestamp_format="
      @source_last_updated_timestamp_format.inspect(io)
      io << ", max_available_profile_object_count="
      @max_available_profile_object_count.inspect(io)
      io << ", max_profile_object_count="
      @max_profile_object_count.inspect(io)
      io << ", source_priority="
      @source_priority.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", keys="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetProfileObjectTypeTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the object template.
    member template_id : ::String, "TemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateId"}

    define_shape_methods
  end

  class GetProfileObjectTypeTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the object template.
    member template_id : ::String, "TemplateId"

    # The name of the source of the object template.
    member source_name : ::String, "SourceName"

    # The source of the object template.
    member source_object : ::String, "SourceObject"

    # The default maximum number of objects of this object type that can be
    # stored per profile. This default applies when you don't set
    # `MaxProfileObjectCount` on an object type created from this template.
    # If this value isn't present, no default limit applies.
    member default_max_profile_object_count : ::Int32, "DefaultMaxProfileObjectCount"

    # The timestamp after which `DefaultMaxProfileObjectCount` takes effect.
    # The default limit applies only to domains created after this time.
    member default_max_profile_object_count_effective_after : ::Time, "DefaultMaxProfileObjectCountEffectiveAfter", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the template is store-only. Objects of an object
    # type created from a store-only template are ingested and stored, but
    # the object type can't be used by calculated attributes or event
    # triggers.
    member store_only : ::Bool, "StoreOnly", default: false

    # Indicates whether a profile should be created when data is received if
    # one doesn’t exist for an object of this type. The default is
    # `FALSE`. If the AllowProfileCreation flag is set to `FALSE`, then the
    # service tries to fetch a standard profile and associate this object
    # with the profile. If it is set to `TRUE`, and if no match is found,
    # then the service creates a new standard profile.
    member allow_profile_creation : ::Bool, "AllowProfileCreation", default: false

    # The format of your `sourceLastUpdatedTimestamp` that was previously
    # set up.
    member source_last_updated_timestamp_format : ::String, "SourceLastUpdatedTimestampFormat"

    # A map of the name and ObjectType field.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields"

    # A list of unique keys that can be used to map data to the profile.
    member keys : ::Hash(::String, ::Array(AWS::CustomerProfiles::ObjectTypeKey)), "Keys"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_id="
      @template_id.inspect(io)
      io << ", source_name="
      @source_name.inspect(io)
      io << ", source_object="
      @source_object.inspect(io)
      io << ", default_max_profile_object_count="
      @default_max_profile_object_count.inspect(io)
      io << ", default_max_profile_object_count_effective_after="
      @default_max_profile_object_count_effective_after.inspect(io)
      io << ", store_only="
      @store_only.inspect(io)
      io << ", allow_profile_creation="
      @allow_profile_creation.inspect(io)
      io << ", source_last_updated_timestamp_format="
      @source_last_updated_timestamp_format.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetProfileRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the profile for which to retrieve
    # recommendations.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    # **Required.**
    # The unique name of the recommender.
    member recommender_name : ::String, "RecommenderName", required: true

    # The contextual metadata used to provide dynamic runtime information to
    # tailor recommendations.
    member context : ::Hash(::String, ::String), "Context"

    # A list of filters to apply to the returned recommendations. Filters
    # define criteria for including or excluding items from the
    # recommendation results.
    member recommender_filters : ::Array(AWS::CustomerProfiles::RecommenderFilter), "RecommenderFilters"

    # A list of promotional filters to apply to the recommendations.
    # Promotional filters allow you to promote specific items within a
    # configurable subset of recommendation results.
    member recommender_promotional_filters : ::Array(AWS::CustomerProfiles::RecommenderPromotionalFilter), "RecommenderPromotionalFilters"

    # A list of item IDs to rank for the user. Use this when you want to
    # re-rank a specific set of items rather than getting recommendations
    # from the full item catalog. Required for personalized-ranking use
    # cases.
    member candidate_ids : ::Array(::String), "CandidateIds"

    # The maximum number of recommendations to return. The default value is
    # 10.
    member max_results : ::Int32, "MaxResults"

    # Configuration for including item metadata in the recommendation
    # response. Use this to specify which metadata columns to return
    # alongside recommended items.
    member metadata_config : AWS::CustomerProfiles::MetadataConfig, "MetadataConfig"

    # Runtime diversity configuration for this request. Enables
    # diversity-aware recommendations and optionally supplies values for
    # placeholder-based diversity caps configured on the recommender.
    member diversity_config : AWS::CustomerProfiles::RecommendationDiversityConfig, "DiversityConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", profile_id="
      @profile_id.inspect(io)
      io << ", recommender_name="
      @recommender_name.inspect(io)
      io << ", context="
      io << "[REDACTED]"
      io << ", recommender_filters="
      io << "[REDACTED]"
      io << ", recommender_promotional_filters="
      io << "[REDACTED]"
      io << ", candidate_ids="
      @candidate_ids.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", metadata_config="
      @metadata_config.inspect(io)
      io << ", diversity_config="
      @diversity_config.inspect(io)
      io << ">"
    end
  end

  class GetProfileRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of recommendations generated by the recommender.
    member recommendations : ::Array(AWS::CustomerProfiles::Recommendation), "Recommendations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecommenderFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender filter to retrieve.
    member recommender_filter_name : ::String, "RecommenderFilterName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderFilterName"}

    define_shape_methods
  end

  class GetRecommenderFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recommender filter.
    member recommender_filter_name : ::String, "RecommenderFilterName", required: true

    # **Required.**
    # The filter expression that defines which items to include or exclude
    # from recommendations.
    member recommender_filter_expression : ::String, "RecommenderFilterExpression", required: true

    # **Required.**
    # The timestamp of when the recommender filter was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the recommender filter.
    member status : (AWS::CustomerProfiles::RecommenderFilterStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderFilterStatus, required: true

    # **Required.**
    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    # The name of the recommender schema associated with this recommender
    # filter.
    member recommender_schema_name : ::String, "RecommenderSchemaName"

    # The description of the recommender filter.
    member description : ::String, "Description"

    # If the recommender filter failed, provides the reason for the failure.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommender_filter_name="
      @recommender_filter_name.inspect(io)
      io << ", recommender_filter_expression="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", recommender_schema_name="
      @recommender_schema_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ">"
    end
  end

  class GetRecommenderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender.
    member recommender_name : ::String, "RecommenderName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderName"}

    # The number of training metrics to retrieve for the recommender.
    member training_metrics_count : ::Int32, "TrainingMetricsCount", ignore_serialize: true, http: {location: :query, wire: "training-metrics-count"}

    define_shape_methods
  end

  class GetRecommenderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recommender.
    member recommender_name : ::String, "RecommenderName", required: true

    # **Required.**
    # The name of the recipe used by the recommender to generate
    # recommendations.
    member recommender_recipe_name : (AWS::CustomerProfiles::RecommenderRecipeName | ::String), "RecommenderRecipeName", converter: AWS::CustomerProfiles::Converters::RecommenderRecipeName, required: true

    # The name of the recommender schema associated with this recommender.
    member recommender_schema_name : ::String, "RecommenderSchemaName"

    # The configuration settings for the recommender, including parameters
    # and settings that define its behavior.
    member recommender_config : AWS::CustomerProfiles::RecommenderConfig, "RecommenderConfig"

    # A detailed description of the recommender providing information about
    # its purpose and functionality.
    member description : ::String, "Description"

    # The current status of the recommender, indicating whether it is
    # active, creating, updating, or in another state.
    member status : (AWS::CustomerProfiles::RecommenderStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderStatus

    # The timestamp of when the recommender was edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the recommender was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # If the recommender fails, provides the reason for the failure.
    member failure_reason : ::String, "FailureReason"

    # Information about the most recent update performed on the recommender,
    # including status and timestamp.
    member latest_recommender_update : AWS::CustomerProfiles::RecommenderUpdate, "LatestRecommenderUpdate"

    # The name of the recommender version currently serving recommendations.
    # Omitted when no active recommender version is set.
    member active_recommender_version_name : ::String, "ActiveRecommenderVersionName"

    # A set of metrics that provide information about the recommender's
    # training performance and accuracy.
    member training_metrics : ::Array(AWS::CustomerProfiles::TrainingMetrics), "TrainingMetrics"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommender_name="
      @recommender_name.inspect(io)
      io << ", recommender_recipe_name="
      @recommender_recipe_name.inspect(io)
      io << ", recommender_schema_name="
      @recommender_schema_name.inspect(io)
      io << ", recommender_config="
      @recommender_config.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", latest_recommender_update="
      @latest_recommender_update.inspect(io)
      io << ", active_recommender_version_name="
      @active_recommender_version_name.inspect(io)
      io << ", training_metrics="
      @training_metrics.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetRecommenderSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender schema to retrieve.
    member recommender_schema_name : ::String, "RecommenderSchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderSchemaName"}

    define_shape_methods
  end

  class GetRecommenderSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recommender schema.
    member recommender_schema_name : ::String, "RecommenderSchemaName", required: true

    # **Required.**
    # A map of dataset type to column definitions included in the schema.
    member fields : ::Hash(::String, ::Array(AWS::CustomerProfiles::RecommenderSchemaField)), "Fields", required: true

    # **Required.**
    # The timestamp of when the recommender schema was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the recommender schema.
    member status : (AWS::CustomerProfiles::RecommenderSchemaStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderSchemaStatus, required: true

    define_shape_methods
  end

  class GetSegmentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    define_shape_methods
  end

  class GetSegmentDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The arn of the segment definition.
    member segment_definition_arn : ::String, "SegmentDefinitionArn", required: true

    # The name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName"

    # The display name of the segment definition.
    member display_name : ::String, "DisplayName"

    # The description of the segment definition.
    member description : ::String, "Description"

    # The segment criteria associated with this definition.
    member segment_groups : AWS::CustomerProfiles::SegmentGroup, "SegmentGroups"

    # The segment sort.
    member segment_sort : AWS::CustomerProfiles::SegmentSort, "SegmentSort"

    # The timestamp of when the segment definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The segment SQL query.
    member segment_sql_query : ::String, "SegmentSqlQuery"

    # The segment type.
    #
    # Classic : Segments created using traditional SegmentGroup structure
    #
    # Enhanced : Segments created using SQL queries
    member segment_type : (AWS::CustomerProfiles::SegmentType | ::String), "SegmentType", converter: AWS::CustomerProfiles::Converters::SegmentType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " segment_definition_arn="
      @segment_definition_arn.inspect(io)
      io << ", segment_definition_name="
      @segment_definition_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", segment_groups="
      io << "[REDACTED]"
      io << ", segment_sort="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", segment_sql_query="
      io << "[REDACTED]"
      io << ", segment_type="
      @segment_type.inspect(io)
      io << ">"
    end
  end

  class GetSegmentEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The query Id passed by a previous `CreateSegmentEstimate` operation.
    member estimate_id : ::String, "EstimateId", ignore_serialize: true, required: true, http: {location: :label, wire: "EstimateId"}

    define_shape_methods
  end

  class GetSegmentEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique name of the domain.
    member domain_name : ::String, "DomainName"

    # The `QueryId` which is the same as the value passed in `QueryId`.
    member estimate_id : ::String, "EstimateId"

    # The current status of the query.
    member status : (AWS::CustomerProfiles::EstimateStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::EstimateStatus

    # The estimated number of profiles contained in the segment.
    member estimate : ::String, "Estimate"

    # The error message if there is any error.
    member message : ::String, "Message"

    # The status code of the segment estimate.
    member status_code : ::Int32, "StatusCode", default: 0, ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  class GetSegmentMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Id of the wanted segment. Needs to be a valid, and existing
    # segment Id.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    # **Required.**
    # The list of profile IDs to query for.
    member profile_ids : ::Array(::String), "ProfileIds", required: true

    define_shape_methods
  end

  class GetSegmentMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName"

    # An array of maps where each contains a response per profile requested.
    member profiles : ::Array(AWS::CustomerProfiles::ProfileQueryResult), "Profiles"

    # An array of maps where each contains a response per profile failed for
    # the request.
    member failures : ::Array(AWS::CustomerProfiles::ProfileQueryFailures), "Failures"

    # The timestamp indicating when the segment membership was last computed
    # or updated.
    member last_computed_at : ::Time, "LastComputedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " segment_definition_name="
      @segment_definition_name.inspect(io)
      io << ", profiles="
      io << "[REDACTED]"
      io << ", failures="
      @failures.inspect(io)
      io << ", last_computed_at="
      @last_computed_at.inspect(io)
      io << ">"
    end
  end

  class GetSegmentSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    # **Required.**
    # The unique identifier of the segment snapshot.
    member snapshot_id : ::String, "SnapshotId", ignore_serialize: true, required: true, http: {location: :label, wire: "SnapshotId"}

    define_shape_methods
  end

  class GetSegmentSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the segment snapshot.
    member snapshot_id : ::String, "SnapshotId", required: true

    # **Required.**
    # The status of the asynchronous job for exporting the segment snapshot.
    member status : (AWS::CustomerProfiles::SegmentSnapshotStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::SegmentSnapshotStatus, required: true

    # **Required.**
    # The format in which the segment will be exported.
    member data_format : (AWS::CustomerProfiles::DataFormat | ::String), "DataFormat", converter: AWS::CustomerProfiles::Converters::DataFormat, required: true

    # The status message of the asynchronous job for exporting the segment
    # snapshot.
    member status_message : ::String, "StatusMessage"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # exported segment.
    member encryption_key : ::String, "EncryptionKey"

    # The Amazon Resource Name (ARN) of the IAM role that allows Customer
    # Profiles service principal to assume the role for conducting KMS and
    # S3 operations.
    member role_arn : ::String, "RoleArn"

    # The destination to which the segment will be exported. This field must
    # be provided if the request is not submitted from the Connect Customer
    # Admin Website.
    member destination_uri : ::String, "DestinationUri"

    define_shape_methods
  end

  class GetSegmentSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    define_shape_methods
  end

  class GetSegmentSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current lifecycle status of the subscription. The following are
    # valid values:
    #
    # - **STARTING**: Initial snapshot is in progress.
    # - **RUNNING**: Notifications are active and running.
    # - **STOPPED**: Notifications have been stopped.
    # - **FAILED**: Notifications failed (for example, the Amazon Kinesis
    #   data stream became inaccessible).
    member status : (AWS::CustomerProfiles::SegmentSubscriptionStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::SegmentSubscriptionStatus

    # A status message providing additional context, such as a failure
    # reason.
    member message : ::String, "Message"

    # The schedule configuration for periodic membership event
    # notifications.
    member schedule_configuration : AWS::CustomerProfiles::ScheduleConfiguration, "ScheduleConfiguration"

    # Information about scheduled execution timestamps.
    member scheduled_executions : AWS::CustomerProfiles::ScheduledExecutions, "ScheduledExecutions"

    # The timestamp of when the subscription was first started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the most recent configuration change.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetSimilarProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous `GetSimilarProfiles` API call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # Specify the type of matching to get similar profiles for.
    member match_type : (AWS::CustomerProfiles::MatchType | ::String), "MatchType", converter: AWS::CustomerProfiles::Converters::MatchType, required: true

    # **Required.**
    # The string indicating the search key to be used.
    member search_key : ::String, "SearchKey", required: true

    # **Required.**
    # The string based on `SearchKey` to be searched for similar profiles.
    member search_value : ::String, "SearchValue", required: true

    define_shape_methods
  end

  class GetSimilarProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set of `profileId`s that belong to the same matching group.
    member profile_ids : ::Array(::String), "ProfileIds"

    # The string `matchId` that the similar profiles belong to.
    member match_id : ::String, "MatchId"

    # Specify the type of matching to get similar profiles for.
    member match_type : (AWS::CustomerProfiles::MatchType | ::String), "MatchType", converter: AWS::CustomerProfiles::Converters::MatchType

    # The integer rule level that the profiles matched on.
    member rule_level : ::Int32, "RuleLevel"

    # It only has value when the `MatchType` is `ML_BASED_MATCHING`.A number
    # between 0 and 1, where a higher score means higher similarity.
    # Examining match confidence scores lets you distinguish between groups
    # of similar records in which the system is highly confident (which you
    # may decide to merge), groups of similar records about which the system
    # is uncertain (which you may decide to have reviewed by a human), and
    # groups of similar records that the system deems to be unlikely (which
    # you may decide to reject). Given confidence scores vary as per the
    # data input, it should not be used as an absolute measure of matching
    # quality.
    member confidence_score : ::Float64, "ConfidenceScore", converter: AWS::JSON::Float64Converter

    # The pagination token from the previous `GetSimilarProfiles` API call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetStreamForSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class GetStreamForSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp of when the stream was associated.
    member associated_at : ::Time, "AssociatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A list of segments currently associated with the stream and their
    # subscription status.
    member associated_segments : ::Array(AWS::CustomerProfiles::AssociatedSegment), "AssociatedSegments"

    # The unique name of the domain.
    member domain_name : ::String, "DomainName"

    # The Amazon Resource Name (ARN) of the Amazon Kinesis data stream
    # receiving segment membership events.
    member destination_arn : ::String, "DestinationArn"

    # The Amazon Resource Name (ARN) of the IAM role used for Amazon Kinesis
    # and AWS Key Management Service (KMS) operations.
    member destination_role_arn : ::String, "DestinationRoleArn"

    # The operational state of the destination stream. The following are
    # valid values:
    #
    # - **RUNNING**: The stream is associated and healthy. Segment
    #   membership events are being published.
    # - **UNHEALTHY**: The stream is associated but events cannot currently
    #   be published. See `FailureReason` for details.
    # - **STOPPED**: The stream is no longer publishing segment membership
    #   events.
    member state : (AWS::CustomerProfiles::EventSubscriptionState | ::String), "State", converter: AWS::CustomerProfiles::Converters::EventSubscriptionState

    # The timestamp of when the stream was disassociated.
    member disassociated_at : ::Time, "DisassociatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason why the stream is in an unhealthy state, if applicable.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  class GetUploadJobPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain containing the upload job.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the upload job to retrieve the upload path
    # for. This is generated from the CreateUploadJob API.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetUploadJobPathResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pre-signed S3 URL for uploading the CSV file associated with the
    # upload job.
    member url : ::String, "Url", required: true

    # The plaintext data key used to encrypt the upload file.
    #
    # To persist to the pre-signed url, use the client token and MD5 client
    # token as header. The required headers are as follows:
    #
    # - x-amz-server-side-encryption-customer-key: Client Token
    # - x-amz-server-side-encryption-customer-key-MD5: MD5 Client Token
    # - x-amz-server-side-encryption-customer-algorithm: AES256
    member client_token : ::String, "ClientToken"

    # The expiry timestamp for the pre-signed URL, after which the URL will
    # no longer be valid.
    member valid_until : ::Time, "ValidUntil", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetUploadJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain containing the upload job.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the upload job to retrieve.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetUploadJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the upload job.
    member job_id : ::String, "JobId"

    # The unique name of the upload job. Could be a file name to identify
    # the upload job.
    member display_name : ::String, "DisplayName"

    # The status describing the status for the upload job. The following are
    # Valid Values:
    #
    # - **CREATED**: The upload job has been created, but has not started
    #   processing yet.
    # - **IN_PROGRESS**: The upload job is currently in progress, ingesting
    #   and processing the profile data.
    # - **PARTIALLY_SUCCEEDED**: The upload job has successfully completed
    #   the ingestion and processing of all profile data.
    # - **SUCCEEDED**: The upload job has successfully completed the
    #   ingestion and processing of all profile data.
    # - **FAILED**: The upload job has failed to complete.
    # - **STOPPED**: The upload job has been manually stopped or terminated
    #   before completion.
    member status : (AWS::CustomerProfiles::UploadJobStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::UploadJobStatus

    # The reason for the current status of the upload job. Possible reasons:
    #
    # - **VALIDATION_FAILURE**: The upload job has encountered an error or
    #   issue and was unable to complete the profile data ingestion.
    # - **INTERNAL_FAILURE**: Failure caused from service side
    member status_reason : (AWS::CustomerProfiles::StatusReason | ::String), "StatusReason", converter: AWS::CustomerProfiles::Converters::StatusReason

    # The timestamp when the upload job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the upload job was completed.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The mapping between CSV Columns and Profile Object attributes for the
    # upload job.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields"

    # The unique key columns used for de-duping the keys in the upload job.
    member unique_key : ::String, "UniqueKey"

    # The summary of results for the upload job, including the number of
    # updated, created, and failed records.
    member results_summary : AWS::CustomerProfiles::ResultsSummary, "ResultsSummary"

    # The expiry duration for the profiles ingested with the upload job.
    member data_expiry : ::Int32, "DataExpiry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", unique_key="
      @unique_key.inspect(io)
      io << ", results_summary="
      @results_summary.inspect(io)
      io << ", data_expiry="
      @data_expiry.inspect(io)
      io << ">"
    end
  end

  class GetWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkflowId"}

    define_shape_methods
  end

  class GetWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # The type of workflow. The only supported value is APPFLOW_INTEGRATION.
    member workflow_type : (AWS::CustomerProfiles::WorkflowType | ::String), "WorkflowType", converter: AWS::CustomerProfiles::Converters::WorkflowType

    # Status of workflow execution.
    member status : (AWS::CustomerProfiles::Status | ::String), "Status", converter: AWS::CustomerProfiles::Converters::Status

    # Workflow error messages during execution (if any).
    member error_description : ::String, "ErrorDescription"

    # The timestamp that represents when workflow execution started.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that represents when workflow execution last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Attributes provided for workflow execution.
    member attributes : AWS::CustomerProfiles::WorkflowAttributes, "Attributes"

    # Workflow specific execution metrics.
    member metrics : AWS::CustomerProfiles::WorkflowMetrics, "Metrics"

    define_shape_methods
  end

  class GetWorkflowStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkflowId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class GetWorkflowStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # The type of workflow. The only supported value is APPFLOW_INTEGRATION.
    member workflow_type : (AWS::CustomerProfiles::WorkflowType | ::String), "WorkflowType", converter: AWS::CustomerProfiles::Converters::WorkflowType

    # List containing workflow step details.
    member items : ::Array(AWS::CustomerProfiles::WorkflowStepItem), "Items"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains dimensions that determine what to segment on.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines the attributes to segment on.
    member dimensions : ::Array(AWS::CustomerProfiles::Dimension::Type), "Dimensions", converter: AWS::CustomerProfiles::Dimension::JSONArrayConverter

    # Defines the starting source of data.
    member source_segments : ::Array(AWS::CustomerProfiles::SourceSegment), "SourceSegments"

    # Defines how to interact with the source data.
    member source_type : (AWS::CustomerProfiles::IncludeOptions | ::String), "SourceType", default: AWS::CustomerProfiles::IncludeOptions::All, converter: AWS::CustomerProfiles::Converters::IncludeOptions

    # Defines how to interact with the profiles found in the current
    # filtering.
    member type_ : (AWS::CustomerProfiles::IncludeOptions | ::String), "Type", default: AWS::CustomerProfiles::IncludeOptions::All, converter: AWS::CustomerProfiles::Converters::IncludeOptions

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dimensions="
      io << "[REDACTED]"
      io << ", source_segments="
      @source_segments.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # Information about the Identity Resolution Job.
  class IdentityResolutionJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the domain.
    member domain_name : ::String, "DomainName"

    # The unique identifier of the Identity Resolution Job.
    member job_id : ::String, "JobId"

    # The status of the Identity Resolution Job.
    #
    # - `PENDING`: The Identity Resolution Job is scheduled but has not
    #   started yet. If you turn off the Identity Resolution feature in your
    #   domain, jobs in the `PENDING` state are deleted.
    # - `PREPROCESSING`: The Identity Resolution Job is loading your data.
    # - `FIND_MATCHING`: The Identity Resolution Job is using the machine
    #   learning model to identify profiles that belong to the same matching
    #   group.
    # - `MERGING`: The Identity Resolution Job is merging duplicate
    #   profiles.
    # - `COMPLETED`: The Identity Resolution Job completed successfully.
    # - `PARTIAL_SUCCESS`: There's a system error and not all of the data is
    #   merged. The Identity Resolution Job writes a message indicating the
    #   source of the problem.
    # - `FAILED`: The Identity Resolution Job did not merge any data. It
    #   writes a message indicating the source of the problem.
    member status : (AWS::CustomerProfiles::IdentityResolutionJobStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::IdentityResolutionJobStatus

    # The timestamp of when the job was started or will be started.
    member job_start_time : ::Time, "JobStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the job was completed.
    member job_end_time : ::Time, "JobEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Statistics about an Identity Resolution Job.
    member job_stats : AWS::CustomerProfiles::JobStats, "JobStats"

    # The S3 location where the Identity Resolution Job writes result files.
    member exporting_location : AWS::CustomerProfiles::ExportingLocation, "ExportingLocation"

    # The error messages that are generated when the Identity Resolution Job
    # runs.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::IdentityResolutionJobStatus, IdentityResolutionJobStatus,
    {Pending, "PENDING", ""},
    {Preprocessing, "PREPROCESSING", ""},
    {FindMatching, "FIND_MATCHING", ""},
    {Merging, "MERGING", ""},
    {Completed, "COMPLETED", ""},
    {PartialSuccess, "PARTIAL_SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Include, Include,
    {All, "ALL", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::IncludeOptions, IncludeOptions,
    {All, "ALL", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
  )

  # Specifies the configuration used when importing incremental records from
  # the source.
  class IncrementalPullConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A field that specifies the date time or timestamp field as the
    # criteria to use when importing incremental records from the source.
    member datetime_type_field_name : ::String, "DatetimeTypeFieldName"

    define_shape_methods
  end

  # Configuration settings for inference behavior of the recommender.
  class InferenceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum provisioned transactions per second (TPS) that the
    # recommender supports. The default value is 1. A high MinProvisionedTPS
    # will increase your cost.
    member min_provisioned_tps : ::Int32, "MinProvisionedTPS"

    define_shape_methods
  end

  # Configuration data for integration workflow.
  class IntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration data for `APPFLOW_INTEGRATION` workflow type.
    member appflow_integration : AWS::CustomerProfiles::AppflowIntegration, "AppflowIntegration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " appflow_integration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies an intent by its intent domain and intent type.
  class Intent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The intent domain of the intent. The only supported value is
    # `DEFAULT`.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, required: true

    # **Required.**
    # The intent type. You can use `PRICE_SENSITIVITY`,
    # `UPGRADE_UPSELL_PROPENSITY`, or `LAST_SEARCH_INTENT`.
    # `WEB_SESSION_SUMMARY` can't be used in an intent filter.
    member type_ : (AWS::CustomerProfiles::IntentType | ::String), "Type", converter: AWS::CustomerProfiles::Converters::IntentType, required: true

    define_shape_methods
  end

  # The configuration of a single intent type. Specify exactly one member.
  module IntentConfig
    module Readers
      define_variant_readers(
        {as_price_sensitivity_config, Variants::PriceSensitivityConfig, AWS::CustomerProfiles::PriceSensitivityConfig},
        {as_web_session_summary_config, Variants::WebSessionSummaryConfig, AWS::CustomerProfiles::WebSessionSummaryConfig},
        {as_upgrade_upsell_propensity_config, Variants::UpgradeUpsellPropensityConfig, AWS::CustomerProfiles::UpgradeUpsellPropensityConfig},
        {as_last_search_intent_config, Variants::LastSearchIntentConfig, AWS::CustomerProfiles::LastSearchIntentConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration of the `PRICE_SENSITIVITY` intent type.
      class PriceSensitivityConfig
        getter value : AWS::CustomerProfiles::PriceSensitivityConfig

        def initialize(@value : AWS::CustomerProfiles::PriceSensitivityConfig)
        end

        include Readers
        override_variant_reader(as_price_sensitivity_config, AWS::CustomerProfiles::PriceSensitivityConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CustomerProfiles::PriceSensitivityConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration of the `WEB_SESSION_SUMMARY` intent type.
      class WebSessionSummaryConfig
        getter value : AWS::CustomerProfiles::WebSessionSummaryConfig

        def initialize(@value : AWS::CustomerProfiles::WebSessionSummaryConfig)
        end

        include Readers
        override_variant_reader(as_web_session_summary_config, AWS::CustomerProfiles::WebSessionSummaryConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CustomerProfiles::WebSessionSummaryConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration of the `UPGRADE_UPSELL_PROPENSITY` intent type.
      class UpgradeUpsellPropensityConfig
        getter value : AWS::CustomerProfiles::UpgradeUpsellPropensityConfig

        def initialize(@value : AWS::CustomerProfiles::UpgradeUpsellPropensityConfig)
        end

        include Readers
        override_variant_reader(as_upgrade_upsell_propensity_config, AWS::CustomerProfiles::UpgradeUpsellPropensityConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CustomerProfiles::UpgradeUpsellPropensityConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration of the `LAST_SEARCH_INTENT` intent type.
      class LastSearchIntentConfig
        getter value : AWS::CustomerProfiles::LastSearchIntentConfig

        def initialize(@value : AWS::CustomerProfiles::LastSearchIntentConfig)
        end

        include Readers
        override_variant_reader(as_last_search_intent_config, AWS::CustomerProfiles::LastSearchIntentConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CustomerProfiles::LastSearchIntentConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PriceSensitivityConfig | Variants::WebSessionSummaryConfig | Variants::UpgradeUpsellPropensityConfig | Variants::LastSearchIntentConfig | Unknown

    define_variant_factories(
      {price_sensitivity_config, PriceSensitivityConfig, AWS::CustomerProfiles::PriceSensitivityConfig},
      {web_session_summary_config, WebSessionSummaryConfig, AWS::CustomerProfiles::WebSessionSummaryConfig},
      {upgrade_upsell_propensity_config, UpgradeUpsellPropensityConfig, AWS::CustomerProfiles::UpgradeUpsellPropensityConfig},
      {last_search_intent_config, LastSearchIntentConfig, AWS::CustomerProfiles::LastSearchIntentConfig},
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
                 when "PriceSensitivityConfig"        then Variants::PriceSensitivityConfig.new(pull)
                 when "WebSessionSummaryConfig"       then Variants::WebSessionSummaryConfig.new(pull)
                 when "UpgradeUpsellPropensityConfig" then Variants::UpgradeUpsellPropensityConfig.new(pull)
                 when "LastSearchIntentConfig"        then Variants::LastSearchIntentConfig.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IntentConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IntentConfig",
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
              in Variants::PriceSensitivityConfig        then "PriceSensitivityConfig"
              in Variants::WebSessionSummaryConfig       then "WebSessionSummaryConfig"
              in Variants::UpgradeUpsellPropensityConfig then "UpgradeUpsellPropensityConfig"
              in Variants::LastSearchIntentConfig        then "LastSearchIntentConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CustomerProfiles::IntentConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::CustomerProfiles::IntentConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CustomerProfiles::IntentConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CustomerProfiles::IntentConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CustomerProfiles::IntentConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::IntentDomain, IntentDomain,
    {Default, "DEFAULT", ""},
  )

  # An error for an intent type that couldn't be generated.
  class IntentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intent type that couldn't be generated.
    member intent_type : (AWS::CustomerProfiles::IntentType | ::String), "IntentType", converter: AWS::CustomerProfiles::Converters::IntentType, required: true

    # **Required.**
    # The error code that describes why the intent couldn't be generated.
    member code : (AWS::CustomerProfiles::IntentErrorCode | ::String), "Code", converter: AWS::CustomerProfiles::Converters::IntentErrorCode, required: true

    # A message that describes the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Error codes for intents that couldn't be generated.
  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::IntentErrorCode, IntentErrorCode,
    {InsufficientData, "INSUFFICIENT_DATA", ""},
    {IntentNotEnabled, "INTENT_NOT_ENABLED", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::IntentFilterComparisonOperator, IntentFilterComparisonOperator,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {Equal, "EQUAL", ""},
  )

  # A condition that an intent of a profile must meet.
  class IntentFilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The intent to evaluate.
    member intent : AWS::CustomerProfiles::Intent, "Intent", required: true

    # **Required.**
    # The operator used to compare the intent against the values. For
    # `PRICE_SENSITIVITY` and `UPGRADE_UPSELL_PROPENSITY`, use `INCLUSIVE`,
    # `EXCLUSIVE`, `EQUAL`, `GREATER_THAN`, `GREATER_THAN_OR_EQUAL`,
    # `LESS_THAN`, or `LESS_THAN_OR_EQUAL`. For `LAST_SEARCH_INTENT`, use
    # `CONTAINS`.
    member comparison_operator : (AWS::CustomerProfiles::IntentFilterComparisonOperator | ::String), "ComparisonOperator", converter: AWS::CustomerProfiles::Converters::IntentFilterComparisonOperator, required: true

    # **Required.**
    # A list of values used for comparison. For `PRICE_SENSITIVITY` and
    # `UPGRADE_UPSELL_PROPENSITY`, specify exactly one value, `HIGH` or
    # `LOW`. For `LAST_SEARCH_INTENT`, specify up to 10 search phrases. The
    # condition is met if the last search intent of the profile contains any
    # of the phrases.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Defines a filter on the intents of a profile. An event trigger with an
  # intent filter triggers the destination only for profiles whose intents
  # meet the filter.
  class IntentFilterDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of groups of intent conditions. Only one group is supported.
    member groups : ::Array(AWS::CustomerProfiles::IntentFilterGroup), "Groups", required: true

    # **Required.**
    # The operator used to combine the groups.
    member logical_operator : (AWS::CustomerProfiles::EventTriggerLogicalOperator | ::String), "LogicalOperator", converter: AWS::CustomerProfiles::Converters::EventTriggerLogicalOperator, required: true

    define_shape_methods
  end

  # A group of intent conditions that are combined using a logical operator.
  class IntentFilterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of intent conditions. You can specify up to 5 conditions, and
    # each intent type can appear at most once in a group.
    member conditions : ::Array(AWS::CustomerProfiles::IntentFilterCondition), "Conditions", required: true

    # **Required.**
    # The operator used to combine the conditions in the group.
    member logical_operator : (AWS::CustomerProfiles::EventTriggerLogicalOperator | ::String), "LogicalOperator", converter: AWS::CustomerProfiles::Converters::EventTriggerLogicalOperator, required: true

    define_shape_methods
  end

  # An intent generated for a profile.
  class IntentResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intent type.
    member intent_type : (AWS::CustomerProfiles::IntentType | ::String), "IntentType", converter: AWS::CustomerProfiles::Converters::IntentType, required: true

    # A natural language summary of the intent. This is returned for the
    # `WEB_SESSION_SUMMARY` and `LAST_SEARCH_INTENT` intent types.
    member summary : ::String, "Summary"

    # The classification of the intent, such as `HIGH` or `LOW`. This is
    # returned for the `PRICE_SENSITIVITY` and `UPGRADE_UPSELL_PROPENSITY`
    # intent types.
    member value : ::String, "Value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intent_type="
      @intent_type.inspect(io)
      io << ", summary="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::IntentType, IntentType,
    {PriceSensitivity, "PRICE_SENSITIVITY", ""},
    {WebSessionSummary, "WEB_SESSION_SUMMARY", ""},
    {UpgradeUpsellPropensity, "UPGRADE_UPSELL_PROPENSITY", ""},
    {LastSearchIntent, "LAST_SEARCH_INTENT", ""},
  )

  # The intent types that are available for an intent domain.
  class IntentTypeGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intent domain.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, required: true

    # **Required.**
    # The intent types that are available for the intent domain.
    member types : ::Array(AWS::CustomerProfiles::IntentTypeInfo), "Types", required: true

    define_shape_methods
  end

  # Information about an intent type.
  class IntentTypeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intent type.
    member intent_type : (AWS::CustomerProfiles::IntentType | ::String), "IntentType", converter: AWS::CustomerProfiles::Converters::IntentType, required: true

    # **Required.**
    # A description of the intent type.
    member description : ::String, "Description", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal service error occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # The day and time when do you want to start the Identity Resolution Job
  # every week.
  class JobSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The day when the Identity Resolution Job should run every week.
    member day_of_the_week : (AWS::CustomerProfiles::JobScheduleDayOfTheWeek | ::String), "DayOfTheWeek", converter: AWS::CustomerProfiles::Converters::JobScheduleDayOfTheWeek, required: true

    # **Required.**
    # The time when the Identity Resolution Job should run every week.
    member time : ::String, "Time", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::JobScheduleDayOfTheWeek, JobScheduleDayOfTheWeek,
    {Sunday, "SUNDAY", ""},
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
  )

  # Statistics about the Identity Resolution Job.
  class JobStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of profiles reviewed.
    member number_of_profiles_reviewed : ::Int64, "NumberOfProfilesReviewed", default: 0_i64

    # The number of matches found.
    member number_of_matches_found : ::Int64, "NumberOfMatchesFound", default: 0_i64

    # The number of merges completed.
    member number_of_merges_done : ::Int64, "NumberOfMergesDone", default: 0_i64

    define_shape_methods
  end

  # The configuration of the `LAST_SEARCH_INTENT` intent type.
  class LastSearchIntentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the intent type is enabled.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # The layout object that contains LayoutDefinitionName, Description,
  # DisplayName, IsDefault, LayoutType, Tags, CreatedAt, LastUpdatedAt
  class LayoutItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", required: true

    # **Required.**
    # The description of the layout
    member description : ::String, "Description", required: true

    # **Required.**
    # The display name of the layout
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The type of layout that can be used to view data under customer
    # profiles domain.
    member layout_type : (AWS::CustomerProfiles::LayoutType | ::String), "LayoutType", converter: AWS::CustomerProfiles::Converters::LayoutType, required: true

    # **Required.**
    # The timestamp of when the layout was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the layout was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # If set to true for a layout, this layout will be used by default to
    # view data. If set to false, then layout will not be used by default
    # but it can be used to view data by explicit selection on UI.
    member is_default : ::Bool, "IsDefault", default: false

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " layout_definition_name="
      @layout_definition_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", layout_type="
      @layout_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::LayoutType, LayoutType,
    {ProfileExplorer, "PROFILE_EXPLORER", ""},
  )

  class ListAccountIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri", required: true

    # The pagination token from the previous ListAccountIntegrations API
    # call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # Boolean to indicate if hidden integration should be returned. Defaults
    # to `False`.
    member include_hidden : ::Bool, "IncludeHidden", ignore_serialize: true, http: {location: :query, wire: "include-hidden"}

    define_shape_methods
  end

  class ListAccountIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ListAccountIntegration instances.
    member items : ::Array(AWS::CustomerProfiles::ListIntegrationItem), "Items"

    # The pagination token from the previous ListAccountIntegrations API
    # call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The details of a single calculated attribute definition.
  class ListCalculatedAttributeDefinitionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # The threshold for the calculated attribute.
    member description : ::String, "Description"

    # The threshold for the calculated attribute.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the calculated attribute definition was most
    # recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Whether historical data ingested before the Calculated Attribute was
    # created should be included in calculations.
    member use_historical_data : ::Bool, "UseHistoricalData"

    # Status of the Calculated Attribute creation (whether all historical
    # data has been indexed.)
    member status : (AWS::CustomerProfiles::ReadinessStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::ReadinessStatus

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", use_historical_data="
      @use_historical_data.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class ListCalculatedAttributeDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The pagination token from the previous call to
    # ListCalculatedAttributeDefinitions.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of calculated attribute definitions returned per
    # page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListCalculatedAttributeDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of calculated attribute definitions.
    member items : ::Array(AWS::CustomerProfiles::ListCalculatedAttributeDefinitionItem), "Items"

    # The pagination token from the previous call to
    # ListCalculatedAttributeDefinitions.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The details of a single calculated attribute for a profile.
  class ListCalculatedAttributeForProfileItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # Indicates whether the calculated attribute’s value is based on
    # partial data. If data is partial, it is set to true.
    member is_data_partial : ::String, "IsDataPartial"

    # The value of the calculated attribute.
    member value : ::String, "Value"

    # The timestamp of the newest object included in the calculated
    # attribute calculation.
    member last_object_timestamp : ::Time, "LastObjectTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListCalculatedAttributesForProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous call to
    # ListCalculatedAttributesForProfile.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of calculated attributes returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    define_shape_methods
  end

  class ListCalculatedAttributesForProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of calculated attributes.
    member items : ::Array(AWS::CustomerProfiles::ListCalculatedAttributeForProfileItem), "Items"

    # The pagination token from the previous call to
    # ListCalculatedAttributesForProfile.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # An object in a list that represents a domain.
  class ListDomainItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListDomainLayoutsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListDomainLayoutsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains summary information about an EventStream.
    member items : ::Array(AWS::CustomerProfiles::LayoutItem), "Items"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDomainObjectTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of domain object types returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The pagination token from the previous call to ListDomainObjectTypes.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListDomainObjectTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of domain object types.
    member items : ::Array(AWS::CustomerProfiles::DomainObjectTypesListItem), "Items"

    # The pagination token from the previous call to ListDomainObjectTypes.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDomainReplicaDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListDomainReplicaDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The replica definitions of the domain.
    member domain_replica_definitions : ::Array(AWS::CustomerProfiles::DomainReplicaDefinition), "DomainReplicaDefinitions", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous ListDomain API call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ListDomains instances.
    member items : ::Array(AWS::CustomerProfiles::ListDomainItem), "Items"

    # The pagination token from the previous ListDomains API call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListEventStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains summary information about an EventStream.
    member items : ::Array(AWS::CustomerProfiles::EventStreamSummary), "Items"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventTriggersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The pagination token to use with ListEventTriggers.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListEventTriggersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Event Triggers.
    member items : ::Array(AWS::CustomerProfiles::EventTriggerSummaryItem), "Items"

    # The pagination token from the previous call to ListEventTriggers.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListIdentityResolutionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListIdentityResolutionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Identity Resolution Jobs.
    member identity_resolution_jobs_list : ::Array(AWS::CustomerProfiles::IdentityResolutionJob), "IdentityResolutionJobsList"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # An integration in list of integrations.
  class ListIntegrationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the integration was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # A map in which each key is an event type from an external application
    # such as Segment or Shopify, and each value is an `ObjectTypeName`
    # (template) used to ingest the event. It supports the following event
    # types: `SegmentIdentify`, `ShopifyCreateCustomers`,
    # `ShopifyUpdateCustomers`, `ShopifyCreateDraftOrders`,
    # `ShopifyUpdateDraftOrders`, `ShopifyCreateOrders`, and
    # `ShopifyUpdatedOrders`.
    member object_type_names : ::Hash(::String, ::String), "ObjectTypeNames"

    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # Boolean that shows if the Flow that's associated with the Integration
    # is created in Amazon Appflow, or with ObjectTypeName equals
    # _unstructured via API/CLI in flowDefinition.
    member is_unstructured : ::Bool, "IsUnstructured"

    # The Amazon Resource Name (ARN) of the IAM role. The Integration uses
    # this role to make Customer Profiles requests on your behalf.
    member role_arn : ::String, "RoleArn"

    # A list of unique names for active event triggers associated with the
    # integration.
    member event_trigger_names : ::Array(::String), "EventTriggerNames"

    # The scope or boundary of the integration item's applicability.
    member scope : (AWS::CustomerProfiles::Scope | ::String), "Scope", converter: AWS::CustomerProfiles::Converters::Scope

    define_shape_methods
  end

  class ListIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The pagination token from the previous ListIntegrations API call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # Boolean to indicate if hidden integration should be returned. Defaults
    # to `False`.
    member include_hidden : ::Bool, "IncludeHidden", ignore_serialize: true, http: {location: :query, wire: "include-hidden"}

    define_shape_methods
  end

  class ListIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ListIntegrations instances.
    member items : ::Array(AWS::CustomerProfiles::ListIntegrationItem), "Items"

    # The pagination token from the previous ListIntegrations API call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIntentTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The intent domain to return intent types for. If you don't specify a
    # value, intent types for all intent domains are returned.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, ignore_serialize: true, http: {location: :query, wire: "intent-domain"}

    # The maximum number of results to return per page. The value must be
    # between 10 and 100. The default value is 10.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListIntentTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of intent types, grouped by intent domain.
    member items : ::Array(AWS::CustomerProfiles::IntentTypeGroup), "Items", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Item that contains the attribute and when it was last updated.
  class ListObjectTypeAttributeItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # When the attribute was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Represents an item in the list of object type attribute values with its
  # associated metadata.
  class ListObjectTypeAttributeValuesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The actual value of the object type attribute.
    member value : ::String, "Value", required: true

    # **Required.**
    # The timestamp of when the object type attribute value was most
    # recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ">"
    end
  end

  class ListObjectTypeAttributeValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page. Valid Range: Minimum
    # value of 1. Maximum value of 100. If not provided default as 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    # **Required.**
    # The attribute name.
    member attribute_name : ::String, "AttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "AttributeName"}

    define_shape_methods
  end

  class ListObjectTypeAttributeValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of unique attribute values sorted on the basis of
    # LastUpdatedAt.
    member items : ::Array(AWS::CustomerProfiles::ListObjectTypeAttributeValuesItem), "Items"

    # The pagination token from the previous call to call
    # ListObjectTypeAttributeValues.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListObjectTypeAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique identifier of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    define_shape_methods
  end

  class ListObjectTypeAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The items returned as part of the response.
    member items : ::Array(AWS::CustomerProfiles::ListObjectTypeAttributeItem), "Items"

    # The pagination token from the previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfileHistoryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain for which to return profile history
    # records.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The identifier of the profile to be taken.
    member profile_id : ::String, "ProfileId", required: true

    # Applies a filter to include profile history records only with the
    # specified `ObjectTypeName` value in the response.
    member object_type_name : ::String, "ObjectTypeName"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # Applies a filter to include profile history records only with the
    # specified `ActionType` value in the response.
    member action_type : (AWS::CustomerProfiles::ActionType | ::String), "ActionType", converter: AWS::CustomerProfiles::Converters::ActionType

    # Applies a filter to include profile history records only with the
    # specified `PerformedBy` value in the response. The `PerformedBy` value
    # can be the Amazon Resource Name (ARN) of the person or service
    # principal who performed the action.
    member performed_by : ::String, "PerformedBy"

    define_shape_methods
  end

  class ListProfileHistoryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of profile history records.
    member profile_history_records : ::Array(AWS::CustomerProfiles::ProfileHistoryRecord), "ProfileHistoryRecords"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A ProfileObjectType instance.
  class ListProfileObjectTypeItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # Description of the profile object type.
    member description : ::String, "Description", required: true

    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the profile object type was most recently
    # edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The amount of profile object max count assigned to the object type.
    member max_profile_object_count : ::Int32, "MaxProfileObjectCount"

    # The amount of provisioned profile object max count available.
    member max_available_profile_object_count : ::Int32, "MaxAvailableProfileObjectCount"

    # An integer that determines the priority of this object type when data
    # from multiple sources is ingested. Lower values take priority. Object
    # types without a specified source priority default to the lowest
    # priority.
    member source_priority : ::Int32, "SourcePriority"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A ProfileObjectTypeTemplate in a list of ProfileObjectTypeTemplates.
  class ListProfileObjectTypeTemplateItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the object template.
    member template_id : ::String, "TemplateId"

    # The name of the source of the object template.
    member source_name : ::String, "SourceName"

    # The source of the object template.
    member source_object : ::String, "SourceObject"

    define_shape_methods
  end

  class ListProfileObjectTypeTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous ListObjectTypeTemplates API
    # call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListProfileObjectTypeTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ListProfileObjectType template instances.
    member items : ::Array(AWS::CustomerProfiles::ListProfileObjectTypeTemplateItem), "Items"

    # The pagination token from the previous ListObjectTypeTemplates API
    # call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfileObjectTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListProfileObjectTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ListProfileObjectTypes instances.
    member items : ::Array(AWS::CustomerProfiles::ListProfileObjectTypeItem), "Items"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A ProfileObject in a list of ProfileObjects.
  class ListProfileObjectsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the kind of object being added to a profile, such as
    # "Salesforce-Account."
    member object_type_name : ::String, "ObjectTypeName"

    # The unique identifier of the ProfileObject generated by the service.
    member profile_object_unique_key : ::String, "ProfileObjectUniqueKey"

    # A JSON representation of a ProfileObject that belongs to a profile.
    member object : ::String, "Object"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", profile_object_unique_key="
      @profile_object_unique_key.inspect(io)
      io << ", object="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListProfileObjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous call to ListProfileObjects.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    # Applies a filter to the response to include profile objects with the
    # specified index values.
    member object_filter : AWS::CustomerProfiles::ObjectFilter, "ObjectFilter"

    define_shape_methods
  end

  class ListProfileObjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ListProfileObject instances.
    member items : ::Array(AWS::CustomerProfiles::ListProfileObjectsItem), "Items"

    # The pagination token from the previous call to ListProfileObjects.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRecommenderFiltersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of recommender filters to return in the response.
    # The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # A token received from a previous ListRecommenderFilters call to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRecommenderFiltersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to retrieve the next page of results. Null if there are no
    # more results to retrieve.
    member next_token : ::String, "NextToken"

    # A list of recommender filters and their properties in the specified
    # domain.
    member recommender_filters : ::Array(AWS::CustomerProfiles::RecommenderFilterSummary), "RecommenderFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", recommender_filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListRecommenderRecipesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of recommender recipes to return in the response.
    # The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # A token received from a previous ListRecommenderRecipes call to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRecommenderRecipesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to retrieve the next page of results. Null if there are no
    # more results to retrieve.
    member next_token : ::String, "NextToken"

    # A list of available recommender recipes and their properties.
    member recommender_recipes : ::Array(AWS::CustomerProfiles::RecommenderRecipe), "RecommenderRecipes"

    define_shape_methods
  end

  class ListRecommenderSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of recommender schemas to return in the response.
    # The default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # A token received from a previous ListRecommenderSchemas call to
    # retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRecommenderSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to retrieve the next page of results. Null if there are no
    # more results to retrieve.
    member next_token : ::String, "NextToken"

    # A list of recommender schemas and their properties in the specified
    # domain.
    member recommender_schemas : ::Array(AWS::CustomerProfiles::RecommenderSchemaSummary), "RecommenderSchemas"

    define_shape_methods
  end

  class ListRecommendersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of recommenders to return in the response. The
    # default value is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # A token received from a previous ListRecommenders call to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRecommendersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to retrieve the next page of results. Null if there are no
    # more results to retrieve.
    member next_token : ::String, "NextToken"

    # A list of recommenders and their properties in the specified domain.
    member recommenders : ::Array(AWS::CustomerProfiles::RecommenderSummary), "Recommenders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", recommenders="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListRuleBasedMatchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous `ListRuleBasedMatches` API
    # call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of `MatchIds` returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class ListRuleBasedMatchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `MatchIds` for the given domain.
    member match_ids : ::Array(::String), "MatchIds"

    # The pagination token from the previous `ListRuleBasedMatches` API
    # call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSegmentDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The pagination token from the previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListSegmentDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token from the previous call.
    member next_token : ::String, "NextToken"

    # List of segment definitions.
    member items : ::Array(AWS::CustomerProfiles::SegmentDefinitionItem), "Items"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListSegmentSubscriptionEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    # The maximum number of events to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The pagination token from the previous call to retrieve the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListSegmentSubscriptionEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of segment membership events.
    member events : ::Array(AWS::CustomerProfiles::SubscriptionEventItem), "Events"

    # The pagination token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which you want to view tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListUploadJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain to list upload jobs for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of upload jobs to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The pagination token from the previous call to retrieve the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListUploadJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # The list of upload jobs for the specified domain.
    member items : ::Array(AWS::CustomerProfiles::UploadJobItem), "Items"

    define_shape_methods
  end

  # A workflow in list of workflows.
  class ListWorkflowsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of workflow. The only supported value is APPFLOW_INTEGRATION.
    member workflow_type : (AWS::CustomerProfiles::WorkflowType | ::String), "WorkflowType", converter: AWS::CustomerProfiles::Converters::WorkflowType, required: true

    # **Required.**
    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId", required: true

    # **Required.**
    # Status of workflow execution.
    member status : (AWS::CustomerProfiles::Status | ::String), "Status", converter: AWS::CustomerProfiles::Converters::Status, required: true

    # **Required.**
    # Description for workflow execution status.
    member status_description : ::String, "StatusDescription", required: true

    # **Required.**
    # Creation timestamp for workflow.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Last updated timestamp for workflow.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class ListWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The type of workflow. The only supported value is APPFLOW_INTEGRATION.
    member workflow_type : (AWS::CustomerProfiles::WorkflowType | ::String), "WorkflowType", converter: AWS::CustomerProfiles::Converters::WorkflowType

    # Status of workflow execution.
    member status : (AWS::CustomerProfiles::Status | ::String), "Status", converter: AWS::CustomerProfiles::Converters::Status

    # Retrieve workflows started after timestamp.
    member query_start_date : ::Time, "QueryStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Retrieve workflows ended after timestamp.
    member query_end_date : ::Time, "QueryEndDate", converter: AWS::JSON::EpochSecondsConverter

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List containing workflow details.
    member items : ::Array(AWS::CustomerProfiles::ListWorkflowsItem), "Items"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::MarketoConnectorOperator, MarketoConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The properties that are applied when Marketo is being used as a source.
  class MarketoSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Marketo flow source.
    member object : ::String, "Object", required: true

    define_shape_methods
  end

  # The Match group object.
  class MatchItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifiers for this group of profiles that match.
    member match_id : ::String, "MatchId"

    # A list of identifiers for profiles that match.
    member profile_ids : ::Array(::String), "ProfileIds"

    # A number between 0 and 1, where a higher score means higher
    # similarity. Examining match confidence scores lets you distinguish
    # between groups of similar records in which the system is highly
    # confident (which you may decide to merge), groups of similar records
    # about which the system is uncertain (which you may decide to have
    # reviewed by a human), and groups of similar records that the system
    # deems to be unlikely (which you may decide to reject). Given
    # confidence scores vary as per the data input, it should not be used an
    # absolute measure of matching quality.
    member confidence_score : ::Float64, "ConfidenceScore", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::MatchType, MatchType,
    {RuleBasedMatching, "RULE_BASED_MATCHING", ""},
    {MlBasedMatching, "ML_BASED_MATCHING", ""},
  )

  # The flag that enables the matching process of duplicate profiles.
  class MatchingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The flag that enables the matching process of duplicate profiles.
    member enabled : ::Bool, "Enabled", required: true

    # The day and time when do you want to start the Identity Resolution Job
    # every week.
    member job_schedule : AWS::CustomerProfiles::JobSchedule, "JobSchedule"

    # Configuration information about the auto-merging process.
    member auto_merging : AWS::CustomerProfiles::AutoMerging, "AutoMerging"

    # Configuration information for exporting Identity Resolution results,
    # for example, to an S3 bucket.
    member exporting_config : AWS::CustomerProfiles::ExportingConfig, "ExportingConfig"

    define_shape_methods
  end

  # The flag that enables the matching process of duplicate profiles.
  class MatchingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flag that enables the matching process of duplicate profiles.
    member enabled : ::Bool, "Enabled"

    # The day and time when do you want to start the Identity Resolution Job
    # every week.
    member job_schedule : AWS::CustomerProfiles::JobSchedule, "JobSchedule"

    # Configuration information about the auto-merging process.
    member auto_merging : AWS::CustomerProfiles::AutoMerging, "AutoMerging"

    # Configuration information for exporting Identity Resolution results,
    # for example, to an S3 bucket.
    member exporting_config : AWS::CustomerProfiles::ExportingConfig, "ExportingConfig"

    define_shape_methods
  end

  # Specifies how does the rule-based matching process should match
  # profiles. You can choose from the following attributes to build the
  # matching Rule:
  #
  # - AccountNumber
  # - Address.Address
  # - Address.City
  # - Address.Country
  # - Address.County
  # - Address.PostalCode
  # - Address.State
  # - Address.Province
  # - BirthDate
  # - BusinessName
  # - EmailAddress
  # - FirstName
  # - Gender
  # - LastName
  # - MiddleName
  # - PhoneNumber
  # - Any customized profile attributes that start with the `Attributes`
  class MatchingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A single rule level of the `MatchRules`. Configures how the rule-based
    # matching process should match profiles.
    member rule : ::Array(::String), "Rule", required: true

    define_shape_methods
  end

  class MergeProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The identifier of the profile to be taken.
    member main_profile_id : ::String, "MainProfileId", required: true

    # **Required.**
    # The identifier of the profile to be merged into MainProfileId.
    member profile_ids_to_be_merged : ::Array(::String), "ProfileIdsToBeMerged", required: true

    # The identifiers of the fields in the profile that has the information
    # you want to apply to the merge. For example, say you want to merge
    # EmailAddress from Profile1 into MainProfile. This would be the
    # identifier of the EmailAddress field in Profile1.
    member field_source_profile_ids : AWS::CustomerProfiles::FieldSourceProfileIds, "FieldSourceProfileIds"

    define_shape_methods
  end

  class MergeProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that indicates the merge request is complete.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Configuration for metadata to include in recommendation responses.
  class MetadataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of metadata column names from your Items dataset to include in
    # the recommendation response.
    member metadata_columns : ::Array(::String), "MetadataColumns"

    define_shape_methods
  end

  # The criteria that a specific object attribute must meet to trigger the
  # destination.
  class ObjectAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator used to compare an attribute against a list of values.
    member comparison_operator : (AWS::CustomerProfiles::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::CustomerProfiles::Converters::ComparisonOperator, required: true

    # **Required.**
    # A list of attribute values used for comparison.
    member values : ::Array(::String), "Values", required: true

    # An attribute contained within a source object.
    member source : ::String, "Source"

    # A field defined within an object type.
    member field_name : ::String, "FieldName"

    define_shape_methods
  end

  # The filter applied to `ListProfileObjects` response to include profile
  # objects with the specified index values.
  class ObjectFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A searchable identifier of a profile object. The predefined keys you
    # can use to search for `_asset` include: `_assetId`, `_assetName`, and
    # `_serialNumber`. The predefined keys you can use to search for `_case`
    # include: `_caseId`. The predefined keys you can use to search for
    # `_order` include: `_orderId`.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Represents a field in a ProfileObjectType.
  class ObjectTypeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A field of a ProfileObject. For example: _source.FirstName, where
    # “_source” is a ProfileObjectType of a Zendesk user and
    # “FirstName” is a field in that ObjectType.
    member source : ::String, "Source"

    # The location of the data in the standard ProfileObject model. For
    # example: _profile.Address.PostalCode. Do not include sensitive or
    # personally identifiable information (PII) in the target field name.
    member target : ::String, "Target"

    # The content type of the field. Used for determining equality when
    # searching.
    member content_type : (AWS::CustomerProfiles::FieldContentType | ::String), "ContentType", converter: AWS::CustomerProfiles::Converters::FieldContentType

    define_shape_methods
  end

  # An object that defines the Key element of a ProfileObject. A Key is a
  # special element that can be used to search for a customer profile.
  class ObjectTypeKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The types of keys that a ProfileObject can have. Each ProfileObject
    # can have only 1 UNIQUE key but multiple PROFILE keys. PROFILE, ASSET,
    # CASE, or ORDER means that this key can be used to tie an object to a
    # PROFILE, ASSET, CASE, or ORDER respectively. UNIQUE means that it can
    # be used to uniquely identify an object. If a key a is marked as
    # SECONDARY, it will be used to search for profiles after all other
    # PROFILE keys have been searched. A LOOKUP_ONLY key is only used to
    # match a profile but is not persisted to be used for searching of the
    # profile. A NEW_ONLY key is only used if the profile does not already
    # exist before the object is ingested, otherwise it is only used for
    # matching objects to profiles.
    member standard_identifiers : ::Array((AWS::CustomerProfiles::StandardIdentifier | ::String)), "StandardIdentifiers", converter: ::JSON::ArrayConverter(AWS::CustomerProfiles::Converters::StandardIdentifier)

    # The reference for the key name of the fields map.
    member field_names : ::Array(::String), "FieldNames"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Operator, Operator,
    {EqualTo, "EQUAL_TO", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::OperatorPropertiesKeys, OperatorPropertiesKeys,
    {Value, "VALUE", ""},
    {Values, "VALUES", ""},
    {DataType, "DATA_TYPE", ""},
    {UpperBound, "UPPER_BOUND", ""},
    {LowerBound, "LOWER_BOUND", ""},
    {SourceDataType, "SOURCE_DATA_TYPE", ""},
    {DestinationDataType, "DESTINATION_DATA_TYPE", ""},
    {ValidationAction, "VALIDATION_ACTION", ""},
    {MaskValue, "MASK_VALUE", ""},
    {MaskLength, "MASK_LENGTH", ""},
    {TruncateLength, "TRUNCATE_LENGTH", ""},
    {MathOperationFieldsOrder, "MATH_OPERATION_FIELDS_ORDER", ""},
    {ConcatFormat, "CONCAT_FORMAT", ""},
    {SubfieldCategoryMap, "SUBFIELD_CATEGORY_MAP", ""},
  )

  # **Deprecated.**
  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::PartyType, PartyType,
    {Individual, "INDIVIDUAL", ""},
    {Business, "BUSINESS", ""},
    {Other, "OTHER", ""},
  )

  # Defines a limit and the time period during which it is enforced.
  class Period
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unit of time.
    member unit : (AWS::CustomerProfiles::PeriodUnit | ::String), "Unit", converter: AWS::CustomerProfiles::Converters::PeriodUnit, required: true

    # **Required.**
    # The amount of time of the specified unit.
    member value : ::Int32, "Value", required: true

    # The maximum allowed number of destination invocations per profile.
    member max_invocations_per_profile : ::Int32, "MaxInvocationsPerProfile"

    # If set to true, there is no limit on the number of destination
    # invocations per profile. The default is false.
    member unlimited : ::Bool, "Unlimited", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::PeriodUnit, PeriodUnit,
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Weeks, "WEEKS", ""},
    {Months, "MONTHS", ""},
  )

  # The configuration of the `PRICE_SENSITIVITY` intent type.
  class PriceSensitivityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the intent type is enabled.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # The standard profile of a customer.
  class Profile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId"

    # An account number that you have assigned to the customer.
    member account_number : ::String, "AccountNumber"

    # Any additional information relevant to the customer’s profile.
    member additional_information : ::String, "AdditionalInformation"

    # The type of profile used to describe the customer.
    member party_type : (AWS::CustomerProfiles::PartyType | ::String), "PartyType", converter: AWS::CustomerProfiles::Converters::PartyType

    # The name of the customer’s business.
    member business_name : ::String, "BusinessName"

    # The customer’s first name.
    member first_name : ::String, "FirstName"

    # The customer’s middle name.
    member middle_name : ::String, "MiddleName"

    # The customer’s last name.
    member last_name : ::String, "LastName"

    # The customer’s birth date.
    member birth_date : ::String, "BirthDate"

    # The gender with which the customer identifies.
    member gender : (AWS::CustomerProfiles::Gender | ::String), "Gender", converter: AWS::CustomerProfiles::Converters::Gender

    # The customer's phone number, which has not been specified as a mobile,
    # home, or business number.
    member phone_number : ::String, "PhoneNumber"

    # The customer’s mobile phone number.
    member mobile_phone_number : ::String, "MobilePhoneNumber"

    # The customer’s home phone number.
    member home_phone_number : ::String, "HomePhoneNumber"

    # The customer’s home phone number.
    member business_phone_number : ::String, "BusinessPhoneNumber"

    # The customer’s email address, which has not been specified as a
    # personal or business address.
    member email_address : ::String, "EmailAddress"

    # The customer’s personal email address.
    member personal_email_address : ::String, "PersonalEmailAddress"

    # The customer’s business email address.
    member business_email_address : ::String, "BusinessEmailAddress"

    # A generic address associated with the customer that is not mailing,
    # shipping, or billing.
    member address : AWS::CustomerProfiles::Address, "Address"

    # The customer’s shipping address.
    member shipping_address : AWS::CustomerProfiles::Address, "ShippingAddress"

    # The customer’s mailing address.
    member mailing_address : AWS::CustomerProfiles::Address, "MailingAddress"

    # The customer’s billing address.
    member billing_address : AWS::CustomerProfiles::Address, "BillingAddress"

    # A key value pair of attributes of a customer profile.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # A list of items used to find a profile returned in a
    # [SearchProfiles](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html)
    # response. An item is a key-value(s) pair that matches an attribute in
    # the profile.
    #
    # If the optional `AdditionalSearchKeys` parameter was included in the
    # [SearchProfiles](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html)
    # request, the `FoundByItems` list should be interpreted based on the
    # `LogicalOperator` used in the request:
    #
    # - `AND` - The profile included in the response matched all of the
    #   search keys specified in the request. The `FoundByItems` will
    #   include all of the key-value(s) pairs that were specified in the
    #   request (as this is a requirement of `AND` search logic).
    # - `OR` - The profile included in the response matched at least one of
    #   the search keys specified in the request. The `FoundByItems` will
    #   include each of the key-value(s) pairs that the profile was found
    #   by.
    #
    # The `OR` relationship is the default behavior if the `LogicalOperator`
    # parameter is not included in the
    # [SearchProfiles](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_SearchProfiles.html)
    # request.
    member found_by_items : ::Array(AWS::CustomerProfiles::FoundByKeyValue), "FoundByItems"

    # An alternative to PartyType which accepts any string as input.
    member party_type_string : ::String, "PartyTypeString"

    # An alternative to Gender which accepts any string as input.
    member gender_string : ::String, "GenderString"

    # The type of the profile.
    member profile_type : (AWS::CustomerProfiles::ProfileType | ::String), "ProfileType", converter: AWS::CustomerProfiles::Converters::ProfileType

    # The customer or account’s engagement preferences.
    member engagement_preferences : AWS::CustomerProfiles::EngagementPreferences, "EngagementPreferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", account_number="
      io << "[REDACTED]"
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", party_type="
      io << "[REDACTED]"
      io << ", business_name="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", middle_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", birth_date="
      io << "[REDACTED]"
      io << ", gender="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", mobile_phone_number="
      io << "[REDACTED]"
      io << ", home_phone_number="
      io << "[REDACTED]"
      io << ", business_phone_number="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", personal_email_address="
      io << "[REDACTED]"
      io << ", business_email_address="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", shipping_address="
      io << "[REDACTED]"
      io << ", mailing_address="
      io << "[REDACTED]"
      io << ", billing_address="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", found_by_items="
      @found_by_items.inspect(io)
      io << ", party_type_string="
      io << "[REDACTED]"
      io << ", gender_string="
      io << "[REDACTED]"
      io << ", profile_type="
      io << "[REDACTED]"
      io << ", engagement_preferences="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ProfileAttributeValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The attribute name.
    member attribute_name : ::String, "AttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "AttributeName"}

    define_shape_methods
  end

  class ProfileAttributeValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the domain.
    member domain_name : ::String, "DomainName"

    # The attribute name.
    member attribute_name : ::String, "AttributeName"

    # The items returned as part of the response.
    member items : ::Array(AWS::CustomerProfiles::AttributeValueItem), "Items"

    # The status code for the response.
    member status_code : ::Int32, "StatusCode", default: 0, ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  # The object used to segment on attributes within the customer profile.
  class ProfileAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A field to describe values to segment on within account number.
    member account_number : AWS::CustomerProfiles::ProfileDimension, "AccountNumber"

    # A field to describe values to segment on within additional
    # information.
    member additional_information : AWS::CustomerProfiles::ExtraLengthValueProfileDimension, "AdditionalInformation"

    # A field to describe values to segment on within first name.
    member first_name : AWS::CustomerProfiles::ProfileDimension, "FirstName"

    # A field to describe values to segment on within last name.
    member last_name : AWS::CustomerProfiles::ProfileDimension, "LastName"

    # A field to describe values to segment on within middle name.
    member middle_name : AWS::CustomerProfiles::ProfileDimension, "MiddleName"

    # A field to describe values to segment on within genderString.
    member gender_string : AWS::CustomerProfiles::ProfileDimension, "GenderString"

    # A field to describe values to segment on within partyTypeString.
    member party_type_string : AWS::CustomerProfiles::ProfileDimension, "PartyTypeString"

    # A field to describe values to segment on within birthDate.
    member birth_date : AWS::CustomerProfiles::DateDimension, "BirthDate"

    # A field to describe values to segment on within phone number.
    member phone_number : AWS::CustomerProfiles::ProfileDimension, "PhoneNumber"

    # A field to describe values to segment on within business name.
    member business_name : AWS::CustomerProfiles::ProfileDimension, "BusinessName"

    # A field to describe values to segment on within business phone number.
    member business_phone_number : AWS::CustomerProfiles::ProfileDimension, "BusinessPhoneNumber"

    # A field to describe values to segment on within home phone number.
    member home_phone_number : AWS::CustomerProfiles::ProfileDimension, "HomePhoneNumber"

    # A field to describe values to segment on within mobile phone number.
    member mobile_phone_number : AWS::CustomerProfiles::ProfileDimension, "MobilePhoneNumber"

    # A field to describe values to segment on within email address.
    member email_address : AWS::CustomerProfiles::ProfileDimension, "EmailAddress"

    # A field to describe values to segment on within personal email
    # address.
    member personal_email_address : AWS::CustomerProfiles::ProfileDimension, "PersonalEmailAddress"

    # A field to describe values to segment on within business email
    # address.
    member business_email_address : AWS::CustomerProfiles::ProfileDimension, "BusinessEmailAddress"

    # A field to describe values to segment on within address.
    member address : AWS::CustomerProfiles::AddressDimension, "Address"

    # A field to describe values to segment on within shipping address.
    member shipping_address : AWS::CustomerProfiles::AddressDimension, "ShippingAddress"

    # A field to describe values to segment on within mailing address.
    member mailing_address : AWS::CustomerProfiles::AddressDimension, "MailingAddress"

    # A field to describe values to segment on within billing address.
    member billing_address : AWS::CustomerProfiles::AddressDimension, "BillingAddress"

    # A field to describe values to segment on within attributes.
    member attributes : ::Hash(::String, AWS::CustomerProfiles::AttributeDimension), "Attributes"

    # A field to describe values to segment on within profile type.
    member profile_type : AWS::CustomerProfiles::ProfileTypeDimension, "ProfileType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_number="
      io << "[REDACTED]"
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", middle_name="
      io << "[REDACTED]"
      io << ", gender_string="
      io << "[REDACTED]"
      io << ", party_type_string="
      io << "[REDACTED]"
      io << ", birth_date="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", business_name="
      io << "[REDACTED]"
      io << ", business_phone_number="
      io << "[REDACTED]"
      io << ", home_phone_number="
      io << "[REDACTED]"
      io << ", mobile_phone_number="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", personal_email_address="
      io << "[REDACTED]"
      io << ", business_email_address="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", shipping_address="
      io << "[REDACTED]"
      io << ", mailing_address="
      io << "[REDACTED]"
      io << ", billing_address="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", profile_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Object to hold the dimensions of a profile's fields to segment on.
  class ProfileDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to segment on.
    member dimension_type : (AWS::CustomerProfiles::StringDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::StringDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType on. To reference a calculated
    # attribute or profile attribute as a dynamic value, use handlebar
    # notation: `{{_profile.ProfileAttributeName}}` or
    # `{{_calculated_attribute.CalculatedAttributeName}}`.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Contains profile history record metadata.
  class ProfileHistoryRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the profile history record.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # The timestamp of when the profile history record was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The action type of the profile history record.
    member action_type : (AWS::CustomerProfiles::ActionType | ::String), "ActionType", converter: AWS::CustomerProfiles::Converters::ActionType, required: true

    # The timestamp of when the profile history record was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The unique identifier of the profile object generated by the service.
    member profile_object_unique_key : ::String, "ProfileObjectUniqueKey"

    # The Amazon Resource Name (ARN) of the person or service principal who
    # performed the action.
    member performed_by : ::String, "PerformedBy"

    define_shape_methods
  end

  # Object that holds failures for membership.
  class ProfileQueryFailures
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The profile id the failure belongs to.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # A message describing the failure.
    member message : ::String, "Message", required: true

    # The status describing the failure.
    member status : ::Int32, "Status"

    define_shape_methods
  end

  # Object that holds the results for membership.
  class ProfileQueryResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The profile id the result belongs to.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # Describes whether the profile was absent or present in the segment.
    member query_result : (AWS::CustomerProfiles::QueryResult | ::String), "QueryResult", converter: AWS::CustomerProfiles::Converters::QueryResult, required: true

    member profile : AWS::CustomerProfiles::Profile, "Profile"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", query_result="
      @query_result.inspect(io)
      io << ", profile="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ProfileType, ProfileType,
    {AccountProfile, "ACCOUNT_PROFILE", ""},
    {Profile, "PROFILE", ""},
  )

  # Object to hold the dimension of a profile type field to segment on.
  class ProfileTypeDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to segment on.
    member dimension_type : (AWS::CustomerProfiles::ProfileTypeDimensionType | ::String), "DimensionType", converter: AWS::CustomerProfiles::Converters::ProfileTypeDimensionType, required: true

    # **Required.**
    # The values to apply the DimensionType on.
    member values : ::Array((AWS::CustomerProfiles::ProfileType | ::String)), "Values", converter: ::JSON::ArrayConverter(AWS::CustomerProfiles::Converters::ProfileType), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dimension_type="
      @dimension_type.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ProfileTypeDimensionType, ProfileTypeDimensionType,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
  )

  class PutDomainObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    # The description of the domain object type.
    member description : ::String, "Description"

    # The customer provided KMS key used to encrypt this type of domain
    # object.
    member encryption_key : ::String, "EncryptionKey"

    # **Required.**
    # A map of field names to their corresponding domain object type field
    # definitions.
    member fields : ::Hash(::String, AWS::CustomerProfiles::DomainObjectTypeField), "Fields", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class PutDomainObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the domain object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The description of the domain object type.
    member description : ::String, "Description"

    # The customer provided KMS key used to encrypt this type of domain
    # object.
    member encryption_key : ::String, "EncryptionKey"

    # A map of field names to their corresponding domain object type field
    # definitions.
    member fields : ::Hash(::String, AWS::CustomerProfiles::DomainObjectTypeField), "Fields"

    # The timestamp of when the domain object type was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain object type was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class PutIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri"

    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName"

    # A map in which each key is an event type from an external application
    # such as Segment or Shopify, and each value is an `ObjectTypeName`
    # (template) used to ingest the event. It supports the following event
    # types: `SegmentIdentify`, `ShopifyCreateCustomers`,
    # `ShopifyUpdateCustomers`, `ShopifyCreateDraftOrders`,
    # `ShopifyUpdateDraftOrders`, `ShopifyCreateOrders`, and
    # `ShopifyUpdatedOrders`.
    member object_type_names : ::Hash(::String, ::String), "ObjectTypeNames"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration that controls how Customer Profiles retrieves data
    # from the source.
    member flow_definition : AWS::CustomerProfiles::FlowDefinition, "FlowDefinition"

    # The Amazon Resource Name (ARN) of the IAM role. The Integration uses
    # this role to make Customer Profiles requests on your behalf.
    member role_arn : ::String, "RoleArn"

    # A list of unique names for active event triggers associated with the
    # integration.
    member event_trigger_names : ::Array(::String), "EventTriggerNames"

    # Specifies whether the integration applies to profile level data
    # (associated with profiles) or domain level data (not associated with
    # any specific profile). The default value is PROFILE.
    member scope : (AWS::CustomerProfiles::Scope | ::String), "Scope", converter: AWS::CustomerProfiles::Converters::Scope

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", uri="
      @uri.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", object_type_names="
      @object_type_names.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", flow_definition="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", event_trigger_names="
      @event_trigger_names.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  class PutIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The URI of the S3 bucket or any other type of data source.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # A map in which each key is an event type from an external application
    # such as Segment or Shopify, and each value is an `ObjectTypeName`
    # (template) used to ingest the event. It supports the following event
    # types: `SegmentIdentify`, `ShopifyCreateCustomers`,
    # `ShopifyUpdateCustomers`, `ShopifyCreateDraftOrders`,
    # `ShopifyUpdateDraftOrders`, `ShopifyCreateOrders`, and
    # `ShopifyUpdatedOrders`.
    member object_type_names : ::Hash(::String, ::String), "ObjectTypeNames"

    # Unique identifier for the workflow.
    member workflow_id : ::String, "WorkflowId"

    # Boolean that shows if the Flow that's associated with the Integration
    # is created in Amazon Appflow, or with ObjectTypeName equals
    # _unstructured via API/CLI in flowDefinition.
    member is_unstructured : ::Bool, "IsUnstructured"

    # The Amazon Resource Name (ARN) of the IAM role. The Integration uses
    # this role to make Customer Profiles requests on your behalf.
    member role_arn : ::String, "RoleArn"

    # A list of unique names for active event triggers associated with the
    # integration. This list would be empty if no Event Trigger is
    # associated with the integration.
    member event_trigger_names : ::Array(::String), "EventTriggerNames"

    # Specifies whether the integration applies to profile level data
    # (associated with profiles) or domain level data (not associated with
    # any specific profile). The default value is PROFILE.
    member scope : (AWS::CustomerProfiles::Scope | ::String), "Scope", converter: AWS::CustomerProfiles::Converters::Scope

    define_shape_methods
  end

  class PutIntentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the Customer Profiles domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The intent domain of the intent definition. The only supported value
    # is `DEFAULT`.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, ignore_serialize: true, required: true, http: {location: :label, wire: "IntentDomain"}

    # **Required.**
    # A list of intent configurations. Each entry configures one intent
    # type, and each intent type can appear at most once. At least one
    # intent type must be enabled.
    member intents : ::Array(AWS::CustomerProfiles::IntentConfig::Type), "Intents", converter: AWS::CustomerProfiles::IntentConfig::JSONArrayConverter, required: true

    # The tags used to organize, track, or control access for this resource.
    # You can specify tags only when you create the intent definition. If
    # you specify tags when you update an existing intent definition, the
    # operation returns a `BadRequestException`.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class PutIntentDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the Customer Profiles domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The intent domain of the intent definition.
    member intent_domain : (AWS::CustomerProfiles::IntentDomain | ::String), "IntentDomain", converter: AWS::CustomerProfiles::Converters::IntentDomain, required: true

    # **Required.**
    # The Amazon Resource Name of the intent definition.
    member intent_definition_arn : ::String, "IntentDefinitionArn", required: true

    # **Required.**
    # The intent configurations of the intent definition.
    member intents : ::Array(AWS::CustomerProfiles::IntentConfig::Type), "Intents", converter: AWS::CustomerProfiles::IntentConfig::JSONArrayConverter, required: true

    # **Required.**
    # The timestamp of when the intent definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the intent definition was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class PutProfileObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # A string that is serialized from a JSON object.
    member object : ::String, "Object", required: true

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", object="
      io << "[REDACTED]"
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ">"
    end
  end

  class PutProfileObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the profile object generated by the service.
    member profile_object_unique_key : ::String, "ProfileObjectUniqueKey"

    define_shape_methods
  end

  class PutProfileObjectTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "ObjectTypeName"}

    # **Required.**
    # Description of the profile object type.
    member description : ::String, "Description", required: true

    # A unique identifier for the object template. For some attributes in
    # the request, the service will use the default value from the object
    # template when TemplateId is present. If these attributes are present
    # in the request, the service may return a `BadRequestException`. These
    # attributes include: AllowProfileCreation,
    # SourceLastUpdatedTimestampFormat, Fields, and Keys. For example, if
    # AllowProfileCreation is set to true when TemplateId is set, the
    # service may return a `BadRequestException`.
    member template_id : ::String, "TemplateId"

    # The number of days until the data in the object expires.
    member expiration_days : ::Int32, "ExpirationDays"

    # The customer-provided key to encrypt the profile object that will be
    # created in this profile object type.
    member encryption_key : ::String, "EncryptionKey"

    # Indicates whether a profile should be created when data is received if
    # one doesn’t exist for an object of this type. The default is
    # `FALSE`. If the AllowProfileCreation flag is set to `FALSE`, then the
    # service tries to fetch a standard profile and associate this object
    # with the profile. If it is set to `TRUE`, and if no match is found,
    # then the service creates a new standard profile.
    member allow_profile_creation : ::Bool, "AllowProfileCreation"

    # The format of your `sourceLastUpdatedTimestamp` that was previously
    # set up.
    member source_last_updated_timestamp_format : ::String, "SourceLastUpdatedTimestampFormat"

    # The amount of profile object max count assigned to the object type
    member max_profile_object_count : ::Int32, "MaxProfileObjectCount"

    # An integer that determines the priority of this object type when data
    # from multiple sources is ingested. Lower values take priority. Object
    # types without a specified source priority default to the lowest
    # priority.
    member source_priority : ::Int32, "SourcePriority"

    # A map of the name and ObjectType field.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields"

    # A list of unique keys that can be used to map data to the profile.
    member keys : ::Hash(::String, ::Array(AWS::CustomerProfiles::ObjectTypeKey)), "Keys"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", template_id="
      @template_id.inspect(io)
      io << ", expiration_days="
      @expiration_days.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", allow_profile_creation="
      @allow_profile_creation.inspect(io)
      io << ", source_last_updated_timestamp_format="
      @source_last_updated_timestamp_format.inspect(io)
      io << ", max_profile_object_count="
      @max_profile_object_count.inspect(io)
      io << ", source_priority="
      @source_priority.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", keys="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class PutProfileObjectTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the profile object type.
    member object_type_name : ::String, "ObjectTypeName", required: true

    # **Required.**
    # Description of the profile object type.
    member description : ::String, "Description", required: true

    # A unique identifier for the object template.
    member template_id : ::String, "TemplateId"

    # The number of days until the data in the object expires.
    member expiration_days : ::Int32, "ExpirationDays"

    # The customer-provided key to encrypt the profile object that will be
    # created in this profile object type.
    member encryption_key : ::String, "EncryptionKey"

    # Indicates whether a profile should be created when data is received if
    # one doesn’t exist for an object of this type. The default is
    # `FALSE`. If the AllowProfileCreation flag is set to `FALSE`, then the
    # service tries to fetch a standard profile and associate this object
    # with the profile. If it is set to `TRUE`, and if no match is found,
    # then the service creates a new standard profile.
    member allow_profile_creation : ::Bool, "AllowProfileCreation", default: false

    # The format of your `sourceLastUpdatedTimestamp` that was previously
    # set up in fields that were parsed using
    # [SimpleDateFormat](https://docs.oracle.com/javase/10/docs/api/java/text/SimpleDateFormat.html).
    # If you have `sourceLastUpdatedTimestamp` in your field, you must set
    # up `sourceLastUpdatedTimestampFormat`.
    member source_last_updated_timestamp_format : ::String, "SourceLastUpdatedTimestampFormat"

    # The amount of profile object max count assigned to the object type.
    member max_profile_object_count : ::Int32, "MaxProfileObjectCount"

    # The amount of provisioned profile object max count available.
    member max_available_profile_object_count : ::Int32, "MaxAvailableProfileObjectCount"

    # An integer that determines the priority of this object type when data
    # from multiple sources is ingested. Lower values take priority. Object
    # types without a specified source priority default to the lowest
    # priority.
    member source_priority : ::Int32, "SourcePriority"

    # A map of the name and ObjectType field.
    member fields : ::Hash(::String, AWS::CustomerProfiles::ObjectTypeField), "Fields"

    # A list of unique keys that can be used to map data to the profile.
    member keys : ::Hash(::String, ::Array(AWS::CustomerProfiles::ObjectTypeKey)), "Keys"

    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", template_id="
      @template_id.inspect(io)
      io << ", expiration_days="
      @expiration_days.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", allow_profile_creation="
      @allow_profile_creation.inspect(io)
      io << ", source_last_updated_timestamp_format="
      @source_last_updated_timestamp_format.inspect(io)
      io << ", max_profile_object_count="
      @max_profile_object_count.inspect(io)
      io << ", max_available_profile_object_count="
      @max_available_profile_object_count.inspect(io)
      io << ", source_priority="
      @source_priority.inspect(io)
      io << ", fields="
      io << "[REDACTED]"
      io << ", keys="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class PutSegmentSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentDefinitionName"}

    # The optional schedule configuration that controls how often membership
    # snapshots are run. If not provided, the subscription defaults to a
    # 24-hour interval.
    member schedule_configuration : AWS::CustomerProfiles::ScheduleConfiguration, "ScheduleConfiguration"

    define_shape_methods
  end

  class PutSegmentSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current lifecycle status of the subscription. The following are
    # valid values:
    #
    # - **STARTING**: Initial snapshot is in progress.
    # - **RUNNING**: Notifications are active and running.
    # - **STOPPED**: Notifications have been stopped.
    # - **FAILED**: Notifications failed (for example, the Amazon Kinesis
    #   data stream became inaccessible).
    member status : (AWS::CustomerProfiles::SegmentSubscriptionStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::SegmentSubscriptionStatus

    # The schedule configuration for the subscription, if configured.
    member schedule_configuration : AWS::CustomerProfiles::ScheduleConfiguration, "ScheduleConfiguration"

    # The timestamp of when the subscription was started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::QueryResult, QueryResult,
    {Present, "PRESENT", ""},
    {Absent, "ABSENT", ""},
  )

  # The relative time period over which data is included in the aggregation.
  class Range
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time of the specified unit.
    member value : ::Int32, "Value", default: 0

    # The unit of time.
    member unit : (AWS::CustomerProfiles::Unit | ::String), "Unit", default: AWS::CustomerProfiles::Unit::Days, converter: AWS::CustomerProfiles::Converters::Unit

    # A structure letting customers specify a relative time window over
    # which over which data is included in the Calculated Attribute. Use
    # positive numbers to indicate that the endpoint is in the past, and
    # negative numbers to indicate it is in the future. ValueRange overrides
    # Value.
    member value_range : AWS::CustomerProfiles::ValueRange, "ValueRange"

    # An expression specifying the field in your JSON object from which the
    # date should be parsed. The expression should follow the structure of
    # \"{ObjectTypeName.}\". E.g. if your object type is MyType and source
    # JSON is {"generatedAt": {"timestamp": "1737587945945"}}, then
    # TimestampSource should be "{MyType.generatedAt.timestamp}".
    member timestamp_source : ::String, "TimestampSource"

    # The format the timestamp field in your JSON object is specified. This
    # value should be one of EPOCHMILLI (for Unix epoch timestamps with
    # second/millisecond level precision) or ISO_8601 (following ISO_8601
    # format with second/millisecond level precision, with an optional
    # offset of Z or in the format HH:MM or HHMM.). E.g. if your object type
    # is MyType and source JSON is {"generatedAt": {"timestamp":
    # "2001-07-04T12:08:56.235-0700"}}, then TimestampFormat should be
    # "ISO_8601".
    member timestamp_format : ::String, "TimestampFormat"

    define_shape_methods
  end

  # Overrides the original range on a calculated attribute definition.
  class RangeOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time of when to include objects.
    member start : ::Int32, "Start", default: 366, required: true

    # **Required.**
    # The unit for start and end.
    member unit : (AWS::CustomerProfiles::RangeUnit | ::String), "Unit", converter: AWS::CustomerProfiles::Converters::RangeUnit, required: true

    # The end time of when to include objects.
    member end_ : ::Int32, "End", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::RangeUnit, RangeUnit,
    {Days, "DAYS", ""},
  )

  # Information indicating if the Calculated Attribute is ready for use by
  # confirming all historical data has been processed and reflected.
  class Readiness
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Approximately how far the Calculated Attribute creation is from
    # completion.
    member progress_percentage : ::Int32, "ProgressPercentage"

    # Any customer messaging.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ReadinessStatus, ReadinessStatus,
    {Preparing, "PREPARING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a single recommendation generated by the recommender system.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The catalog item being recommended, including its complete details and
    # attributes.
    member catalog_item : AWS::CustomerProfiles::CatalogItem, "CatalogItem"

    # Recommendation Score between 0 and 1.
    member score : ::Float64, "Score", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog_item="
      io << "[REDACTED]"
      io << ", score="
      @score.inspect(io)
      io << ">"
    end
  end

  # Runtime diversity configuration for a `GetProfileRecommendations`
  # request.
  class RecommendationDiversityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether diversity-aware recommendations are enabled for this request.
    member enabled : ::Bool, "Enabled", required: true

    # An optional map of placeholder name to integer cap value used to
    # resolve `$name` placeholders defined in the recommender's
    # `DiversityConfig` at inference time. Up to 2 entries are supported.
    member values : ::Hash(::String, ::Int32), "Values"

    define_shape_methods
  end

  # Configuration for metadata to include in recommendation responses.
  class RecommendationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of metadata column names from your Items dataset to include in
    # the recommendation response.
    member columns : ::Array(::String), "Columns"

    define_shape_methods
  end

  # The recommender used to generate the recommendations.
  class Recommender
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the recommender.
    member name : ::String, "Name", required: true

    # A list of filters to apply to the returned recommendations. Filters
    # define criteria for including or excluding items from the
    # recommendation results.
    member filters : ::Array(AWS::CustomerProfiles::RecommenderFilter), "Filters"

    # A list of promotional filters to apply to the recommendations.
    # Promotional filters allow you to promote specific items within a
    # configurable subset of recommendation results.
    member promotional_filters : ::Array(AWS::CustomerProfiles::RecommenderPromotionalFilter), "PromotionalFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", promotional_filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration settings that define the behavior and parameters of a
  # recommender.
  class RecommenderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration settings for how the recommender processes and uses
    # events.
    member events_config : AWS::CustomerProfiles::EventsConfig, "EventsConfig"

    # How often the recommender should retrain its model with new data. If
    # set to 0, automatic retraining will not be enabled.
    member training_frequency : ::Int32, "TrainingFrequency"

    # Configuration settings for how the recommender handles inference
    # requests.
    member inference_config : AWS::CustomerProfiles::InferenceConfig, "InferenceConfig"

    # A map of dataset type to a list of column names to train on. The
    # `_webAnalytics` and `_catalogItem` keys are supported. The column
    # names must be a subset of the columns defined in the recommender
    # schema. If not specified, all columns in the schema are used for
    # training. The following columns are always included in training and do
    # not need to be specified: `Item.Id`, `EventTimestamp`, and `EventType`
    # for `_webAnalytics`; `Id` for `_catalogItem`. Mutually exclusive with
    # ExcludedColumns — both cannot be specified in the same request.
    member included_columns : ::Hash(::String, ::Array(::String)), "IncludedColumns"

    # A map of dataset type to a list of column names to exclude from
    # training. The `_webAnalytics` and `_catalogItem` keys are supported.
    # The column names must be valid columns defined in the recommender
    # schema. All columns in the schema except the listed columns will be
    # used for training. The following columns are mandatory and cannot be
    # excluded: `Item.Id`, `EventTimestamp`, and `EventType` for
    # `_webAnalytics`; `Id` for `_catalogItem`. Mutually exclusive with
    # IncludedColumns — both cannot be specified in the same request.
    member excluded_columns : ::Hash(::String, ::Array(::String)), "ExcludedColumns"

    # Configuration for diversity-aware recommendations. When set, the
    # recommender applies diversity constraints defined per item column to
    # reduce over-concentration of similar items in the results.
    member diversity_config : AWS::CustomerProfiles::DiversityConfig, "DiversityConfig"

    define_shape_methods
  end

  # A filter that specifies criteria for including or excluding items from
  # recommendations.
  class RecommenderFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the recommender filter to apply.
    member name : ::String, "Name"

    # The values to use when filtering recommendations. For each placeholder
    # parameter in your filter expression, provide the parameter name (in
    # matching case) as a key and the filter value(s) as the corresponding
    # value. Separate multiple values for one parameter with a comma.
    member values : ::Hash(::String, ::String), "Values"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::RecommenderFilterStatus, RecommenderFilterStatus,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # Provides a summary of a recommender filter's configuration and current
  # state.
  class RecommenderFilterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the recommender filter.
    member recommender_filter_name : ::String, "RecommenderFilterName"

    # The name of the recommender schema associated with this recommender
    # filter.
    member recommender_schema_name : ::String, "RecommenderSchemaName"

    # The filter expression that defines which items to include or exclude
    # from recommendations.
    member recommender_filter_expression : ::String, "RecommenderFilterExpression"

    # The timestamp when the recommender filter was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A description of the recommender filter's purpose and characteristics.
    member description : ::String, "Description"

    # The current operational status of the recommender filter.
    member status : (AWS::CustomerProfiles::RecommenderFilterStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderFilterStatus

    # If the recommender filter is in a failed state, provides the reason
    # for the failure.
    member failure_reason : ::String, "FailureReason"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommender_filter_name="
      @recommender_filter_name.inspect(io)
      io << ", recommender_schema_name="
      @recommender_schema_name.inspect(io)
      io << ", recommender_filter_expression="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains information on a promotion. A promotion defines additional
  # business rules that apply to a configurable subset of recommended items.
  class RecommenderPromotionalFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the recommender filter to use for the promotion.
    member name : ::String, "Name"

    # The values to use when promoting items. For each placeholder parameter
    # in your promotion's filter expression, provide the parameter name (in
    # matching case) as a key and the filter value(s) as the corresponding
    # value. Separate multiple values for one parameter with a comma.
    member values : ::Hash(::String, ::String), "Values"

    # The name of the promotion.
    member promotion_name : ::String, "PromotionName"

    # The percentage of recommended items to apply the promotion to.
    member percent_promoted_items : ::Int32, "PercentPromotedItems"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ", promotion_name="
      @promotion_name.inspect(io)
      io << ", percent_promoted_items="
      @percent_promoted_items.inspect(io)
      io << ">"
    end
  end

  # Defines the algorithm and approach used to generate recommendations.
  class RecommenderRecipe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the recommender recipe.
    member name : (AWS::CustomerProfiles::RecommenderRecipeName | ::String), "name", converter: AWS::CustomerProfiles::Converters::RecommenderRecipeName

    # A description of the recommender recipe's purpose and functionality.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::RecommenderRecipeName, RecommenderRecipeName,
    {RecommendedForYou, "recommended-for-you", ""},
    {SimilarItems, "similar-items", ""},
    {FrequentlyPairedItems, "frequently-paired-items", ""},
    {PopularItems, "popular-items", ""},
    {TrendingNow, "trending-now", ""},
    {PersonalizedRanking, "personalized-ranking", ""},
  )

  # Defines a column in a recommender schema, including the target field
  # name and optional feature and content type settings for training.
  class RecommenderSchemaField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target field in the dataset, such as `Location.City`
    # or `Attributes.MealTime`.
    member target_field_name : ::String, "TargetFieldName", required: true

    # The data type of the column value. Valid values are `String` and
    # `Number`. The default value is `String`.
    member content_type : (AWS::CustomerProfiles::ContentType | ::String), "ContentType", converter: AWS::CustomerProfiles::Converters::ContentType

    # How the column is treated for model training. Valid values are
    # `CATEGORICAL` and `TEXTUAL`.
    member feature_type : (AWS::CustomerProfiles::FeatureType | ::String), "FeatureType", converter: AWS::CustomerProfiles::Converters::FeatureType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::RecommenderSchemaStatus, RecommenderSchemaStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # Provides a summary of a recommender schema's configuration and current
  # state.
  class RecommenderSchemaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recommender schema.
    member recommender_schema_name : ::String, "RecommenderSchemaName", required: true

    # **Required.**
    # A map of dataset type to column definitions included in the schema.
    member fields : ::Hash(::String, ::Array(AWS::CustomerProfiles::RecommenderSchemaField)), "Fields", required: true

    # **Required.**
    # The timestamp when the recommender schema was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current operational status of the recommender schema.
    member status : (AWS::CustomerProfiles::RecommenderSchemaStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderSchemaStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::RecommenderStatus, RecommenderStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Inactive, "INACTIVE", ""},
    {Starting, "STARTING", ""},
    {Deleting, "DELETING", ""},
  )

  # Provides a summary of a recommender's configuration and current state.
  class RecommenderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the recommender.
    member recommender_name : ::String, "RecommenderName"

    # The name of the recipe used by this recommender.
    member recipe_name : (AWS::CustomerProfiles::RecommenderRecipeName | ::String), "RecipeName", converter: AWS::CustomerProfiles::Converters::RecommenderRecipeName

    # The name of the recommender schema associated with this recommender.
    member recommender_schema_name : ::String, "RecommenderSchemaName"

    # The configuration settings applied to this recommender.
    member recommender_config : AWS::CustomerProfiles::RecommenderConfig, "RecommenderConfig"

    # The timestamp when the recommender was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A description of the recommender's purpose and characteristics.
    member description : ::String, "Description"

    # The current operational status of the recommender.
    member status : (AWS::CustomerProfiles::RecommenderStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderStatus

    # The timestamp of when the recommender was edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # If the recommender is in a failed state, provides the reason for the
    # failure.
    member failure_reason : ::String, "FailureReason"

    # Information about the most recent update performed on the recommender,
    # including its status and timing.
    member latest_recommender_update : AWS::CustomerProfiles::RecommenderUpdate, "LatestRecommenderUpdate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommender_name="
      @recommender_name.inspect(io)
      io << ", recipe_name="
      @recipe_name.inspect(io)
      io << ", recommender_schema_name="
      @recommender_schema_name.inspect(io)
      io << ", recommender_config="
      @recommender_config.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", latest_recommender_update="
      @latest_recommender_update.inspect(io)
      io << ">"
    end
  end

  # Contains information about an update operation performed on a
  # recommender.
  class RecommenderUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated configuration settings applied to the recommender during
    # this update.
    member recommender_config : AWS::CustomerProfiles::RecommenderConfig, "RecommenderConfig"

    # The current status of the recommender update operation.
    member status : (AWS::CustomerProfiles::RecommenderStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RecommenderStatus

    # The timestamp when this recommender update was initiated.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the recommender was edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # If the update operation failed, provides the reason for the failure.
    member failure_reason : ::String, "FailureReason"

    # The name of the recommender version associated with this update
    # operation.
    member recommender_version_name : ::String, "RecommenderVersionName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource does not exist, or access was denied.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The summary of results for an upload job, including the number of
  # updated, created, and failed records.
  class ResultsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of records that were updated during the upload job.
    member updated_records : ::Int64, "UpdatedRecords"

    # The number of records that were newly created during the upload job.
    member created_records : ::Int64, "CreatedRecords"

    # The number of records that failed to be processed during the upload
    # job.
    member failed_records : ::Int64, "FailedRecords"

    define_shape_methods
  end

  # The request to enable the rule-based matching.
  class RuleBasedMatchingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The flag that enables the rule-based matching process of duplicate
    # profiles.
    member enabled : ::Bool, "Enabled", required: true

    # Configures how the rule-based matching process should match profiles.
    # You can have up to 15 `MatchingRule` in the `MatchingRules`.
    member matching_rules : ::Array(AWS::CustomerProfiles::MatchingRule), "MatchingRules"

    # [MatchingRule](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_MatchingRule.html)
    member max_allowed_rule_level_for_merging : ::Int32, "MaxAllowedRuleLevelForMerging"

    # Indicates the maximum allowed rule level.
    member max_allowed_rule_level_for_matching : ::Int32, "MaxAllowedRuleLevelForMatching"

    # Configures information about the `AttributeTypesSelector` where the
    # rule-based identity resolution uses to match profiles.
    member attribute_types_selector : AWS::CustomerProfiles::AttributeTypesSelector, "AttributeTypesSelector"

    member conflict_resolution : AWS::CustomerProfiles::ConflictResolution, "ConflictResolution"

    member exporting_config : AWS::CustomerProfiles::ExportingConfig, "ExportingConfig"

    define_shape_methods
  end

  # The response of the Rule-based matching request.
  class RuleBasedMatchingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flag that enables the rule-based matching process of duplicate
    # profiles.
    member enabled : ::Bool, "Enabled"

    # Configures how the rule-based matching process should match profiles.
    # You can have up to 15 `MatchingRule` in the `MatchingRules`.
    member matching_rules : ::Array(AWS::CustomerProfiles::MatchingRule), "MatchingRules"

    # PENDING
    #
    # - The first status after configuration a rule-based matching rule. If
    #   it is an existing domain, the rule-based Identity Resolution waits
    #   one hour before creating the matching rule. If it is a new domain,
    #   the system will skip the `PENDING` stage.
    #
    # IN_PROGRESS
    #
    # - The system is creating the rule-based matching rule. Under this
    #   status, the system is evaluating the existing data and you can no
    #   longer change the Rule-based matching configuration.
    #
    # ACTIVE
    #
    # - The rule is ready to use. You can change the rule a day after the
    #   status is in `ACTIVE`.
    member status : (AWS::CustomerProfiles::RuleBasedMatchingStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::RuleBasedMatchingStatus

    # [MatchingRule](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_MatchingRule.html)
    member max_allowed_rule_level_for_merging : ::Int32, "MaxAllowedRuleLevelForMerging"

    # Indicates the maximum allowed rule level.
    member max_allowed_rule_level_for_matching : ::Int32, "MaxAllowedRuleLevelForMatching"

    # Configures information about the `AttributeTypesSelector` where the
    # rule-based identity resolution uses to match profiles.
    member attribute_types_selector : AWS::CustomerProfiles::AttributeTypesSelector, "AttributeTypesSelector"

    member conflict_resolution : AWS::CustomerProfiles::ConflictResolution, "ConflictResolution"

    member exporting_config : AWS::CustomerProfiles::ExportingConfig, "ExportingConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::RuleBasedMatchingStatus, RuleBasedMatchingStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::S3ConnectorOperator, S3ConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # Configuration information about the S3 bucket where Identity Resolution
  # Jobs write result files.
  class S3ExportingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the S3 bucket where Identity Resolution Jobs write result
    # files.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # The S3 key name of the location where Identity Resolution Jobs write
    # result files.
    member s3_key_name : ::String, "S3KeyName"

    define_shape_methods
  end

  # The S3 location where Identity Resolution Jobs write result files.
  class S3ExportingLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 bucket name where Identity Resolution Jobs write
    # result files.
    member s3_bucket_name : ::String, "S3BucketName"

    # The S3 key name of the location where Identity Resolution Jobs write
    # result files.
    member s3_key_name : ::String, "S3KeyName"

    define_shape_methods
  end

  # The properties that are applied when Amazon S3 is being used as the flow
  # source.
  class S3SourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket name where the source files are stored.
    member bucket_name : ::String, "BucketName", required: true

    # The object key for the Amazon S3 bucket in which the source files are
    # stored.
    member bucket_prefix : ::String, "BucketPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SalesforceConnectorOperator, SalesforceConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The properties that are applied when Salesforce is being used as a
  # source.
  class SalesforceSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Salesforce flow source.
    member object : ::String, "Object", required: true

    # The flag that enables dynamic fetching of new (recently added) fields
    # in the Salesforce objects while running a flow.
    member enable_dynamic_field_update : ::Bool, "EnableDynamicFieldUpdate", default: false

    # Indicates whether Amazon AppFlow includes deleted files in the flow
    # run.
    member include_deleted_records : ::Bool, "IncludeDeletedRecords", default: false

    define_shape_methods
  end

  # Configuration for scheduled segment membership event notifications.
  class ScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The interval between scheduled executions.
    member interval : ::Int32, "Interval", required: true

    # The unit for the interval. The following are valid values:
    #
    # - **HOURLY**: The interval is measured in hours.
    member unit : (AWS::CustomerProfiles::ScheduleConfigurationUnit | ::String), "Unit", converter: AWS::CustomerProfiles::Converters::ScheduleConfigurationUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ScheduleConfigurationUnit, ScheduleConfigurationUnit,
    {Hourly, "HOURLY", ""},
  )

  # Information about scheduled execution timestamps.
  class ScheduledExecutions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp of the next scheduled execution.
    member next_executed_at : ::Time, "NextExecutedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the last successful scheduled execution.
    member last_executed_at : ::Time, "LastExecutedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies the configuration details of a scheduled-trigger flow that you
  # define. Currently, these settings only apply to the scheduled-trigger
  # type.
  class ScheduledTriggerProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scheduling expression that determines the rate at which the
    # schedule will run, for example rate (5 minutes).
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # Specifies whether a scheduled flow has an incremental data transfer or
    # a complete data transfer for each flow run.
    member data_pull_mode : (AWS::CustomerProfiles::DataPullMode | ::String), "DataPullMode", converter: AWS::CustomerProfiles::Converters::DataPullMode

    # Specifies the scheduled start time for a scheduled-trigger flow.
    member schedule_start_time : ::Time, "ScheduleStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the scheduled end time for a scheduled-trigger flow.
    member schedule_end_time : ::Time, "ScheduleEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time zone used when referring to the date and time of a
    # scheduled-triggered flow, such as America/New_York.
    member timezone : ::String, "Timezone"

    # Specifies the optional offset that is added to the time interval for a
    # schedule-triggered flow.
    member schedule_offset : ::Int64, "ScheduleOffset"

    # Specifies the date range for the records to import from the connector
    # in the first flow run.
    member first_execution_from : ::Time, "FirstExecutionFrom", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Scope, Scope,
    {Profile, "PROFILE", ""},
    {Domain, "DOMAIN", ""},
  )

  class SearchProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous SearchProfiles API call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of objects returned per page.
    #
    # The default is 20 if this parameter is not included in the request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # A searchable identifier of a customer profile. The predefined keys you
    # can use to search include: _account, _profileId, _assetId, _caseId,
    # _orderId, _fullName, _phone, _email, _ctrContactId, _marketoLeadId,
    # _salesforceAccountId, _salesforceContactId, _salesforceAssetId,
    # _zendeskUserId, _zendeskExternalId, _zendeskTicketId,
    # _serviceNowSystemId, _serviceNowIncidentId, _segmentUserId,
    # _shopifyCustomerId, _shopifyOrderId.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values.
    member values : ::Array(::String), "Values", required: true

    # A list of `AdditionalSearchKey` objects that are each searchable
    # identifiers of a profile. Each `AdditionalSearchKey` object contains a
    # `KeyName` and a list of `Values` associated with that specific key
    # (i.e., a key-value(s) pair). These additional search keys will be used
    # in conjunction with the `LogicalOperator` and the required `KeyName`
    # and `Values` parameters to search for profiles that satisfy the search
    # criteria.
    member additional_search_keys : ::Array(AWS::CustomerProfiles::AdditionalSearchKey), "AdditionalSearchKeys"

    # Relationship between all specified search keys that will be used to
    # search for profiles. This includes the required `KeyName` and `Values`
    # parameters as well as any key-value(s) pairs specified in the
    # `AdditionalSearchKeys` list.
    #
    # This parameter influences which profiles will be returned in the
    # response in the following manner:
    #
    # - `AND` - The response only includes profiles that match all of the
    #   search keys.
    # - `OR` - The response includes profiles that match at least one of the
    #   search keys.
    #
    # The `OR` relationship is the default behavior if this parameter is not
    # included in the request.
    member logical_operator : (AWS::CustomerProfiles::LogicalOperator | ::String), "LogicalOperator", converter: AWS::CustomerProfiles::Converters::LogicalOperator

    define_shape_methods
  end

  class SearchProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Profiles matching the search criteria.
    member items : ::Array(AWS::CustomerProfiles::Profile), "Items"

    # The pagination token from the previous SearchProfiles API call.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # A searchable identifier of a customer profile. You can use a
    # predefined key, such as `_profileId`, `_phone`, or `_email`, or a
    # custom-defined key.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # A list of key values. Provide one value for each field of the search
    # key.
    member key_values : ::Array(::String), "KeyValues", required: true

    # **Required.**
    # The recommender used to generate the recommendations.
    member recommender : AWS::CustomerProfiles::Recommender, "Recommender", required: true

    # A list of item IDs to rank for the user. Use this when you want to
    # re-rank a specific set of items rather than getting recommendations
    # from the full item catalog. Required for personalized-ranking use
    # cases.
    member candidate_ids : ::Array(::String), "CandidateIds"

    # The contextual metadata used to provide dynamic runtime information to
    # tailor recommendations.
    member context : ::Hash(::String, ::String), "Context"

    # Runtime diversity configuration for this request. Enables
    # diversity-aware recommendations and optionally supplies values for
    # placeholder-based diversity caps configured on the recommender.
    member diversity : AWS::CustomerProfiles::RecommendationDiversityConfig, "Diversity"

    # Configuration for metadata to include in recommendation responses.
    member metadata : AWS::CustomerProfiles::RecommendationMetadata, "Metadata"

    # The maximum number of recommendations to return. The default value is
    # 5.
    member max_recommendations : ::Int32, "MaxRecommendations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", key_values="
      io << "[REDACTED]"
      io << ", recommender="
      io << "[REDACTED]"
      io << ", candidate_ids="
      @candidate_ids.inspect(io)
      io << ", context="
      io << "[REDACTED]"
      io << ", diversity="
      @diversity.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", max_recommendations="
      @max_recommendations.inspect(io)
      io << ">"
    end
  end

  class SearchRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the profile for which to retrieve
    # recommendations.
    member profile_id : ::String, "ProfileId"

    # List of recommendations generated by the recommender.
    member recommendations : ::Array(AWS::CustomerProfiles::Recommendation), "Recommendations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", recommendations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Object holding the segment definition fields.
  class SegmentDefinitionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName"

    # Display name of the segment definition.
    member display_name : ::String, "DisplayName"

    # The description of the segment definition.
    member description : ::String, "Description"

    # The arn of the segment definition.
    member segment_definition_arn : ::String, "SegmentDefinitionArn"

    # When the segment definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags belonging to the segment definition.
    member tags : ::Hash(::String, ::String), "Tags"

    # The segment type.
    #
    # Classic : Segments created using traditional SegmentGroup structure
    #
    # Enhanced : Segments created using SQL queries
    member segment_type : (AWS::CustomerProfiles::SegmentType | ::String), "SegmentType", converter: AWS::CustomerProfiles::Converters::SegmentType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " segment_definition_name="
      @segment_definition_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", segment_definition_arn="
      @segment_definition_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", segment_type="
      @segment_type.inspect(io)
      io << ">"
    end
  end

  # Contains all groups of the segment definition.
  class SegmentGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Holds the list of groups within the segment definition.
    member groups : ::Array(AWS::CustomerProfiles::Group), "Groups"

    # Defines whether to include or exclude the profiles that fit the
    # segment criteria.
    member include_ : (AWS::CustomerProfiles::IncludeOptions | ::String), "Include", default: AWS::CustomerProfiles::IncludeOptions::All, converter: AWS::CustomerProfiles::Converters::IncludeOptions

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " groups="
      io << "[REDACTED]"
      io << ", include_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains all groups of the segment definition.
  class SegmentGroupStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Holds the list of groups within the segment definition.
    member groups : ::Array(AWS::CustomerProfiles::Group), "Groups"

    # Define whether to include or exclude the profiles that fit the segment
    # criteria.
    member include_ : (AWS::CustomerProfiles::IncludeOptions | ::String), "Include", converter: AWS::CustomerProfiles::Converters::IncludeOptions

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " groups="
      io << "[REDACTED]"
      io << ", include_="
      @include_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SegmentSnapshotStatus, SegmentSnapshotStatus,
    {Completed, "COMPLETED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # Defines how segments should be sorted and ordered in the results.
  class SegmentSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of attributes used to sort the segments and their ordering
    # preferences.
    member attributes : ::Array(AWS::CustomerProfiles::SortAttribute), "Attributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SegmentSortDataType, SegmentSortDataType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {Date, "DATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SegmentSortOrder, SegmentSortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SegmentSubscriptionStatus, SegmentSubscriptionStatus,
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SegmentType, SegmentType,
    {Classic, "CLASSIC", ""},
    {Enhanced, "ENHANCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ServiceNowConnectorOperator, ServiceNowConnectorOperator,
    {Projection, "PROJECTION", ""},
    {Contains, "CONTAINS", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The properties that are applied when ServiceNow is being used as a
  # source.
  class ServiceNowSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the ServiceNow flow source.
    member object : ::String, "Object", required: true

    define_shape_methods
  end

  # Defines the characteristics and rules for sorting by a specific
  # attribute.
  class SortAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to sort by.
    member name : ::String, "Name", required: true

    # **Required.**
    # The sort order for the attribute (ascending or descending).
    member order : (AWS::CustomerProfiles::SegmentSortOrder | ::String), "Order", converter: AWS::CustomerProfiles::Converters::SegmentSortOrder, required: true

    # The data type of the sort attribute (e.g., string, number, date).
    member data_type : (AWS::CustomerProfiles::SegmentSortDataType | ::String), "DataType", converter: AWS::CustomerProfiles::Converters::SegmentSortDataType

    # The type of attribute (e.g., profile, calculated).
    member type_ : (AWS::CustomerProfiles::SortAttributeType | ::String), "Type", default: AWS::CustomerProfiles::SortAttributeType::Profile, converter: AWS::CustomerProfiles::Converters::SortAttributeType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SortAttributeType, SortAttributeType,
    {Profile, "PROFILE", ""},
    {Calculated, "CALCULATED", ""},
  )

  # Specifies the information that is required to query a particular Amazon
  # AppFlow connector. Customer Profiles supports Salesforce, Zendesk,
  # Marketo, ServiceNow and Amazon S3.
  class SourceConnectorProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The properties that are applied when Marketo is being used as a
    # source.
    member marketo : AWS::CustomerProfiles::MarketoSourceProperties, "Marketo"

    # The properties that are applied when Amazon S3 is being used as the
    # flow source.
    member s3 : AWS::CustomerProfiles::S3SourceProperties, "S3"

    # The properties that are applied when Salesforce is being used as a
    # source.
    member salesforce : AWS::CustomerProfiles::SalesforceSourceProperties, "Salesforce"

    # The properties that are applied when ServiceNow is being used as a
    # source.
    member service_now : AWS::CustomerProfiles::ServiceNowSourceProperties, "ServiceNow"

    # The properties that are applied when using Zendesk as a flow source.
    member zendesk : AWS::CustomerProfiles::ZendeskSourceProperties, "Zendesk"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SourceConnectorType, SourceConnectorType,
    {Salesforce, "Salesforce", ""},
    {Marketo, "Marketo", ""},
    {Zendesk, "Zendesk", ""},
    {Servicenow, "Servicenow", ""},
    {S3, "S3", ""},
  )

  # Contains information about the configuration of the source connector
  # used in the flow.
  class SourceFlowConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of connector, such as Salesforce, Marketo, and so on.
    member connector_type : (AWS::CustomerProfiles::SourceConnectorType | ::String), "ConnectorType", converter: AWS::CustomerProfiles::Converters::SourceConnectorType, required: true

    # **Required.**
    # Specifies the information that is required to query a particular
    # source connector.
    member source_connector_properties : AWS::CustomerProfiles::SourceConnectorProperties, "SourceConnectorProperties", required: true

    # The name of the AppFlow connector profile. This name must be unique
    # for each connector profile in the AWS account.
    member connector_profile_name : ::String, "ConnectorProfileName"

    # Defines the configuration for a scheduled incremental data pull. If a
    # valid configuration is provided, the fields specified in the
    # configuration are used when querying for the incremental data pull.
    member incremental_pull_config : AWS::CustomerProfiles::IncrementalPullConfig, "IncrementalPullConfig"

    define_shape_methods
  end

  # The source segments to build off of.
  class SourceSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique name of the segment definition.
    member segment_definition_name : ::String, "SegmentDefinitionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::StandardIdentifier, StandardIdentifier,
    {Profile, "PROFILE", ""},
    {Asset, "ASSET", ""},
    {Case, "CASE", ""},
    {Device, "DEVICE", ""},
    {WebAnalytics, "WEB_ANALYTICS", ""},
    {Order, "ORDER", ""},
    {CommunicationRecord, "COMMUNICATION_RECORD", ""},
    {AirPreference, "AIR_PREFERENCE", ""},
    {HotelPreference, "HOTEL_PREFERENCE", ""},
    {AirBooking, "AIR_BOOKING", ""},
    {AirSegment, "AIR_SEGMENT", ""},
    {HotelReservation, "HOTEL_RESERVATION", ""},
    {HotelStayRevenue, "HOTEL_STAY_REVENUE", ""},
    {Loyalty, "LOYALTY", ""},
    {LoyaltyTransaction, "LOYALTY_TRANSACTION", ""},
    {LoyaltyPromotion, "LOYALTY_PROMOTION", ""},
    {Unique, "UNIQUE", ""},
    {Secondary, "SECONDARY", ""},
    {LookupOnly, "LOOKUP_ONLY", ""},
    {NewOnly, "NEW_ONLY", ""},
  )

  class StartRecommenderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender to start.
    member recommender_name : ::String, "RecommenderName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderName"}

    define_shape_methods
  end

  class StartRecommenderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartUploadJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain containing the upload job to start.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the upload job to start.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class StartUploadJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Statistic, Statistic,
    {FirstOccurrence, "FIRST_OCCURRENCE", ""},
    {LastOccurrence, "LAST_OCCURRENCE", ""},
    {Count, "COUNT", ""},
    {Sum, "SUM", ""},
    {Minimum, "MINIMUM", ""},
    {Maximum, "MAXIMUM", ""},
    {Average, "AVERAGE", ""},
    {MaxOccurrence, "MAX_OCCURRENCE", ""},
    {RecentOccurrences, "RECENT_OCCURRENCES", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Status, Status,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Split, "SPLIT", ""},
    {Retry, "RETRY", ""},
    {Cancelled, "CANCELLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::StatusReason, StatusReason,
    {ValidationFailure, "VALIDATION_FAILURE", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  class StopRecommenderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender to stop.
    member recommender_name : ::String, "RecommenderName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderName"}

    define_shape_methods
  end

  class StopRecommenderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopUploadJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain containing the upload job to stop.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the upload job to stop.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class StopUploadJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::StringDimensionType, StringDimensionType,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
    {Contains, "CONTAINS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SubscriptionEvent, SubscriptionEvent,
    {Joined, "JOINED", ""},
    {Left, "LEFT", ""},
  )

  # Represents a single segment membership event.
  class SubscriptionEventItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId"

    # The timestamp of when the membership change was detected.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of event that triggered the membership change. The following
    # are valid values:
    #
    # - **LIVE**: Real-time event triggered by a profile or calculated
    #   attribute change (Classic segments only).
    # - **SCHEDULE**: Event generated during a scheduled execution.
    member event_type : (AWS::CustomerProfiles::SubscriptionEventType | ::String), "EventType", converter: AWS::CustomerProfiles::Converters::SubscriptionEventType

    # Whether the profile joined or left the segment. The following are
    # valid values:
    #
    # - **JOINED**: The profile joined the segment.
    # - **LEFT**: The profile left the segment.
    member event : (AWS::CustomerProfiles::SubscriptionEvent | ::String), "Event", converter: AWS::CustomerProfiles::Converters::SubscriptionEvent

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::SubscriptionEventType, SubscriptionEventType,
    {Live, "LIVE", ""},
    {Schedule, "SCHEDULE", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you're adding tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A class for modeling different type of tasks. Task implementation varies
  # based on the TaskType.
  class Task
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source fields to which a particular task is applied.
    member source_fields : ::Array(::String), "SourceFields", required: true

    # **Required.**
    # Specifies the particular task implementation that Amazon AppFlow
    # performs.
    member task_type : (AWS::CustomerProfiles::TaskType | ::String), "TaskType", converter: AWS::CustomerProfiles::Converters::TaskType, required: true

    # The operation to be performed on the provided source fields.
    member connector_operator : AWS::CustomerProfiles::ConnectorOperator, "ConnectorOperator"

    # A field in a destination connector, or a field value against which
    # Amazon AppFlow validates a source field.
    member destination_field : ::String, "DestinationField"

    # A map used to store task-related information. The service looks for
    # particular information based on the TaskType.
    member task_properties : ::Hash((AWS::CustomerProfiles::OperatorPropertiesKeys | ::String), ::String), "TaskProperties", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CustomerProfiles::OperatorPropertiesKeys, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::TaskType, TaskType,
    {Arithmetic, "Arithmetic", ""},
    {Filter, "Filter", ""},
    {Map, "Map", ""},
    {Mask, "Mask", ""},
    {Merge, "Merge", ""},
    {Truncate, "Truncate", ""},
    {Validate, "Validate", ""},
  )

  # The threshold for the calculated attribute.
  class Threshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the threshold.
    member value : ::String, "Value", required: true

    # **Required.**
    # The operator of the threshold.
    member operator : (AWS::CustomerProfiles::Operator | ::String), "Operator", converter: AWS::CustomerProfiles::Converters::Operator, required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You exceeded the maximum number of requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::TrainingMetricName, TrainingMetricName,
    {Hit, "hit", ""},
    {Coverage, "coverage", ""},
    {Recall, "recall", ""},
    {Popularity, "popularity", ""},
    {Freshness, "freshness", ""},
    {Similarity, "similarity", ""},
    {MeanReciprocalRankAt25, "mean_reciprocal_rank_at_25", ""},
    {NormalizedDiscountedCumulativeGainAt5, "normalized_discounted_cumulative_gain_at_5", ""},
    {NormalizedDiscountedCumulativeGainAt10, "normalized_discounted_cumulative_gain_at_10", ""},
    {NormalizedDiscountedCumulativeGainAt25, "normalized_discounted_cumulative_gain_at_25", ""},
    {PrecisionAt5, "precision_at_5", ""},
    {PrecisionAt10, "precision_at_10", ""},
    {PrecisionAt25, "precision_at_25", ""},
  )

  # Contains metrics and performance indicators from the training of a
  # recommender model.
  class TrainingMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when these training metrics were recorded.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter

    # A collection of performance metrics and statistics from the training
    # process.
    member metrics : ::Hash((AWS::CustomerProfiles::TrainingMetricName | ::String), ::Float64), "Metrics", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CustomerProfiles::TrainingMetricName, AWS::JSON::Float64Converter)

    # The name of the recommender version that produced these training
    # metrics.
    member recommender_version_name : ::String, "RecommenderVersionName"

    define_shape_methods
  end

  # The trigger settings that determine how and when Amazon AppFlow runs the
  # specified flow.
  class TriggerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of flow trigger. It can be OnDemand, Scheduled, or
    # Event.
    member trigger_type : (AWS::CustomerProfiles::TriggerType | ::String), "TriggerType", converter: AWS::CustomerProfiles::Converters::TriggerType, required: true

    # Specifies the configuration details of a schedule-triggered flow that
    # you define. Currently, these settings only apply to the Scheduled
    # trigger type.
    member trigger_properties : AWS::CustomerProfiles::TriggerProperties, "TriggerProperties"

    define_shape_methods
  end

  # Specifies the configuration details that control the trigger for a flow.
  # Currently, these settings only apply to the Scheduled trigger type.
  class TriggerProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the configuration details of a schedule-triggered flow that
    # you define.
    member scheduled : AWS::CustomerProfiles::ScheduledTriggerProperties, "Scheduled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::TriggerType, TriggerType,
    {Scheduled, "Scheduled", ""},
    {Event, "Event", ""},
    {Ondemand, "OnDemand", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Type, Type,
    {All, "ALL", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::Unit, Unit,
    {Days, "DAYS", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource from which you are removing tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Updates associated with the address properties of a customer profile.
  class UpdateAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first line of a customer address.
    member address1 : ::String, "Address1"

    # The second line of a customer address.
    member address2 : ::String, "Address2"

    # The third line of a customer address.
    member address3 : ::String, "Address3"

    # The fourth line of a customer address.
    member address4 : ::String, "Address4"

    # The city in which a customer lives.
    member city : ::String, "City"

    # The county in which a customer lives.
    member county : ::String, "County"

    # The state in which a customer lives.
    member state : ::String, "State"

    # The province in which a customer lives.
    member province : ::String, "Province"

    # The country in which a customer lives.
    member country : ::String, "Country"

    # The postal code of a customer address.
    member postal_code : ::String, "PostalCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address1="
      io << "[REDACTED]"
      io << ", address2="
      io << "[REDACTED]"
      io << ", address3="
      io << "[REDACTED]"
      io << ", address4="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", county="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", province="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCalculatedAttributeDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatedAttributeName"}

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # The description of the calculated attribute.
    member description : ::String, "Description"

    # The conditions including range, object count, and threshold for the
    # calculated attribute.
    member conditions : AWS::CustomerProfiles::Conditions, "Conditions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", conditions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCalculatedAttributeDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the calculated attribute.
    member calculated_attribute_name : ::String, "CalculatedAttributeName"

    # The display name of the calculated attribute.
    member display_name : ::String, "DisplayName"

    # The description of the calculated attribute.
    member description : ::String, "Description"

    # The timestamp of when the calculated attribute definition was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the calculated attribute definition was most
    # recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The aggregation operation to perform for the calculated attribute.
    member statistic : (AWS::CustomerProfiles::Statistic | ::String), "Statistic", converter: AWS::CustomerProfiles::Converters::Statistic

    # The conditions including range, object count, and threshold for the
    # calculated attribute.
    member conditions : AWS::CustomerProfiles::Conditions, "Conditions"

    # The mathematical expression and a list of attribute items specified in
    # that expression.
    member attribute_details : AWS::CustomerProfiles::AttributeDetails, "AttributeDetails"

    # Whether historical data ingested before the Calculated Attribute was
    # created should be included in calculations.
    member use_historical_data : ::Bool, "UseHistoricalData"

    # Status of the Calculated Attribute creation (whether all historical
    # data has been indexed.)
    member status : (AWS::CustomerProfiles::ReadinessStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::ReadinessStatus

    # Information indicating if the Calculated Attribute is ready for use by
    # confirming all historical data has been processed and reflected.
    member readiness : AWS::CustomerProfiles::Readiness, "Readiness"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculated_attribute_name="
      @calculated_attribute_name.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", statistic="
      io << "[REDACTED]"
      io << ", conditions="
      io << "[REDACTED]"
      io << ", attribute_details="
      io << "[REDACTED]"
      io << ", use_historical_data="
      @use_historical_data.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", readiness="
      @readiness.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class UpdateDomainLayoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "LayoutDefinitionName"}

    # The description of the layout
    member description : ::String, "Description"

    # The display name of the layout
    member display_name : ::String, "DisplayName"

    # If set to true for a layout, this layout will be used by default to
    # view data. If set to false, then the layout will not be used by
    # default, but it can be used to view data by explicitly selecting it in
    # the console.
    member is_default : ::Bool, "IsDefault"

    # The type of layout that can be used to view data under a Customer
    # Profiles domain.
    member layout_type : (AWS::CustomerProfiles::LayoutType | ::String), "LayoutType", converter: AWS::CustomerProfiles::Converters::LayoutType

    # A customizable layout that can be used to view data under a Customer
    # Profiles domain.
    member layout : ::String, "Layout"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", layout_definition_name="
      @layout_definition_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", layout_type="
      @layout_type.inspect(io)
      io << ", layout="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateDomainLayoutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the layout.
    member layout_definition_name : ::String, "LayoutDefinitionName"

    # The description of the layout
    member description : ::String, "Description"

    # The display name of the layout
    member display_name : ::String, "DisplayName"

    # If set to true for a layout, this layout will be used by default to
    # view data. If set to false, then the layout will not be used by
    # default, but it can be used to view data by explicitly selecting it in
    # the console.
    member is_default : ::Bool, "IsDefault", default: false

    # The type of layout that can be used to view data under a Customer
    # Profiles domain.
    member layout_type : (AWS::CustomerProfiles::LayoutType | ::String), "LayoutType", converter: AWS::CustomerProfiles::Converters::LayoutType

    # A customizable layout that can be used to view data under a Customer
    # Profiles domain.
    member layout : ::String, "Layout"

    # The version used to create layout.
    member version : ::String, "Version"

    # The timestamp of when the layout was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the layout was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " layout_definition_name="
      @layout_definition_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", is_default="
      @is_default.inspect(io)
      io << ", layout_type="
      @layout_type.inspect(io)
      io << ", layout="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class UpdateDomainReplicaDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The replica Region of the definition to update.
    member region : ::String, "Region", ignore_serialize: true, required: true, http: {location: :label, wire: "Region"}

    # **Required.**
    # The URL of the SQS dead letter queue in the replica Region, which is
    # used for reporting errors associated with ingesting data from third
    # party applications. To remove the dead letter queue, specify an empty
    # string.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl", required: true

    define_shape_methods
  end

  class UpdateDomainReplicaDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated replica definition.
    member domain_replica_definition : AWS::CustomerProfiles::DomainReplicaDefinition, "DomainReplicaDefinition", required: true

    define_shape_methods
  end

  class UpdateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The default number of days until the data within the domain expires.
    member default_expiration_days : ::Int32, "DefaultExpirationDays"

    # The default encryption key, which is an AWS managed key, is used when
    # no specific type of encryption key is specified. It is used to encrypt
    # all data before it is placed in permanent or semi-permanent storage.
    # If specified as an empty string, it will clear any existing value.
    member default_encryption_key : ::String, "DefaultEncryptionKey"

    # The URL of the SQS dead letter queue, which is used for reporting
    # errors associated with ingesting data from third party applications.
    # If specified as an empty string, it will clear any existing value. You
    # must set up a policy on the DeadLetterQueue for the SendMessage
    # operation to enable Amazon Connect Customer Profiles to send messages
    # to the DeadLetterQueue.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    # The process of matching duplicate profiles. If `Matching` = `true`,
    # Amazon Connect Customer Profiles starts a weekly batch process called
    # Identity Resolution Job. If you do not specify a date and time for
    # Identity Resolution Job to run, by default it runs every Saturday at
    # 12AM UTC to detect duplicate profiles in your domains.
    #
    # After the Identity Resolution Job completes, use the
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html)
    # API to return and review the results. Or, if you have configured
    # `ExportingConfig` in the `MatchingRequest`, you can download the
    # results from S3.
    member matching : AWS::CustomerProfiles::MatchingRequest, "Matching"

    # The process of matching duplicate profiles using the rule-Based
    # matching. If `RuleBasedMatching` = true, Connect Customer Customer
    # Profiles will start to match and merge your profiles according to your
    # configuration in the `RuleBasedMatchingRequest`. You can use the
    # `ListRuleBasedMatches` and `GetSimilarProfiles` API to return and
    # review the results. Also, if you have configured `ExportingConfig` in
    # the `RuleBasedMatchingRequest`, you can download the results from S3.
    member rule_based_matching : AWS::CustomerProfiles::RuleBasedMatchingRequest, "RuleBasedMatching"

    # Set to true to enabled data store for this domain.
    member data_store : AWS::CustomerProfiles::DataStoreRequest, "DataStore"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class UpdateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the domain was most recently edited.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default number of days until the data within the domain expires.
    member default_expiration_days : ::Int32, "DefaultExpirationDays"

    # The default encryption key, which is an AWS managed key, is used when
    # no specific type of encryption key is specified. It is used to encrypt
    # all data before it is placed in permanent or semi-permanent storage.
    member default_encryption_key : ::String, "DefaultEncryptionKey"

    # The URL of the SQS dead letter queue, which is used for reporting
    # errors associated with ingesting data from third party applications.
    member dead_letter_queue_url : ::String, "DeadLetterQueueUrl"

    # The process of matching duplicate profiles. If `Matching` = `true`,
    # Amazon Connect Customer Profiles starts a weekly batch process called
    # Identity Resolution Job. If you do not specify a date and time for
    # Identity Resolution Job to run, by default it runs every Saturday at
    # 12AM UTC to detect duplicate profiles in your domains.
    #
    # After the Identity Resolution Job completes, use the
    # [GetMatches](https://docs.aws.amazon.com/customerprofiles/latest/APIReference/API_GetMatches.html)
    # API to return and review the results. Or, if you have configured
    # `ExportingConfig` in the `MatchingRequest`, you can download the
    # results from S3.
    member matching : AWS::CustomerProfiles::MatchingResponse, "Matching"

    # The process of matching duplicate profiles using the rule-Based
    # matching. If `RuleBasedMatching` = true, Connect Customer Customer
    # Profiles will start to match and merge your profiles according to your
    # configuration in the `RuleBasedMatchingRequest`. You can use the
    # `ListRuleBasedMatches` and `GetSimilarProfiles` API to return and
    # review the results. Also, if you have configured `ExportingConfig` in
    # the `RuleBasedMatchingRequest`, you can download the results from S3.
    member rule_based_matching : AWS::CustomerProfiles::RuleBasedMatchingResponse, "RuleBasedMatching"

    # The data store.
    member data_store : AWS::CustomerProfiles::DataStoreResponse, "DataStore"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class UpdateEventTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventTriggerName"}

    # The unique name of the object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The description of the event trigger.
    member description : ::String, "Description"

    # A list of conditions that determine when an event should trigger the
    # destination.
    member event_trigger_conditions : ::Array(AWS::CustomerProfiles::EventTriggerCondition), "EventTriggerConditions"

    # The destination is triggered only for profiles that meet the criteria
    # of a segment definition.
    member segment_filter : ::String, "SegmentFilter"

    # Defines a filter on the intents of a profile. When set, the
    # destination is triggered only if the event trigger conditions are met
    # and the profile's intents also meet this filter. The intent types used
    # in the filter must be enabled in the intent definition of the domain.
    member intent_filter_definition : AWS::CustomerProfiles::IntentFilterDefinition, "IntentFilterDefinition"

    # Defines limits controlling whether an event triggers the destination,
    # based on ingestion latency and the number of invocations per profile
    # over specific time periods.
    member event_trigger_limits : AWS::CustomerProfiles::EventTriggerLimits, "EventTriggerLimits"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", event_trigger_name="
      @event_trigger_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", event_trigger_conditions="
      io << "[REDACTED]"
      io << ", segment_filter="
      @segment_filter.inspect(io)
      io << ", intent_filter_definition="
      @intent_filter_definition.inspect(io)
      io << ", event_trigger_limits="
      @event_trigger_limits.inspect(io)
      io << ">"
    end
  end

  class UpdateEventTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the event trigger.
    member event_trigger_name : ::String, "EventTriggerName"

    # The unique name of the object type.
    member object_type_name : ::String, "ObjectTypeName"

    # The description of the event trigger.
    member description : ::String, "Description"

    # A list of conditions that determine when an event should trigger the
    # destination.
    member event_trigger_conditions : ::Array(AWS::CustomerProfiles::EventTriggerCondition), "EventTriggerConditions"

    # The destination is triggered only for profiles that meet the criteria
    # of a segment definition.
    member segment_filter : ::String, "SegmentFilter"

    # The filter on the intents of a profile. The destination is triggered
    # only for profiles whose intents meet this filter.
    member intent_filter_definition : AWS::CustomerProfiles::IntentFilterDefinition, "IntentFilterDefinition"

    # Defines limits controlling whether an event triggers the destination,
    # based on ingestion latency and the number of invocations per profile
    # over specific time periods.
    member event_trigger_limits : AWS::CustomerProfiles::EventTriggerLimits, "EventTriggerLimits"

    # The timestamp of when the event trigger was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the event trigger was most recently updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An array of key-value pairs to apply to this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_trigger_name="
      @event_trigger_name.inspect(io)
      io << ", object_type_name="
      @object_type_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", event_trigger_conditions="
      io << "[REDACTED]"
      io << ", segment_filter="
      @segment_filter.inspect(io)
      io << ", intent_filter_definition="
      @intent_filter_definition.inspect(io)
      io << ", event_trigger_limits="
      @event_trigger_limits.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class UpdateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    # Any additional information relevant to the customer’s profile.
    member additional_information : ::String, "AdditionalInformation"

    # An account number that you have assigned to the customer.
    member account_number : ::String, "AccountNumber"

    # The type of profile used to describe the customer.
    member party_type : (AWS::CustomerProfiles::PartyType | ::String), "PartyType", converter: AWS::CustomerProfiles::Converters::PartyType

    # The name of the customer’s business.
    member business_name : ::String, "BusinessName"

    # The customer’s first name.
    member first_name : ::String, "FirstName"

    # The customer’s middle name.
    member middle_name : ::String, "MiddleName"

    # The customer’s last name.
    member last_name : ::String, "LastName"

    # The customer’s birth date.
    member birth_date : ::String, "BirthDate"

    # The gender with which the customer identifies.
    member gender : (AWS::CustomerProfiles::Gender | ::String), "Gender", converter: AWS::CustomerProfiles::Converters::Gender

    # The customer’s phone number, which has not been specified as a
    # mobile, home, or business number.
    member phone_number : ::String, "PhoneNumber"

    # The customer’s mobile phone number.
    member mobile_phone_number : ::String, "MobilePhoneNumber"

    # The customer’s home phone number.
    member home_phone_number : ::String, "HomePhoneNumber"

    # The customer’s business phone number.
    member business_phone_number : ::String, "BusinessPhoneNumber"

    # The customer’s email address, which has not been specified as a
    # personal or business address.
    member email_address : ::String, "EmailAddress"

    # The customer’s personal email address.
    member personal_email_address : ::String, "PersonalEmailAddress"

    # The customer’s business email address.
    member business_email_address : ::String, "BusinessEmailAddress"

    # A generic address associated with the customer that is not mailing,
    # shipping, or billing.
    member address : AWS::CustomerProfiles::UpdateAddress, "Address"

    # The customer’s shipping address.
    member shipping_address : AWS::CustomerProfiles::UpdateAddress, "ShippingAddress"

    # The customer’s mailing address.
    member mailing_address : AWS::CustomerProfiles::UpdateAddress, "MailingAddress"

    # The customer’s billing address.
    member billing_address : AWS::CustomerProfiles::UpdateAddress, "BillingAddress"

    # A key value pair of attributes of a customer profile.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # An alternative to `PartyType` which accepts any string as input.
    member party_type_string : ::String, "PartyTypeString"

    # An alternative to `Gender` which accepts any string as input.
    member gender_string : ::String, "GenderString"

    # Determines the type of the profile.
    member profile_type : (AWS::CustomerProfiles::ProfileType | ::String), "ProfileType", converter: AWS::CustomerProfiles::Converters::ProfileType

    # Object that defines users preferred methods of engagement.
    member engagement_preferences : AWS::CustomerProfiles::EngagementPreferences, "EngagementPreferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", profile_id="
      @profile_id.inspect(io)
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", account_number="
      io << "[REDACTED]"
      io << ", party_type="
      io << "[REDACTED]"
      io << ", business_name="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", middle_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", birth_date="
      io << "[REDACTED]"
      io << ", gender="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", mobile_phone_number="
      io << "[REDACTED]"
      io << ", home_phone_number="
      io << "[REDACTED]"
      io << ", business_phone_number="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", personal_email_address="
      io << "[REDACTED]"
      io << ", business_email_address="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", shipping_address="
      io << "[REDACTED]"
      io << ", mailing_address="
      io << "[REDACTED]"
      io << ", billing_address="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", party_type_string="
      io << "[REDACTED]"
      io << ", gender_string="
      io << "[REDACTED]"
      io << ", profile_type="
      io << "[REDACTED]"
      io << ", engagement_preferences="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of a customer profile.
    member profile_id : ::String, "ProfileId", required: true

    define_shape_methods
  end

  class UpdateRecommenderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the recommender to update.
    member recommender_name : ::String, "RecommenderName", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderName"}

    # The new description to assign to the recommender.
    member description : ::String, "Description"

    # The new configuration settings to apply to the recommender, including
    # updated parameters and settings that define its behavior.
    member recommender_config : AWS::CustomerProfiles::RecommenderConfig, "RecommenderConfig"

    # The name of a specific recommender version to activate as part of this
    # update (for example, to roll back to a previously trained version).
    member recommender_version_name : ::String, "RecommenderVersionName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", recommender_name="
      @recommender_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", recommender_config="
      @recommender_config.inspect(io)
      io << ", recommender_version_name="
      @recommender_version_name.inspect(io)
      io << ">"
    end
  end

  class UpdateRecommenderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recommender that was updated.
    member recommender_name : ::String, "RecommenderName", required: true

    define_shape_methods
  end

  # The configuration of the `UPGRADE_UPSELL_PROPENSITY` intent type.
  class UpgradeUpsellPropensityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the intent type is enabled.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # The summary information for an individual upload job.
  class UploadJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the upload job.
    member job_id : ::String, "JobId"

    # The name of the upload job.
    member display_name : ::String, "DisplayName"

    # The current status of the upload job.
    member status : (AWS::CustomerProfiles::UploadJobStatus | ::String), "Status", converter: AWS::CustomerProfiles::Converters::UploadJobStatus

    # The reason for the current status of the upload job.
    member status_reason : (AWS::CustomerProfiles::StatusReason | ::String), "StatusReason", converter: AWS::CustomerProfiles::Converters::StatusReason

    # The timestamp when the upload job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the upload job was completed.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The expiry duration for the profiles ingested with the upload job.
    member data_expiry : ::Int32, "DataExpiry"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::UploadJobStatus, UploadJobStatus,
    {Created, "CREATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {PartiallySucceeded, "PARTIALLY_SUCCEEDED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # A structure letting customers specify a relative time window over which
  # over which data is included in the Calculated Attribute. Use positive
  # numbers to indicate that the endpoint is in the past, and negative
  # numbers to indicate it is in the future. ValueRange overrides Value.
  class ValueRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time of when to include objects. Use positive numbers to
    # indicate that the starting point is in the past, and negative numbers
    # to indicate it is in the future.
    member start : ::Int32, "Start", required: true

    # **Required.**
    # The end time of when to include objects. Use positive numbers to
    # indicate that the starting point is in the past, and negative numbers
    # to indicate it is in the future.
    member end_ : ::Int32, "End", required: true

    define_shape_methods
  end

  # The configuration of the `WEB_SESSION_SUMMARY` intent type.
  class WebSessionSummaryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the intent type is enabled.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # Structure to hold workflow attributes.
  class WorkflowAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Workflow attributes specific to `APPFLOW_INTEGRATION` workflow.
    member appflow_integration : AWS::CustomerProfiles::AppflowIntegrationWorkflowAttributes, "AppflowIntegration"

    define_shape_methods
  end

  # Generic object containing workflow execution metrics.
  class WorkflowMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Workflow execution metrics for `APPFLOW_INTEGRATION` workflow.
    member appflow_integration : AWS::CustomerProfiles::AppflowIntegrationWorkflowMetrics, "AppflowIntegration"

    define_shape_methods
  end

  # List containing steps in workflow.
  class WorkflowStepItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Workflow step information specific to `APPFLOW_INTEGRATION` workflow.
    member appflow_integration : AWS::CustomerProfiles::AppflowIntegrationWorkflowStep, "AppflowIntegration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::WorkflowType, WorkflowType,
    {AppflowIntegration, "APPFLOW_INTEGRATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::ZendeskConnectorOperator, ZendeskConnectorOperator,
    {Projection, "PROJECTION", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The properties that are applied when using Zendesk as a flow source.
  class ZendeskSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Zendesk flow source.
    member object : ::String, "Object", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CustomerProfiles::LogicalOperator, LogicalOperator,
    {And, "AND", ""},
    {Or, "OR", ""},
  )
end
