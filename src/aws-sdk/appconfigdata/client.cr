require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppConfigData
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("appconfigdata", config, signing_name: "appconfig", sdk_id: "AppConfigData")
    end

    # Retrieves the latest deployed configuration. This API may return empty
    # configuration data if the client already has the latest version. For
    # more information about this API action and to view example CLI
    # commands that show how to use it with the StartConfigurationSession
    # API action, see [Retrieving the
    # configuration](http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-retrieving-the-configuration)
    # in the *AppConfig User Guide*.
    #
    # **Important:**
    #
    # Note the following important information.
    #
    # - Each configuration token is only valid for one call to
    #   `GetLatestConfiguration`. The `GetLatestConfiguration` response
    #   includes a `NextPollConfigurationToken` that should always replace
    #   the token used for the just-completed call in preparation for the
    #   next one.
    # - `GetLatestConfiguration` is a priced call. For more information, see
    #   [Pricing](https://aws.amazon.com/systems-manager/pricing/).
    rest_operation get_latest_configuration, "GetLatestConfiguration", ::AWS::AppConfigData::GetLatestConfigurationRequest, ::AWS::AppConfigData::GetLatestConfigurationResponse, "GET", "/configuration", decode: :response,
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Starts a configuration session used to retrieve a deployed
    # configuration. For more information about this API action and to view
    # example CLI commands that show how to use it with the
    # GetLatestConfiguration API action, see [Retrieving the
    # configuration](http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-retrieving-the-configuration)
    # in the *AppConfig User Guide*.
    rest_operation start_configuration_session, "StartConfigurationSession", ::AWS::AppConfigData::StartConfigurationSessionRequest, ::AWS::AppConfigData::StartConfigurationSessionResponse, "POST", "/configurationsessions",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    OPERATIONS = {
      {name: :get_latest_configuration, input: GetLatestConfigurationRequest, output: GetLatestConfigurationResponse, kind: :request},
      {name: :start_configuration_session, input: StartConfigurationSessionRequest, output: StartConfigurationSessionResponse, kind: :request},
    }
  end
end
