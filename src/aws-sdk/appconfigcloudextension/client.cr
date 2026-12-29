require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppConfigCloudExtension
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AppConfig", "appconfigcloudextension", "1.1", config, signing_name: "appconfig", sdk_id: "AppConfigCloudExtension")
    end

    private RETRYABLE_ERRORS_GETCONFIGURATION  = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONFIGURATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFLAG           = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFLAG          = ::Set(::String){"ThrottlingException"}
    # Returns the latest deployed configuration for an application,
    # environment, and configuration profile, served from the Extension's
    # local cache. The Extension keeps the cache current by polling AWS
    # AppConfig in the background, so repeated calls don't call AWS
    # AppConfig.
    json_operation get_configuration, "GetConfiguration", ::AWS::AppConfigCloudExtension::GetConfigurationRequest, ::AWS::AppConfigCloudExtension::GetConfigurationResponse,
      errors: [AccessDeniedException, BadGatewayException, InternalServerException, LoopDetectedException, RequestEntityTooLargeException, ServiceUnavailableException, ThrottlingException, UpgradeRequiredException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETCONFIGURATION}

    # Returns one flag of a feature flag configuration profile from the
    # Extension's local cache. For a profile with variants, the flag's rules
    # are evaluated locally against the request context.
    json_operation get_flag, "GetFlag", ::AWS::AppConfigCloudExtension::GetFlagRequest, ::AWS::AppConfigCloudExtension::GetFlagResponse,
      errors: [AccessDeniedException, BadGatewayException, InternalServerException, LoopDetectedException, RequestEntityTooLargeException, ServiceUnavailableException, ThrottlingException, UpgradeRequiredException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFLAG, throttling_error_codes: THROTTLING_ERRORS_GETFLAG}

    OPERATIONS = {
      {name: :get_configuration, input: GetConfigurationRequest, output: GetConfigurationResponse, kind: :request},
      {name: :get_flag, input: GetFlagRequest, output: GetFlagResponse, kind: :request},
    }
  end
end
