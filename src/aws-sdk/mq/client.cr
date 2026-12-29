require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MQ
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("mq", config, sdk_id: "mq")
    end

    # Creates a broker. Note: This API is asynchronous.
    #
    # To create a broker, you must either use the AmazonMQFullAccess IAM
    # policy or include the following EC2 permissions in your IAM policy.
    #
    # - ec2:CreateNetworkInterface This permission is required to allow
    #   Amazon MQ to create an elastic network interface (ENI) on behalf of
    #   your account.
    # - ec2:CreateNetworkInterfacePermission This permission is required to
    #   attach the ENI to the broker instance.
    # - ec2:DeleteNetworkInterface
    # - ec2:DeleteNetworkInterfacePermission
    # - ec2:DetachNetworkInterface
    # - ec2:DescribeInternetGateways
    # - ec2:DescribeNetworkInterfaces
    # - ec2:DescribeNetworkInterfacePermissions
    # - ec2:DescribeRouteTables
    # - ec2:DescribeSecurityGroups
    # - ec2:DescribeSubnets
    # - ec2:DescribeVpcs
    #
    # For more information, see [Create an IAM User and Get Your Amazon Web
    # Services
    # Credentials](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/amazon-mq-setting-up.html#create-iam-user)
    # and [Never Modify or Delete the Amazon MQ Elastic Network
    # Interface](https://docs.aws.amazon.com//amazon-mq/latest/developer-guide/connecting-to-amazon-mq.html#never-modify-delete-elastic-network-interface)
    # in the *Amazon MQ Developer Guide*.
    rest_operation create_broker, "CreateBroker", ::AWS::MQ::CreateBrokerRequest, ::AWS::MQ::CreateBrokerResponse, "POST", "/v1/brokers",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, UnauthorizedException],
      idempotency_token: true

    # Creates a new configuration for the specified configuration name.
    # Amazon MQ uses the default configuration (the engine type and
    # version).
    rest_operation create_configuration, "CreateConfiguration", ::AWS::MQ::CreateConfigurationRequest, ::AWS::MQ::CreateConfigurationResponse, "POST", "/v1/configurations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException]

    # Add a tag to a resource.
    rest_operation create_tags, "CreateTags", ::AWS::MQ::CreateTagsRequest, nil, "POST", "/v1/tags/{ResourceArn}", return_type: Nil, path_shape: "CreateTagsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Creates an ActiveMQ user.
    #
    # **Important:**
    #
    # Do not add personally identifiable information (PII) or other
    # confidential or sensitive information in broker usernames. Broker
    # usernames are accessible to other Amazon Web Services services,
    # including CloudWatch Logs. Broker usernames are not intended to be
    # used for private or sensitive data.
    rest_operation create_user, "CreateUser", ::AWS::MQ::CreateUserRequest, ::AWS::MQ::CreateUserResponse, "POST", "/v1/brokers/{BrokerId}/users/{Username}", path_shape: "CreateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Deletes a broker. Note: This API is asynchronous.
    rest_operation delete_broker, "DeleteBroker", ::AWS::MQ::DeleteBrokerRequest, ::AWS::MQ::DeleteBrokerResponse, "DELETE", "/v1/brokers/{BrokerId}", path_shape: "DeleteBrokerRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Deletes the specified configuration.
    rest_operation delete_configuration, "DeleteConfiguration", ::AWS::MQ::DeleteConfigurationRequest, ::AWS::MQ::DeleteConfigurationResponse, "DELETE", "/v1/configurations/{ConfigurationId}", path_shape: "DeleteConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Removes a tag from a resource.
    rest_operation delete_tags, "DeleteTags", ::AWS::MQ::DeleteTagsRequest, nil, "DELETE", "/v1/tags/{ResourceArn}", return_type: Nil, path_shape: "DeleteTagsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Deletes an ActiveMQ user.
    rest_operation delete_user, "DeleteUser", ::AWS::MQ::DeleteUserRequest, ::AWS::MQ::DeleteUserResponse, "DELETE", "/v1/brokers/{BrokerId}/users/{Username}", path_shape: "DeleteUserRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns information about the specified broker.
    rest_operation describe_broker, "DescribeBroker", ::AWS::MQ::DescribeBrokerRequest, ::AWS::MQ::DescribeBrokerResponse, "GET", "/v1/brokers/{BrokerId}", path_shape: "DescribeBrokerRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Describe available engine types and versions.
    rest_operation describe_broker_engine_types, "DescribeBrokerEngineTypes", ::AWS::MQ::DescribeBrokerEngineTypesRequest, ::AWS::MQ::DescribeBrokerEngineTypesResponse, "GET", "/v1/broker-engine-types",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException]

    # Describe available broker instance options.
    rest_operation describe_broker_instance_options, "DescribeBrokerInstanceOptions", ::AWS::MQ::DescribeBrokerInstanceOptionsRequest, ::AWS::MQ::DescribeBrokerInstanceOptionsResponse, "GET", "/v1/broker-instance-options",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException]

    # Returns information about the specified configuration.
    rest_operation describe_configuration, "DescribeConfiguration", ::AWS::MQ::DescribeConfigurationRequest, ::AWS::MQ::DescribeConfigurationResponse, "GET", "/v1/configurations/{ConfigurationId}", path_shape: "DescribeConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns the specified configuration revision for the specified
    # configuration.
    rest_operation describe_configuration_revision, "DescribeConfigurationRevision", ::AWS::MQ::DescribeConfigurationRevisionRequest, ::AWS::MQ::DescribeConfigurationRevisionResponse, "GET", "/v1/configurations/{ConfigurationId}/revisions/{ConfigurationRevision}", path_shape: "DescribeConfigurationRevisionRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns the resources shared to a broker.
    rest_operation describe_shared_resources, "DescribeSharedResources", ::AWS::MQ::DescribeSharedResourcesRequest, ::AWS::MQ::DescribeSharedResourcesResponse, "GET", "/v1/brokers/{BrokerId}/shared-resources", path_shape: "DescribeSharedResourcesRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns information about an ActiveMQ user.
    rest_operation describe_user, "DescribeUser", ::AWS::MQ::DescribeUserRequest, ::AWS::MQ::DescribeUserResponse, "GET", "/v1/brokers/{BrokerId}/users/{Username}", path_shape: "DescribeUserRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns a list of all brokers.
    rest_operation list_brokers, "ListBrokers", ::AWS::MQ::ListBrokersRequest, ::AWS::MQ::ListBrokersResponse, "GET", "/v1/brokers",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException]

    # Returns a list of all revisions for the specified configuration.
    rest_operation list_configuration_revisions, "ListConfigurationRevisions", ::AWS::MQ::ListConfigurationRevisionsRequest, ::AWS::MQ::ListConfigurationRevisionsResponse, "GET", "/v1/configurations/{ConfigurationId}/revisions", path_shape: "ListConfigurationRevisionsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns a list of all configurations.
    rest_operation list_configurations, "ListConfigurations", ::AWS::MQ::ListConfigurationsRequest, ::AWS::MQ::ListConfigurationsResponse, "GET", "/v1/configurations",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException]

    # Lists tags for a resource.
    rest_operation list_tags, "ListTags", ::AWS::MQ::ListTagsRequest, ::AWS::MQ::ListTagsResponse, "GET", "/v1/tags/{ResourceArn}", path_shape: "ListTagsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Returns a list of all ActiveMQ users.
    rest_operation list_users, "ListUsers", ::AWS::MQ::ListUsersRequest, ::AWS::MQ::ListUsersResponse, "GET", "/v1/brokers/{BrokerId}/users", path_shape: "ListUsersRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Promotes a data replication replica broker to the primary broker role.
    rest_operation promote, "Promote", ::AWS::MQ::PromoteRequest, ::AWS::MQ::PromoteResponse, "POST", "/v1/brokers/{BrokerId}/promote", path_shape: "PromoteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Reboots a broker. Note: This API is asynchronous.
    rest_operation reboot_broker, "RebootBroker", ::AWS::MQ::RebootBrokerRequest, ::AWS::MQ::RebootBrokerResponse, "POST", "/v1/brokers/{BrokerId}/reboot", path_shape: "RebootBrokerRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Adds a pending configuration change to a broker.
    rest_operation update_broker, "UpdateBroker", ::AWS::MQ::UpdateBrokerRequest, ::AWS::MQ::UpdateBrokerResponse, "PUT", "/v1/brokers/{BrokerId}", path_shape: "UpdateBrokerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Updates the specified configuration.
    rest_operation update_configuration, "UpdateConfiguration", ::AWS::MQ::UpdateConfigurationRequest, ::AWS::MQ::UpdateConfigurationResponse, "PUT", "/v1/configurations/{ConfigurationId}", path_shape: "UpdateConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Updates the information for an ActiveMQ user.
    rest_operation update_user, "UpdateUser", ::AWS::MQ::UpdateUserRequest, ::AWS::MQ::UpdateUserResponse, "PUT", "/v1/brokers/{BrokerId}/users/{Username}", path_shape: "UpdateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException]

    def describe_shared_resources_pages(input : DescribeSharedResourcesRequest) : ::Iterator(DescribeSharedResourcesResponse)
      Paginators::DescribeSharedResources.new(self, input)
    end

    define_kwargs_overload(:describe_shared_resources_pages, DescribeSharedResourcesRequest, ::Iterator(DescribeSharedResourcesResponse))

    def describe_shared_resources_each_item(input : DescribeSharedResourcesRequest) : ::Iterator(SharedResource)
      describe_shared_resources_pages(input).flat_map do |page|
        page.shared_resources || ::Array(SharedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_shared_resources_each_item, DescribeSharedResourcesRequest, ::Iterator(SharedResource))

    def list_brokers_pages(input : ListBrokersRequest) : ::Iterator(ListBrokersResponse)
      Paginators::ListBrokers.new(self, input)
    end

    define_kwargs_overload(:list_brokers_pages, ListBrokersRequest, ::Iterator(ListBrokersResponse))

    def list_brokers_each_item(input : ListBrokersRequest) : ::Iterator(BrokerSummary)
      list_brokers_pages(input).flat_map do |page|
        page.broker_summaries || ::Array(BrokerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_brokers_each_item, ListBrokersRequest, ::Iterator(BrokerSummary))
    OPERATIONS = {
      {name: :create_broker, input: CreateBrokerRequest, output: CreateBrokerResponse, kind: :request},
      {name: :create_configuration, input: CreateConfigurationRequest, output: CreateConfigurationResponse, kind: :request},
      {name: :create_tags, input: CreateTagsRequest, output: Nil, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_broker, input: DeleteBrokerRequest, output: DeleteBrokerResponse, kind: :request},
      {name: :delete_configuration, input: DeleteConfigurationRequest, output: DeleteConfigurationResponse, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: Nil, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :describe_broker, input: DescribeBrokerRequest, output: DescribeBrokerResponse, kind: :request},
      {name: :describe_broker_engine_types, input: DescribeBrokerEngineTypesRequest, output: DescribeBrokerEngineTypesResponse, kind: :request},
      {name: :describe_broker_instance_options, input: DescribeBrokerInstanceOptionsRequest, output: DescribeBrokerInstanceOptionsResponse, kind: :request},
      {name: :describe_configuration, input: DescribeConfigurationRequest, output: DescribeConfigurationResponse, kind: :request},
      {name: :describe_configuration_revision, input: DescribeConfigurationRevisionRequest, output: DescribeConfigurationRevisionResponse, kind: :request},
      {name: :describe_shared_resources, input: DescribeSharedResourcesRequest, output: DescribeSharedResourcesResponse, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :list_brokers, input: ListBrokersRequest, output: ListBrokersResponse, kind: :request},
      {name: :list_configuration_revisions, input: ListConfigurationRevisionsRequest, output: ListConfigurationRevisionsResponse, kind: :request},
      {name: :list_configurations, input: ListConfigurationsRequest, output: ListConfigurationsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :promote, input: PromoteRequest, output: PromoteResponse, kind: :request},
      {name: :reboot_broker, input: RebootBrokerRequest, output: RebootBrokerResponse, kind: :request},
      {name: :update_broker, input: UpdateBrokerRequest, output: UpdateBrokerResponse, kind: :request},
      {name: :update_configuration, input: UpdateConfigurationRequest, output: UpdateConfigurationResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
    }
  end
end
