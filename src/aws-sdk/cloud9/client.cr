require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Cloud9
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSCloud9WorkspaceManagementService", "cloud9", "1.1", config, sdk_id: "Cloud9")
    end

    # Creates an Cloud9 development environment, launches an Amazon Elastic
    # Compute Cloud (Amazon EC2) instance, and then connects from the
    # instance to the environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation create_environment_ec2, "CreateEnvironmentEC2", ::AWS::Cloud9::CreateEnvironmentEC2Request, ::AWS::Cloud9::CreateEnvironmentEC2Response,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Adds an environment member to an Cloud9 development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation create_environment_membership, "CreateEnvironmentMembership", ::AWS::Cloud9::CreateEnvironmentMembershipRequest, ::AWS::Cloud9::CreateEnvironmentMembershipResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Deletes an Cloud9 development environment. If an Amazon EC2 instance
    # is connected to the environment, also terminates the instance.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation delete_environment, "DeleteEnvironment", ::AWS::Cloud9::DeleteEnvironmentRequest, ::AWS::Cloud9::DeleteEnvironmentResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Deletes an environment member from a development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation delete_environment_membership, "DeleteEnvironmentMembership", ::AWS::Cloud9::DeleteEnvironmentMembershipRequest, ::AWS::Cloud9::DeleteEnvironmentMembershipResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Gets information about environment members for an Cloud9 development
    # environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation describe_environment_memberships, "DescribeEnvironmentMemberships", ::AWS::Cloud9::DescribeEnvironmentMembershipsRequest, ::AWS::Cloud9::DescribeEnvironmentMembershipsResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Gets information about Cloud9 development environments.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation describe_environments, "DescribeEnvironments", ::AWS::Cloud9::DescribeEnvironmentsRequest, ::AWS::Cloud9::DescribeEnvironmentsResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets status information for an Cloud9 development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation describe_environment_status, "DescribeEnvironmentStatus", ::AWS::Cloud9::DescribeEnvironmentStatusRequest, ::AWS::Cloud9::DescribeEnvironmentStatusResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Gets a list of Cloud9 development environment identifiers.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation list_environments, "ListEnvironments", ::AWS::Cloud9::ListEnvironmentsRequest, ::AWS::Cloud9::ListEnvironmentsResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Gets a list of the tags associated with an Cloud9 development
    # environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Cloud9::ListTagsForResourceRequest, ::AWS::Cloud9::ListTagsForResourceResponse,
      errors: [BadRequestException, InternalServerErrorException, NotFoundException],
      traits: {response_contains_sensitive: true}

    # Adds tags to an Cloud9 development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    #
    # **Important:**
    #
    # Tags that you add to an Cloud9 environment by using this method will
    # NOT be automatically propagated to underlying resources.
    json_operation tag_resource, "TagResource", ::AWS::Cloud9::TagResourceRequest, ::AWS::Cloud9::TagResourceResponse,
      errors: [BadRequestException, ConcurrentAccessException, InternalServerErrorException, NotFoundException]

    # Removes tags from an Cloud9 development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation untag_resource, "UntagResource", ::AWS::Cloud9::UntagResourceRequest, ::AWS::Cloud9::UntagResourceResponse,
      errors: [BadRequestException, ConcurrentAccessException, InternalServerErrorException, NotFoundException]

    # Changes the settings of an existing Cloud9 development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation update_environment, "UpdateEnvironment", ::AWS::Cloud9::UpdateEnvironmentRequest, ::AWS::Cloud9::UpdateEnvironmentResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Changes the settings of an existing environment member for an Cloud9
    # development environment.
    #
    # **Important:**
    #
    # Cloud9 is no longer available to new customers. Existing customers of
    # Cloud9 can continue to use the service as normal. [Learn
    # more"](http://aws.amazon.com/blogs/devops/how-to-migrate-from-aws-cloud9-to-aws-ide-toolkits-or-aws-cloudshell/)
    json_operation update_environment_membership, "UpdateEnvironmentMembership", ::AWS::Cloud9::UpdateEnvironmentMembershipRequest, ::AWS::Cloud9::UpdateEnvironmentMembershipResponse,
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    def describe_environment_memberships_pages(input : DescribeEnvironmentMembershipsRequest) : ::Iterator(DescribeEnvironmentMembershipsResponse)
      Paginators::DescribeEnvironmentMemberships.new(self, input)
    end

    define_kwargs_overload(:describe_environment_memberships_pages, DescribeEnvironmentMembershipsRequest, ::Iterator(DescribeEnvironmentMembershipsResponse))

    def describe_environment_memberships_each_item(input : DescribeEnvironmentMembershipsRequest) : ::Iterator(EnvironmentMember)
      describe_environment_memberships_pages(input).flat_map do |page|
        page.memberships || ::Array(EnvironmentMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_environment_memberships_each_item, DescribeEnvironmentMembershipsRequest, ::Iterator(EnvironmentMember))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(::String)
      list_environments_pages(input).flat_map do |page|
        page.environment_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :create_environment_ec2, input: CreateEnvironmentEC2Request, output: CreateEnvironmentEC2Response, kind: :request},
      {name: :create_environment_membership, input: CreateEnvironmentMembershipRequest, output: CreateEnvironmentMembershipResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :delete_environment_membership, input: DeleteEnvironmentMembershipRequest, output: DeleteEnvironmentMembershipResponse, kind: :request},
      {name: :describe_environment_memberships, input: DescribeEnvironmentMembershipsRequest, output: DescribeEnvironmentMembershipsResponse, kind: :request},
      {name: :describe_environments, input: DescribeEnvironmentsRequest, output: DescribeEnvironmentsResponse, kind: :request},
      {name: :describe_environment_status, input: DescribeEnvironmentStatusRequest, output: DescribeEnvironmentStatusResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :update_environment_membership, input: UpdateEnvironmentMembershipRequest, output: UpdateEnvironmentMembershipResponse, kind: :request},
    }
  end
end
