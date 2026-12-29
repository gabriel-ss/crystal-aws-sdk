require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaStore
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("MediaStore_20170901", "mediastore", "1.1", config, sdk_id: "MediaStore")
    end

    # Creates a storage container to hold objects. A container is similar to
    # a bucket in the Amazon S3 service.
    json_operation create_container, "CreateContainer", ::AWS::MediaStore::CreateContainerRequest, ::AWS::MediaStore::CreateContainerResponse,
      errors: [ContainerInUseException, InternalServerError, LimitExceededException]

    # Deletes the specified container. Before you make a `DeleteContainer`
    # request, delete any objects in the container or in any folders in the
    # container. You can delete only empty containers.
    json_operation delete_container, "DeleteContainer", ::AWS::MediaStore::DeleteContainerRequest, ::AWS::MediaStore::DeleteContainerResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Deletes the access policy that is associated with the specified
    # container.
    json_operation delete_container_policy, "DeleteContainerPolicy", ::AWS::MediaStore::DeleteContainerPolicyRequest, ::AWS::MediaStore::DeleteContainerPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError, PolicyNotFoundException]

    # Deletes the cross-origin resource sharing (CORS) configuration
    # information that is set for the container.
    #
    # To use this operation, you must have permission to perform the
    # `MediaStore:DeleteCorsPolicy` action. The container owner has this
    # permission by default and can grant this permission to others.
    json_operation delete_cors_policy, "DeleteCorsPolicy", ::AWS::MediaStore::DeleteCorsPolicyRequest, ::AWS::MediaStore::DeleteCorsPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, CorsPolicyNotFoundException, InternalServerError]

    # Removes an object lifecycle policy from a container. It takes up to 20
    # minutes for the change to take effect.
    json_operation delete_lifecycle_policy, "DeleteLifecyclePolicy", ::AWS::MediaStore::DeleteLifecyclePolicyRequest, ::AWS::MediaStore::DeleteLifecyclePolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError, PolicyNotFoundException]

    # Deletes the metric policy that is associated with the specified
    # container. If there is no metric policy associated with the container,
    # MediaStore doesn't send metrics to CloudWatch.
    json_operation delete_metric_policy, "DeleteMetricPolicy", ::AWS::MediaStore::DeleteMetricPolicyRequest, ::AWS::MediaStore::DeleteMetricPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError, PolicyNotFoundException]

    # Retrieves the properties of the requested container. This request is
    # commonly used to retrieve the endpoint of a container. An endpoint is
    # a value assigned by the service when a new container is created. A
    # container's endpoint does not change after it has been assigned. The
    # `DescribeContainer` request returns a single `Container` object based
    # on `ContainerName`. To return all `Container` objects that are
    # associated with a specified AWS account, use ListContainers.
    json_operation describe_container, "DescribeContainer", ::AWS::MediaStore::DescribeContainerRequest, ::AWS::MediaStore::DescribeContainerResponse,
      errors: [ContainerNotFoundException, InternalServerError]

    # Retrieves the access policy for the specified container. For
    # information about the data that is included in an access policy, see
    # the [AWS Identity and Access Management User
    # Guide](https://aws.amazon.com/documentation/iam/).
    json_operation get_container_policy, "GetContainerPolicy", ::AWS::MediaStore::GetContainerPolicyRequest, ::AWS::MediaStore::GetContainerPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError, PolicyNotFoundException]

    # Returns the cross-origin resource sharing (CORS) configuration
    # information that is set for the container.
    #
    # To use this operation, you must have permission to perform the
    # `MediaStore:GetCorsPolicy` action. By default, the container owner has
    # this permission and can grant it to others.
    json_operation get_cors_policy, "GetCorsPolicy", ::AWS::MediaStore::GetCorsPolicyRequest, ::AWS::MediaStore::GetCorsPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, CorsPolicyNotFoundException, InternalServerError]

    # Retrieves the object lifecycle policy that is assigned to a container.
    json_operation get_lifecycle_policy, "GetLifecyclePolicy", ::AWS::MediaStore::GetLifecyclePolicyRequest, ::AWS::MediaStore::GetLifecyclePolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError, PolicyNotFoundException]

    # Returns the metric policy for the specified container.
    json_operation get_metric_policy, "GetMetricPolicy", ::AWS::MediaStore::GetMetricPolicyRequest, ::AWS::MediaStore::GetMetricPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError, PolicyNotFoundException]

    # Lists the properties of all containers in AWS Elemental MediaStore.
    #
    # You can query to receive all the containers in one response. Or you
    # can include the `MaxResults` parameter to receive a limited number of
    # containers in each response. In this case, the response includes a
    # token. To get the next set of containers, send the command again, this
    # time with the `NextToken` parameter (with the returned token as its
    # value). The next set of responses appears, with a token if there are
    # still more containers to receive.
    #
    # See also DescribeContainer, which gets the properties of one
    # container.
    json_operation list_containers, "ListContainers", ::AWS::MediaStore::ListContainersRequest, ::AWS::MediaStore::ListContainersResponse,
      errors: [InternalServerError]

    # Returns a list of the tags assigned to the specified container.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaStore::ListTagsForResourceRequest, ::AWS::MediaStore::ListTagsForResourceResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Creates an access policy for the specified container to restrict the
    # users and clients that can access it. For information about the data
    # that is included in an access policy, see the [AWS Identity and Access
    # Management User Guide](https://aws.amazon.com/documentation/iam/).
    #
    # For this release of the REST API, you can create only one policy for a
    # container. If you enter `PutContainerPolicy` twice, the second command
    # modifies the existing policy.
    json_operation put_container_policy, "PutContainerPolicy", ::AWS::MediaStore::PutContainerPolicyRequest, ::AWS::MediaStore::PutContainerPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Sets the cross-origin resource sharing (CORS) configuration on a
    # container so that the container can service cross-origin requests. For
    # example, you might want to enable a request whose origin is
    # http://www.example.com to access your AWS Elemental MediaStore
    # container at my.example.container.com by using the browser's
    # XMLHttpRequest capability.
    #
    # To enable CORS on a container, you attach a CORS policy to the
    # container. In the CORS policy, you configure rules that identify
    # origins and the HTTP methods that can be executed on your container.
    # The policy can contain up to 398,000 characters. You can add up to 100
    # rules to a CORS policy. If more than one rule applies, the service
    # uses the first applicable rule listed.
    #
    # To learn more about CORS, see [Cross-Origin Resource Sharing (CORS) in
    # AWS Elemental
    # MediaStore](https://docs.aws.amazon.com/mediastore/latest/ug/cors-policy.html).
    json_operation put_cors_policy, "PutCorsPolicy", ::AWS::MediaStore::PutCorsPolicyRequest, ::AWS::MediaStore::PutCorsPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Writes an object lifecycle policy to a container. If the container
    # already has an object lifecycle policy, the service replaces the
    # existing policy with the new policy. It takes up to 20 minutes for the
    # change to take effect.
    #
    # For information about how to construct an object lifecycle policy, see
    # [Components of an Object Lifecycle
    # Policy](https://docs.aws.amazon.com/mediastore/latest/ug/policies-object-lifecycle-components.html).
    json_operation put_lifecycle_policy, "PutLifecyclePolicy", ::AWS::MediaStore::PutLifecyclePolicyRequest, ::AWS::MediaStore::PutLifecyclePolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # The metric policy that you want to add to the container. A metric
    # policy allows AWS Elemental MediaStore to send metrics to Amazon
    # CloudWatch. It takes up to 20 minutes for the new policy to take
    # effect.
    json_operation put_metric_policy, "PutMetricPolicy", ::AWS::MediaStore::PutMetricPolicyRequest, ::AWS::MediaStore::PutMetricPolicyResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Starts access logging on the specified container. When you enable
    # access logging on a container, MediaStore delivers access logs for
    # objects stored in that container to Amazon CloudWatch Logs.
    json_operation start_access_logging, "StartAccessLogging", ::AWS::MediaStore::StartAccessLoggingRequest, ::AWS::MediaStore::StartAccessLoggingResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Stops access logging on the specified container. When you stop access
    # logging on a container, MediaStore stops sending access logs to Amazon
    # CloudWatch Logs. These access logs are not saved and are not
    # retrievable.
    json_operation stop_access_logging, "StopAccessLogging", ::AWS::MediaStore::StopAccessLoggingRequest, ::AWS::MediaStore::StopAccessLoggingResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Adds tags to the specified AWS Elemental MediaStore container. Tags
    # are key:value pairs that you can associate with AWS resources. For
    # example, the tag key might be "customer" and the tag value might be
    # "companyA." You can specify one or more tags to add to each container.
    # You can add up to 50 tags to each container. For more information
    # about tagging, including naming and usage conventions, see [Tagging
    # Resources in
    # MediaStore](https://docs.aws.amazon.com/mediastore/latest/ug/tagging.html).
    json_operation tag_resource, "TagResource", ::AWS::MediaStore::TagResourceRequest, ::AWS::MediaStore::TagResourceResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    # Removes tags from the specified container. You can specify one or more
    # tags to remove.
    json_operation untag_resource, "UntagResource", ::AWS::MediaStore::UntagResourceRequest, ::AWS::MediaStore::UntagResourceResponse,
      errors: [ContainerInUseException, ContainerNotFoundException, InternalServerError]

    def list_containers_pages(input : ListContainersRequest) : ::Iterator(ListContainersResponse)
      Paginators::ListContainers.new(self, input)
    end

    define_kwargs_overload(:list_containers_pages, ListContainersRequest, ::Iterator(ListContainersResponse))

    def list_containers_each_item(input : ListContainersRequest) : ::Iterator(Container)
      list_containers_pages(input).flat_map do |page|
        page.containers || ::Array(Container?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_containers_each_item, ListContainersRequest, ::Iterator(Container))
    OPERATIONS = {
      {name: :create_container, input: CreateContainerRequest, output: CreateContainerResponse, kind: :request},
      {name: :delete_container, input: DeleteContainerRequest, output: DeleteContainerResponse, kind: :request},
      {name: :delete_container_policy, input: DeleteContainerPolicyRequest, output: DeleteContainerPolicyResponse, kind: :request},
      {name: :delete_cors_policy, input: DeleteCorsPolicyRequest, output: DeleteCorsPolicyResponse, kind: :request},
      {name: :delete_lifecycle_policy, input: DeleteLifecyclePolicyRequest, output: DeleteLifecyclePolicyResponse, kind: :request},
      {name: :delete_metric_policy, input: DeleteMetricPolicyRequest, output: DeleteMetricPolicyResponse, kind: :request},
      {name: :describe_container, input: DescribeContainerRequest, output: DescribeContainerResponse, kind: :request},
      {name: :get_container_policy, input: GetContainerPolicyRequest, output: GetContainerPolicyResponse, kind: :request},
      {name: :get_cors_policy, input: GetCorsPolicyRequest, output: GetCorsPolicyResponse, kind: :request},
      {name: :get_lifecycle_policy, input: GetLifecyclePolicyRequest, output: GetLifecyclePolicyResponse, kind: :request},
      {name: :get_metric_policy, input: GetMetricPolicyRequest, output: GetMetricPolicyResponse, kind: :request},
      {name: :list_containers, input: ListContainersRequest, output: ListContainersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_container_policy, input: PutContainerPolicyRequest, output: PutContainerPolicyResponse, kind: :request},
      {name: :put_cors_policy, input: PutCorsPolicyRequest, output: PutCorsPolicyResponse, kind: :request},
      {name: :put_lifecycle_policy, input: PutLifecyclePolicyRequest, output: PutLifecyclePolicyResponse, kind: :request},
      {name: :put_metric_policy, input: PutMetricPolicyRequest, output: PutMetricPolicyResponse, kind: :request},
      {name: :start_access_logging, input: StartAccessLoggingRequest, output: StartAccessLoggingResponse, kind: :request},
      {name: :stop_access_logging, input: StopAccessLoggingRequest, output: StopAccessLoggingResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
