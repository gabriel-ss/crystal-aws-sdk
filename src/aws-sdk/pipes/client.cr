require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Pipes
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("pipes", config, sdk_id: "Pipes")
    end

    # Displays the tags associated with a pipe.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Pipes::ListTagsForResourceRequest, ::AWS::Pipes::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalException, NotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Assigns one or more tags (key-value pairs) to the specified pipe. Tags
    # can help you organize and categorize your resources. You can also use
    # them to scope user permissions by granting a user permission to access
    # or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can use the `TagResource` action with a pipe that already has
    # tags. If you specify a new tag key, this tag is appended to the list
    # of tags associated with the pipe. If you specify a tag key that is
    # already associated with the pipe, the new tag value that you specify
    # replaces the previous value for that tag.
    #
    # You can associate as many as 50 tags with a pipe.
    rest_operation tag_resource, "TagResource", ::AWS::Pipes::TagResourceRequest, ::AWS::Pipes::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, NotFoundException, ValidationException]

    # Removes one or more tags from the specified pipes.
    rest_operation untag_resource, "UntagResource", ::AWS::Pipes::UntagResourceRequest, ::AWS::Pipes::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalException, NotFoundException, ValidationException]

    # Get the information about an existing pipe. For more information about
    # pipes, see [Amazon EventBridge
    # Pipes](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html)
    # in the Amazon EventBridge User Guide.
    rest_operation describe_pipe, "DescribePipe", ::AWS::Pipes::DescribePipeRequest, ::AWS::Pipes::DescribePipeResponse, "GET", "/v1/pipes/{Name}", path_shape: "DescribePipeRequest",
      errors: [InternalException, NotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update an existing pipe. When you call `UpdatePipe`, EventBridge only
    # the updates fields you have specified in the request; the rest remain
    # unchanged. The exception to this is if you modify any Amazon Web
    # Services-service specific fields in the `SourceParameters`,
    # `EnrichmentParameters`, or `TargetParameters` objects. For example,
    # `DynamoDBStreamParameters` or `EventBridgeEventBusParameters`.
    # EventBridge updates the fields in these objects atomically as one and
    # overrides existing values. This is by design, and means that if you
    # don't specify an optional field in one of these `Parameters` objects,
    # EventBridge sets that field to its system-default value during the
    # update.
    #
    # For more information about pipes, see [Amazon EventBridge
    # Pipes](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html)
    # in the Amazon EventBridge User Guide.
    rest_operation update_pipe, "UpdatePipe", ::AWS::Pipes::UpdatePipeRequest, ::AWS::Pipes::UpdatePipeResponse, "PUT", "/v1/pipes/{Name}", path_shape: "UpdatePipeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalException, NotFoundException, ThrottlingException, ValidationException]

    # Delete an existing pipe. For more information about pipes, see [Amazon
    # EventBridge
    # Pipes](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html)
    # in the Amazon EventBridge User Guide.
    rest_operation delete_pipe, "DeletePipe", ::AWS::Pipes::DeletePipeRequest, ::AWS::Pipes::DeletePipeResponse, "DELETE", "/v1/pipes/{Name}", path_shape: "DeletePipeRequest",
      errors: [ConflictException, InternalException, NotFoundException, ThrottlingException, ValidationException]

    # Create a pipe. Amazon EventBridge Pipes connect event sources to
    # targets and reduces the need for specialized knowledge and integration
    # code.
    rest_operation create_pipe, "CreatePipe", ::AWS::Pipes::CreatePipeRequest, ::AWS::Pipes::CreatePipeResponse, "POST", "/v1/pipes/{Name}", path_shape: "CreatePipeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalException, NotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Get the pipes associated with this account. For more information about
    # pipes, see [Amazon EventBridge
    # Pipes](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html)
    # in the Amazon EventBridge User Guide.
    rest_operation list_pipes, "ListPipes", ::AWS::Pipes::ListPipesRequest, ::AWS::Pipes::ListPipesResponse, "GET", "/v1/pipes",
      errors: [InternalException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Start an existing pipe.
    rest_operation start_pipe, "StartPipe", ::AWS::Pipes::StartPipeRequest, ::AWS::Pipes::StartPipeResponse, "POST", "/v1/pipes/{Name}/start", path_shape: "StartPipeRequest",
      errors: [ConflictException, InternalException, NotFoundException, ThrottlingException, ValidationException]

    # Stop an existing pipe.
    rest_operation stop_pipe, "StopPipe", ::AWS::Pipes::StopPipeRequest, ::AWS::Pipes::StopPipeResponse, "POST", "/v1/pipes/{Name}/stop", path_shape: "StopPipeRequest",
      errors: [ConflictException, InternalException, NotFoundException, ThrottlingException, ValidationException]

    def list_pipes_pages(input : ListPipesRequest) : ::Iterator(ListPipesResponse)
      Paginators::ListPipes.new(self, input)
    end

    define_kwargs_overload(:list_pipes_pages, ListPipesRequest, ::Iterator(ListPipesResponse))

    def list_pipes_each_item(input : ListPipesRequest) : ::Iterator(Pipe)
      list_pipes_pages(input).flat_map do |page|
        page.pipes || ::Array(Pipe?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipes_each_item, ListPipesRequest, ::Iterator(Pipe))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :describe_pipe, input: DescribePipeRequest, output: DescribePipeResponse, kind: :request},
      {name: :update_pipe, input: UpdatePipeRequest, output: UpdatePipeResponse, kind: :request},
      {name: :delete_pipe, input: DeletePipeRequest, output: DeletePipeResponse, kind: :request},
      {name: :create_pipe, input: CreatePipeRequest, output: CreatePipeResponse, kind: :request},
      {name: :list_pipes, input: ListPipesRequest, output: ListPipesResponse, kind: :request},
      {name: :start_pipe, input: StartPipeRequest, output: StartPipeResponse, kind: :request},
      {name: :stop_pipe, input: StopPipeRequest, output: StopPipeResponse, kind: :request},
    }
  end
end
