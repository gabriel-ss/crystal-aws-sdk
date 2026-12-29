require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Uxc
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this operation. Verify that
  # your IAM policy includes the required `uxc:` permissions for the
  # operation that you are calling. For more information on IAM permissions,
  # see [Amazon Web Services managed policies for Amazon Web Services
  # Management
  # Console](https://docs.aws.amazon.com/awsconsolehelpdocs/latest/gsg/security-iam-awsmanpol.html).
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Uxc::AccountColor, AccountColor,
    {None, "none", ""},
    {Pink, "pink", ""},
    {Purple, "purple", ""},
    {Darkblue, "darkBlue", ""},
    {Lightblue, "lightBlue", ""},
    {Teal, "teal", ""},
    {Green, "green", ""},
    {Yellow, "yellow", ""},
    {Orange, "orange", ""},
    {Red, "red", ""},
  )

  class GetAccountCustomizationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountCustomizationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account color preference. A value of `none` indicates that you
    # have not set a color.
    member account_color : (AWS::Uxc::AccountColor | ::String), "accountColor", converter: AWS::Uxc::Converters::AccountColor

    # The list of Amazon Web Services service identifiers that are visible
    # to the account in the Amazon Web Services Management Console. A value
    # of `null` indicates that you have not configured this feature and all
    # services are visible. For valid service identifiers, call
    # [ListServices](https://docs.aws.amazon.com/awsconsolehelpdocs/latest/APIReference/API_ListServices.html).
    member visible_services : ::Array(::String), "visibleServices"

    # The list of Amazon Web Services Region codes that are visible to the
    # account in the Amazon Web Services Management Console. A value of
    # `null` indicates that you have not configured this feature and all
    # Regions are visible. For a list of valid Region codes, see [Amazon Web
    # Services
    # Regions](https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-regions.html).
    member visible_regions : ::Array(::String), "visibleRegions"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service encountered an internal error. Try your request again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for retrieving the next page of results. Use the `nextToken`
    # value from a previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for retrieving the next page of results. This value is
    # `null` when no more results are available.
    member next_token : ::String, "nextToken"

    # The list of available Amazon Web Services service identifiers.
    member services : ::Array(::String), "services"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because of request throttling. Reduce the
  # frequency of your requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateAccountCustomizationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account color preference to set. Set to `none` to reset to the
    # default (no color).
    member account_color : (AWS::Uxc::AccountColor | ::String), "accountColor", converter: AWS::Uxc::Converters::AccountColor

    # The list of Amazon Web Services service identifiers to make visible in
    # the Amazon Web Services Management Console. Set to `null` to reset to
    # the default, which makes all services visible. For valid service
    # identifiers, call
    # [ListServices](https://docs.aws.amazon.com/awsconsolehelpdocs/latest/APIReference/API_ListServices.html).
    member visible_services : ::Array(::String), "visibleServices"

    # The list of Amazon Web Services Region codes to make visible in the
    # Amazon Web Services Management Console. Set to `null` to reset to the
    # default, which makes all Regions visible. For a list of valid Region
    # codes, see [Amazon Web Services
    # Regions](https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-regions.html).
    member visible_regions : ::Array(::String), "visibleRegions"

    define_shape_methods
  end

  class UpdateAccountCustomizationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current account color preference after the update.
    member account_color : (AWS::Uxc::AccountColor | ::String), "accountColor", converter: AWS::Uxc::Converters::AccountColor

    # The current list of visible service identifiers after the update.
    member visible_services : ::Array(::String), "visibleServices"

    # The current list of visible Region codes after the update.
    member visible_regions : ::Array(::String), "visibleRegions"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The list of fields that are invalid.
    member field_list : ::Array(AWS::Uxc::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a validation exception for a specific field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name with the validation exception.
    member path : ::String, "path", required: true

    # **Required.**
    # A message describing the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end
end
