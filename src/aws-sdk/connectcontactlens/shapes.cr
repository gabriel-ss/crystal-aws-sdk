require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectContactLens
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Information about the automated interaction summary. This summary
  # describes the self-service part of the contact, such as the customer's
  # interaction with an interactive voice response (IVR) system, before the
  # contact reaches an agent.
  class AutomatedInteractionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the summary.
    member content : ::String, "Content"

    # **Required.**
    # Whether the summary was successfully COMPLETED or FAILED to be
    # generated.
    member status : (AWS::ConnectContactLens::AutomatedInteractionSummaryStatus | ::String), "Status", converter: AWS::ConnectContactLens::Converters::AutomatedInteractionSummaryStatus, required: true

    # If the summary failed to be generated, one of the following failure
    # codes occurs:
    #
    # - `QUOTA_EXCEEDED`: The number of concurrent analytics jobs reached
    #   your service quota.
    # - `INSUFFICIENT_CONVERSATION_CONTENT`: The automated interaction did
    #   not have enough content to generate a summary.
    # - `FAILED_SAFETY_GUIDELINES`: The generated summary cannot be provided
    #   because it failed to meet system safety guidelines.
    # - `INVALID_ANALYSIS_CONFIGURATION`: This code occurs when, for
    #   example, you're using a
    #   [language](https://docs.aws.amazon.com/connect/latest/adminguide/supported-languages.html#supported-languages-contact-lens)
    #   that isn't supported by generative AI-powered summaries.
    # - `INTERNAL_ERROR`: Internal system error.
    # - `CRIS_ONLY_FEATURE`: The summary requires cross-Region inference,
    #   which is not enabled for your instance.
    member failure_code : (AWS::ConnectContactLens::AutomatedInteractionSummaryFailureCode | ::String), "FailureCode", converter: AWS::ConnectContactLens::Converters::AutomatedInteractionSummaryFailureCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::AutomatedInteractionSummaryFailureCode, AutomatedInteractionSummaryFailureCode,
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {InsufficientConversationContent, "INSUFFICIENT_CONVERSATION_CONTENT", ""},
    {FailedSafetyGuidelines, "FAILED_SAFETY_GUIDELINES", ""},
    {InvalidAnalysisConfiguration, "INVALID_ANALYSIS_CONFIGURATION", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {CrisOnlyFeature, "CRIS_ONLY_FEATURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::AutomatedInteractionSummaryStatus, AutomatedInteractionSummaryStatus,
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Provides the category rules that are used to automatically categorize
  # contacts based on uttered keywords and phrases.
  class Categories
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category rules that have been matched in the analyzed segment.
    member matched_categories : ::Array(::String), "MatchedCategories", required: true

    # **Required.**
    # The category rule that was matched and when it occurred in the
    # transcript.
    member matched_details : ::Hash(::String, AWS::ConnectContactLens::CategoryDetails), "MatchedDetails", required: true

    # The stage of the contact in which the categories matched. The value is
    # one of the following:
    #
    # - `AGENT_INTERACTION`: The part of the contact after an agent joins
    #   and before the contact disconnects or the agent starts after contact
    #   work (ACW).
    # - `AFTER_CONTACT_WORK`: After contact work (ACW), after the
    #   conversation with the agent ends.
    member interaction_stage : (AWS::ConnectContactLens::InteractionStage | ::String), "InteractionStage", converter: AWS::ConnectContactLens::Converters::InteractionStage

    define_shape_methods
  end

  # A list of tag conditions that the filter evaluates together using AND
  # logic. A category segment matches only when the tags on its rule satisfy
  # every tag condition in the list.
  class CategoriesAttributeAndCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of tag conditions. All of the tag conditions must be met for
    # the condition to match.
    member tag_conditions : ::Array(AWS::ConnectContactLens::TagCondition), "TagConditions"

    define_shape_methods
  end

  # A filter that matches category segments based on the tags assigned to
  # the rules that create the categories. Provide exactly one of
  # `OrConditions`, `AndCondition`, or `TagCondition`.
  class CategoriesAttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of conditions that the filter evaluates using OR logic. A
    # category segment matches when at least one of the conditions in the
    # list is met.
    member or_conditions : ::Array(AWS::ConnectContactLens::CategoriesAttributeAndCondition), "OrConditions"

    # A condition that the filter evaluates using AND logic. A category
    # segment matches only when all of the tag conditions in the condition
    # are met.
    member and_condition : AWS::ConnectContactLens::CategoriesAttributeAndCondition, "AndCondition"

    # A single tag condition that a category segment must match. The
    # category's rule must have the specified tag.
    member tag_condition : AWS::ConnectContactLens::TagCondition, "TagCondition"

    define_shape_methods
  end

  # Provides information about the category rule that was matched.
  class CategoryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The section of audio where the category rule was detected.
    member points_of_interest : ::Array(AWS::ConnectContactLens::PointOfInterest), "PointsOfInterest", required: true

    # The unique identifier of the rule that created the matched category.
    member rule_id : ::String, "RuleId"

    define_shape_methods
  end

  # For characters that were detected as issues, where they occur in the
  # transcript.
  class CharacterOffsets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning of the issue.
    member begin_offset_char : ::Int32, "BeginOffsetChar", required: true

    # **Required.**
    # The end of the issue.
    member end_offset_char : ::Int32, "EndOffsetChar", required: true

    define_shape_methods
  end

  # Segment containing information extracted from the conversation. Each
  # segment represents the results for a single extraction definition.
  class ExtractedInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the extraction definition that produced this result.
    member extraction_definition_id : ::String, "ExtractionDefinitionId", required: true

    # **Required.**
    # The name of the extraction definition that produced this result.
    member extraction_definition_name : ::String, "ExtractionDefinitionName", required: true

    # The display label of the extraction definition that produced this
    # result.
    member extraction_definition_display_label : ::String, "ExtractionDefinitionDisplayLabel"

    # The list of values extracted from the conversation for this extraction
    # definition. This field is empty when a `FailureCode` is present.
    member extracted_values : ::Array(AWS::ConnectContactLens::ExtractedInformationValue), "ExtractedValues"

    # If the information failed to be extracted, one of the following
    # failure codes occurs:
    #
    # - `QUOTA_EXCEEDED`: The number of concurrent analytics jobs reached
    #   your service quota.
    # - `INSUFFICIENT_CONVERSATION_CONTENT`: Information extraction requires
    #   a conversation with at least one turn from each participant.
    # - `FAILED_SAFETY_GUIDELINES`: The extracted information cannot be
    #   provided because it failed to meet system safety guidelines.
    # - `INTERNAL_ERROR`: Internal system error.
    # - `MAX_PACKAGE_FEATURE_ONLY`: Information extraction is only available
    #   in Amazon Connect Customer instances.
    member failure_code : (AWS::ConnectContactLens::ExtractedInformationFailureCode | ::String), "FailureCode", converter: AWS::ConnectContactLens::Converters::ExtractedInformationFailureCode

    # The stage of the contact from which the information was extracted. For
    # extracted information, the value is `AGENT_INTERACTION`: the part of
    # the contact after an agent joins and before the contact disconnects or
    # the agent starts after contact work (ACW).
    member interaction_stage : (AWS::ConnectContactLens::InteractionStage | ::String), "InteractionStage", converter: AWS::ConnectContactLens::Converters::InteractionStage

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::ExtractedInformationFailureCode, ExtractedInformationFailureCode,
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {InsufficientConversationContent, "INSUFFICIENT_CONVERSATION_CONTENT", ""},
    {FailedSafetyGuidelines, "FAILED_SAFETY_GUIDELINES", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {MaxPackageFeatureOnly, "MAX_PACKAGE_FEATURE_ONLY", ""},
  )

  # An individual value extracted from the conversation, including its
  # content and the locations where it was found.
  class ExtractedInformationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text content of the extracted value.
    member content : ::String, "Content", required: true

    # **Required.**
    # The sections in the conversation that indicate where the extracted
    # value was found.
    member points_of_interest : ::Array(AWS::ConnectContactLens::PointOfInterest), "PointsOfInterest", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::InputType, InputType,
    {Dtmf, "DTMF", ""},
    {Voice, "VOICE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::InteractionStage, InteractionStage,
    {AutomatedInteraction, "AUTOMATED_INTERACTION", ""},
    {AgentInteraction, "AGENT_INTERACTION", ""},
    {AfterContactWork, "AFTER_CONTACT_WORK", ""},
  )

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Request processing failed due to an error or failure with the service.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is not valid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Potential issues that are detected based on an artificial intelligence
  # analysis of each turn in the conversation.
  class IssueDetected
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The offset for when the issue was detected in the segment.
    member character_offsets : AWS::ConnectContactLens::CharacterOffsets, "CharacterOffsets", required: true

    define_shape_methods
  end

  class ListRealtimeContactAnalysisSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Connect instance.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The identifier of the contact.
    member contact_id : ::String, "ContactId", required: true

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # A filter that limits the category segments returned by the operation.
    # When provided, use `CategoriesAttributeFilter` to return only the
    # category segments whose rules have tags that match the filter. This
    # enforces tag-based access control on the categories that the caller
    # can view.
    member list_filter : AWS::ConnectContactLens::RealTimeContactAnalysisSegmentsFilter, "ListFilter"

    define_shape_methods
  end

  class ListRealtimeContactAnalysisSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An analyzed transcript or category.
    member segments : ::Array(AWS::ConnectContactLens::RealtimeContactAnalysisSegment), "Segments", required: true

    # If there are additional results, this is the token for the next set of
    # results. If response includes `nextToken` there are two possible
    # scenarios:
    #
    # - There are more segments so another call is required to get them.
    # - There are no more segments at this time, but more may be available
    #   later (real-time analysis is in progress) so the client should call
    #   the operation again to get new segments.
    #
    # If response does not include `nextToken`, the analysis is completed
    # (successfully or failed) and there are no more segments to retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The section of the contact audio where a match was detected.
  class PointOfInterest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning offset (in milliseconds) where the match was detected.
    member begin_offset_millis : ::Int32, "BeginOffsetMillis", required: true

    # **Required.**
    # The ending offset (in milliseconds) where the match was detected.
    member end_offset_millis : ::Int32, "EndOffsetMillis", required: true

    define_shape_methods
  end

  # Information about the post-contact summary.
  class PostContactSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the summary.
    member content : ::String, "Content"

    # **Required.**
    # Whether the summary was successfully COMPLETED or FAILED to be
    # generated.
    member status : (AWS::ConnectContactLens::PostContactSummaryStatus | ::String), "Status", converter: AWS::ConnectContactLens::Converters::PostContactSummaryStatus, required: true

    # If the summary failed to be generated, one of the following failure
    # codes occurs:
    #
    # - `QUOTA_EXCEEDED`: The number of concurrent analytics jobs reached
    #   your service quota.
    # - `INSUFFICIENT_CONVERSATION_CONTENT`: The conversation needs to have
    #   at least one turn from both the participants in order to generate
    #   the summary.
    # - `FAILED_SAFETY_GUIDELINES`: The generated summary cannot be provided
    #   because it failed to meet system safety guidelines.
    # - `INVALID_ANALYSIS_CONFIGURATION`: This code occurs when, for
    #   example, you're using a
    #   [language](https://docs.aws.amazon.com/connect/latest/adminguide/supported-languages.html#supported-languages-contact-lens)
    #   that isn't supported by generative AI-powered post-contact
    #   summaries.
    # - `INTERNAL_ERROR`: Internal system error.
    # - `CRIS_ONLY_FEATURE`: The summary requires cross-Region inference,
    #   which is not enabled for your instance.
    member failure_code : (AWS::ConnectContactLens::PostContactSummaryFailureCode | ::String), "FailureCode", converter: AWS::ConnectContactLens::Converters::PostContactSummaryFailureCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::PostContactSummaryFailureCode, PostContactSummaryFailureCode,
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {InsufficientConversationContent, "INSUFFICIENT_CONVERSATION_CONTENT", ""},
    {FailedSafetyGuidelines, "FAILED_SAFETY_GUIDELINES", ""},
    {InvalidAnalysisConfiguration, "INVALID_ANALYSIS_CONFIGURATION", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {CrisOnlyFeature, "CRIS_ONLY_FEATURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::PostContactSummaryStatus, PostContactSummaryStatus,
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # A filter that restricts the segments returned by
  # `ListRealtimeContactAnalysisSegments`. It supports filtering category
  # segments by the tags on the rules that create them, which enforces
  # tag-based access control on the categories a caller can view.
  class RealTimeContactAnalysisSegmentsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter applied to category segments based on the tags of the rules
    # that create the matched categories.
    member categories_attribute_filter : AWS::ConnectContactLens::CategoriesAttributeFilter, "CategoriesAttributeFilter"

    define_shape_methods
  end

  # An analyzed segment for a real-time analysis session.
  class RealtimeContactAnalysisSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The analyzed transcript.
    member transcript : AWS::ConnectContactLens::Transcript, "Transcript"

    # The matched category rules.
    member categories : AWS::ConnectContactLens::Categories, "Categories"

    # Information about the post-contact summary.
    member post_contact_summary : AWS::ConnectContactLens::PostContactSummary, "PostContactSummary"

    # The extracted information from the conversation.
    member extracted_information : AWS::ConnectContactLens::ExtractedInformation, "ExtractedInformation"

    # Information about the automated interaction summary. This summary
    # describes the self-service part of the contact, before the contact
    # reaches an agent.
    member automated_interaction_summary : AWS::ConnectContactLens::AutomatedInteractionSummary, "AutomatedInteractionSummary"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::SentimentValue, SentimentValue,
    {Positive, "POSITIVE", ""},
    {Neutral, "NEUTRAL", ""},
    {Negative, "NEGATIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectContactLens::TagComparisonType, TagComparisonType,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # A tag condition that consists of a tag key, a tag value, and a
  # comparison operator.
  class TagCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tag key in the tag condition.
    member tag_key : ::String, "TagKey"

    # The tag value in the tag condition.
    member tag_value : ::String, "TagValue"

    # The comparison operator for the tag condition. Valid values: `EQUALS`
    # | `NOT_EQUALS`.
    member comparison_type : (AWS::ConnectContactLens::TagComparisonType | ::String), "ComparisonType", converter: AWS::ConnectContactLens::Converters::TagComparisonType

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The throttling limit has been exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # A list of messages in the session.
  class Transcript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the transcript.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the participant. Valid values are CUSTOMER or AGENT.
    member participant_id : ::String, "ParticipantId", required: true

    # **Required.**
    # The role of participant. For example, is it a customer, agent, or
    # system.
    member participant_role : ::String, "ParticipantRole", required: true

    # **Required.**
    # The content of the transcript.
    member content : ::String, "Content", required: true

    # **Required.**
    # The beginning offset in the contact for this transcript.
    member begin_offset_millis : ::Int32, "BeginOffsetMillis", required: true

    # **Required.**
    # The end offset in the contact for this transcript.
    member end_offset_millis : ::Int32, "EndOffsetMillis", required: true

    # The sentiment detected for this piece of transcript.
    member sentiment : (AWS::ConnectContactLens::SentimentValue | ::String), "Sentiment", converter: AWS::ConnectContactLens::Converters::SentimentValue

    # List of positions where issues were detected on the transcript.
    member issues_detected : ::Array(AWS::ConnectContactLens::IssueDetected), "IssuesDetected"

    # The language code detected for this piece of transcript, for example,
    # `en-US`.
    member language_code : ::String, "LanguageCode"

    # The stage of the contact in which this piece of transcript occurred.
    # For transcripts, the value is one of the following:
    #
    # - `AUTOMATED_INTERACTION`: The self-service part of the contact, such
    #   as an interactive voice response (IVR) system, before an agent
    #   joins.
    # - `AGENT_INTERACTION`: The part of the contact after an agent joins
    #   and before the contact disconnects or the agent starts after contact
    #   work (ACW).
    member interaction_stage : (AWS::ConnectContactLens::InteractionStage | ::String), "InteractionStage", converter: AWS::ConnectContactLens::Converters::InteractionStage

    # How the customer provided this input. Valid values are `VOICE` and
    # `DTMF` (keypad entry).
    member input_type : (AWS::ConnectContactLens::InputType | ::String), "InputType", converter: AWS::ConnectContactLens::Converters::InputType

    define_shape_methods
  end
end
