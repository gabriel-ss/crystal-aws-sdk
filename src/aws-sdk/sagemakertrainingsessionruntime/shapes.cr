require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerTrainingSessionRuntime
  # The Adam optimizer hyperparameters used during an optimizer step.
  class AdamParamsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The learning rate for the optimizer. Must be greater than 0.
    member learning_rate : ::Float64, "learningRate", converter: AWS::JSON::Float64Converter, required: true

    # The exponential decay rate for the first moment estimates.
    member beta1 : ::Float64, "beta1", default: 0.9, converter: AWS::JSON::Float64Converter

    # The exponential decay rate for the second moment estimates.
    member beta2 : ::Float64, "beta2", default: 0.95, converter: AWS::JSON::Float64Converter

    # A small constant added to the denominator for numerical stability.
    member eps : ::Float64, "eps", default: 1e-08, converter: AWS::JSON::Float64Converter

    # The weight decay (L2 regularization) coefficient.
    member weight_decay : ::Float64, "weightDecay", default: 0.0, converter: AWS::JSON::Float64Converter

    # The maximum gradient norm for gradient clipping. Gradients are scaled
    # down if their norm exceeds this value.
    member grad_clip_norm : ::Float64, "gradClipNorm", default: 1.0, converter: AWS::JSON::Float64Converter

    # The learning rate multiplier for LoRA+ B matrices relative to A
    # matrices. When set, B matrices use `learningRate * loraPlusLrRatio`
    # while A matrices use the base learning rate.
    member lora_plus_lr_ratio : ::Float64, "loraPlusLrRatio", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration for computing log-probabilities of prompt tokens
  # without generating new text.
  class ComputeLogprobsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input prompt whose token log-probabilities will be computed.
    member prompt : AWS::SageMakerTrainingSessionRuntime::ModelInput, "prompt", required: true

    # The ARN of the model package whose checkpoint this operation should
    # run against. Must be a valid SageMaker model package ARN in the format
    # `arn:aws:sagemaker:REGION:ACCOUNT:model-package/PACKAGE_NAME/VERSION`.
    # When absent, the operation runs against the session's latest
    # checkpoint.
    member model_package_arn : ::String, "modelPackageArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt="
      io << "[REDACTED]"
      io << ", model_package_arn="
      @model_package_arn.inspect(io)
      io << ">"
    end
  end

  # The result of a compute-logprobs operation.
  class ComputeLogprobsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The per-token log-probabilities for the input prompt.
    member logprobs : ::Array(::Float64), "logprobs", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The training session is in a state that cannot accept new operations.
  # The session must be in `Running` or `Blocked` state to accept requests.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A single training datum containing model input and optional loss
  # function inputs.
  class Datum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tokenized input to feed to the model.
    member model_input : AWS::SageMakerTrainingSessionRuntime::ModelInput, "modelInput", required: true

    # The tensor inputs for the loss function, keyed by name. Unsupported
    # keys are rejected. Supported keys: `target_tokens`, `weights`,
    # `advantages`, `logprobs`, `ref_log_prob`, `temperature`. Required keys
    # depend on the loss function type: SFT (`cross_entropy`) requires
    # `target_tokens` and `weights`; RL (`ppo`, `cispo`,
    # `importance_sampling`) requires `target_tokens`, `weights`,
    # `advantages`, and `logprobs`.
    member loss_fn_inputs : ::Hash(::String, AWS::SageMakerTrainingSessionRuntime::TensorData), "lossFnInputs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_input="
      io << "[REDACTED]"
      io << ", loss_fn_inputs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A chunk of pre-tokenized text represented as a list of token IDs.
  class EncodedTextChunk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token IDs representing the encoded text.
    member tokens : ::Array(::Int32), "tokens", required: true

    # **Required.**
    # The type of the chunk encoding.
    member type_ : (AWS::SageMakerTrainingSessionRuntime::EncodedTextChunkType | ::String), "type", converter: AWS::SageMakerTrainingSessionRuntime::Converters::EncodedTextChunkType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerTrainingSessionRuntime::EncodedTextChunkType, EncodedTextChunkType,
    {EncodedText, "encoded_text", ""},
  )

  class ExecuteSamplingOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training session to sample from.
    member training_session_name : ::String, "trainingSessionName", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingSessionName"}

    # **Required.**
    # The configuration for the sample operation. Specify either a sample
    # configuration to generate text or a computeLogprobs configuration to
    # compute token log-probabilities.
    member operation_config : AWS::SageMakerTrainingSessionRuntime::SampleOperationConfig::Type, "operationConfig", converter: AWS::SageMakerTrainingSessionRuntime::SampleOperationConfig, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " training_session_name="
      @training_session_name.inspect(io)
      io << ", operation_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ExecuteSamplingOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the submitted sample operation. Use this
    # identifier with `GetSamplingOperationResult` to retrieve the operation
    # status and result.
    member operation_id : ::String, "operationId", required: true

    define_shape_methods
  end

  class ExecuteTrainingOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training session to submit the operation to.
    member training_session_name : ::String, "trainingSessionName", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingSessionName"}

    # **Required.**
    # The monotonically increasing sequence number that determines execution
    # order. The training session processes operations strictly in sequence
    # number order. If a gap exists, the session blocks until the missing
    # operation arrives or times out. Must be at least 1.
    member sequence_number : ::Int32, "sequenceNumber", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a request
    # with the same client token and the same parameters, the service
    # ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The configuration that specifies the type and parameters of the
    # training operation. Exactly one member of the union must be set.
    member operation_config : AWS::SageMakerTrainingSessionRuntime::OperationConfig::Type, "operationConfig", converter: AWS::SageMakerTrainingSessionRuntime::OperationConfig, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " training_session_name="
      @training_session_name.inspect(io)
      io << ", sequence_number="
      @sequence_number.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", operation_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ExecuteTrainingOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the submitted operation. Use this identifier
    # with `GetTrainingOperationResult` to retrieve the operation status and
    # result.
    member operation_id : ::String, "operationId", required: true

    define_shape_methods
  end

  # The configuration for a forward and backward pass through the model.
  # This computes both loss values and gradients for use in subsequent
  # optimizer steps.
  class ForwardBackwardConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the loss function to evaluate during the forward-backward
    # pass.
    member loss_fn_name : (AWS::SageMakerTrainingSessionRuntime::LossFnName | ::String), "lossFnName", converter: AWS::SageMakerTrainingSessionRuntime::Converters::LossFnName, required: true

    # **Required.**
    # The list of input data to feed through the model. Must contain at
    # least one datum, and each datum must have a non-empty modelInput with
    # at least one chunk.
    member datum_list : ::Array(AWS::SageMakerTrainingSessionRuntime::Datum), "datumList", required: true

    # Additional loss function configuration passed to the engine. Supported
    # keys are `clip_low_threshold` (valid range: 0 to 1) and
    # `clip_high_threshold` (valid range: 1 to 10). Unsupported keys are
    # rejected.
    member loss_fn_config : ::AWS::Document, "lossFnConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " loss_fn_name="
      @loss_fn_name.inspect(io)
      io << ", datum_list="
      io << "[REDACTED]"
      io << ", loss_fn_config="
      @loss_fn_config.inspect(io)
      io << ">"
    end
  end

  # The result of a forward and backward pass through the model, including
  # computed gradients.
  class ForwardBackwardResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data type of the loss function output tensors.
    member loss_fn_output_type : ::String, "lossFnOutputType"

    # The loss function output tensors, keyed by name.
    member loss_fn_outputs : ::Array(::Hash(::String, AWS::SageMakerTrainingSessionRuntime::TensorData)), "lossFnOutputs"

    # The training metrics emitted by the engine, such as loss values.
    member metrics : ::Hash(::String, ::Float64), "metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # The token usage statistics for metering.
    member token_usage : AWS::SageMakerTrainingSessionRuntime::TrainingTokenUsage, "tokenUsage"

    define_shape_methods
  end

  # The configuration for a forward-only pass through the model. This
  # computes loss values without computing gradients.
  class ForwardConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the loss function to evaluate during the forward pass.
    member loss_fn_name : (AWS::SageMakerTrainingSessionRuntime::LossFnName | ::String), "lossFnName", converter: AWS::SageMakerTrainingSessionRuntime::Converters::LossFnName, required: true

    # **Required.**
    # The list of input data to feed through the model. Must contain at
    # least one datum, and each datum must have a non-empty modelInput with
    # at least one chunk.
    member datum_list : ::Array(AWS::SageMakerTrainingSessionRuntime::Datum), "datumList", required: true

    # Additional loss function configuration passed to the engine. Supported
    # keys are `clip_low_threshold` (valid range: 0 to 1) and
    # `clip_high_threshold` (valid range: 1 to 10). Unsupported keys are
    # rejected.
    member loss_fn_config : ::AWS::Document, "lossFnConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " loss_fn_name="
      @loss_fn_name.inspect(io)
      io << ", datum_list="
      io << "[REDACTED]"
      io << ", loss_fn_config="
      @loss_fn_config.inspect(io)
      io << ">"
    end
  end

  # The result of a forward-only pass through the model.
  class ForwardResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data type of the loss function output tensors.
    member loss_fn_output_type : ::String, "lossFnOutputType"

    # The loss function output tensors, keyed by name.
    member loss_fn_outputs : ::Array(::Hash(::String, AWS::SageMakerTrainingSessionRuntime::TensorData)), "lossFnOutputs"

    # The training metrics emitted by the engine, such as loss values.
    member metrics : ::Hash(::String, ::Float64), "metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # The token usage statistics for metering.
    member token_usage : AWS::SageMakerTrainingSessionRuntime::TrainingTokenUsage, "tokenUsage"

    define_shape_methods
  end

  class GetSamplingOperationResultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training session that owns the sample operation.
    member training_session_name : ::String, "trainingSessionName", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingSessionName"}

    # **Required.**
    # The unique identifier of the sample operation to retrieve, returned by
    # `ExecuteSamplingOperation`.
    member operation_id : ::String, "operationId", ignore_serialize: true, required: true, http: {location: :label, wire: "operationId"}

    define_shape_methods
  end

  class GetSamplingOperationResultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the sample operation. Possible values are
    # `Pending`, `InProgress`, `Completed`, or `Failed`.
    member status : (AWS::SageMakerTrainingSessionRuntime::RequestStatus | ::String), "status", converter: AWS::SageMakerTrainingSessionRuntime::Converters::RequestStatus, required: true

    # The result payload of the sample operation. The service populates this
    # field only when the status is `Completed`.
    member operation_result : AWS::SageMakerTrainingSessionRuntime::SampleOperationResult::Type, "operationResult", converter: AWS::SageMakerTrainingSessionRuntime::SampleOperationResult

    # A message describing why the sample operation failed. The service
    # populates this field only when the status is `Failed`.
    member error_details : ::String, "errorDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", operation_result="
      io << "[REDACTED]"
      io << ", error_details="
      @error_details.inspect(io)
      io << ">"
    end
  end

  class GetTrainingOperationResultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training session that owns the operation.
    member training_session_name : ::String, "trainingSessionName", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingSessionName"}

    # **Required.**
    # The unique identifier of the operation to retrieve, returned by
    # `ExecuteTrainingOperation`.
    member operation_id : ::String, "operationId", ignore_serialize: true, required: true, http: {location: :label, wire: "operationId"}

    define_shape_methods
  end

  class GetTrainingOperationResultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the operation. Possible values are `Pending`,
    # `InProgress`, `Completed`, `Failed`, or `Skipped`.
    member status : (AWS::SageMakerTrainingSessionRuntime::RequestStatus | ::String), "status", converter: AWS::SageMakerTrainingSessionRuntime::Converters::RequestStatus, required: true

    # The result payload of the operation. The service populates this field
    # only when the status is `Completed`. The populated member of the union
    # corresponds to the operation type that was submitted.
    member operation_result : AWS::SageMakerTrainingSessionRuntime::OperationResult::Type, "operationResult", converter: AWS::SageMakerTrainingSessionRuntime::OperationResult

    # A message describing why the operation failed. The service populates
    # this field only when the status is `Failed`.
    member error_details : ::String, "errorDetails"

    # The token usage statistics for metering purposes. The service
    # populates this field for forward and forwardBackward operations upon
    # completion.
    member token_usage : AWS::SageMakerTrainingSessionRuntime::TrainingTokenUsage, "tokenUsage"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal service error occurred. Retry the request using exponential
  # backoff.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for loading training state from a previously saved
  # checkpoint. This restores model weights and optionally optimizer state.
  class LoadStateConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the model package containing the checkpoint to load. Must
    # be a valid SageMaker model package ARN in the format
    # `arn:aws:sagemaker:REGION:ACCOUNT:model-package/PACKAGE_NAME/VERSION`.
    # Model package group ARNs are not accepted.
    member model_package_arn : ::String, "modelPackageArn", required: true

    # **Required.**
    # Specifies whether to also restore the optimizer state alongside model
    # weights. When true, optimizer state is restored to resume training
    # from where it left off.
    member load_optimizer : ::Bool, "loadOptimizer", required: true

    define_shape_methods
  end

  # The result of loading training state. An empty response indicates
  # success.
  class LoadStateResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration for loading model weights for inference and sampling
  # without restoring optimizer state.
  class LoadWeightsForSamplingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the model package containing the weights to load for
    # sampling. Must be a valid SageMaker model package ARN in the format
    # `arn:aws:sagemaker:REGION:ACCOUNT:model-package/PACKAGE_NAME/VERSION`.
    # The model package must belong to the same AWS account as the training
    # session.
    member model_package_arn : ::String, "modelPackageArn", required: true

    define_shape_methods
  end

  # The result of loading weights for sampling. An empty response indicates
  # success.
  class LoadWeightsForSamplingResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerTrainingSessionRuntime::LossFnName, LossFnName,
    {CrossEntropy, "cross_entropy", ""},
    {ImportanceSampling, "importance_sampling", ""},
    {Ppo, "ppo", ""},
    {Cispo, "cispo", ""},
  )

  # The tokenized model input composed of ordered encoded text chunks.
  class ModelInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ordered list of encoded text chunks forming the input sequence.
    member chunks : ::Array(AWS::SageMakerTrainingSessionRuntime::EncodedTextChunk), "chunks", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " chunks="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for a training operation. Exactly one member must be set
  # to specify the operation type and its parameters.
  module OperationConfig
    module Readers
      define_variant_readers(
        {as_forward, Variants::Forward, AWS::SageMakerTrainingSessionRuntime::ForwardConfig},
        {as_forward_backward, Variants::ForwardBackward, AWS::SageMakerTrainingSessionRuntime::ForwardBackwardConfig},
        {as_optimizer_step, Variants::OptimizerStep, AWS::SageMakerTrainingSessionRuntime::OptimizerStepConfig},
        {as_save_weights, Variants::SaveWeights, AWS::SageMakerTrainingSessionRuntime::SaveWeightsConfig},
        {as_save_state, Variants::SaveState, AWS::SageMakerTrainingSessionRuntime::SaveStateConfig},
        {as_load_state, Variants::LoadState, AWS::SageMakerTrainingSessionRuntime::LoadStateConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a forward-only pass through the model without
      # gradient computation.
      class Forward
        getter value : AWS::SageMakerTrainingSessionRuntime::ForwardConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::ForwardConfig)
        end

        include Readers
        override_variant_reader(as_forward, AWS::SageMakerTrainingSessionRuntime::ForwardConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::ForwardConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a forward and backward pass that computes
      # gradients.
      class ForwardBackward
        getter value : AWS::SageMakerTrainingSessionRuntime::ForwardBackwardConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::ForwardBackwardConfig)
        end

        include Readers
        override_variant_reader(as_forward_backward, AWS::SageMakerTrainingSessionRuntime::ForwardBackwardConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::ForwardBackwardConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an optimizer step that updates model weights
      # using accumulated gradients.
      class OptimizerStep
        getter value : AWS::SageMakerTrainingSessionRuntime::OptimizerStepConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::OptimizerStepConfig)
        end

        include Readers
        override_variant_reader(as_optimizer_step, AWS::SageMakerTrainingSessionRuntime::OptimizerStepConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::OptimizerStepConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for saving model weights as a checkpoint.
      class SaveWeights
        getter value : AWS::SageMakerTrainingSessionRuntime::SaveWeightsConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::SaveWeightsConfig)
        end

        include Readers
        override_variant_reader(as_save_weights, AWS::SageMakerTrainingSessionRuntime::SaveWeightsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::SaveWeightsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for saving full training state, including model
      # weights and optimizer state.
      class SaveState
        getter value : AWS::SageMakerTrainingSessionRuntime::SaveStateConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::SaveStateConfig)
        end

        include Readers
        override_variant_reader(as_save_state, AWS::SageMakerTrainingSessionRuntime::SaveStateConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::SaveStateConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for loading training state from a previously saved
      # checkpoint.
      class LoadState
        getter value : AWS::SageMakerTrainingSessionRuntime::LoadStateConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::LoadStateConfig)
        end

        include Readers
        override_variant_reader(as_load_state, AWS::SageMakerTrainingSessionRuntime::LoadStateConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::LoadStateConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Forward | Variants::ForwardBackward | Variants::OptimizerStep | Variants::SaveWeights | Variants::SaveState | Variants::LoadState | Unknown

    define_variant_factories(
      {forward, Forward, AWS::SageMakerTrainingSessionRuntime::ForwardConfig},
      {forward_backward, ForwardBackward, AWS::SageMakerTrainingSessionRuntime::ForwardBackwardConfig},
      {optimizer_step, OptimizerStep, AWS::SageMakerTrainingSessionRuntime::OptimizerStepConfig},
      {save_weights, SaveWeights, AWS::SageMakerTrainingSessionRuntime::SaveWeightsConfig},
      {save_state, SaveState, AWS::SageMakerTrainingSessionRuntime::SaveStateConfig},
      {load_state, LoadState, AWS::SageMakerTrainingSessionRuntime::LoadStateConfig},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "forward"         then Variants::Forward.new(pull)
                 when "forwardBackward" then Variants::ForwardBackward.new(pull)
                 when "optimizerStep"   then Variants::OptimizerStep.new(pull)
                 when "saveWeights"     then Variants::SaveWeights.new(pull)
                 when "saveState"       then Variants::SaveState.new(pull)
                 when "loadState"       then Variants::LoadState.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OperationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OperationConfig",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Forward         then "forward"
              in Variants::ForwardBackward then "forwardBackward"
              in Variants::OptimizerStep   then "optimizerStep"
              in Variants::SaveWeights     then "saveWeights"
              in Variants::SaveState       then "saveState"
              in Variants::LoadState       then "loadState"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerTrainingSessionRuntime::OperationConfig::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::SageMakerTrainingSessionRuntime::OperationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerTrainingSessionRuntime::OperationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerTrainingSessionRuntime::OperationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerTrainingSessionRuntime::OperationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The result of a completed training operation. Exactly one member is
  # populated, corresponding to the operation type that was submitted.
  module OperationResult
    module Readers
      define_variant_readers(
        {as_forward, Variants::Forward, AWS::SageMakerTrainingSessionRuntime::ForwardResult},
        {as_forward_backward, Variants::ForwardBackward, AWS::SageMakerTrainingSessionRuntime::ForwardBackwardResult},
        {as_optimizer_step, Variants::OptimizerStep, AWS::SageMakerTrainingSessionRuntime::OptimizerStepResult},
        {as_save_weights, Variants::SaveWeights, AWS::SageMakerTrainingSessionRuntime::SaveWeightsResult},
        {as_save_state, Variants::SaveState, AWS::SageMakerTrainingSessionRuntime::SaveStateResult},
        {as_load_state, Variants::LoadState, AWS::SageMakerTrainingSessionRuntime::LoadStateResult},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The result from a forward-only pass.
      class Forward
        getter value : AWS::SageMakerTrainingSessionRuntime::ForwardResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::ForwardResult)
        end

        include Readers
        override_variant_reader(as_forward, AWS::SageMakerTrainingSessionRuntime::ForwardResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::ForwardResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from a forward and backward pass.
      class ForwardBackward
        getter value : AWS::SageMakerTrainingSessionRuntime::ForwardBackwardResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::ForwardBackwardResult)
        end

        include Readers
        override_variant_reader(as_forward_backward, AWS::SageMakerTrainingSessionRuntime::ForwardBackwardResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::ForwardBackwardResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from an optimizer step.
      class OptimizerStep
        getter value : AWS::SageMakerTrainingSessionRuntime::OptimizerStepResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::OptimizerStepResult)
        end

        include Readers
        override_variant_reader(as_optimizer_step, AWS::SageMakerTrainingSessionRuntime::OptimizerStepResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::OptimizerStepResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from saving model weights.
      class SaveWeights
        getter value : AWS::SageMakerTrainingSessionRuntime::SaveWeightsResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::SaveWeightsResult)
        end

        include Readers
        override_variant_reader(as_save_weights, AWS::SageMakerTrainingSessionRuntime::SaveWeightsResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::SaveWeightsResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from saving full training state.
      class SaveState
        getter value : AWS::SageMakerTrainingSessionRuntime::SaveStateResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::SaveStateResult)
        end

        include Readers
        override_variant_reader(as_save_state, AWS::SageMakerTrainingSessionRuntime::SaveStateResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::SaveStateResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from loading training state.
      class LoadState
        getter value : AWS::SageMakerTrainingSessionRuntime::LoadStateResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::LoadStateResult)
        end

        include Readers
        override_variant_reader(as_load_state, AWS::SageMakerTrainingSessionRuntime::LoadStateResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::LoadStateResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Forward | Variants::ForwardBackward | Variants::OptimizerStep | Variants::SaveWeights | Variants::SaveState | Variants::LoadState | Unknown

    define_variant_factories(
      {forward, Forward, AWS::SageMakerTrainingSessionRuntime::ForwardResult},
      {forward_backward, ForwardBackward, AWS::SageMakerTrainingSessionRuntime::ForwardBackwardResult},
      {optimizer_step, OptimizerStep, AWS::SageMakerTrainingSessionRuntime::OptimizerStepResult},
      {save_weights, SaveWeights, AWS::SageMakerTrainingSessionRuntime::SaveWeightsResult},
      {save_state, SaveState, AWS::SageMakerTrainingSessionRuntime::SaveStateResult},
      {load_state, LoadState, AWS::SageMakerTrainingSessionRuntime::LoadStateResult},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "forward"         then Variants::Forward.new(pull)
                 when "forwardBackward" then Variants::ForwardBackward.new(pull)
                 when "optimizerStep"   then Variants::OptimizerStep.new(pull)
                 when "saveWeights"     then Variants::SaveWeights.new(pull)
                 when "saveState"       then Variants::SaveState.new(pull)
                 when "loadState"       then Variants::LoadState.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OperationResult",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OperationResult",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Forward         then "forward"
              in Variants::ForwardBackward then "forwardBackward"
              in Variants::OptimizerStep   then "optimizerStep"
              in Variants::SaveWeights     then "saveWeights"
              in Variants::SaveState       then "saveState"
              in Variants::LoadState       then "loadState"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerTrainingSessionRuntime::OperationResult::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::SageMakerTrainingSessionRuntime::OperationResult.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerTrainingSessionRuntime::OperationResult.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerTrainingSessionRuntime::OperationResult.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerTrainingSessionRuntime::OperationResult.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration for an optimizer step that updates model weights using
  # gradients accumulated from previous forward-backward passes.
  class OptimizerStepConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Adam optimizer hyperparameters for this step.
    member adam_params_config : AWS::SageMakerTrainingSessionRuntime::AdamParamsConfig, "adamParamsConfig", required: true

    define_shape_methods
  end

  # The result of an optimizer step.
  class OptimizerStepResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The training metrics emitted by the engine after the optimizer step.
    member metrics : ::Hash(::String, ::Float64), "metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerTrainingSessionRuntime::RequestStatus, RequestStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Skipped, "Skipped", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified training session or operation does not exist, or the
  # operation does not belong to the specified training session.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for generating text samples from the model.
  class SampleConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input prompt to send to the model for text generation.
    member prompt : AWS::SageMakerTrainingSessionRuntime::ModelInput, "prompt", required: true

    # **Required.**
    # The number of independent samples to generate for the prompt.
    member num_samples : ::Int32, "numSamples", required: true

    # **Required.**
    # The parameters controlling the sampling strategy.
    member sampling_params : AWS::SageMakerTrainingSessionRuntime::SamplingParams, "samplingParams", required: true

    # Specifies whether to include per-token log-probabilities for the input
    # prompt in the response.
    member include_prompt_logprobs : ::Bool, "includePromptLogprobs", default: false

    # The number of top-k log-probabilities to return per prompt token.
    member topk_prompt_logprobs : ::Int32, "topkPromptLogprobs", default: 0

    # The ARN of the model package whose checkpoint this sample should run
    # against. Must be a valid SageMaker model package ARN in the format
    # `arn:aws:sagemaker:REGION:ACCOUNT:model-package/PACKAGE_NAME/VERSION`.
    # When absent, the sample runs against the session's latest checkpoint.
    member model_package_arn : ::String, "modelPackageArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt="
      io << "[REDACTED]"
      io << ", num_samples="
      @num_samples.inspect(io)
      io << ", sampling_params="
      @sampling_params.inspect(io)
      io << ", include_prompt_logprobs="
      @include_prompt_logprobs.inspect(io)
      io << ", topk_prompt_logprobs="
      @topk_prompt_logprobs.inspect(io)
      io << ", model_package_arn="
      @model_package_arn.inspect(io)
      io << ">"
    end
  end

  # The configuration for a sampling operation. Exactly one member must be set
  # to specify the operation type.
  module SampleOperationConfig
    module Readers
      define_variant_readers(
        {as_sample, Variants::Sample, AWS::SageMakerTrainingSessionRuntime::SampleConfig},
        {as_compute_logprobs, Variants::ComputeLogprobs, AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsConfig},
        {as_load_weights_for_sampling, Variants::LoadWeightsForSampling, AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for generating text samples from the model.
      class Sample
        getter value : AWS::SageMakerTrainingSessionRuntime::SampleConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::SampleConfig)
        end

        include Readers
        override_variant_reader(as_sample, AWS::SageMakerTrainingSessionRuntime::SampleConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::SampleConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for computing log-probabilities of prompt tokens
      # without generating new text.
      class ComputeLogprobs
        getter value : AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsConfig)
        end

        include Readers
        override_variant_reader(as_compute_logprobs, AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for loading model weights for inference and sampling
      # without restoring optimizer state.
      class LoadWeightsForSampling
        getter value : AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingConfig

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingConfig)
        end

        include Readers
        override_variant_reader(as_load_weights_for_sampling, AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Sample | Variants::ComputeLogprobs | Variants::LoadWeightsForSampling | Unknown

    define_variant_factories(
      {sample, Sample, AWS::SageMakerTrainingSessionRuntime::SampleConfig},
      {compute_logprobs, ComputeLogprobs, AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsConfig},
      {load_weights_for_sampling, LoadWeightsForSampling, AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingConfig},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "sample"                 then Variants::Sample.new(pull)
                 when "computeLogprobs"        then Variants::ComputeLogprobs.new(pull)
                 when "loadWeightsForSampling" then Variants::LoadWeightsForSampling.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SampleOperationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SampleOperationConfig",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Sample                 then "sample"
              in Variants::ComputeLogprobs        then "computeLogprobs"
              in Variants::LoadWeightsForSampling then "loadWeightsForSampling"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerTrainingSessionRuntime::SampleOperationConfig::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::SageMakerTrainingSessionRuntime::SampleOperationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerTrainingSessionRuntime::SampleOperationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerTrainingSessionRuntime::SampleOperationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerTrainingSessionRuntime::SampleOperationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The result of a completed sampling operation. Exactly one member is
  # populated, corresponding to the operation type that was submitted.
  module SampleOperationResult
    module Readers
      define_variant_readers(
        {as_sample, Variants::Sample, AWS::SageMakerTrainingSessionRuntime::SampleResponse},
        {as_compute_logprobs, Variants::ComputeLogprobs, AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsResult},
        {as_load_weights_for_sampling, Variants::LoadWeightsForSampling, AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingResult},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The generated text samples from the model.
      class Sample
        getter value : AWS::SageMakerTrainingSessionRuntime::SampleResponse

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::SampleResponse)
        end

        include Readers
        override_variant_reader(as_sample, AWS::SageMakerTrainingSessionRuntime::SampleResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::SampleResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The computed log-probabilities for the prompt tokens.
      class ComputeLogprobs
        getter value : AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsResult)
        end

        include Readers
        override_variant_reader(as_compute_logprobs, AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from loading weights for sampling.
      class LoadWeightsForSampling
        getter value : AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingResult

        def initialize(@value : AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingResult)
        end

        include Readers
        override_variant_reader(as_load_weights_for_sampling, AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Sample | Variants::ComputeLogprobs | Variants::LoadWeightsForSampling | Unknown

    define_variant_factories(
      {sample, Sample, AWS::SageMakerTrainingSessionRuntime::SampleResponse},
      {compute_logprobs, ComputeLogprobs, AWS::SageMakerTrainingSessionRuntime::ComputeLogprobsResult},
      {load_weights_for_sampling, LoadWeightsForSampling, AWS::SageMakerTrainingSessionRuntime::LoadWeightsForSamplingResult},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "sample"                 then Variants::Sample.new(pull)
                 when "computeLogprobs"        then Variants::ComputeLogprobs.new(pull)
                 when "loadWeightsForSampling" then Variants::LoadWeightsForSampling.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SampleOperationResult",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SampleOperationResult",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Sample                 then "sample"
              in Variants::ComputeLogprobs        then "computeLogprobs"
              in Variants::LoadWeightsForSampling then "loadWeightsForSampling"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerTrainingSessionRuntime::SampleOperationResult::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::SageMakerTrainingSessionRuntime::SampleOperationResult.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerTrainingSessionRuntime::SampleOperationResult.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerTrainingSessionRuntime::SampleOperationResult.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerTrainingSessionRuntime::SampleOperationResult.to_json(__v, json) } }
        end
      end
    end
  end

  # The response containing generated samples and optional
  # log-probabilities.
  class SampleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of generated sequences.
    member sequences : ::Array(AWS::SageMakerTrainingSessionRuntime::SampledSequence), "sequences", required: true

    # The per-token log-probabilities for the input prompt. Populated only
    # when `includePromptLogprobs` is true.
    member prompt_logprobs : ::Array(::Float64), "promptLogprobs", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The top-k log-probabilities per prompt token, as a list of lists.
    # Populated only when `topkPromptLogprobs` is greater than 0.
    member topk_prompt_logprobs : ::Array(::Array(AWS::SageMakerTrainingSessionRuntime::TokenLogprob)), "topkPromptLogprobs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sequences="
      io << "[REDACTED]"
      io << ", prompt_logprobs="
      io << "[REDACTED]"
      io << ", topk_prompt_logprobs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The token usage statistics for a sample generation.
  class SampleTokenUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of tokens in the input prompt (prefill phase).
    member prefill : ::Int32, "prefill", required: true

    # **Required.**
    # The number of tokens generated (decode phase).
    member decode : ::Int32, "decode", required: true

    define_shape_methods
  end

  class SampleTrainingSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training session whose model to invoke.
    member training_session_name : ::String, "trainingSessionName", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingSessionName"}

    # The MIME type of the input data in the request body.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type of the inference body in the response.
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # The ARN of the model package whose checkpoint to invoke.
    member model_package_arn : ::String, "modelPackageArn", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Model-Package"}

    # The raw inference request body.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " training_session_name="
      @training_session_name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", model_package_arn="
      @model_package_arn.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SampleTrainingSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The raw inference response body from the model.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    # The MIME type of the inference result in the response body.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  class SampleTrainingSessionWithResponseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training session whose model to invoke.
    member training_session_name : ::String, "trainingSessionName", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingSessionName"}

    # The MIME type of the input data in the request body.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type of the inference body in the response.
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # The ARN of the model package whose checkpoint to invoke.
    member model_package_arn : ::String, "modelPackageArn", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-SageMaker-Model-Package"}

    # The raw inference request body.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " training_session_name="
      @training_session_name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", model_package_arn="
      @model_package_arn.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SampleTrainingSessionWithResponseStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # The streaming inference response from the model, delivered as a series
    # of chunks.
    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # The MIME type of the streaming inference result.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    def initialize(
      @body : ::IO? = nil,
      @content_type : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = ::IO::Memory.new(response.body.to_slice.dup)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  # A single generated sequence from the model.
  class SampledSequence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason why generation stopped. A value of `stop` indicates a stop
    # sequence was encountered. A value of `length` indicates the maximum
    # token limit was reached.
    member stop_reason : (AWS::SageMakerTrainingSessionRuntime::StopReason | ::String), "stopReason", converter: AWS::SageMakerTrainingSessionRuntime::Converters::StopReason, required: true

    # **Required.**
    # The token IDs of the generated sequence.
    member tokens : ::Array(::Int32), "tokens", required: true

    # The per-token log-probabilities for the generated tokens.
    member logprobs : ::Array(::Float64), "logprobs", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The token usage statistics for this individual sample.
    member token_usage : AWS::SageMakerTrainingSessionRuntime::SampleTokenUsage, "tokenUsage"

    define_shape_methods
  end

  # The parameters controlling the text generation sampling strategy.
  class SamplingParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of tokens to generate per sample.
    member max_tokens : ::Int32, "maxTokens", required: true

    # The sampling temperature controlling randomness. Higher values produce
    # more diverse outputs.
    member temperature : ::Float64, "temperature", default: 1.0, converter: AWS::JSON::Float64Converter

    # The number of highest-probability vocabulary tokens to keep for top-k
    # filtering. Set to -1 to disable.
    member top_k : ::Int32, "topK", default: -1

    # The cumulative probability threshold for nucleus (top-p) sampling.
    # Only tokens with cumulative probability below this threshold are
    # considered.
    member top_p : ::Float64, "topP", default: 1.0, converter: AWS::JSON::Float64Converter

    # The random seed for reproducible sampling. When set, the same seed
    # with the same input produces deterministic outputs.
    member seed : ::Int32, "seed"

    # The list of stop sequences that terminate generation when encountered
    # in the output.
    member stop : ::Array(::String), "stop"

    define_shape_methods
  end

  # The configuration for saving full training state, including model
  # weights and optimizer state. Use this to create resumable checkpoints.
  class SaveStateConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A human-readable description for the saved state checkpoint.
    member description : ::String, "description"

    define_shape_methods
  end

  # The result of saving full training state.
  class SaveStateResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the model package created for the saved state checkpoint.
    member model_package_arn : ::String, "modelPackageArn", required: true

    define_shape_methods
  end

  # The configuration for saving model weights as a checkpoint.
  class SaveWeightsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to merge LoRA adapter weights into the base model
    # before saving. When true, the saved checkpoint contains the full
    # merged model weights.
    member merge_weights : ::Bool, "mergeWeights"

    # A human-readable description for the saved checkpoint.
    member description : ::String, "description"

    define_shape_methods
  end

  # The result of saving model weights.
  class SaveWeightsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the model package created for the saved weights.
    member model_package_arn : ::String, "modelPackageArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerTrainingSessionRuntime::StopReason, StopReason,
    {Stop, "stop", ""},
    {Length, "length", ""},
  )

  # A tensor with data, data type, and shape metadata.
  class TensorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The raw tensor data as JSON. The format is determined by the `dtype`
    # field: integer arrays for `int64`, floating-point arrays for
    # `float32`.
    member data : ::AWS::Document, "data", required: true

    # **Required.**
    # The data type of the tensor elements, such as `int64` or `float32`.
    member dtype : ::String, "dtype", required: true

    # The dimensions of the tensor, such as [batch_size, seq_length].
    member shape : ::Array(::Int32), "shape"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled. Retry the request after a brief wait using
  # exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The log-probability for a single token.
  class TokenLogprob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The vocabulary token ID.
    member token_id : ::Int32, "tokenId", required: true

    # **Required.**
    # The log-probability of the token.
    member logprob : ::Float64, "logprob", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The token usage statistics for training operations.
  class TrainingTokenUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of training tokens consumed by the operation.
    member training_tokens : ::Int32, "trainingTokens"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not valid. Check the request syntax and parameters.
  # Examples include invalid sequence numbers, malformed client tokens,
  # missing required fields, or invalid operation configuration.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
