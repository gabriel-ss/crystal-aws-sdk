require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTDeviceAdvisor
  ::AWS::Core.define_aws_enum(::AWS::IoTDeviceAdvisor::AuthenticationMethod, AuthenticationMethod,
    {X509ClientCertificate, "X509ClientCertificate", ""},
    {SignatureVersion4, "SignatureVersion4", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sends a Conflict Exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Sends a Conflict Exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateSuiteDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Creates a Device Advisor test suite with suite definition
    # configuration.
    member suite_definition_configuration : AWS::IoTDeviceAdvisor::SuiteDefinitionConfiguration, "suiteDefinitionConfiguration", required: true

    # The tags to be attached to the suite definition.
    member tags : ::Hash(::String, ::String), "tags"

    # The client token for the test suite definition creation. This token is
    # used for tracking test suite definition creation using retries and
    # obtaining its status. This parameter is optional.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSuiteDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The UUID of the test suite created.
    member suite_definition_id : ::String, "suiteDefinitionId"

    # The Amazon Resource Name (ARN) of the test suite.
    member suite_definition_arn : ::String, "suiteDefinitionArn"

    # The suite definition name of the test suite. This is a required
    # parameter.
    member suite_definition_name : ::String, "suiteDefinitionName"

    # The timestamp of when the test suite was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteSuiteDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID of the test suite to be deleted.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    define_shape_methods
  end

  class DeleteSuiteDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information of a test device. A thing ARN, certificate ARN or device
  # role ARN is required.
  class DeviceUnderTest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lists device's thing ARN.
    member thing_arn : ::String, "thingArn"

    # Lists device's certificate ARN.
    member certificate_arn : ::String, "certificateArn"

    # Lists device's role ARN.
    member device_role_arn : ::String, "deviceRoleArn"

    define_shape_methods
  end

  class GetEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The thing ARN of the device. This is an optional parameter.
    member thing_arn : ::String, "thingArn", ignore_serialize: true, http: {location: :query, wire: "thingArn"}

    # The certificate ARN of the device. This is an optional parameter.
    member certificate_arn : ::String, "certificateArn", ignore_serialize: true, http: {location: :query, wire: "certificateArn"}

    # The device role ARN of the device. This is an optional parameter.
    member device_role_arn : ::String, "deviceRoleArn", ignore_serialize: true, http: {location: :query, wire: "deviceRoleArn"}

    # The authentication method used during the device connection.
    member authentication_method : (AWS::IoTDeviceAdvisor::AuthenticationMethod | ::String), "authenticationMethod", converter: AWS::IoTDeviceAdvisor::Converters::AuthenticationMethod, ignore_serialize: true, http: {location: :query, wire: "authenticationMethod"}

    define_shape_methods
  end

  class GetEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response of an Device Advisor endpoint.
    member endpoint : ::String, "endpoint"

    define_shape_methods
  end

  class GetSuiteDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID of the test suite to get.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    # Suite definition version of the test suite to get.
    member suite_definition_version : ::String, "suiteDefinitionVersion", ignore_serialize: true, http: {location: :query, wire: "suiteDefinitionVersion"}

    define_shape_methods
  end

  class GetSuiteDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Suite definition ID of the suite definition.
    member suite_definition_id : ::String, "suiteDefinitionId"

    # The ARN of the suite definition.
    member suite_definition_arn : ::String, "suiteDefinitionArn"

    # Suite definition version of the suite definition.
    member suite_definition_version : ::String, "suiteDefinitionVersion"

    # Latest suite definition version of the suite definition.
    member latest_version : ::String, "latestVersion"

    # Suite configuration of the suite definition.
    member suite_definition_configuration : AWS::IoTDeviceAdvisor::SuiteDefinitionConfiguration, "suiteDefinitionConfiguration"

    # Date (in Unix epoch time) when the suite definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Date (in Unix epoch time) when the suite definition was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # Tags attached to the suite definition.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetSuiteRunReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID of the test suite.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    # **Required.**
    # Suite run ID of the test suite run.
    member suite_run_id : ::String, "suiteRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteRunId"}

    define_shape_methods
  end

  class GetSuiteRunReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Download URL of the qualification report.
    member qualification_report_download_url : ::String, "qualificationReportDownloadUrl"

    define_shape_methods
  end

  class GetSuiteRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID for the test suite run.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    # **Required.**
    # Suite run ID for the test suite run.
    member suite_run_id : ::String, "suiteRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteRunId"}

    define_shape_methods
  end

  class GetSuiteRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Suite definition ID for the test suite run.
    member suite_definition_id : ::String, "suiteDefinitionId"

    # Suite definition version for the test suite run.
    member suite_definition_version : ::String, "suiteDefinitionVersion"

    # Suite run ID for the test suite run.
    member suite_run_id : ::String, "suiteRunId"

    # The ARN of the suite run.
    member suite_run_arn : ::String, "suiteRunArn"

    # Suite run configuration for the test suite run.
    member suite_run_configuration : AWS::IoTDeviceAdvisor::SuiteRunConfiguration, "suiteRunConfiguration"

    # Test results for the test suite run.
    member test_result : AWS::IoTDeviceAdvisor::TestResult, "testResult"

    # Date (in Unix epoch time) when the test suite run started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # Date (in Unix epoch time) when the test suite run ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Status for the test suite run.
    member status : (AWS::IoTDeviceAdvisor::SuiteRunStatus | ::String), "status", converter: AWS::IoTDeviceAdvisor::Converters::SuiteRunStatus

    # Error reason for any test suite run failure.
    member error_reason : ::String, "errorReason"

    # The tags attached to the suite run.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Show Group Result.
  class GroupResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Group result ID.
    member group_id : ::String, "groupId"

    # Group Result Name.
    member group_name : ::String, "groupName"

    # Tests under Group Result.
    member tests : ::Array(AWS::IoTDeviceAdvisor::TestCaseRun), "tests"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sends an Internal Failure Exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Sends an Internal Failure exception.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListSuiteDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at once.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to get the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSuiteDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that provide summaries of information about the
    # suite definitions in the list.
    member suite_definition_information_list : ::Array(AWS::IoTDeviceAdvisor::SuiteDefinitionInformation), "suiteDefinitionInformationList"

    # A token used to get the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSuiteRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lists the test suite runs of the specified test suite based on suite
    # definition ID.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, http: {location: :query, wire: "suiteDefinitionId"}

    # Must be passed along with `suiteDefinitionId`. Lists the test suite
    # runs of the specified test suite based on suite definition version.
    member suite_definition_version : ::String, "suiteDefinitionVersion", ignore_serialize: true, http: {location: :query, wire: "suiteDefinitionVersion"}

    # The maximum number of results to return at once.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSuiteRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that provide summaries of information about the
    # suite runs in the list.
    member suite_runs_list : ::Array(AWS::IoTDeviceAdvisor::SuiteRunInformation), "suiteRunsList"

    # A token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN of the IoT Device Advisor resource. This can be
    # SuiteDefinition ARN or SuiteRun ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags attached to the IoT Device Advisor resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTDeviceAdvisor::Protocol, Protocol,
    {Mqttv311, "MqttV3_1_1", ""},
    {Mqttv5, "MqttV5", ""},
    {Mqttv311OverWebSocket, "MqttV3_1_1_OverWebSocket", ""},
    {Mqttv5OverWebSocket, "MqttV5_OverWebSocket", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sends a Resource Not Found Exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Sends a Resource Not Found exception.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class StartSuiteRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID of the test suite.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    # Suite definition version of the test suite.
    member suite_definition_version : ::String, "suiteDefinitionVersion"

    # **Required.**
    # Suite run configuration.
    member suite_run_configuration : AWS::IoTDeviceAdvisor::SuiteRunConfiguration, "suiteRunConfiguration", required: true

    # The tags to be attached to the suite run.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartSuiteRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Suite Run ID of the started suite run.
    member suite_run_id : ::String, "suiteRunId"

    # Amazon Resource Name (ARN) of the started suite run.
    member suite_run_arn : ::String, "suiteRunArn"

    # Starts a Device Advisor test suite run based on suite create time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The response of an Device Advisor test endpoint.
    member endpoint : ::String, "endpoint"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTDeviceAdvisor::Status, Status,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
    {Canceled, "CANCELED", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {PassWithWarnings, "PASS_WITH_WARNINGS", ""},
    {Error, "ERROR", ""},
  )

  class StopSuiteRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID of the test suite run to be stopped.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    # **Required.**
    # Suite run ID of the test suite run to be stopped.
    member suite_run_id : ::String, "suiteRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteRunId"}

    define_shape_methods
  end

  class StopSuiteRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Gets the suite definition configuration.
  class SuiteDefinitionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Gets the suite definition name. This is a required parameter.
    member suite_definition_name : ::String, "suiteDefinitionName", required: true

    # Gets the devices configured.
    member devices : ::Array(AWS::IoTDeviceAdvisor::DeviceUnderTest), "devices"

    # Gets the tests intended for qualification in a suite.
    member intended_for_qualification : ::Bool, "intendedForQualification"

    # Verifies if the test suite is a long duration test.
    member is_long_duration_test : ::Bool, "isLongDurationTest"

    # **Required.**
    # Gets the test suite root group. This is a required parameter. For
    # updating or creating the latest qualification suite, if
    # `intendedForQualification` is set to true, `rootGroup` can be an empty
    # string. If `intendedForQualification` is false, `rootGroup` cannot be
    # an empty string. If `rootGroup` is empty, and
    # `intendedForQualification` is set to true, all the qualification tests
    # are included, and the configuration is default.
    #
    # For a qualification suite, the minimum length is 0, and the maximum is
    # 2048. For a non-qualification suite, the minimum length is 1, and the
    # maximum is 2048.
    member root_group : ::String, "rootGroup", required: true

    # **Required.**
    # Gets the device permission ARN. This is a required parameter.
    member device_permission_role_arn : ::String, "devicePermissionRoleArn", required: true

    # Sets the MQTT protocol that is configured in the suite definition.
    member protocol : (AWS::IoTDeviceAdvisor::Protocol | ::String), "protocol", converter: AWS::IoTDeviceAdvisor::Converters::Protocol

    define_shape_methods
  end

  # Information about the suite definition.
  class SuiteDefinitionInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Suite definition ID of the test suite.
    member suite_definition_id : ::String, "suiteDefinitionId"

    # Suite name of the test suite.
    member suite_definition_name : ::String, "suiteDefinitionName"

    # Specifies the devices that are under test for the test suite.
    member default_devices : ::Array(AWS::IoTDeviceAdvisor::DeviceUnderTest), "defaultDevices"

    # Specifies if the test suite is intended for qualification.
    member intended_for_qualification : ::Bool, "intendedForQualification"

    # Verifies if the test suite is a long duration test.
    member is_long_duration_test : ::Bool, "isLongDurationTest"

    # Gets the MQTT protocol that is configured in the suite definition.
    member protocol : (AWS::IoTDeviceAdvisor::Protocol | ::String), "protocol", converter: AWS::IoTDeviceAdvisor::Converters::Protocol

    # Date (in Unix epoch time) when the test suite was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Gets suite run configuration.
  class SuiteRunConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Sets the primary device for the test suite run. This requires a thing
    # ARN or a certificate ARN.
    member primary_device : AWS::IoTDeviceAdvisor::DeviceUnderTest, "primaryDevice", required: true

    # Sets test case list.
    member selected_test_list : ::Array(::String), "selectedTestList"

    # TRUE if multiple test suites run in parallel.
    member parallel_run : ::Bool, "parallelRun"

    define_shape_methods
  end

  # Information about the suite run.
  #
  # Requires permission to access the
  # [SuiteRunInformation](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
  # action.
  class SuiteRunInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Suite definition ID of the suite run.
    member suite_definition_id : ::String, "suiteDefinitionId"

    # Suite definition version of the suite run.
    member suite_definition_version : ::String, "suiteDefinitionVersion"

    # Suite definition name of the suite run.
    member suite_definition_name : ::String, "suiteDefinitionName"

    # Suite run ID of the suite run.
    member suite_run_id : ::String, "suiteRunId"

    # Date (in Unix epoch time) when the suite run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Date (in Unix epoch time) when the suite run was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # Date (in Unix epoch time) when the suite run ended.
    member end_at : ::Time, "endAt", converter: AWS::JSON::EpochSecondsConverter

    # Status of the suite run.
    member status : (AWS::IoTDeviceAdvisor::SuiteRunStatus | ::String), "status", converter: AWS::IoTDeviceAdvisor::Converters::SuiteRunStatus

    # Number of test cases that passed in the suite run.
    member passed : ::Int32, "passed"

    # Number of test cases that failed in the suite run.
    member failed : ::Int32, "failed"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTDeviceAdvisor::SuiteRunStatus, SuiteRunStatus,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
    {Canceled, "CANCELED", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {PassWithWarnings, "PASS_WITH_WARNINGS", ""},
    {Error, "ERROR", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN of an IoT Device Advisor resource. This can be
    # SuiteDefinition ARN or SuiteRun ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to be attached to the IoT Device Advisor resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides the test case run.
  class TestCaseRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the test case run ID.
    member test_case_run_id : ::String, "testCaseRunId"

    # Provides the test case run definition ID.
    member test_case_definition_id : ::String, "testCaseDefinitionId"

    # Provides the test case run definition name.
    member test_case_definition_name : ::String, "testCaseDefinitionName"

    # Provides the test case run status. Status is one of the following:
    #
    # - `PASS`: Test passed.
    # - `FAIL`: Test failed.
    # - `PENDING`: Test has not started running but is scheduled.
    # - `RUNNING`: Test is running.
    # - `STOPPING`: Test is performing cleanup steps. You will see this
    #   status only if you stop a suite run.
    # - `STOPPED` Test is stopped. You will see this status only if you stop
    #   a suite run.
    # - `PASS_WITH_WARNINGS`: Test passed with warnings.
    # - `ERORR`: Test faced an error when running due to an internal issue.
    member status : (AWS::IoTDeviceAdvisor::Status | ::String), "status", converter: AWS::IoTDeviceAdvisor::Converters::Status

    # Provides test case run start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # Provides test case run end time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Provides test case run log URL.
    member log_url : ::String, "logUrl"

    # Provides test case run warnings.
    member warnings : ::String, "warnings"

    # Provides test case run failure result.
    member failure : ::String, "failure"

    # Provides the test scenarios for the test case run.
    member test_scenarios : ::Array(AWS::IoTDeviceAdvisor::TestCaseScenario), "testScenarios"

    define_shape_methods
  end

  # Provides test case scenario.
  class TestCaseScenario
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides test case scenario ID.
    member test_case_scenario_id : ::String, "testCaseScenarioId"

    # Provides test case scenario type. Type is one of the following:
    #
    # - Advanced
    # - Basic
    member test_case_scenario_type : (AWS::IoTDeviceAdvisor::TestCaseScenarioType | ::String), "testCaseScenarioType", converter: AWS::IoTDeviceAdvisor::Converters::TestCaseScenarioType

    # Provides the test case scenario status. Status is one of the
    # following:
    #
    # - `PASS`: Test passed.
    # - `FAIL`: Test failed.
    # - `PENDING`: Test has not started running but is scheduled.
    # - `RUNNING`: Test is running.
    # - `STOPPING`: Test is performing cleanup steps. You will see this
    #   status only if you stop a suite run.
    # - `STOPPED` Test is stopped. You will see this status only if you stop
    #   a suite run.
    # - `PASS_WITH_WARNINGS`: Test passed with warnings.
    # - `ERORR`: Test faced an error when running due to an internal issue.
    member status : (AWS::IoTDeviceAdvisor::TestCaseScenarioStatus | ::String), "status", converter: AWS::IoTDeviceAdvisor::Converters::TestCaseScenarioStatus

    # Provides test case scenario failure result.
    member failure : ::String, "failure"

    # Provides test case scenario system messages if any.
    member system_message : ::String, "systemMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTDeviceAdvisor::TestCaseScenarioStatus, TestCaseScenarioStatus,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
    {Canceled, "CANCELED", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {PassWithWarnings, "PASS_WITH_WARNINGS", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTDeviceAdvisor::TestCaseScenarioType, TestCaseScenarioType,
    {Advanced, "Advanced", ""},
    {Basic, "Basic", ""},
  )

  # Show each group result.
  class TestResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Show each group of test results.
    member groups : ::Array(AWS::IoTDeviceAdvisor::GroupResult), "groups"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN of an IoT Device Advisor resource. This can be
    # SuiteDefinition ARN or SuiteRun ARN.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # List of tag keys to remove from the IoT Device Advisor resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSuiteDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Suite definition ID of the test suite to be updated.
    member suite_definition_id : ::String, "suiteDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "suiteDefinitionId"}

    # **Required.**
    # Updates a Device Advisor test suite with suite definition
    # configuration.
    member suite_definition_configuration : AWS::IoTDeviceAdvisor::SuiteDefinitionConfiguration, "suiteDefinitionConfiguration", required: true

    define_shape_methods
  end

  class UpdateSuiteDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Suite definition ID of the updated test suite.
    member suite_definition_id : ::String, "suiteDefinitionId"

    # Amazon Resource Name (ARN) of the updated test suite.
    member suite_definition_arn : ::String, "suiteDefinitionArn"

    # Updates the suite definition name. This is a required parameter.
    member suite_definition_name : ::String, "suiteDefinitionName"

    # Suite definition version of the updated test suite.
    member suite_definition_version : ::String, "suiteDefinitionVersion"

    # Timestamp of when the test suite was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp of when the test suite was updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sends a Validation Exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Sends a validation exception.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
