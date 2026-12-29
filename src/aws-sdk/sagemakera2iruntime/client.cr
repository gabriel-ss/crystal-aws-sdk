require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerA2IRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("a2i-runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker A2I Runtime")
    end

    # Deletes the specified human loop for a flow definition.
    #
    # If the human loop was deleted, this operation will return a
    # `ResourceNotFoundException`.
    rest_operation delete_human_loop, "DeleteHumanLoop", ::AWS::SageMakerA2IRuntime::DeleteHumanLoopRequest, ::AWS::SageMakerA2IRuntime::DeleteHumanLoopResponse, "DELETE", "/human-loops/{HumanLoopName}", path_shape: "DeleteHumanLoopRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about the specified human loop. If the human loop
    # was deleted, this operation will return a `ResourceNotFoundException`
    # error.
    rest_operation describe_human_loop, "DescribeHumanLoop", ::AWS::SageMakerA2IRuntime::DescribeHumanLoopRequest, ::AWS::SageMakerA2IRuntime::DescribeHumanLoopResponse, "GET", "/human-loops/{HumanLoopName}", path_shape: "DescribeHumanLoopRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about human loops, given the specified parameters.
    # If a human loop was deleted, it will not be included.
    rest_operation list_human_loops, "ListHumanLoops", ::AWS::SageMakerA2IRuntime::ListHumanLoopsRequest, ::AWS::SageMakerA2IRuntime::ListHumanLoopsResponse, "GET", "/human-loops",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a human loop, provided that at least one activation condition
    # is met.
    rest_operation start_human_loop, "StartHumanLoop", ::AWS::SageMakerA2IRuntime::StartHumanLoopRequest, ::AWS::SageMakerA2IRuntime::StartHumanLoopResponse, "POST", "/human-loops",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Stops the specified human loop.
    rest_operation stop_human_loop, "StopHumanLoop", ::AWS::SageMakerA2IRuntime::StopHumanLoopRequest, ::AWS::SageMakerA2IRuntime::StopHumanLoopResponse, "POST", "/human-loops/stop",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_human_loops_pages(input : ListHumanLoopsRequest) : ::Iterator(ListHumanLoopsResponse)
      Paginators::ListHumanLoops.new(self, input)
    end

    define_kwargs_overload(:list_human_loops_pages, ListHumanLoopsRequest, ::Iterator(ListHumanLoopsResponse))

    def list_human_loops_each_item(input : ListHumanLoopsRequest) : ::Iterator(HumanLoopSummary)
      list_human_loops_pages(input).flat_map do |page|
        page.human_loop_summaries || ::Array(HumanLoopSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_human_loops_each_item, ListHumanLoopsRequest, ::Iterator(HumanLoopSummary))
    OPERATIONS = {
      {name: :delete_human_loop, input: DeleteHumanLoopRequest, output: DeleteHumanLoopResponse, kind: :request},
      {name: :describe_human_loop, input: DescribeHumanLoopRequest, output: DescribeHumanLoopResponse, kind: :request},
      {name: :list_human_loops, input: ListHumanLoopsRequest, output: ListHumanLoopsResponse, kind: :request},
      {name: :start_human_loop, input: StartHumanLoopRequest, output: StartHumanLoopResponse, kind: :request},
      {name: :stop_human_loop, input: StopHumanLoopRequest, output: StopHumanLoopResponse, kind: :request},
    }
  end
end
