require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MigrationHubConfig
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

  class CreateHomeRegionControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the home region of the calling account.
    member home_region : ::String, "HomeRegion", required: true

    # **Required.**
    # The account for which this command sets up a home region control. The
    # `Target` is always of type `ACCOUNT`.
    member target : AWS::MigrationHubConfig::Target, "Target", required: true

    # Optional Boolean flag to indicate whether any effect should take
    # place. It tests whether the caller has permission to make the call.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class CreateHomeRegionControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This object is the `HomeRegionControl` object that's returned by a
    # successful call to `CreateHomeRegionControl`.
    member home_region_control : AWS::MigrationHubConfig::HomeRegionControl, "HomeRegionControl"

    define_shape_methods
  end

  class DeleteHomeRegionControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that's generated for each home region control.
    # It's always a string that begins with "hrc-" followed by 12 lowercase
    # letters and numbers.
    member control_id : ::String, "ControlId", required: true

    define_shape_methods
  end

  class DeleteHomeRegionControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeHomeRegionControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ControlID` is a unique identifier string of your
    # `HomeRegionControl` object.
    member control_id : ::String, "ControlId"

    # The name of the home region you'd like to view.
    member home_region : ::String, "HomeRegion"

    # The target parameter specifies the identifier to which the home region
    # is applied, which is always of type `ACCOUNT`. It applies the home
    # region to the current `ACCOUNT`.
    member target : AWS::MigrationHubConfig::Target, "Target"

    # The maximum number of filtering results to display per page.
    member max_results : ::Int32, "MaxResults"

    # If a `NextToken` was returned by a previous call, more results are
    # available. To retrieve the next page of results, make the call again
    # using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeHomeRegionControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains your `HomeRegionControl` objects.
    member home_region_controls : ::Array(AWS::MigrationHubConfig::HomeRegionControl), "HomeRegionControls"

    # If a `NextToken` was returned by a previous call, more results are
    # available. To retrieve the next page of results, make the call again
    # using the returned token in `NextToken`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct DryRunOperationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised to indicate that authorization of an action was
  # successful, when the `DryRun` flag is set to true.
  class DryRunOperation < ServiceError
    json_error DryRunOperationPayload, message: message, message_key: "Message"
  end

  class GetHomeRegionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetHomeRegionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the home region of the calling account.
    member home_region : ::String, "HomeRegion"

    define_shape_methods
  end

  # A home region control is an object that specifies the home region for an
  # account, with some additional information. It contains a target (always
  # of type `ACCOUNT`), an ID, and a time at which the home region was set.
  class HomeRegionControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier that's generated for each home region control.
    # It's always a string that begins with "hrc-" followed by 12 lowercase
    # letters and numbers.
    member control_id : ::String, "ControlId"

    # The AWS Region that's been set as home region. For example,
    # "us-west-2" or "eu-central-1" are valid home regions.
    member home_region : ::String, "HomeRegion"

    # The target parameter specifies the identifier to which the home region
    # is applied, which is always an `ACCOUNT`. It applies the home region
    # to the current `ACCOUNT`.
    member target : AWS::MigrationHubConfig::Target, "Target"

    # A timestamp representing the time when the customer called
    # `CreateHomeregionControl` and set the home region for the account.
    member requested_time : ::Time, "RequestedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when an internal, configuration, or dependency error is
  # encountered.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when the provided input violates a policy constraint or
  # is entered in the wrong format or data type.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception raised when a request fails due to temporary unavailability of
  # the service.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # The target parameter specifies the identifier to which the home region
  # is applied, which is always an `ACCOUNT`. It applies the home region to
  # the current `ACCOUNT`.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target type is always an `ACCOUNT`.
    member type_ : (AWS::MigrationHubConfig::TargetType | ::String), "Type", converter: AWS::MigrationHubConfig::Converters::TargetType, required: true

    # The `TargetID` is a 12-character identifier of the `ACCOUNT` for which
    # the control was created. (This must be the current account.)
    member id : ::String, "Id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubConfig::TargetType, TargetType,
    {Account, "ACCOUNT", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The number of seconds the caller should wait before retrying.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end
end
