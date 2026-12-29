require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ServiceQuotas
  struct AWSServiceAccessNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The action you attempted is not allowed unless Service Access with
  # Service Quotas is enabled in your organization.
  class AWSServiceAccessNotEnabledException < ServiceError
    json_error AWSServiceAccessNotEnabledExceptionPayload, message: message, message_key: "Message"
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::AdjustableAtLevelEnum, AdjustableAtLevelEnum,
    {Account, "ACCOUNT", ""},
    {PerResource, "PER_RESOURCE", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::AppliedLevelEnum, AppliedLevelEnum,
    {Account, "ACCOUNT", ""},
    {Resource, "RESOURCE", ""},
    {All, "ALL", ""},
  )

  class AssociateServiceQuotaTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateServiceQuotaTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateSupportCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pending quota increase request for which you want to
    # open a Support case.
    member request_id : ::String, "RequestId", required: true

    define_shape_methods
  end

  class CreateSupportCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteServiceQuotaIncreaseRequestFromTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    # **Required.**
    # Specifies the Amazon Web Services Region for which the request was
    # made.
    member aws_region : ::String, "AwsRegion", required: true

    define_shape_methods
  end

  class DeleteServiceQuotaIncreaseRequestFromTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DependencyAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't perform this action because a dependency does not have access.
  class DependencyAccessDeniedException < ServiceError
    json_error DependencyAccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class DisassociateServiceQuotaTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateServiceQuotaTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::ErrorCode, ErrorCode,
    {DependencyAccessDeniedError, "DEPENDENCY_ACCESS_DENIED_ERROR", ""},
    {DependencyThrottlingError, "DEPENDENCY_THROTTLING_ERROR", ""},
    {DependencyServiceError, "DEPENDENCY_SERVICE_ERROR", ""},
    {ServiceQuotaNotAvailableError, "SERVICE_QUOTA_NOT_AVAILABLE_ERROR", ""},
  )

  # An error that explains why an action did not succeed.
  class ErrorReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Service Quotas returns the following error values:
    #
    # - `DEPENDENCY_ACCESS_DENIED_ERROR` - The caller does not have the
    #   required permissions to complete the action. To resolve the error,
    #   you must have permission to access the Amazon Web Services service
    #   or quota.
    # - `DEPENDENCY_THROTTLING_ERROR` - The Amazon Web Services service is
    #   throttling Service Quotas.
    # - `DEPENDENCY_SERVICE_ERROR` - The Amazon Web Services service is not
    #   available.
    # - `SERVICE_QUOTA_NOT_AVAILABLE_ERROR` - There was an error in Service
    #   Quotas.
    member error_code : (AWS::ServiceQuotas::ErrorCode | ::String), "ErrorCode", converter: AWS::ServiceQuotas::Converters::ErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetAWSDefaultServiceQuotaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    define_shape_methods
  end

  class GetAWSDefaultServiceQuotaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota.
    member quota : AWS::ServiceQuotas::ServiceQuota, "Quota"

    define_shape_methods
  end

  class GetAssociationForServiceQuotaTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAssociationForServiceQuotaTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association status. If the status is `ASSOCIATED`, the quota
    # increase requests in the template are automatically applied to new
    # Amazon Web Services accounts in your organization.
    member service_quota_template_association_status : (AWS::ServiceQuotas::ServiceQuotaTemplateAssociationStatus | ::String), "ServiceQuotaTemplateAssociationStatus", converter: AWS::ServiceQuotas::Converters::ServiceQuotaTemplateAssociationStatus

    define_shape_methods
  end

  class GetAutoManagementConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAutoManagementConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on the opt-in level for Automatic Management. Only Amazon
    # Web Services account level is supported.
    member opt_in_level : (AWS::ServiceQuotas::OptInLevel | ::String), "OptInLevel", converter: AWS::ServiceQuotas::Converters::OptInLevel

    # Information on the opt-in type for Automatic Management. There are two
    # modes: Notify only and Notify and Auto-Adjust. Currently, only
    # NotifyOnly is available.
    member opt_in_type : (AWS::ServiceQuotas::OptInType | ::String), "OptInType", converter: AWS::ServiceQuotas::Converters::OptInType

    # The [User
    # Notifications](https://docs.aws.amazon.com/notifications/latest/userguide/resource-level-permissions.html#rlp-table)
    # Amazon Resource Name (ARN) for Automatic Management notifications.
    member notification_arn : ::String, "NotificationArn"

    # Status on whether Automatic Management is started or stopped.
    member opt_in_status : (AWS::ServiceQuotas::OptInStatus | ::String), "OptInStatus", converter: AWS::ServiceQuotas::Converters::OptInStatus

    # List of Amazon Web Services services excluded from Automatic
    # Management. You won't be notified of Service Quotas utilization for
    # Amazon Web Services services added to the Automatic Management
    # exclusion list.
    member exclusion_list : ::Hash(::String, ::Array(AWS::ServiceQuotas::QuotaInfo)), "ExclusionList"

    define_shape_methods
  end

  class GetQuotaUtilizationReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the quota utilization report. This
    # identifier is returned by the `StartQuotaUtilizationReport` operation.
    member report_id : ::String, "ReportId", required: true

    # A token that indicates the next page of results to retrieve. This
    # token is returned in the response when there are more results
    # available. Omit this parameter for the first request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per page. The default value is
    # 1,000 and the maximum allowed value is 1,000.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetQuotaUtilizationReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the quota utilization report.
    member report_id : ::String, "ReportId"

    # The current status of the report generation. Possible values are:
    #
    # - `PENDING` - The report generation is in progress. Retry this
    #   operation after a few seconds.
    # - `IN_PROGRESS` - The report is being processed. Continue polling
    #   until the status changes to `COMPLETED`.
    # - `COMPLETED` - The report is ready and quota utilization data is
    #   available in the response.
    # - `FAILED` - The report generation failed. Check the `ErrorCode` and
    #   `ErrorMessage` fields for details.
    member status : (AWS::ServiceQuotas::ReportStatus | ::String), "Status", converter: AWS::ServiceQuotas::Converters::ReportStatus

    # The timestamp when the report was generated, in ISO 8601 format.
    member generated_at : ::Time, "GeneratedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total number of quotas included in the report across all pages.
    member total_count : ::Int32, "TotalCount"

    # A list of quota utilization records, sorted by utilization percentage
    # in descending order. Each record includes the quota code, service
    # code, service name, quota name, namespace, utilization percentage,
    # default value, applied value, and whether the quota is adjustable. Up
    # to 1,000 records are returned per page.
    member quotas : ::Array(AWS::ServiceQuotas::QuotaUtilizationInfo), "Quotas"

    # A token that indicates more results are available. Include this token
    # in the next request to retrieve the next page of results. If this
    # field is not present, you have retrieved all available results.
    member next_token : ::String, "NextToken"

    # An error code indicating the reason for failure when the report status
    # is `FAILED`. This field is only present when the status is `FAILED`.
    member error_code : ::String, "ErrorCode"

    # A detailed error message describing the failure when the report status
    # is `FAILED`. This field is only present when the status is `FAILED`.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetRequestedServiceQuotaChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the quota increase request.
    member request_id : ::String, "RequestId", required: true

    define_shape_methods
  end

  class GetRequestedServiceQuotaChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota increase request.
    member requested_quota : AWS::ServiceQuotas::RequestedServiceQuotaChange, "RequestedQuota"

    define_shape_methods
  end

  class GetServiceQuotaIncreaseRequestFromTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    # **Required.**
    # Specifies the Amazon Web Services Region for which you made the
    # request.
    member aws_region : ::String, "AwsRegion", required: true

    define_shape_methods
  end

  class GetServiceQuotaIncreaseRequestFromTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota increase request.
    member service_quota_increase_request_in_template : AWS::ServiceQuotas::ServiceQuotaIncreaseRequestInTemplate, "ServiceQuotaIncreaseRequestInTemplate"

    define_shape_methods
  end

  class GetServiceQuotaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    # Specifies the resource with an Amazon Resource Name (ARN).
    member context_id : ::String, "ContextId"

    define_shape_methods
  end

  class GetServiceQuotaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota.
    member quota : AWS::ServiceQuotas::ServiceQuota, "Quota"

    define_shape_methods
  end

  struct IllegalArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Invalid input was provided.
  class IllegalArgumentException < ServiceError
    json_error IllegalArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPaginationTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Invalid input was provided.
  class InvalidPaginationTokenException < ServiceError
    json_error InvalidPaginationTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidResourceStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is in an invalid state.
  class InvalidResourceStateException < ServiceError
    json_error InvalidResourceStateExceptionPayload, message: message, message_key: "Message"
  end

  class ListAWSDefaultServiceQuotasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # Specifies a value for receiving additional results after you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value appropriate to the operation. If additional items
    # exist beyond those included in the current response, the `NextToken`
    # response element is present and has a value (is not null). Include
    # that value as the `NextToken` request parameter in the next call to
    # the operation to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAWSDefaultServiceQuotasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # Information about the quotas.
    member quotas : ::Array(AWS::ServiceQuotas::ServiceQuota), "Quotas"

    define_shape_methods
  end

  class ListRequestedServiceQuotaChangeHistoryByQuotaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    # Specifies that you want to filter the results to only the requests
    # with the matching status.
    member status : (AWS::ServiceQuotas::RequestStatus | ::String), "Status", converter: AWS::ServiceQuotas::Converters::RequestStatus

    # Specifies a value for receiving additional results after you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value appropriate to the operation. If additional items
    # exist beyond those included in the current response, the `NextToken`
    # response element is present and has a value (is not null). Include
    # that value as the `NextToken` request parameter in the next call to
    # the operation to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Filters the response to return quota requests for the `ACCOUNT`,
    # `RESOURCE`, or `ALL` levels. `ACCOUNT` is the default.
    member quota_requested_at_level : (AWS::ServiceQuotas::AppliedLevelEnum | ::String), "QuotaRequestedAtLevel", converter: AWS::ServiceQuotas::Converters::AppliedLevelEnum

    define_shape_methods
  end

  class ListRequestedServiceQuotaChangeHistoryByQuotaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # Information about the quota increase requests.
    member requested_quotas : ::Array(AWS::ServiceQuotas::RequestedServiceQuotaChange), "RequestedQuotas"

    define_shape_methods
  end

  class ListRequestedServiceQuotaChangeHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode"

    # Specifies that you want to filter the results to only the requests
    # with the matching status.
    member status : (AWS::ServiceQuotas::RequestStatus | ::String), "Status", converter: AWS::ServiceQuotas::Converters::RequestStatus

    # Specifies a value for receiving additional results after you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value appropriate to the operation. If additional items
    # exist beyond those included in the current response, the `NextToken`
    # response element is present and has a value (is not null). Include
    # that value as the `NextToken` request parameter in the next call to
    # the operation to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Filters the response to return quota requests for the `ACCOUNT`,
    # `RESOURCE`, or `ALL` levels. `ACCOUNT` is the default.
    member quota_requested_at_level : (AWS::ServiceQuotas::AppliedLevelEnum | ::String), "QuotaRequestedAtLevel", converter: AWS::ServiceQuotas::Converters::AppliedLevelEnum

    define_shape_methods
  end

  class ListRequestedServiceQuotaChangeHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # Information about the quota increase requests.
    member requested_quotas : ::Array(AWS::ServiceQuotas::RequestedServiceQuotaChange), "RequestedQuotas"

    define_shape_methods
  end

  class ListServiceQuotaIncreaseRequestsInTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode"

    # Specifies the Amazon Web Services Region for which you made the
    # request.
    member aws_region : ::String, "AwsRegion"

    # Specifies a value for receiving additional results after you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value appropriate to the operation. If additional items
    # exist beyond those included in the current response, the `NextToken`
    # response element is present and has a value (is not null). Include
    # that value as the `NextToken` request parameter in the next call to
    # the operation to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListServiceQuotaIncreaseRequestsInTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota increase requests.
    member service_quota_increase_request_in_template_list : ::Array(AWS::ServiceQuotas::ServiceQuotaIncreaseRequestInTemplate), "ServiceQuotaIncreaseRequestInTemplateList"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceQuotasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # Specifies a value for receiving additional results after you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value appropriate to the operation. If additional items
    # exist beyond those included in the current response, the `NextToken`
    # response element is present and has a value (is not null). Include
    # that value as the `NextToken` request parameter in the next call to
    # the operation to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode"

    # Filters the response to return applied quota values for the `ACCOUNT`,
    # `RESOURCE`, or `ALL` levels. `ACCOUNT` is the default.
    member quota_applied_at_level : (AWS::ServiceQuotas::AppliedLevelEnum | ::String), "QuotaAppliedAtLevel", converter: AWS::ServiceQuotas::Converters::AppliedLevelEnum

    define_shape_methods
  end

  class ListServiceQuotasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # Information about the quotas.
    member quotas : ::Array(AWS::ServiceQuotas::ServiceQuota), "Quotas"

    define_shape_methods
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a value for receiving additional results after you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results that you want included on each
    # page of the response. If you do not include this parameter, it
    # defaults to a value appropriate to the operation. If additional items
    # exist beyond those included in the current response, the `NextToken`
    # response element is present and has a value (is not null). Include
    # that value as the `NextToken` request parameter in the next call to
    # the operation to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # The list of the Amazon Web Services service names and service codes.
    member services : ::Array(AWS::ServiceQuotas::ServiceInfo), "Services"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the applied quota for which you
    # want to list tags. You can get this information by using the Service
    # Quotas console, or by listing the quotas using the
    # [list-service-quotas](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html)
    # CLI command or the
    # [ListServiceQuotas](https://docs.aws.amazon.com/servicequotas/2019-06-24/apireference/API_ListServiceQuotas.html)
    # Amazon Web Services API operation.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex data type that contains zero or more tag elements.
    member tags : ::Array(AWS::ServiceQuotas::Tag), "Tags"

    define_shape_methods
  end

  # Information about the CloudWatch metric that reflects quota usage.
  class MetricInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The namespace of the metric.
    member metric_namespace : ::String, "MetricNamespace"

    # The name of the metric.
    member metric_name : ::String, "MetricName"

    # The metric dimension. This is a name/value pair that is part of the
    # identity of a metric.
    member metric_dimensions : ::Hash(::String, ::String), "MetricDimensions"

    # The metric statistic that we recommend you use when determining quota
    # usage.
    member metric_statistic_recommendation : ::String, "MetricStatisticRecommendation"

    define_shape_methods
  end

  struct NoAvailableOrganizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Web Services account making this call is not a member of an
  # organization.
  class NoAvailableOrganizationException < ServiceError
    json_error NoAvailableOrganizationExceptionPayload, message: message, message_key: "Message"
  end

  struct NoSuchResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class NoSuchResourceException < ServiceError
    json_error NoSuchResourceExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::OptInLevel, OptInLevel,
    {Account, "ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::OptInStatus, OptInStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::OptInType, OptInType,
    {NotifyOnly, "NotifyOnly", ""},
    {NotifyAndAdjust, "NotifyAndAdjust", ""},
  )

  struct OrganizationNotInAllFeaturesModeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The organization that your Amazon Web Services account belongs to is not
  # in All Features mode.
  class OrganizationNotInAllFeaturesModeException < ServiceError
    json_error OrganizationNotInAllFeaturesModeExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::PeriodUnit, PeriodUnit,
    {Microsecond, "MICROSECOND", ""},
    {Millisecond, "MILLISECOND", ""},
    {Second, "SECOND", ""},
    {Minute, "MINUTE", ""},
    {Hour, "HOUR", ""},
    {Day, "DAY", ""},
    {Week, "WEEK", ""},
  )

  class PutServiceQuotaIncreaseRequestIntoTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the Amazon Web Services Region to which the template
    # applies.
    member aws_region : ::String, "AwsRegion", required: true

    # **Required.**
    # Specifies the new, increased value for the quota.
    member desired_value : ::Float64, "DesiredValue", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  class PutServiceQuotaIncreaseRequestIntoTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota increase request.
    member service_quota_increase_request_in_template : AWS::ServiceQuotas::ServiceQuotaIncreaseRequestInTemplate, "ServiceQuotaIncreaseRequestInTemplate"

    define_shape_methods
  end

  # A structure that describes the context for a resource-level quota. For
  # resource-level quotas, such as `Instances per OpenSearch Service
  # Domain`, you can apply the quota value at the resource-level for each
  # OpenSearch Service Domain in your Amazon Web Services account. Together
  # the attributes of this structure help you understand how the quota is
  # implemented by Amazon Web Services and how you can manage it. For quotas
  # such as `Amazon OpenSearch Service Domains` which can be managed at the
  # account-level for each Amazon Web Services Region, the `QuotaContext`
  # field is absent. See the attribute descriptions below to further
  # understand how to use them.
  class QuotaContextInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the scope to which the quota value is applied. If the scope
    # is `RESOURCE`, the quota value is applied to each resource in the
    # Amazon Web Services account. If the scope is `ACCOUNT`, the quota
    # value is applied to the Amazon Web Services account.
    member context_scope : (AWS::ServiceQuotas::QuotaContextScope | ::String), "ContextScope", converter: AWS::ServiceQuotas::Converters::QuotaContextScope

    # Specifies the resource type to which the quota can be applied.
    member context_scope_type : ::String, "ContextScopeType"

    # Specifies the resource, or resources, to which the quota applies. The
    # value for this field is either an Amazon Resource Name (ARN) or *. If
    # the value is an ARN, the quota value applies to that resource. If the
    # value is *, then the quota value applies to all resources listed in
    # the `ContextScopeType` field. The quota value applies to all resources
    # for which you haven’t previously applied a quota value, and any new
    # resources you create in your Amazon Web Services account.
    member context_id : ::String, "ContextId"

    # Specifies the level at which you can request an increase for this
    # quota:
    #
    # - `ACCOUNT` – You can request an increase only at the account level.
    # - `PER_RESOURCE` – You can request an increase only for an
    #   individual resource.
    # - `ALL` – You can request an increase at either the account level or
    #   for an individual resource.
    member adjustable_at_level : (AWS::ServiceQuotas::AdjustableAtLevelEnum | ::String), "AdjustableAtLevel", converter: AWS::ServiceQuotas::Converters::AdjustableAtLevelEnum

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::QuotaContextScope, QuotaContextScope,
    {Resource, "RESOURCE", ""},
    {Account, "ACCOUNT", ""},
  )

  struct QuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded your service quota. To perform the requested action,
  # remove some of the relevant resources, or use Service Quotas to request
  # a service quota increase.
  class QuotaExceededException < ServiceError
    json_error QuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Information on your Service Quotas for [Service Quotas Automatic
  # Management](https://docs.aws.amazon.com/servicequotas/latest/userguide/automatic-management.html).
  # Automatic Management monitors your Service Quotas utilization and
  # notifies you before you run out of your allocated quotas.
  class QuotaInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Service Quotas code for the Amazon Web Services service monitored
    # with Automatic Management.
    member quota_code : ::String, "QuotaCode"

    # The Service Quotas name for the Amazon Web Services service monitored
    # with Automatic Management.
    member quota_name : ::String, "QuotaName"

    define_shape_methods
  end

  # Information about the quota period.
  class QuotaPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value associated with the reported `PeriodUnit`.
    member period_value : ::Int32, "PeriodValue"

    # The time unit.
    member period_unit : (AWS::ServiceQuotas::PeriodUnit | ::String), "PeriodUnit", converter: AWS::ServiceQuotas::Converters::PeriodUnit

    define_shape_methods
  end

  # Information about a quota's utilization, including the quota code,
  # service information, current usage, and applied limits.
  class QuotaUtilizationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quota identifier.
    member quota_code : ::String, "QuotaCode"

    # The service identifier.
    member service_code : ::String, "ServiceCode"

    # The quota name.
    member quota_name : ::String, "QuotaName"

    # The namespace of the metric used to track quota usage.
    member namespace : ::String, "Namespace"

    # The utilization percentage of the quota, calculated as (current usage
    # / applied value) × 100. Values range from 0.0 to 100.0 or higher if
    # usage exceeds the quota limit.
    member utilization : ::Float64, "Utilization", converter: AWS::JSON::Float64Converter

    # The default value of the quota.
    member default_value : ::Float64, "DefaultValue", converter: AWS::JSON::Float64Converter

    # The applied value of the quota, which may be higher than the default
    # value if a quota increase has been requested and approved.
    member applied_value : ::Float64, "AppliedValue", converter: AWS::JSON::Float64Converter

    # The service name.
    member service_name : ::String, "ServiceName"

    # Indicates whether the quota value can be increased.
    member adjustable : ::Bool, "Adjustable", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::ReportStatus, ReportStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  class RequestServiceQuotaIncreaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode", required: true

    # **Required.**
    # Specifies the new, increased value for the quota.
    member desired_value : ::Float64, "DesiredValue", converter: AWS::JSON::Float64Converter, required: true

    # Specifies the resource with an Amazon Resource Name (ARN).
    member context_id : ::String, "ContextId"

    # Specifies if an Amazon Web Services Support case can be opened for the
    # quota increase request. This parameter is optional.
    #
    # By default, this flag is set to `True` and Amazon Web Services may
    # create a support case for some quota increase requests. You can set
    # this flag to `False` if you do not want a support case created when
    # you request a quota increase. If you set the flag to `False`, Amazon
    # Web Services does not open a support case and updates the request
    # status to `Not approved`.
    member support_case_allowed : ::Bool, "SupportCaseAllowed"

    define_shape_methods
  end

  class RequestServiceQuotaIncreaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the quota increase request.
    member requested_quota : AWS::ServiceQuotas::RequestedServiceQuotaChange, "RequestedQuota"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::RequestStatus, RequestStatus,
    {Pending, "PENDING", ""},
    {CaseOpened, "CASE_OPENED", ""},
    {Approved, "APPROVED", ""},
    {Denied, "DENIED", ""},
    {CaseClosed, "CASE_CLOSED", ""},
    {NotApproved, "NOT_APPROVED", ""},
    {InvalidRequest, "INVALID_REQUEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::RequestType, RequestType,
    {AutomaticManagement, "AutomaticManagement", ""},
  )

  # Information about a quota increase request.
  class RequestedServiceQuotaChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier.
    member id : ::String, "Id"

    # The type of quota increase request. Possible values include:
    #
    # - `AutomaticManagement` - The request was automatically created by
    #   Service Quotas Automatic Management when quota utilization
    #   approached the limit.
    #
    # If this field is not present, the request was manually created by a
    # user.
    member request_type : (AWS::ServiceQuotas::RequestType | ::String), "RequestType", converter: AWS::ServiceQuotas::Converters::RequestType

    # The case ID.
    member case_id : ::String, "CaseId"

    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode"

    # Specifies the service name.
    member service_name : ::String, "ServiceName"

    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode"

    # Specifies the quota name.
    member quota_name : ::String, "QuotaName"

    # The new, increased value for the quota.
    member desired_value : ::Float64, "DesiredValue", converter: AWS::JSON::Float64Converter

    # The state of the quota increase request.
    #
    # - `PENDING`: The quota increase request is under review by Amazon Web
    #   Services.
    # - `CASE_OPENED`: Service Quotas opened a support case to process the
    #   quota increase request. Follow-up on the support case for more
    #   information.
    # - `APPROVED`: The quota increase request is approved.
    # - `DENIED`: The quota increase request can't be approved by Service
    #   Quotas. Contact Amazon Web Services Support for more details.
    # - `NOT APPROVED`: The quota increase request can't be approved by
    #   Service Quotas. Contact Amazon Web Services Support for more
    #   details.
    # - `CASE_CLOSED`: The support case associated with this quota increase
    #   request was closed. Check the support case correspondence for the
    #   outcome of your quota request.
    # - `INVALID_REQUEST`: Service Quotas couldn't process your
    #   resource-level quota increase request because the Amazon Resource
    #   Name (ARN) specified as part of the `ContextId` is invalid.
    member status : (AWS::ServiceQuotas::RequestStatus | ::String), "Status", converter: AWS::ServiceQuotas::Converters::RequestStatus

    # The date and time when the quota increase request was received and the
    # case ID was created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the most recent change.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The IAM identity of the requester.
    member requester : ::String, "Requester"

    # The Amazon Resource Name (ARN) of the quota.
    member quota_arn : ::String, "QuotaArn"

    # Indicates whether the quota is global.
    member global_quota : ::Bool, "GlobalQuota", default: false

    # The unit of measurement.
    member unit : ::String, "Unit"

    # Filters the response to return quota requests for the `ACCOUNT`,
    # `RESOURCE`, or `ALL` levels. `ACCOUNT` is the default.
    member quota_requested_at_level : (AWS::ServiceQuotas::AppliedLevelEnum | ::String), "QuotaRequestedAtLevel", converter: AWS::ServiceQuotas::Converters::AppliedLevelEnum

    # The context for this service quota.
    member quota_context : AWS::ServiceQuotas::QuotaContextInfo, "QuotaContext"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Something went wrong.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "Message"
  end

  # Information about an Amazon Web Services service.
  class ServiceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode"

    # Specifies the service name.
    member service_name : ::String, "ServiceName"

    define_shape_methods
  end

  # Information about a quota.
  class ServiceQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode"

    # Specifies the service name.
    member service_name : ::String, "ServiceName"

    # The Amazon Resource Name (ARN) of the quota.
    member quota_arn : ::String, "QuotaArn"

    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode"

    # Specifies the quota name.
    member quota_name : ::String, "QuotaName"

    # The quota value.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    # The unit of measurement.
    member unit : ::String, "Unit"

    # Indicates whether the quota value can be increased.
    member adjustable : ::Bool, "Adjustable", default: false

    # Indicates whether the quota is global.
    member global_quota : ::Bool, "GlobalQuota", default: false

    # Information about the measurement.
    member usage_metric : AWS::ServiceQuotas::MetricInfo, "UsageMetric"

    # The period of time.
    member period : AWS::ServiceQuotas::QuotaPeriod, "Period"

    # The error code and error reason.
    member error_reason : AWS::ServiceQuotas::ErrorReason, "ErrorReason"

    # Filters the response to return applied quota values for the `ACCOUNT`,
    # `RESOURCE`, or `ALL` levels. `ACCOUNT` is the default.
    member quota_applied_at_level : (AWS::ServiceQuotas::AppliedLevelEnum | ::String), "QuotaAppliedAtLevel", converter: AWS::ServiceQuotas::Converters::AppliedLevelEnum

    # The context for this service quota.
    member quota_context : AWS::ServiceQuotas::QuotaContextInfo, "QuotaContext"

    # The quota description.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Information about a quota increase request.
  class ServiceQuotaIncreaseRequestInTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the service identifier. To find the service code value for
    # an Amazon Web Services service, use the ListServices operation.
    member service_code : ::String, "ServiceCode"

    # Specifies the service name.
    member service_name : ::String, "ServiceName"

    # Specifies the quota identifier. To find the quota code for a specific
    # quota, use the ListServiceQuotas operation, and look for the
    # `QuotaCode` response in the output for the quota you want.
    member quota_code : ::String, "QuotaCode"

    # Specifies the quota name.
    member quota_name : ::String, "QuotaName"

    # The new, increased value of the quota.
    member desired_value : ::Float64, "DesiredValue", converter: AWS::JSON::Float64Converter

    # The Amazon Web Services Region.
    member aws_region : ::String, "AwsRegion"

    # The unit of measurement.
    member unit : ::String, "Unit"

    # Indicates whether the quota is global.
    member global_quota : ::Bool, "GlobalQuota", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceQuotas::ServiceQuotaTemplateAssociationStatus, ServiceQuotaTemplateAssociationStatus,
    {Associated, "ASSOCIATED", ""},
    {Disassociated, "DISASSOCIATED", ""},
  )

  struct ServiceQuotaTemplateNotInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The quota request template is not associated with your organization.
  class ServiceQuotaTemplateNotInUseException < ServiceError
    json_error ServiceQuotaTemplateNotInUseExceptionPayload, message: message, message_key: "Message"
  end

  class StartAutoManagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the opt-in level for Automatic Management. Only Amazon Web
    # Services account level is supported.
    member opt_in_level : (AWS::ServiceQuotas::OptInLevel | ::String), "OptInLevel", converter: AWS::ServiceQuotas::Converters::OptInLevel, required: true

    # **Required.**
    # Sets the opt-in type for Automatic Management. There are two modes:
    # Notify only and Notify and Auto-Adjust. Currently, only NotifyOnly is
    # available.
    member opt_in_type : (AWS::ServiceQuotas::OptInType | ::String), "OptInType", converter: AWS::ServiceQuotas::Converters::OptInType, required: true

    # The [User
    # Notifications](https://docs.aws.amazon.com/notifications/latest/userguide/resource-level-permissions.html#rlp-table)
    # Amazon Resource Name (ARN) for Automatic Management notifications.
    member notification_arn : ::String, "NotificationArn"

    # List of Amazon Web Services services excluded from Automatic
    # Management. You won't be notified of Service Quotas utilization for
    # Amazon Web Services services added to the Automatic Management
    # exclusion list.
    member exclusion_list : ::Hash(::String, ::Array(::String)), "ExclusionList"

    define_shape_methods
  end

  class StartAutoManagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartQuotaUtilizationReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartQuotaUtilizationReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the quota utilization report. Use this
    # identifier with the `GetQuotaUtilizationReport` operation to retrieve
    # the report results.
    member report_id : ::String, "ReportId"

    # The current status of the report generation. The status will be
    # `PENDING` when the report is first initiated.
    member status : (AWS::ServiceQuotas::ReportStatus | ::String), "Status", converter: AWS::ServiceQuotas::Converters::ReportStatus

    # An optional message providing additional information about the report
    # generation status. This field may contain details about the report
    # initiation or indicate if an existing recent report is being reused.
    member message : ::String, "Message"

    define_shape_methods
  end

  class StopAutoManagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopAutoManagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A complex data type that contains a tag key and tag value.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that contains a tag key. The string length should be between
    # 1 and 128 characters. Valid characters include a-z, A-Z, 0-9, space,
    # and the special characters _ - . : / = + @.
    member key : ::String, "Key", required: true

    # **Required.**
    # A string that contains an optional tag value. The string length should
    # be between 0 and 256 characters. Valid characters include a-z, A-Z,
    # 0-9, space, and the special characters _ - . : / = + @.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct TagPolicyViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified tag is a reserved word and cannot be used.
  class TagPolicyViolationException < ServiceError
    json_error TagPolicyViolationExceptionPayload, message: message, message_key: "Message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the applied quota. You can get this
    # information by using the Service Quotas console, or by listing the
    # quotas using the
    # [list-service-quotas](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html)
    # CLI command or the
    # [ListServiceQuotas](https://docs.aws.amazon.com/servicequotas/2019-06-24/apireference/API_ListServiceQuotas.html)
    # Amazon Web Services API operation.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags that you want to add to the resource.
    member tags : ::Array(AWS::ServiceQuotas::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TemplatesNotAvailableInRegionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Service Quotas template is not available in this Amazon Web Services
  # Region.
  class TemplatesNotAvailableInRegionException < ServiceError
    json_error TemplatesNotAvailableInRegionExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Due to throttling, the request was denied. Slow down the rate of request
  # calls, or request an increase for this quota.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've exceeded the number of tags allowed for a resource. For more
  # information, see [Tag
  # restrictions](https://docs.aws.amazon.com/servicequotas/latest/userguide/sq-tagging.html#sq-tagging-restrictions)
  # in the *Service Quotas User Guide*.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the applied quota that you want to
    # untag. You can get this information by using the Service Quotas
    # console, or by listing the quotas using the
    # [list-service-quotas](https://docs.aws.amazon.com/cli/latest/reference/service-quotas/list-service-quotas.html)
    # CLI command or the
    # [ListServiceQuotas](https://docs.aws.amazon.com/servicequotas/2019-06-24/apireference/API_ListServiceQuotas.html)
    # Amazon Web Services API operation.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The keys of the tags that you want to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAutoManagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on the opt-in type for your Automatic Management
    # configuration. There are two modes: Notify only and Notify and
    # Auto-Adjust. Currently, only NotifyOnly is available.
    member opt_in_type : (AWS::ServiceQuotas::OptInType | ::String), "OptInType", converter: AWS::ServiceQuotas::Converters::OptInType

    # The [User
    # Notifications](https://docs.aws.amazon.com/notifications/latest/userguide/resource-level-permissions.html#rlp-table)
    # Amazon Resource Name (ARN) for Automatic Management notifications you
    # want to update.
    member notification_arn : ::String, "NotificationArn"

    # List of Amazon Web Services services you want to exclude from
    # Automatic Management. You won't be notified of Service Quotas
    # utilization for Amazon Web Services services added to the Automatic
    # Management exclusion list.
    member exclusion_list : ::Hash(::String, ::Array(::String)), "ExclusionList"

    define_shape_methods
  end

  class UpdateAutoManagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
