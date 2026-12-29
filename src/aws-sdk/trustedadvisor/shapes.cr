require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::TrustedAdvisor
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that access has been denied due to insufficient access
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Summary of an AccountRecommendationLifecycle for an Organization
  # Recommendation
  class AccountRecommendationLifecycleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS account ID
    member account_id : ::String, "accountId"

    # The Recommendation ARN
    member account_recommendation_arn : ::String, "accountRecommendationArn"

    # The lifecycle stage from AWS Trusted Advisor Priority
    member lifecycle_stage : (AWS::TrustedAdvisor::RecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::RecommendationLifecycleStage

    # The person on whose behalf a Technical Account Manager (TAM) updated
    # the recommendation. This information is only available when a
    # Technical Account Manager takes an action on a recommendation managed
    # by AWS Trusted Advisor Priority
    member updated_on_behalf_of : ::String, "updatedOnBehalfOf"

    # The job title of the person on whose behalf a Technical Account
    # Manager (TAM) updated the recommendation. This information is only
    # available when a Technical Account Manager takes an action on a
    # recommendation managed by AWS Trusted Advisor Priority
    member updated_on_behalf_of_job_title : ::String, "updatedOnBehalfOfJobTitle"

    # Reason for the lifecycle stage change
    member update_reason : ::String, "updateReason"

    # Reason code for the lifecycle state change
    member update_reason_code : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStageReasonCode | ::String), "updateReasonCode", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStageReasonCode

    # When the Recommendation was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", account_recommendation_arn="
      @account_recommendation_arn.inspect(io)
      io << ", lifecycle_stage="
      @lifecycle_stage.inspect(io)
      io << ", updated_on_behalf_of="
      @updated_on_behalf_of.inspect(io)
      io << ", updated_on_behalf_of_job_title="
      @updated_on_behalf_of_job_title.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", update_reason_code="
      @update_reason_code.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ">"
    end
  end

  class BatchUpdateRecommendationResourceExclusionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of recommendation resource ARNs and exclusion status to update
    member recommendation_resource_exclusions : ::Array(AWS::TrustedAdvisor::RecommendationResourceExclusion), "recommendationResourceExclusions", required: true

    define_shape_methods
  end

  class BatchUpdateRecommendationResourceExclusionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of recommendation resource ARNs whose exclusion status failed
    # to update, if any
    member batch_update_recommendation_resource_exclusion_errors : ::Array(AWS::TrustedAdvisor::UpdateRecommendationResourceExclusionError), "batchUpdateRecommendationResourceExclusionErrors", required: true

    define_shape_methods
  end

  # A summary of an AWS Trusted Advisor Check
  class CheckSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the AWS Trusted Advisor Check
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the AWS Trusted Advisor Check
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the AWS Trusted Advisor Check
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the AWS Trusted Advisor Check is monitoring
    member description : ::String, "description", required: true

    # **Required.**
    # The Recommendation pillars that the AWS Trusted Advisor Check falls
    # under
    member pillars : ::Array((AWS::TrustedAdvisor::RecommendationPillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::TrustedAdvisor::Converters::RecommendationPillar), required: true

    # **Required.**
    # The AWS Services that the Check applies to
    member aws_services : ::Array(::String), "awsServices", required: true

    # **Required.**
    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, required: true

    # **Required.**
    # The column headings for the metadata returned in the resource
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # Indicates whether this check is supported by the
    # ListRecommendationsForResource API.
    member resource_arn_queryable : ::Bool, "resourceArnQueryable", default: false

    # The AWS resource types that this check evaluates (for example,
    # AWS::EC2::Instance).
    member aws_resource_types : ::Array(::String), "awsResourceTypes", default: ::Array(::String).new

    # The granularity level at which the check operates: resource, account,
    # or account_region.
    member check_granularity : ::String, "checkGranularity"

    # The recommendation identifier associated with the check.
    member recommendation_id : ::String, "recommendationId"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that the request was denied due to conflictions in state
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::ExclusionStatus, ExclusionStatus,
    {Excluded, "excluded", ""},
    {Included, "included", ""},
  )

  class GetOrganizationRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Recommendation identifier
    member organization_recommendation_identifier : ::String, "organizationRecommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "organizationRecommendationIdentifier"}

    define_shape_methods
  end

  class GetOrganizationRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Recommendation
    member organization_recommendation : AWS::TrustedAdvisor::OrganizationRecommendation, "organizationRecommendation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_recommendation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Recommendation identifier
    member recommendation_identifier : ::String, "recommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationIdentifier"}

    # The ISO 639-1 code for the language that you want your recommendations
    # to appear in.
    member language : (AWS::TrustedAdvisor::RecommendationLanguage | ::String), "language", converter: AWS::TrustedAdvisor::Converters::RecommendationLanguage, ignore_serialize: true, http: {location: :query, wire: "language"}

    define_shape_methods
  end

  class GetRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Recommendation
    member recommendation : AWS::TrustedAdvisor::Recommendation, "recommendation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception to notify that an unexpected internal error occurred during
  # processing of the request
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pillar of the check
    member pillar : (AWS::TrustedAdvisor::RecommendationPillar | ::String), "pillar", converter: AWS::TrustedAdvisor::Converters::RecommendationPillar, ignore_serialize: true, http: {location: :query, wire: "pillar"}

    # The aws service associated with the check
    member aws_service : ::String, "awsService", ignore_serialize: true, http: {location: :query, wire: "awsService"}

    # The source of the check
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, ignore_serialize: true, http: {location: :query, wire: "source"}

    # The ISO 639-1 code for the language that you want your checks to
    # appear in.
    member language : (AWS::TrustedAdvisor::RecommendationLanguage | ::String), "language", converter: AWS::TrustedAdvisor::Converters::RecommendationLanguage, ignore_serialize: true, http: {location: :query, wire: "language"}

    define_shape_methods
  end

  class ListChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Checks
    member check_summaries : ::Array(AWS::TrustedAdvisor::CheckSummary), "checkSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationRecommendationAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The Recommendation identifier
    member organization_recommendation_identifier : ::String, "organizationRecommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "organizationRecommendationIdentifier"}

    # An account affected by this organization recommendation
    member affected_account_id : ::String, "affectedAccountId", ignore_serialize: true, http: {location: :query, wire: "affectedAccountId"}

    define_shape_methods
  end

  class ListOrganizationRecommendationAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account recommendations lifecycles that are applicable to the
    # Recommendation
    member account_recommendation_lifecycle_summaries : ::Array(AWS::TrustedAdvisor::AccountRecommendationLifecycleSummary), "accountRecommendationLifecycleSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_recommendation_lifecycle_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListOrganizationRecommendationResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of the resource
    member status : (AWS::TrustedAdvisor::ResourceStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::ResourceStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The exclusion status of the resource
    member exclusion_status : (AWS::TrustedAdvisor::ExclusionStatus | ::String), "exclusionStatus", converter: AWS::TrustedAdvisor::Converters::ExclusionStatus, ignore_serialize: true, http: {location: :query, wire: "exclusionStatus"}

    # The AWS Region code of the resource
    member region_code : ::String, "regionCode", ignore_serialize: true, http: {location: :query, wire: "regionCode"}

    # **Required.**
    # The AWS Organization organization's Recommendation identifier
    member organization_recommendation_identifier : ::String, "organizationRecommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "organizationRecommendationIdentifier"}

    # An account affected by this organization recommendation
    member affected_account_id : ::String, "affectedAccountId", ignore_serialize: true, http: {location: :query, wire: "affectedAccountId"}

    define_shape_methods
  end

  class ListOrganizationRecommendationResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Recommendation Resources
    member organization_recommendation_resource_summaries : ::Array(AWS::TrustedAdvisor::OrganizationRecommendationResourceSummary), "organizationRecommendationResourceSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The type of the Recommendation
    member type_ : (AWS::TrustedAdvisor::RecommendationType | ::String), "type", converter: AWS::TrustedAdvisor::Converters::RecommendationType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The status of the Recommendation
    member status : (AWS::TrustedAdvisor::RecommendationStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::RecommendationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pillar of the Recommendation
    member pillar : (AWS::TrustedAdvisor::RecommendationPillar | ::String), "pillar", converter: AWS::TrustedAdvisor::Converters::RecommendationPillar, ignore_serialize: true, http: {location: :query, wire: "pillar"}

    # The aws service associated with the Recommendation
    member aws_service : ::String, "awsService", ignore_serialize: true, http: {location: :query, wire: "awsService"}

    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, ignore_serialize: true, http: {location: :query, wire: "source"}

    # The check identifier of the Recommendation
    member check_identifier : ::String, "checkIdentifier", ignore_serialize: true, http: {location: :query, wire: "checkIdentifier"}

    # After the last update of the Recommendation
    member after_last_updated_at : ::Time, "afterLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "afterLastUpdatedAt"}

    # Before the last update of the Recommendation
    member before_last_updated_at : ::Time, "beforeLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "beforeLastUpdatedAt"}

    define_shape_methods
  end

  class ListOrganizationRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Recommendations
    member organization_recommendation_summaries : ::Array(AWS::TrustedAdvisor::OrganizationRecommendationSummary), "organizationRecommendationSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of the resource
    member status : (AWS::TrustedAdvisor::ResourceStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::ResourceStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The exclusion status of the resource
    member exclusion_status : (AWS::TrustedAdvisor::ExclusionStatus | ::String), "exclusionStatus", converter: AWS::TrustedAdvisor::Converters::ExclusionStatus, ignore_serialize: true, http: {location: :query, wire: "exclusionStatus"}

    # The AWS Region code of the resource
    member region_code : ::String, "regionCode", ignore_serialize: true, http: {location: :query, wire: "regionCode"}

    # **Required.**
    # The Recommendation identifier
    member recommendation_identifier : ::String, "recommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationIdentifier"}

    # The ISO 639-1 code for the language that you want your recommendations
    # to appear in.
    member language : (AWS::TrustedAdvisor::RecommendationLanguage | ::String), "language", converter: AWS::TrustedAdvisor::Converters::RecommendationLanguage, ignore_serialize: true, http: {location: :query, wire: "language"}

    define_shape_methods
  end

  class ListRecommendationResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Recommendation Resources
    member recommendation_resource_summaries : ::Array(AWS::TrustedAdvisor::RecommendationResourceSummary), "recommendationResourceSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The ARN of the AWS resource to query recommendations for
    member aws_resource_arn : ::String, "awsResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "awsResourceArn"}

    # The pillar that the recommendation belongs to
    member pillar : (AWS::TrustedAdvisor::RecommendationPillar | ::String), "pillar", converter: AWS::TrustedAdvisor::Converters::RecommendationPillar, ignore_serialize: true, http: {location: :query, wire: "pillar"}

    # The current status of the Recommendation Resource
    member status : (AWS::TrustedAdvisor::ResourceStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::ResourceStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The AWS Trusted Advisor Check ARN that relates to the Recommendation
    member check_arn : ::String, "checkArn", ignore_serialize: true, http: {location: :query, wire: "checkArn"}

    # The ISO 639-1 code for the language that you want your recommendations
    # to appear in.
    member language : (AWS::TrustedAdvisor::RecommendationLanguage | ::String), "language", converter: AWS::TrustedAdvisor::Converters::RecommendationLanguage, ignore_serialize: true, http: {location: :query, wire: "language"}

    define_shape_methods
  end

  class ListRecommendationsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of Trusted Advisor recommendations associated with the given AWS
    # resource
    member recommendation_for_resource_summaries : ::Array(AWS::TrustedAdvisor::RecommendationForResourceSummary), "recommendationForResourceSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The type of the Recommendation
    member type_ : (AWS::TrustedAdvisor::RecommendationType | ::String), "type", converter: AWS::TrustedAdvisor::Converters::RecommendationType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The status of the Recommendation
    member status : (AWS::TrustedAdvisor::RecommendationStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::RecommendationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The pillar of the Recommendation
    member pillar : (AWS::TrustedAdvisor::RecommendationPillar | ::String), "pillar", converter: AWS::TrustedAdvisor::Converters::RecommendationPillar, ignore_serialize: true, http: {location: :query, wire: "pillar"}

    # The aws service associated with the Recommendation
    member aws_service : ::String, "awsService", ignore_serialize: true, http: {location: :query, wire: "awsService"}

    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, ignore_serialize: true, http: {location: :query, wire: "source"}

    # The check identifier of the Recommendation
    member check_identifier : ::String, "checkIdentifier", ignore_serialize: true, http: {location: :query, wire: "checkIdentifier"}

    # After the last update of the Recommendation
    member after_last_updated_at : ::Time, "afterLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "afterLastUpdatedAt"}

    # Before the last update of the Recommendation
    member before_last_updated_at : ::Time, "beforeLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "beforeLastUpdatedAt"}

    # The ISO 639-1 code for the language that you want your recommendations
    # to appear in.
    member language : (AWS::TrustedAdvisor::RecommendationLanguage | ::String), "language", converter: AWS::TrustedAdvisor::Converters::RecommendationLanguage, ignore_serialize: true, http: {location: :query, wire: "language"}

    define_shape_methods
  end

  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Recommendations
    member recommendation_summaries : ::Array(AWS::TrustedAdvisor::RecommendationSummary), "recommendationSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A Recommendation for accounts within an Organization
  class OrganizationRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID which identifies where the Recommendation was produced
    member id : ::String, "id", required: true

    # **Required.**
    # Whether the Recommendation was automated or generated by AWS Trusted
    # Advisor Priority
    member type_ : (AWS::TrustedAdvisor::RecommendationType | ::String), "type", converter: AWS::TrustedAdvisor::Converters::RecommendationType, required: true

    # **Required.**
    # The status of the Recommendation
    member status : (AWS::TrustedAdvisor::RecommendationStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::RecommendationStatus, required: true

    # **Required.**
    # The Pillars that the Recommendation is optimizing
    member pillars : ::Array((AWS::TrustedAdvisor::RecommendationPillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::TrustedAdvisor::Converters::RecommendationPillar), required: true

    # **Required.**
    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, required: true

    # **Required.**
    # The name of the AWS Trusted Advisor Recommendation
    member name : ::String, "name", required: true

    # **Required.**
    # An aggregation of all resources
    member resources_aggregates : AWS::TrustedAdvisor::RecommendationResourcesAggregates, "resourcesAggregates", required: true

    # **Required.**
    # The ARN of the Recommendation
    member arn : ::String, "arn", required: true

    # **Required.**
    # A description for AWS Trusted Advisor recommendations
    member description : ::String, "description", required: true

    # The AWS Trusted Advisor Check ARN that relates to the Recommendation
    member check_arn : ::String, "checkArn"

    # The lifecycle stage from AWS Trusted Advisor Priority
    member lifecycle_stage : (AWS::TrustedAdvisor::RecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::RecommendationLifecycleStage

    # The AWS Services that the Recommendation applies to
    member aws_services : ::Array(::String), "awsServices"

    # The pillar aggregations for cost savings
    member pillar_specific_aggregates : AWS::TrustedAdvisor::RecommendationPillarSpecificAggregates, "pillarSpecificAggregates"

    # When the Recommendation was created, if created by AWS Trusted Advisor
    # Priority
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the Recommendation was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The creator, if created by AWS Trusted Advisor Priority
    member created_by : ::String, "createdBy"

    # The person on whose behalf a Technical Account Manager (TAM) updated
    # the recommendation. This information is only available when a
    # Technical Account Manager takes an action on a recommendation managed
    # by AWS Trusted Advisor Priority
    member updated_on_behalf_of : ::String, "updatedOnBehalfOf"

    # The job title of the person on whose behalf a Technical Account
    # Manager (TAM) updated the recommendation. This information is only
    # available when a Technical Account Manager takes an action on a
    # recommendation managed by AWS Trusted Advisor Priority
    member updated_on_behalf_of_job_title : ::String, "updatedOnBehalfOfJobTitle"

    # Reason for the lifecycle stage change
    member update_reason : ::String, "updateReason"

    # Reason code for the lifecycle state change
    member update_reason_code : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStageReasonCode | ::String), "updateReasonCode", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStageReasonCode

    # When the Recommendation was resolved
    member resolved_at : ::Time, "resolvedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", resources_aggregates="
      @resources_aggregates.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", check_arn="
      @check_arn.inspect(io)
      io << ", lifecycle_stage="
      @lifecycle_stage.inspect(io)
      io << ", aws_services="
      @aws_services.inspect(io)
      io << ", pillar_specific_aggregates="
      @pillar_specific_aggregates.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", updated_on_behalf_of="
      @updated_on_behalf_of.inspect(io)
      io << ", updated_on_behalf_of_job_title="
      @updated_on_behalf_of_job_title.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", update_reason_code="
      @update_reason_code.inspect(io)
      io << ", resolved_at="
      @resolved_at.inspect(io)
      io << ">"
    end
  end

  # Organization Recommendation Resource Summary
  class OrganizationRecommendationResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Recommendation Resource
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the Recommendation Resource
    member arn : ::String, "arn", required: true

    # **Required.**
    # The AWS resource identifier. There are certain checks that generate
    # recommendation resources without an awsResourceId.
    member aws_resource_id : ::String, "awsResourceId", required: true

    # **Required.**
    # The AWS Region code that the Recommendation Resource is in
    member region_code : ::String, "regionCode", required: true

    # **Required.**
    # The current status of the Recommendation Resource
    member status : (AWS::TrustedAdvisor::ResourceStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::ResourceStatus, required: true

    # **Required.**
    # Metadata associated with the Recommendation Resource
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # **Required.**
    # When the Recommendation Resource was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Recommendation ARN
    member recommendation_arn : ::String, "recommendationArn", required: true

    # The exclusion status of the Recommendation Resource
    member exclusion_status : (AWS::TrustedAdvisor::ExclusionStatus | ::String), "exclusionStatus", default: AWS::TrustedAdvisor::ExclusionStatus::Included, converter: AWS::TrustedAdvisor::Converters::ExclusionStatus

    # The AWS account ID
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  # Summary of recommendation for accounts within an Organization
  class OrganizationRecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID which identifies where the Recommendation was produced
    member id : ::String, "id", required: true

    # **Required.**
    # Whether the Recommendation was automated or generated by AWS Trusted
    # Advisor Priority
    member type_ : (AWS::TrustedAdvisor::RecommendationType | ::String), "type", converter: AWS::TrustedAdvisor::Converters::RecommendationType, required: true

    # **Required.**
    # The status of the Recommendation
    member status : (AWS::TrustedAdvisor::RecommendationStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::RecommendationStatus, required: true

    # **Required.**
    # The Pillars that the Recommendation is optimizing
    member pillars : ::Array((AWS::TrustedAdvisor::RecommendationPillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::TrustedAdvisor::Converters::RecommendationPillar), required: true

    # **Required.**
    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, required: true

    # **Required.**
    # The name of the AWS Trusted Advisor Recommendation
    member name : ::String, "name", required: true

    # **Required.**
    # An aggregation of all resources
    member resources_aggregates : AWS::TrustedAdvisor::RecommendationResourcesAggregates, "resourcesAggregates", required: true

    # **Required.**
    # The ARN of the Recommendation
    member arn : ::String, "arn", required: true

    # The AWS Trusted Advisor Check ARN that relates to the Recommendation
    member check_arn : ::String, "checkArn"

    # The lifecycle stage from AWS Trusted Advisor Priority
    member lifecycle_stage : (AWS::TrustedAdvisor::RecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::RecommendationLifecycleStage

    # The AWS Services that the Recommendation applies to
    member aws_services : ::Array(::String), "awsServices"

    # The pillar aggregations for cost savings
    member pillar_specific_aggregates : AWS::TrustedAdvisor::RecommendationPillarSpecificAggregates, "pillarSpecificAggregates"

    # When the Recommendation was created, if created by AWS Trusted Advisor
    # Priority
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the Recommendation was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A Recommendation for an Account
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID which identifies where the Recommendation was produced
    member id : ::String, "id", required: true

    # **Required.**
    # Whether the Recommendation was automated or generated by AWS Trusted
    # Advisor Priority
    member type_ : (AWS::TrustedAdvisor::RecommendationType | ::String), "type", converter: AWS::TrustedAdvisor::Converters::RecommendationType, required: true

    # **Required.**
    # The status of the Recommendation
    member status : (AWS::TrustedAdvisor::RecommendationStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::RecommendationStatus, required: true

    # **Required.**
    # The Pillars that the Recommendation is optimizing
    member pillars : ::Array((AWS::TrustedAdvisor::RecommendationPillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::TrustedAdvisor::Converters::RecommendationPillar), required: true

    # **Required.**
    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, required: true

    # **Required.**
    # The name of the AWS Trusted Advisor Recommendation
    member name : ::String, "name", required: true

    # **Required.**
    # An aggregation of all resources
    member resources_aggregates : AWS::TrustedAdvisor::RecommendationResourcesAggregates, "resourcesAggregates", required: true

    # **Required.**
    # The ARN of the Recommendation
    member arn : ::String, "arn", required: true

    # **Required.**
    # A description for AWS Trusted Advisor recommendations
    member description : ::String, "description", required: true

    # The AWS Trusted Advisor Check ARN that relates to the Recommendation
    member check_arn : ::String, "checkArn"

    # The lifecycle stage from AWS Trusted Advisor Priority
    member lifecycle_stage : (AWS::TrustedAdvisor::RecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::RecommendationLifecycleStage

    # The AWS Services that the Recommendation applies to
    member aws_services : ::Array(::String), "awsServices"

    # The pillar aggregations for cost savings
    member pillar_specific_aggregates : AWS::TrustedAdvisor::RecommendationPillarSpecificAggregates, "pillarSpecificAggregates"

    # When the Recommendation was created, if created by AWS Trusted Advisor
    # Priority
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the Recommendation was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # This attribute provides additional details about potential
    # discrepancies in check status determination.
    member status_reason : (AWS::TrustedAdvisor::StatusReason | ::String), "statusReason", converter: AWS::TrustedAdvisor::Converters::StatusReason

    # The creator, if created by AWS Trusted Advisor Priority
    member created_by : ::String, "createdBy"

    # The person on whose behalf a Technical Account Manager (TAM) updated
    # the recommendation. This information is only available when a
    # Technical Account Manager takes an action on a recommendation managed
    # by AWS Trusted Advisor Priority
    member updated_on_behalf_of : ::String, "updatedOnBehalfOf"

    # The job title of the person on whose behalf a Technical Account
    # Manager (TAM) updated the recommendation. This information is only
    # available when a Technical Account Manager takes an action on a
    # recommendation managed by AWS Trusted Advisor Priority
    member updated_on_behalf_of_job_title : ::String, "updatedOnBehalfOfJobTitle"

    # Reason for the lifecycle stage change
    member update_reason : ::String, "updateReason"

    # Reason code for the lifecycle state change
    member update_reason_code : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStageReasonCode | ::String), "updateReasonCode", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStageReasonCode

    # When the Recommendation was resolved
    member resolved_at : ::Time, "resolvedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", resources_aggregates="
      @resources_aggregates.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", check_arn="
      @check_arn.inspect(io)
      io << ", lifecycle_stage="
      @lifecycle_stage.inspect(io)
      io << ", aws_services="
      @aws_services.inspect(io)
      io << ", pillar_specific_aggregates="
      @pillar_specific_aggregates.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", updated_on_behalf_of="
      @updated_on_behalf_of.inspect(io)
      io << ", updated_on_behalf_of_job_title="
      @updated_on_behalf_of_job_title.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", update_reason_code="
      @update_reason_code.inspect(io)
      io << ", resolved_at="
      @resolved_at.inspect(io)
      io << ">"
    end
  end

  # Cost optimizing aggregates for a Recommendation
  class RecommendationCostOptimizingAggregates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The estimated monthly savings
    member estimated_monthly_savings : ::Float64, "estimatedMonthlySavings", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The estimated percently monthly savings
    member estimated_percent_monthly_savings : ::Float64, "estimatedPercentMonthlySavings", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Summary of a Recommendation for a specific AWS Resource
  class RecommendationForResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Check ARN
    member check_arn : ::String, "checkArn", required: true

    # **Required.**
    # The Recommendation ARN
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The AWS Resource ARN
    member aws_resource_arn : ::String, "awsResourceArn", required: true

    # **Required.**
    # The current status of the recommendation
    member status : (AWS::TrustedAdvisor::ResourceStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::ResourceStatus, required: true

    # **Required.**
    # When the recommendation was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The exclusion status of the recommendation
    member exclusion_status : (AWS::TrustedAdvisor::ExclusionStatus | ::String), "exclusionStatus", converter: AWS::TrustedAdvisor::Converters::ExclusionStatus, required: true

    # **Required.**
    # Metadata associated with the recommendation
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # **Required.**
    # The Pillars that the Recommendation is optimizing
    member pillars : ::Array((AWS::TrustedAdvisor::RecommendationPillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::TrustedAdvisor::Converters::RecommendationPillar), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::RecommendationLanguage, RecommendationLanguage,
    {English, "en", ""},
    {Japanese, "ja", ""},
    {Chinese, "zh", ""},
    {French, "fr", ""},
    {German, "de", ""},
    {Korean, "ko", ""},
    {TraditionalChinese, "zh_TW", ""},
    {Italian, "it", ""},
    {Spanish, "es", ""},
    {BrazilianPortuguese, "pt_BR", ""},
    {BahasaIndonesia, "id", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::RecommendationLifecycleStage, RecommendationLifecycleStage,
    {InProgress, "in_progress", ""},
    {PendingResponse, "pending_response", ""},
    {Dismissed, "dismissed", ""},
    {Resolved, "resolved", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::RecommendationPillar, RecommendationPillar,
    {CostOptimizing, "cost_optimizing", ""},
    {Performance, "performance", ""},
    {Security, "security", ""},
    {ServiceLimits, "service_limits", ""},
    {FaultTolerance, "fault_tolerance", ""},
    {OperationalExcellence, "operational_excellence", ""},
  )

  # Recommendation pillar aggregates
  class RecommendationPillarSpecificAggregates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Cost optimizing aggregates
    member cost_optimizing : AWS::TrustedAdvisor::RecommendationCostOptimizingAggregates, "costOptimizing"

    define_shape_methods
  end

  # The request entry for Recommendation Resource exclusion. Each entry is a
  # combination of Recommendation Resource ARN and corresponding exclusion
  # status
  class RecommendationResourceExclusion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Recommendation Resource
    member arn : ::String, "arn", required: true

    # **Required.**
    # The exclusion status
    member is_excluded : ::Bool, "isExcluded", required: true

    define_shape_methods
  end

  # Summary of a Recommendation Resource
  class RecommendationResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Recommendation Resource
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the Recommendation Resource
    member arn : ::String, "arn", required: true

    # **Required.**
    # The AWS resource identifier. There are certain checks that generate
    # recommendation resources without an awsResourceId.
    member aws_resource_id : ::String, "awsResourceId", required: true

    # **Required.**
    # The AWS Region code that the Recommendation Resource is in
    member region_code : ::String, "regionCode", required: true

    # **Required.**
    # The current status of the Recommendation Resource
    member status : (AWS::TrustedAdvisor::ResourceStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::ResourceStatus, required: true

    # **Required.**
    # Metadata associated with the Recommendation Resource
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # **Required.**
    # When the Recommendation Resource was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Recommendation ARN
    member recommendation_arn : ::String, "recommendationArn", required: true

    # The exclusion status of the Recommendation Resource
    member exclusion_status : (AWS::TrustedAdvisor::ExclusionStatus | ::String), "exclusionStatus", default: AWS::TrustedAdvisor::ExclusionStatus::Included, converter: AWS::TrustedAdvisor::Converters::ExclusionStatus

    define_shape_methods
  end

  # Aggregation of Recommendation Resources
  class RecommendationResourcesAggregates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of AWS resources that were flagged to be OK according to
    # the Trusted Advisor check
    member ok_count : ::Int64, "okCount", required: true

    # **Required.**
    # The number of AWS resources that were flagged to have warning
    # according to the Trusted Advisor check
    member warning_count : ::Int64, "warningCount", required: true

    # **Required.**
    # The number of AWS resources that were flagged to have errors according
    # to the Trusted Advisor check
    member error_count : ::Int64, "errorCount", required: true

    # The number of AWS resources belonging to this Trusted Advisor check
    # that were excluded by the customer
    member excluded_count : ::Int64, "excludedCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::RecommendationSource, RecommendationSource,
    {AwsConfig, "aws_config", ""},
    {ComputeOptimizer, "compute_optimizer", ""},
    {CostExplorer, "cost_explorer", ""},
    {Lse, "lse", ""},
    {Manual, "manual", ""},
    {Pse, "pse", ""},
    {Rds, "rds", ""},
    {Resilience, "resilience", ""},
    {ResilienceHub, "resilience_hub", ""},
    {SecurityHub, "security_hub", ""},
    {Stir, "stir", ""},
    {TaCheck, "ta_check", ""},
    {WellArchitected, "well_architected", ""},
    {CostOptimizationHub, "cost_optimization_hub", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::RecommendationStatus, RecommendationStatus,
    {Ok, "ok", ""},
    {Warning, "warning", ""},
    {Error, "error", ""},
  )

  # Summary of Recommendation for an Account
  class RecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID which identifies where the Recommendation was produced
    member id : ::String, "id", required: true

    # **Required.**
    # Whether the Recommendation was automated or generated by AWS Trusted
    # Advisor Priority
    member type_ : (AWS::TrustedAdvisor::RecommendationType | ::String), "type", converter: AWS::TrustedAdvisor::Converters::RecommendationType, required: true

    # **Required.**
    # The status of the Recommendation
    member status : (AWS::TrustedAdvisor::RecommendationStatus | ::String), "status", converter: AWS::TrustedAdvisor::Converters::RecommendationStatus, required: true

    # **Required.**
    # The Pillars that the Recommendation is optimizing
    member pillars : ::Array((AWS::TrustedAdvisor::RecommendationPillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::TrustedAdvisor::Converters::RecommendationPillar), required: true

    # **Required.**
    # The source of the Recommendation
    member source : (AWS::TrustedAdvisor::RecommendationSource | ::String), "source", converter: AWS::TrustedAdvisor::Converters::RecommendationSource, required: true

    # **Required.**
    # The name of the AWS Trusted Advisor Recommendation
    member name : ::String, "name", required: true

    # **Required.**
    # An aggregation of all resources
    member resources_aggregates : AWS::TrustedAdvisor::RecommendationResourcesAggregates, "resourcesAggregates", required: true

    # **Required.**
    # The ARN of the Recommendation
    member arn : ::String, "arn", required: true

    # The AWS Trusted Advisor Check ARN that relates to the Recommendation
    member check_arn : ::String, "checkArn"

    # The lifecycle stage from AWS Trusted Advisor Priority
    member lifecycle_stage : (AWS::TrustedAdvisor::RecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::RecommendationLifecycleStage

    # The AWS Services that the Recommendation applies to
    member aws_services : ::Array(::String), "awsServices"

    # The pillar aggregations for cost savings
    member pillar_specific_aggregates : AWS::TrustedAdvisor::RecommendationPillarSpecificAggregates, "pillarSpecificAggregates"

    # When the Recommendation was created, if created by AWS Trusted Advisor
    # Priority
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the Recommendation was last updated
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # This attribute provides additional details about potential
    # discrepancies in check status determination.
    member status_reason : (AWS::TrustedAdvisor::StatusReason | ::String), "statusReason", converter: AWS::TrustedAdvisor::Converters::StatusReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::RecommendationType, RecommendationType,
    {Standard, "standard", ""},
    {Priority, "priority", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that the requested resource has not been found
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::ResourceStatus, ResourceStatus,
    {Ok, "ok", ""},
    {Warning, "warning", ""},
    {Error, "error", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::StatusReason, StatusReason,
    {NoDataOk, "no_data_ok", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception to notify that requests are being throttled
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateOrganizationRecommendationLifecycleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new lifecycle stage
    member lifecycle_stage : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStage, required: true

    # Reason for the lifecycle stage change
    member update_reason : ::String, "updateReason"

    # Reason code for the lifecycle state change
    member update_reason_code : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStageReasonCode | ::String), "updateReasonCode", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStageReasonCode

    # **Required.**
    # The Recommendation identifier for AWS Trusted Advisor Priority
    # recommendations
    member organization_recommendation_identifier : ::String, "organizationRecommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "organizationRecommendationIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " lifecycle_stage="
      @lifecycle_stage.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", update_reason_code="
      @update_reason_code.inspect(io)
      io << ", organization_recommendation_identifier="
      @organization_recommendation_identifier.inspect(io)
      io << ">"
    end
  end

  class UpdateRecommendationLifecycleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new lifecycle stage
    member lifecycle_stage : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStage | ::String), "lifecycleStage", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStage, required: true

    # Reason for the lifecycle stage change
    member update_reason : ::String, "updateReason"

    # Reason code for the lifecycle state change
    member update_reason_code : (AWS::TrustedAdvisor::UpdateRecommendationLifecycleStageReasonCode | ::String), "updateReasonCode", converter: AWS::TrustedAdvisor::Converters::UpdateRecommendationLifecycleStageReasonCode

    # **Required.**
    # The Recommendation identifier for AWS Trusted Advisor Priority
    # recommendations
    member recommendation_identifier : ::String, "recommendationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " lifecycle_stage="
      @lifecycle_stage.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", update_reason_code="
      @update_reason_code.inspect(io)
      io << ", recommendation_identifier="
      @recommendation_identifier.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::UpdateRecommendationLifecycleStage, UpdateRecommendationLifecycleStage,
    {PendingResponse, "pending_response", ""},
    {InProgress, "in_progress", ""},
    {Dismissed, "dismissed", ""},
    {Resolved, "resolved", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TrustedAdvisor::UpdateRecommendationLifecycleStageReasonCode, UpdateRecommendationLifecycleStageReasonCode,
    {NonCriticalAccount, "non_critical_account", ""},
    {TemporaryAccount, "temporary_account", ""},
    {ValidBusinessCase, "valid_business_case", ""},
    {OtherMethodsAvailable, "other_methods_available", ""},
    {LowPriority, "low_priority", ""},
    {NotApplicable, "not_applicable", ""},
    {Other, "other", ""},
  )

  # The error entry for Recommendation Resource exclusion. Each entry is a
  # combination of Recommendation Resource ARN, error code and error message
  class UpdateRecommendationResourceExclusionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Recommendation Resource
    member arn : ::String, "arn"

    # The error code
    member error_code : ::String, "errorCode"

    # The error message
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that the request failed to satisfy service constraints
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
