require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DeviceFarm
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("DeviceFarm_20150623", "devicefarm", "1.1", config, sdk_id: "Device Farm")
    end

    # Creates a device pool.
    json_operation create_device_pool, "CreateDevicePool", ::AWS::DeviceFarm::CreateDevicePoolRequest, ::AWS::DeviceFarm::CreateDevicePoolResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Creates a profile that can be applied to one or more private fleet
    # device instances.
    json_operation create_instance_profile, "CreateInstanceProfile", ::AWS::DeviceFarm::CreateInstanceProfileRequest, ::AWS::DeviceFarm::CreateInstanceProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Creates a network profile.
    json_operation create_network_profile, "CreateNetworkProfile", ::AWS::DeviceFarm::CreateNetworkProfileRequest, ::AWS::DeviceFarm::CreateNetworkProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Creates a project.
    json_operation create_project, "CreateProject", ::AWS::DeviceFarm::CreateProjectRequest, ::AWS::DeviceFarm::CreateProjectResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException, TagOperationException]

    # Specifies and starts a remote access session.
    json_operation create_remote_access_session, "CreateRemoteAccessSession", ::AWS::DeviceFarm::CreateRemoteAccessSessionRequest, ::AWS::DeviceFarm::CreateRemoteAccessSessionResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Creates a Selenium testing project. Projects are used to track
    # TestGridSession instances.
    json_operation create_test_grid_project, "CreateTestGridProject", ::AWS::DeviceFarm::CreateTestGridProjectRequest, ::AWS::DeviceFarm::CreateTestGridProjectResponse,
      errors: [ArgumentException, InternalServiceException, LimitExceededException]

    # Creates a signed, short-term URL that can be passed to a Selenium
    # `RemoteWebDriver` constructor.
    json_operation create_test_grid_url, "CreateTestGridUrl", ::AWS::DeviceFarm::CreateTestGridUrlRequest, ::AWS::DeviceFarm::CreateTestGridUrlResponse,
      errors: [ArgumentException, InternalServiceException, NotFoundException],
      traits: {response_contains_sensitive: true}

    # Uploads an app or test scripts.
    json_operation create_upload, "CreateUpload", ::AWS::DeviceFarm::CreateUploadRequest, ::AWS::DeviceFarm::CreateUploadResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Creates a configuration record in Device Farm for your Amazon Virtual
    # Private Cloud (VPC) endpoint.
    json_operation create_vpce_configuration, "CreateVPCEConfiguration", ::AWS::DeviceFarm::CreateVPCEConfigurationRequest, ::AWS::DeviceFarm::CreateVPCEConfigurationResponse,
      errors: [ArgumentException, LimitExceededException, ServiceAccountException]

    # Deletes a device pool given the pool ARN. Does not allow deletion of
    # curated pools owned by the system.
    json_operation delete_device_pool, "DeleteDevicePool", ::AWS::DeviceFarm::DeleteDevicePoolRequest, ::AWS::DeviceFarm::DeleteDevicePoolResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes a profile that can be applied to one or more private device
    # instances.
    json_operation delete_instance_profile, "DeleteInstanceProfile", ::AWS::DeviceFarm::DeleteInstanceProfileRequest, ::AWS::DeviceFarm::DeleteInstanceProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes a network profile.
    json_operation delete_network_profile, "DeleteNetworkProfile", ::AWS::DeviceFarm::DeleteNetworkProfileRequest, ::AWS::DeviceFarm::DeleteNetworkProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes an AWS Device Farm project, given the project ARN. You cannot
    # delete a project if it has an active run or session.
    #
    # **Important:**
    #
    # You cannot undo this operation.
    json_operation delete_project, "DeleteProject", ::AWS::DeviceFarm::DeleteProjectRequest, ::AWS::DeviceFarm::DeleteProjectResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes a completed remote access session and its results. You cannot
    # delete a remote access session if it is still active.
    #
    # **Important:**
    #
    # You cannot undo this operation.
    json_operation delete_remote_access_session, "DeleteRemoteAccessSession", ::AWS::DeviceFarm::DeleteRemoteAccessSessionRequest, ::AWS::DeviceFarm::DeleteRemoteAccessSessionResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes the run, given the run ARN. You cannot delete a run if it is
    # still active.
    #
    # **Important:**
    #
    # You cannot undo this operation.
    json_operation delete_run, "DeleteRun", ::AWS::DeviceFarm::DeleteRunRequest, ::AWS::DeviceFarm::DeleteRunResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes a Selenium testing project and all content generated under it.
    # You cannot delete a project if it has active sessions.
    #
    # **Important:**
    #
    # You cannot undo this operation.
    json_operation delete_test_grid_project, "DeleteTestGridProject", ::AWS::DeviceFarm::DeleteTestGridProjectRequest, ::AWS::DeviceFarm::DeleteTestGridProjectResponse,
      errors: [ArgumentException, CannotDeleteException, InternalServiceException, NotFoundException]

    # Deletes an upload given the upload ARN.
    json_operation delete_upload, "DeleteUpload", ::AWS::DeviceFarm::DeleteUploadRequest, ::AWS::DeviceFarm::DeleteUploadResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Deletes a configuration for your Amazon Virtual Private Cloud (VPC)
    # endpoint.
    json_operation delete_vpce_configuration, "DeleteVPCEConfiguration", ::AWS::DeviceFarm::DeleteVPCEConfigurationRequest, ::AWS::DeviceFarm::DeleteVPCEConfigurationResponse,
      errors: [ArgumentException, InvalidOperationException, NotFoundException, ServiceAccountException]

    # Returns the number of unmetered iOS or unmetered Android devices that
    # have been purchased by the account.
    json_operation get_account_settings, "GetAccountSettings", ::AWS::DeviceFarm::GetAccountSettingsRequest, ::AWS::DeviceFarm::GetAccountSettingsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about a unique device type.
    json_operation get_device, "GetDevice", ::AWS::DeviceFarm::GetDeviceRequest, ::AWS::DeviceFarm::GetDeviceResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns information about a device instance that belongs to a private
    # device fleet.
    json_operation get_device_instance, "GetDeviceInstance", ::AWS::DeviceFarm::GetDeviceInstanceRequest, ::AWS::DeviceFarm::GetDeviceInstanceResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about a device pool.
    json_operation get_device_pool, "GetDevicePool", ::AWS::DeviceFarm::GetDevicePoolRequest, ::AWS::DeviceFarm::GetDevicePoolResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about compatibility with a device pool.
    json_operation get_device_pool_compatibility, "GetDevicePoolCompatibility", ::AWS::DeviceFarm::GetDevicePoolCompatibilityRequest, ::AWS::DeviceFarm::GetDevicePoolCompatibilityResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns information about the specified instance profile.
    json_operation get_instance_profile, "GetInstanceProfile", ::AWS::DeviceFarm::GetInstanceProfileRequest, ::AWS::DeviceFarm::GetInstanceProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about a job.
    json_operation get_job, "GetJob", ::AWS::DeviceFarm::GetJobRequest, ::AWS::DeviceFarm::GetJobResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Returns information about a network profile.
    json_operation get_network_profile, "GetNetworkProfile", ::AWS::DeviceFarm::GetNetworkProfileRequest, ::AWS::DeviceFarm::GetNetworkProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets the current status and future status of all offerings purchased
    # by an AWS account. The response indicates how many offerings are
    # currently available and the offerings that will be available in the
    # next period. The API returns a `NotEligible` error if the user is not
    # permitted to invoke the operation. If you must be able to invoke this
    # operation, contact
    # [aws-devicefarm-support@amazon.com](mailto:aws-devicefarm-support@amazon.com).
    json_operation get_offering_status, "GetOfferingStatus", ::AWS::DeviceFarm::GetOfferingStatusRequest, ::AWS::DeviceFarm::GetOfferingStatusResponse,
      errors: [ArgumentException, LimitExceededException, NotEligibleException, NotFoundException, ServiceAccountException]

    # Gets information about a project.
    json_operation get_project, "GetProject", ::AWS::DeviceFarm::GetProjectRequest, ::AWS::DeviceFarm::GetProjectResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns a link to a currently running remote access session.
    json_operation get_remote_access_session, "GetRemoteAccessSession", ::AWS::DeviceFarm::GetRemoteAccessSessionRequest, ::AWS::DeviceFarm::GetRemoteAccessSessionResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Gets information about a run.
    json_operation get_run, "GetRun", ::AWS::DeviceFarm::GetRunRequest, ::AWS::DeviceFarm::GetRunResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Gets information about a suite.
    json_operation get_suite, "GetSuite", ::AWS::DeviceFarm::GetSuiteRequest, ::AWS::DeviceFarm::GetSuiteResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about a test.
    json_operation get_test, "GetTest", ::AWS::DeviceFarm::GetTestRequest, ::AWS::DeviceFarm::GetTestResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Retrieves information about a Selenium testing project.
    json_operation get_test_grid_project, "GetTestGridProject", ::AWS::DeviceFarm::GetTestGridProjectRequest, ::AWS::DeviceFarm::GetTestGridProjectResponse,
      errors: [ArgumentException, InternalServiceException, NotFoundException]

    # A session is an instance of a browser created through a
    # `RemoteWebDriver` with the URL from `CreateTestGridUrlResult`. You can
    # use the following to look up sessions:
    #
    # - The session ARN.
    # - The project ARN and a session ID.
    json_operation get_test_grid_session, "GetTestGridSession", ::AWS::DeviceFarm::GetTestGridSessionRequest, ::AWS::DeviceFarm::GetTestGridSessionResponse,
      errors: [ArgumentException, InternalServiceException, NotFoundException]

    # Gets information about an upload.
    json_operation get_upload, "GetUpload", ::AWS::DeviceFarm::GetUploadRequest, ::AWS::DeviceFarm::GetUploadResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Returns information about the configuration settings for your Amazon
    # Virtual Private Cloud (VPC) endpoint.
    json_operation get_vpce_configuration, "GetVPCEConfiguration", ::AWS::DeviceFarm::GetVPCEConfigurationRequest, ::AWS::DeviceFarm::GetVPCEConfigurationResponse,
      errors: [ArgumentException, NotFoundException, ServiceAccountException]

    # Installs an application to the device in a remote access session. For
    # Android applications, the file must be in .apk format. For iOS
    # applications, the file must be in .ipa format.
    json_operation install_to_remote_access_session, "InstallToRemoteAccessSession", ::AWS::DeviceFarm::InstallToRemoteAccessSessionRequest, ::AWS::DeviceFarm::InstallToRemoteAccessSessionResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Gets information about artifacts.
    json_operation list_artifacts, "ListArtifacts", ::AWS::DeviceFarm::ListArtifactsRequest, ::AWS::DeviceFarm::ListArtifactsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns information about the private device instances associated with
    # one or more AWS accounts.
    json_operation list_device_instances, "ListDeviceInstances", ::AWS::DeviceFarm::ListDeviceInstancesRequest, ::AWS::DeviceFarm::ListDeviceInstancesResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about device pools.
    json_operation list_device_pools, "ListDevicePools", ::AWS::DeviceFarm::ListDevicePoolsRequest, ::AWS::DeviceFarm::ListDevicePoolsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about unique device types.
    json_operation list_devices, "ListDevices", ::AWS::DeviceFarm::ListDevicesRequest, ::AWS::DeviceFarm::ListDevicesResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns information about all the instance profiles in an AWS account.
    json_operation list_instance_profiles, "ListInstanceProfiles", ::AWS::DeviceFarm::ListInstanceProfilesRequest, ::AWS::DeviceFarm::ListInstanceProfilesResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about jobs for a given test run.
    json_operation list_jobs, "ListJobs", ::AWS::DeviceFarm::ListJobsRequest, ::AWS::DeviceFarm::ListJobsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Returns the list of available network profiles.
    json_operation list_network_profiles, "ListNetworkProfiles", ::AWS::DeviceFarm::ListNetworkProfilesRequest, ::AWS::DeviceFarm::ListNetworkProfilesResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns a list of offering promotions. Each offering promotion record
    # contains the ID and description of the promotion. The API returns a
    # `NotEligible` error if the caller is not permitted to invoke the
    # operation. Contact
    # [aws-devicefarm-support@amazon.com](mailto:aws-devicefarm-support@amazon.com)
    # if you must be able to invoke this operation.
    json_operation list_offering_promotions, "ListOfferingPromotions", ::AWS::DeviceFarm::ListOfferingPromotionsRequest, ::AWS::DeviceFarm::ListOfferingPromotionsResponse,
      errors: [ArgumentException, LimitExceededException, NotEligibleException, NotFoundException, ServiceAccountException]

    # Returns a list of products or offerings that the user can manage
    # through the API. Each offering record indicates the recurring price
    # per unit and the frequency for that offering. The API returns a
    # `NotEligible` error if the user is not permitted to invoke the
    # operation. If you must be able to invoke this operation, contact
    # [aws-devicefarm-support@amazon.com](mailto:aws-devicefarm-support@amazon.com).
    json_operation list_offerings, "ListOfferings", ::AWS::DeviceFarm::ListOfferingsRequest, ::AWS::DeviceFarm::ListOfferingsResponse,
      errors: [ArgumentException, LimitExceededException, NotEligibleException, NotFoundException, ServiceAccountException]

    # Returns a list of all historical purchases, renewals, and system
    # renewal transactions for an AWS account. The list is paginated and
    # ordered by a descending timestamp (most recent transactions are
    # first). The API returns a `NotEligible` error if the user is not
    # permitted to invoke the operation. If you must be able to invoke this
    # operation, contact
    # [aws-devicefarm-support@amazon.com](mailto:aws-devicefarm-support@amazon.com).
    json_operation list_offering_transactions, "ListOfferingTransactions", ::AWS::DeviceFarm::ListOfferingTransactionsRequest, ::AWS::DeviceFarm::ListOfferingTransactionsResponse,
      errors: [ArgumentException, LimitExceededException, NotEligibleException, NotFoundException, ServiceAccountException]

    # Gets information about projects.
    json_operation list_projects, "ListProjects", ::AWS::DeviceFarm::ListProjectsRequest, ::AWS::DeviceFarm::ListProjectsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Returns a list of all currently running remote access sessions.
    json_operation list_remote_access_sessions, "ListRemoteAccessSessions", ::AWS::DeviceFarm::ListRemoteAccessSessionsRequest, ::AWS::DeviceFarm::ListRemoteAccessSessionsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Gets information about runs, given an AWS Device Farm project ARN.
    json_operation list_runs, "ListRuns", ::AWS::DeviceFarm::ListRunsRequest, ::AWS::DeviceFarm::ListRunsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Gets information about samples, given an AWS Device Farm job ARN.
    #
    # **Important:**
    #
    # Device Farm does not support performance data samples during test
    # executions.
    json_operation list_samples, "ListSamples", ::AWS::DeviceFarm::ListSamplesRequest, ::AWS::DeviceFarm::ListSamplesResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about test suites for a given job.
    json_operation list_suites, "ListSuites", ::AWS::DeviceFarm::ListSuitesRequest, ::AWS::DeviceFarm::ListSuitesResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # List the tags for an AWS Device Farm resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DeviceFarm::ListTagsForResourceRequest, ::AWS::DeviceFarm::ListTagsForResourceResponse,
      errors: [ArgumentException, NotFoundException, TagOperationException]

    # Gets a list of all Selenium testing projects in your account.
    json_operation list_test_grid_projects, "ListTestGridProjects", ::AWS::DeviceFarm::ListTestGridProjectsRequest, ::AWS::DeviceFarm::ListTestGridProjectsResponse,
      errors: [ArgumentException, InternalServiceException]

    # Returns a list of the actions taken in a TestGridSession.
    json_operation list_test_grid_session_actions, "ListTestGridSessionActions", ::AWS::DeviceFarm::ListTestGridSessionActionsRequest, ::AWS::DeviceFarm::ListTestGridSessionActionsResponse,
      errors: [ArgumentException, InternalServiceException, NotFoundException]

    # Retrieves a list of artifacts created during the session.
    json_operation list_test_grid_session_artifacts, "ListTestGridSessionArtifacts", ::AWS::DeviceFarm::ListTestGridSessionArtifactsRequest, ::AWS::DeviceFarm::ListTestGridSessionArtifactsResponse,
      errors: [ArgumentException, InternalServiceException, NotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of sessions for a TestGridProject.
    json_operation list_test_grid_sessions, "ListTestGridSessions", ::AWS::DeviceFarm::ListTestGridSessionsRequest, ::AWS::DeviceFarm::ListTestGridSessionsResponse,
      errors: [ArgumentException, InternalServiceException, NotFoundException]

    # Gets information about tests in a given test suite.
    json_operation list_tests, "ListTests", ::AWS::DeviceFarm::ListTestsRequest, ::AWS::DeviceFarm::ListTestsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about unique problems, such as exceptions or crashes.
    #
    # Unique problems are defined as a single instance of an error across a
    # run, job, or suite. For example, if a call in your application
    # consistently raises an exception (`OutOfBoundsException in
    # MyActivity.java:386`), `ListUniqueProblems` returns a single entry
    # instead of many individual entries for that exception.
    json_operation list_unique_problems, "ListUniqueProblems", ::AWS::DeviceFarm::ListUniqueProblemsRequest, ::AWS::DeviceFarm::ListUniqueProblemsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Gets information about uploads, given an AWS Device Farm project ARN.
    json_operation list_uploads, "ListUploads", ::AWS::DeviceFarm::ListUploadsRequest, ::AWS::DeviceFarm::ListUploadsResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Returns information about all Amazon Virtual Private Cloud (VPC)
    # endpoint configurations in the AWS account.
    json_operation list_vpce_configurations, "ListVPCEConfigurations", ::AWS::DeviceFarm::ListVPCEConfigurationsRequest, ::AWS::DeviceFarm::ListVPCEConfigurationsResponse,
      errors: [ArgumentException, ServiceAccountException]

    # Immediately purchases offerings for an AWS account. Offerings renew
    # with the latest total purchased quantity for an offering, unless the
    # renewal was overridden. The API returns a `NotEligible` error if the
    # user is not permitted to invoke the operation. If you must be able to
    # invoke this operation, contact
    # [aws-devicefarm-support@amazon.com](mailto:aws-devicefarm-support@amazon.com).
    json_operation purchase_offering, "PurchaseOffering", ::AWS::DeviceFarm::PurchaseOfferingRequest, ::AWS::DeviceFarm::PurchaseOfferingResponse,
      errors: [ArgumentException, LimitExceededException, NotEligibleException, NotFoundException, ServiceAccountException]

    # Explicitly sets the quantity of devices to renew for an offering,
    # starting from the `effectiveDate` of the next period. The API returns
    # a `NotEligible` error if the user is not permitted to invoke the
    # operation. If you must be able to invoke this operation, contact
    # [aws-devicefarm-support@amazon.com](mailto:aws-devicefarm-support@amazon.com).
    json_operation renew_offering, "RenewOffering", ::AWS::DeviceFarm::RenewOfferingRequest, ::AWS::DeviceFarm::RenewOfferingResponse,
      errors: [ArgumentException, LimitExceededException, NotEligibleException, NotFoundException, ServiceAccountException]

    # Schedules a run.
    json_operation schedule_run, "ScheduleRun", ::AWS::DeviceFarm::ScheduleRunRequest, ::AWS::DeviceFarm::ScheduleRunResponse,
      errors: [ArgumentException, IdempotencyException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Initiates a stop request for the current job. AWS Device Farm
    # immediately stops the job on the device where tests have not started.
    # You are not billed for this device. On the device where tests have
    # started, setup suite and teardown suite tests run to completion on the
    # device. You are billed for setup, teardown, and any tests that were in
    # progress or already completed.
    json_operation stop_job, "StopJob", ::AWS::DeviceFarm::StopJobRequest, ::AWS::DeviceFarm::StopJobResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Ends a specified remote access session.
    json_operation stop_remote_access_session, "StopRemoteAccessSession", ::AWS::DeviceFarm::StopRemoteAccessSessionRequest, ::AWS::DeviceFarm::StopRemoteAccessSessionResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Initiates a stop request for the current test run. AWS Device Farm
    # immediately stops the run on devices where tests have not started. You
    # are not billed for these devices. On devices where tests have started
    # executing, setup suite and teardown suite tests run to completion on
    # those devices. You are billed for setup, teardown, and any tests that
    # were in progress or already completed.
    json_operation stop_run, "StopRun", ::AWS::DeviceFarm::StopRunRequest, ::AWS::DeviceFarm::StopRunResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource are not specified in the
    # request parameters, they are not changed. When a resource is deleted,
    # the tags associated with that resource are also deleted.
    json_operation tag_resource, "TagResource", ::AWS::DeviceFarm::TagResourceRequest, ::AWS::DeviceFarm::TagResourceResponse,
      errors: [ArgumentException, NotFoundException, TagOperationException, TagPolicyException, TooManyTagsException]

    # Deletes the specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::DeviceFarm::UntagResourceRequest, ::AWS::DeviceFarm::UntagResourceResponse,
      errors: [ArgumentException, NotFoundException, TagOperationException]

    # Updates information about a private device instance.
    json_operation update_device_instance, "UpdateDeviceInstance", ::AWS::DeviceFarm::UpdateDeviceInstanceRequest, ::AWS::DeviceFarm::UpdateDeviceInstanceResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Modifies the name, description, and rules in a device pool given the
    # attributes and the pool ARN. Rule updates are all-or-nothing, meaning
    # they can only be updated as a whole (or not at all).
    json_operation update_device_pool, "UpdateDevicePool", ::AWS::DeviceFarm::UpdateDevicePoolRequest, ::AWS::DeviceFarm::UpdateDevicePoolResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Updates information about an existing private device instance profile.
    json_operation update_instance_profile, "UpdateInstanceProfile", ::AWS::DeviceFarm::UpdateInstanceProfileRequest, ::AWS::DeviceFarm::UpdateInstanceProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Updates the network profile.
    json_operation update_network_profile, "UpdateNetworkProfile", ::AWS::DeviceFarm::UpdateNetworkProfileRequest, ::AWS::DeviceFarm::UpdateNetworkProfileResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Modifies the specified project name, given the project ARN and a new
    # name.
    json_operation update_project, "UpdateProject", ::AWS::DeviceFarm::UpdateProjectRequest, ::AWS::DeviceFarm::UpdateProjectResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException]

    # Change details of a project.
    json_operation update_test_grid_project, "UpdateTestGridProject", ::AWS::DeviceFarm::UpdateTestGridProjectRequest, ::AWS::DeviceFarm::UpdateTestGridProjectResponse,
      errors: [ArgumentException, InternalServiceException, LimitExceededException, NotFoundException]

    # Updates an uploaded test spec.
    json_operation update_upload, "UpdateUpload", ::AWS::DeviceFarm::UpdateUploadRequest, ::AWS::DeviceFarm::UpdateUploadResponse,
      errors: [ArgumentException, LimitExceededException, NotFoundException, ServiceAccountException],
      traits: {response_contains_sensitive: true}

    # Updates information about an Amazon Virtual Private Cloud (VPC)
    # endpoint configuration.
    json_operation update_vpce_configuration, "UpdateVPCEConfiguration", ::AWS::DeviceFarm::UpdateVPCEConfigurationRequest, ::AWS::DeviceFarm::UpdateVPCEConfigurationResponse,
      errors: [ArgumentException, InvalidOperationException, NotFoundException, ServiceAccountException]

    def get_offering_status_pages(input : GetOfferingStatusRequest) : ::Iterator(GetOfferingStatusResponse)
      Paginators::GetOfferingStatus.new(self, input)
    end

    define_kwargs_overload(:get_offering_status_pages, GetOfferingStatusRequest, ::Iterator(GetOfferingStatusResponse))

    def list_artifacts_pages(input : ListArtifactsRequest) : ::Iterator(ListArtifactsResponse)
      Paginators::ListArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_artifacts_pages, ListArtifactsRequest, ::Iterator(ListArtifactsResponse))

    def list_artifacts_each_item(input : ListArtifactsRequest) : ::Iterator(Artifact)
      list_artifacts_pages(input).flat_map do |page|
        page.artifacts || ::Array(Artifact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_artifacts_each_item, ListArtifactsRequest, ::Iterator(Artifact))

    def list_device_pools_pages(input : ListDevicePoolsRequest) : ::Iterator(ListDevicePoolsResponse)
      Paginators::ListDevicePools.new(self, input)
    end

    define_kwargs_overload(:list_device_pools_pages, ListDevicePoolsRequest, ::Iterator(ListDevicePoolsResponse))

    def list_device_pools_each_item(input : ListDevicePoolsRequest) : ::Iterator(DevicePool)
      list_device_pools_pages(input).flat_map do |page|
        page.device_pools || ::Array(DevicePool?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_device_pools_each_item, ListDevicePoolsRequest, ::Iterator(DevicePool))

    def list_devices_pages(input : ListDevicesRequest) : ::Iterator(ListDevicesResponse)
      Paginators::ListDevices.new(self, input)
    end

    define_kwargs_overload(:list_devices_pages, ListDevicesRequest, ::Iterator(ListDevicesResponse))

    def list_devices_each_item(input : ListDevicesRequest) : ::Iterator(Device)
      list_devices_pages(input).flat_map do |page|
        page.devices || ::Array(Device?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_devices_each_item, ListDevicesRequest, ::Iterator(Device))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(Job)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(Job))

    def list_offerings_pages(input : ListOfferingsRequest) : ::Iterator(ListOfferingsResponse)
      Paginators::ListOfferings.new(self, input)
    end

    define_kwargs_overload(:list_offerings_pages, ListOfferingsRequest, ::Iterator(ListOfferingsResponse))

    def list_offerings_each_item(input : ListOfferingsRequest) : ::Iterator(Offering)
      list_offerings_pages(input).flat_map do |page|
        page.offerings || ::Array(Offering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_offerings_each_item, ListOfferingsRequest, ::Iterator(Offering))

    def list_offering_transactions_pages(input : ListOfferingTransactionsRequest) : ::Iterator(ListOfferingTransactionsResponse)
      Paginators::ListOfferingTransactions.new(self, input)
    end

    define_kwargs_overload(:list_offering_transactions_pages, ListOfferingTransactionsRequest, ::Iterator(ListOfferingTransactionsResponse))

    def list_offering_transactions_each_item(input : ListOfferingTransactionsRequest) : ::Iterator(OfferingTransaction)
      list_offering_transactions_pages(input).flat_map do |page|
        page.offering_transactions || ::Array(OfferingTransaction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_offering_transactions_each_item, ListOfferingTransactionsRequest, ::Iterator(OfferingTransaction))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(Project)
      list_projects_pages(input).flat_map do |page|
        page.projects || ::Array(Project?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(Project))

    def list_runs_pages(input : ListRunsRequest) : ::Iterator(ListRunsResponse)
      Paginators::ListRuns.new(self, input)
    end

    define_kwargs_overload(:list_runs_pages, ListRunsRequest, ::Iterator(ListRunsResponse))

    def list_runs_each_item(input : ListRunsRequest) : ::Iterator(Run)
      list_runs_pages(input).flat_map do |page|
        page.runs || ::Array(Run?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_runs_each_item, ListRunsRequest, ::Iterator(Run))

    def list_samples_pages(input : ListSamplesRequest) : ::Iterator(ListSamplesResponse)
      Paginators::ListSamples.new(self, input)
    end

    define_kwargs_overload(:list_samples_pages, ListSamplesRequest, ::Iterator(ListSamplesResponse))

    def list_samples_each_item(input : ListSamplesRequest) : ::Iterator(Sample)
      list_samples_pages(input).flat_map do |page|
        page.samples || ::Array(Sample?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_samples_each_item, ListSamplesRequest, ::Iterator(Sample))

    def list_suites_pages(input : ListSuitesRequest) : ::Iterator(ListSuitesResponse)
      Paginators::ListSuites.new(self, input)
    end

    define_kwargs_overload(:list_suites_pages, ListSuitesRequest, ::Iterator(ListSuitesResponse))

    def list_suites_each_item(input : ListSuitesRequest) : ::Iterator(Suite)
      list_suites_pages(input).flat_map do |page|
        page.suites || ::Array(Suite?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_suites_each_item, ListSuitesRequest, ::Iterator(Suite))

    def list_test_grid_projects_pages(input : ListTestGridProjectsRequest) : ::Iterator(ListTestGridProjectsResponse)
      Paginators::ListTestGridProjects.new(self, input)
    end

    define_kwargs_overload(:list_test_grid_projects_pages, ListTestGridProjectsRequest, ::Iterator(ListTestGridProjectsResponse))

    def list_test_grid_projects_each_item(input : ListTestGridProjectsRequest) : ::Iterator(TestGridProject)
      list_test_grid_projects_pages(input).flat_map do |page|
        page.test_grid_projects || ::Array(TestGridProject?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_grid_projects_each_item, ListTestGridProjectsRequest, ::Iterator(TestGridProject))

    def list_test_grid_session_actions_pages(input : ListTestGridSessionActionsRequest) : ::Iterator(ListTestGridSessionActionsResponse)
      Paginators::ListTestGridSessionActions.new(self, input)
    end

    define_kwargs_overload(:list_test_grid_session_actions_pages, ListTestGridSessionActionsRequest, ::Iterator(ListTestGridSessionActionsResponse))

    def list_test_grid_session_actions_each_item(input : ListTestGridSessionActionsRequest) : ::Iterator(TestGridSessionAction)
      list_test_grid_session_actions_pages(input).flat_map do |page|
        page.actions || ::Array(TestGridSessionAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_grid_session_actions_each_item, ListTestGridSessionActionsRequest, ::Iterator(TestGridSessionAction))

    def list_test_grid_session_artifacts_pages(input : ListTestGridSessionArtifactsRequest) : ::Iterator(ListTestGridSessionArtifactsResponse)
      Paginators::ListTestGridSessionArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_test_grid_session_artifacts_pages, ListTestGridSessionArtifactsRequest, ::Iterator(ListTestGridSessionArtifactsResponse))

    def list_test_grid_session_artifacts_each_item(input : ListTestGridSessionArtifactsRequest) : ::Iterator(TestGridSessionArtifact)
      list_test_grid_session_artifacts_pages(input).flat_map do |page|
        page.artifacts || ::Array(TestGridSessionArtifact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_grid_session_artifacts_each_item, ListTestGridSessionArtifactsRequest, ::Iterator(TestGridSessionArtifact))

    def list_test_grid_sessions_pages(input : ListTestGridSessionsRequest) : ::Iterator(ListTestGridSessionsResponse)
      Paginators::ListTestGridSessions.new(self, input)
    end

    define_kwargs_overload(:list_test_grid_sessions_pages, ListTestGridSessionsRequest, ::Iterator(ListTestGridSessionsResponse))

    def list_test_grid_sessions_each_item(input : ListTestGridSessionsRequest) : ::Iterator(TestGridSession)
      list_test_grid_sessions_pages(input).flat_map do |page|
        page.test_grid_sessions || ::Array(TestGridSession?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_grid_sessions_each_item, ListTestGridSessionsRequest, ::Iterator(TestGridSession))

    def list_tests_pages(input : ListTestsRequest) : ::Iterator(ListTestsResponse)
      Paginators::ListTests.new(self, input)
    end

    define_kwargs_overload(:list_tests_pages, ListTestsRequest, ::Iterator(ListTestsResponse))

    def list_tests_each_item(input : ListTestsRequest) : ::Iterator(Test)
      list_tests_pages(input).flat_map do |page|
        page.tests || ::Array(Test?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tests_each_item, ListTestsRequest, ::Iterator(Test))

    def list_unique_problems_pages(input : ListUniqueProblemsRequest) : ::Iterator(ListUniqueProblemsResponse)
      Paginators::ListUniqueProblems.new(self, input)
    end

    define_kwargs_overload(:list_unique_problems_pages, ListUniqueProblemsRequest, ::Iterator(ListUniqueProblemsResponse))

    def list_uploads_pages(input : ListUploadsRequest) : ::Iterator(ListUploadsResponse)
      Paginators::ListUploads.new(self, input)
    end

    define_kwargs_overload(:list_uploads_pages, ListUploadsRequest, ::Iterator(ListUploadsResponse))

    def list_uploads_each_item(input : ListUploadsRequest) : ::Iterator(Upload)
      list_uploads_pages(input).flat_map do |page|
        page.uploads || ::Array(Upload?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_uploads_each_item, ListUploadsRequest, ::Iterator(Upload))
    OPERATIONS = {
      {name: :create_device_pool, input: CreateDevicePoolRequest, output: CreateDevicePoolResponse, kind: :request},
      {name: :create_instance_profile, input: CreateInstanceProfileRequest, output: CreateInstanceProfileResponse, kind: :request},
      {name: :create_network_profile, input: CreateNetworkProfileRequest, output: CreateNetworkProfileResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :create_remote_access_session, input: CreateRemoteAccessSessionRequest, output: CreateRemoteAccessSessionResponse, kind: :request},
      {name: :create_test_grid_project, input: CreateTestGridProjectRequest, output: CreateTestGridProjectResponse, kind: :request},
      {name: :create_test_grid_url, input: CreateTestGridUrlRequest, output: CreateTestGridUrlResponse, kind: :request},
      {name: :create_upload, input: CreateUploadRequest, output: CreateUploadResponse, kind: :request},
      {name: :create_vpce_configuration, input: CreateVPCEConfigurationRequest, output: CreateVPCEConfigurationResponse, kind: :request},
      {name: :delete_device_pool, input: DeleteDevicePoolRequest, output: DeleteDevicePoolResponse, kind: :request},
      {name: :delete_instance_profile, input: DeleteInstanceProfileRequest, output: DeleteInstanceProfileResponse, kind: :request},
      {name: :delete_network_profile, input: DeleteNetworkProfileRequest, output: DeleteNetworkProfileResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :delete_remote_access_session, input: DeleteRemoteAccessSessionRequest, output: DeleteRemoteAccessSessionResponse, kind: :request},
      {name: :delete_run, input: DeleteRunRequest, output: DeleteRunResponse, kind: :request},
      {name: :delete_test_grid_project, input: DeleteTestGridProjectRequest, output: DeleteTestGridProjectResponse, kind: :request},
      {name: :delete_upload, input: DeleteUploadRequest, output: DeleteUploadResponse, kind: :request},
      {name: :delete_vpce_configuration, input: DeleteVPCEConfigurationRequest, output: DeleteVPCEConfigurationResponse, kind: :request},
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :get_device, input: GetDeviceRequest, output: GetDeviceResponse, kind: :request},
      {name: :get_device_instance, input: GetDeviceInstanceRequest, output: GetDeviceInstanceResponse, kind: :request},
      {name: :get_device_pool, input: GetDevicePoolRequest, output: GetDevicePoolResponse, kind: :request},
      {name: :get_device_pool_compatibility, input: GetDevicePoolCompatibilityRequest, output: GetDevicePoolCompatibilityResponse, kind: :request},
      {name: :get_instance_profile, input: GetInstanceProfileRequest, output: GetInstanceProfileResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :get_network_profile, input: GetNetworkProfileRequest, output: GetNetworkProfileResponse, kind: :request},
      {name: :get_offering_status, input: GetOfferingStatusRequest, output: GetOfferingStatusResponse, kind: :request},
      {name: :get_project, input: GetProjectRequest, output: GetProjectResponse, kind: :request},
      {name: :get_remote_access_session, input: GetRemoteAccessSessionRequest, output: GetRemoteAccessSessionResponse, kind: :request},
      {name: :get_run, input: GetRunRequest, output: GetRunResponse, kind: :request},
      {name: :get_suite, input: GetSuiteRequest, output: GetSuiteResponse, kind: :request},
      {name: :get_test, input: GetTestRequest, output: GetTestResponse, kind: :request},
      {name: :get_test_grid_project, input: GetTestGridProjectRequest, output: GetTestGridProjectResponse, kind: :request},
      {name: :get_test_grid_session, input: GetTestGridSessionRequest, output: GetTestGridSessionResponse, kind: :request},
      {name: :get_upload, input: GetUploadRequest, output: GetUploadResponse, kind: :request},
      {name: :get_vpce_configuration, input: GetVPCEConfigurationRequest, output: GetVPCEConfigurationResponse, kind: :request},
      {name: :install_to_remote_access_session, input: InstallToRemoteAccessSessionRequest, output: InstallToRemoteAccessSessionResponse, kind: :request},
      {name: :list_artifacts, input: ListArtifactsRequest, output: ListArtifactsResponse, kind: :request},
      {name: :list_device_instances, input: ListDeviceInstancesRequest, output: ListDeviceInstancesResponse, kind: :request},
      {name: :list_device_pools, input: ListDevicePoolsRequest, output: ListDevicePoolsResponse, kind: :request},
      {name: :list_devices, input: ListDevicesRequest, output: ListDevicesResponse, kind: :request},
      {name: :list_instance_profiles, input: ListInstanceProfilesRequest, output: ListInstanceProfilesResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_network_profiles, input: ListNetworkProfilesRequest, output: ListNetworkProfilesResponse, kind: :request},
      {name: :list_offering_promotions, input: ListOfferingPromotionsRequest, output: ListOfferingPromotionsResponse, kind: :request},
      {name: :list_offerings, input: ListOfferingsRequest, output: ListOfferingsResponse, kind: :request},
      {name: :list_offering_transactions, input: ListOfferingTransactionsRequest, output: ListOfferingTransactionsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_remote_access_sessions, input: ListRemoteAccessSessionsRequest, output: ListRemoteAccessSessionsResponse, kind: :request},
      {name: :list_runs, input: ListRunsRequest, output: ListRunsResponse, kind: :request},
      {name: :list_samples, input: ListSamplesRequest, output: ListSamplesResponse, kind: :request},
      {name: :list_suites, input: ListSuitesRequest, output: ListSuitesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_test_grid_projects, input: ListTestGridProjectsRequest, output: ListTestGridProjectsResponse, kind: :request},
      {name: :list_test_grid_session_actions, input: ListTestGridSessionActionsRequest, output: ListTestGridSessionActionsResponse, kind: :request},
      {name: :list_test_grid_session_artifacts, input: ListTestGridSessionArtifactsRequest, output: ListTestGridSessionArtifactsResponse, kind: :request},
      {name: :list_test_grid_sessions, input: ListTestGridSessionsRequest, output: ListTestGridSessionsResponse, kind: :request},
      {name: :list_tests, input: ListTestsRequest, output: ListTestsResponse, kind: :request},
      {name: :list_unique_problems, input: ListUniqueProblemsRequest, output: ListUniqueProblemsResponse, kind: :request},
      {name: :list_uploads, input: ListUploadsRequest, output: ListUploadsResponse, kind: :request},
      {name: :list_vpce_configurations, input: ListVPCEConfigurationsRequest, output: ListVPCEConfigurationsResponse, kind: :request},
      {name: :purchase_offering, input: PurchaseOfferingRequest, output: PurchaseOfferingResponse, kind: :request},
      {name: :renew_offering, input: RenewOfferingRequest, output: RenewOfferingResponse, kind: :request},
      {name: :schedule_run, input: ScheduleRunRequest, output: ScheduleRunResponse, kind: :request},
      {name: :stop_job, input: StopJobRequest, output: StopJobResponse, kind: :request},
      {name: :stop_remote_access_session, input: StopRemoteAccessSessionRequest, output: StopRemoteAccessSessionResponse, kind: :request},
      {name: :stop_run, input: StopRunRequest, output: StopRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_device_instance, input: UpdateDeviceInstanceRequest, output: UpdateDeviceInstanceResponse, kind: :request},
      {name: :update_device_pool, input: UpdateDevicePoolRequest, output: UpdateDevicePoolResponse, kind: :request},
      {name: :update_instance_profile, input: UpdateInstanceProfileRequest, output: UpdateInstanceProfileResponse, kind: :request},
      {name: :update_network_profile, input: UpdateNetworkProfileRequest, output: UpdateNetworkProfileResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_test_grid_project, input: UpdateTestGridProjectRequest, output: UpdateTestGridProjectResponse, kind: :request},
      {name: :update_upload, input: UpdateUploadRequest, output: UpdateUploadResponse, kind: :request},
      {name: :update_vpce_configuration, input: UpdateVPCEConfigurationRequest, output: UpdateVPCEConfigurationResponse, kind: :request},
    }
  end
end
