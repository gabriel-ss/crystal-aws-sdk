require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerA2IRuntime
  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your request has the same name as another active human loop but has
  # different input data. You cannot start two human loops with the same
  # name and different input data.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerA2IRuntime::ContentClassifier, ContentClassifier,
    {FreeOfPersonallyIdentifiableInformation, "FreeOfPersonallyIdentifiableInformation", ""},
    {FreeOfAdultContent, "FreeOfAdultContent", ""},
  )

  class DeleteHumanLoopRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the human loop that you want to delete.
    member human_loop_name : ::String, "HumanLoopName", ignore_serialize: true, required: true, http: {location: :label, wire: "HumanLoopName"}

    define_shape_methods
  end

  class DeleteHumanLoopResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeHumanLoopRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the human loop that you want information about.
    member human_loop_name : ::String, "HumanLoopName", ignore_serialize: true, required: true, http: {location: :label, wire: "HumanLoopName"}

    define_shape_methods
  end

  class DescribeHumanLoopResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The creation time when Amazon Augmented AI created the human loop.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reason why a human loop failed. The failure reason is returned
    # when the status of the human loop is `Failed`.
    member failure_reason : ::String, "FailureReason"

    # A failure code that identifies the type of failure.
    #
    # Possible values: `ValidationError`, `Expired`, `InternalError`
    member failure_code : ::String, "FailureCode"

    # **Required.**
    # The status of the human loop.
    member human_loop_status : (AWS::SageMakerA2IRuntime::HumanLoopStatus | ::String), "HumanLoopStatus", converter: AWS::SageMakerA2IRuntime::Converters::HumanLoopStatus, required: true

    # **Required.**
    # The name of the human loop. The name must be lowercase, unique within
    # the Region in your account, and can have up to 63 characters. Valid
    # characters: a-z, 0-9, and - (hyphen).
    member human_loop_name : ::String, "HumanLoopName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the human loop.
    member human_loop_arn : ::String, "HumanLoopArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow definition.
    member flow_definition_arn : ::String, "FlowDefinitionArn", required: true

    # An object that contains information about the output of the human
    # loop.
    member human_loop_output : AWS::SageMakerA2IRuntime::HumanLoopOutput, "HumanLoopOutput"

    define_shape_methods
  end

  # Attributes of the data specified by the customer. Use these to describe
  # the data to be labeled.
  class HumanLoopDataAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Declares that your content is free of personally identifiable
    # information or adult content.
    #
    # Amazon SageMaker can restrict the Amazon Mechanical Turk workers who
    # can view your task based on this information.
    member content_classifiers : ::Array((AWS::SageMakerA2IRuntime::ContentClassifier | ::String)), "ContentClassifiers", converter: ::JSON::ArrayConverter(AWS::SageMakerA2IRuntime::Converters::ContentClassifier), required: true

    define_shape_methods
  end

  # An object containing the human loop input in JSON format.
  class HumanLoopInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Serialized input from the human loop. The input must be a string
    # representation of a file in JSON format.
    member input_content : ::String, "InputContent", required: true

    define_shape_methods
  end

  # Information about where the human output will be stored.
  class HumanLoopOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location of the Amazon S3 object where Amazon Augmented AI stores
    # your human loop output.
    member output_s3_uri : ::String, "OutputS3Uri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerA2IRuntime::HumanLoopStatus, HumanLoopStatus,
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Completed, "Completed", ""},
    {Stopped, "Stopped", ""},
    {Stopping, "Stopping", ""},
  )

  # Summary information about the human loop.
  class HumanLoopSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the human loop.
    member human_loop_name : ::String, "HumanLoopName"

    # The status of the human loop.
    member human_loop_status : (AWS::SageMakerA2IRuntime::HumanLoopStatus | ::String), "HumanLoopStatus", converter: AWS::SageMakerA2IRuntime::Converters::HumanLoopStatus

    # When Amazon Augmented AI created the human loop.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # The reason why the human loop failed. A failure reason is returned
    # when the status of the human loop is `Failed`.
    member failure_reason : ::String, "FailureReason"

    # The Amazon Resource Name (ARN) of the flow definition used to
    # configure the human loop.
    member flow_definition_arn : ::String, "FlowDefinitionArn"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We couldn't process your request because of an issue with the server.
  # Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListHumanLoopsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) The timestamp of the date when you want the human loops to
    # begin in ISO 8601 format. For example, `2020-02-24`.
    member creation_time_after : ::Time, "CreationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "CreationTimeAfter", format: "date-time"}

    # (Optional) The timestamp of the date before which you want the human
    # loops to begin in ISO 8601 format. For example, `2020-02-24`.
    member creation_time_before : ::Time, "CreationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "CreationTimeBefore", format: "date-time"}

    # **Required.**
    # The Amazon Resource Name (ARN) of a flow definition.
    member flow_definition_arn : ::String, "FlowDefinitionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "FlowDefinitionArn"}

    # Optional. The order for displaying results. Valid values: `Ascending`
    # and `Descending`.
    member sort_order : (AWS::SageMakerA2IRuntime::SortOrder | ::String), "SortOrder", converter: AWS::SageMakerA2IRuntime::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "SortOrder"}

    # A token to display the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The total number of items to return. If the total number of available
    # items is more than the value specified in `MaxResults`, then a
    # `NextToken` is returned in the output. You can use this token to
    # display the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListHumanLoopsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects that contain information about the human loops.
    member human_loop_summaries : ::Array(AWS::SageMakerA2IRuntime::HumanLoopSummary), "HumanLoopSummaries", required: true

    # A token to display the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We couldn't find the requested resource. Check that your resources
  # exists and were created in the same AWS Region as your request, and try
  # your request again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You exceeded your service quota. Service quotas, also referred to as
  # limits, are the maximum number of service resources or operations for
  # your AWS account. For a list of Amazon A2I service quotes, see [Amazon
  # Augmented AI Service
  # Quotes](https://docs.aws.amazon.com/general/latest/gr/a2i.html). Delete
  # some resources or request an increase in your service quota. You can
  # request a quota increase using Service Quotas or the AWS Support Center.
  # To request an increase, see [AWS Service
  # Quotas](https://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html)
  # in the *AWS General Reference*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerA2IRuntime::SortOrder, SortOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  class StartHumanLoopRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the human loop.
    member human_loop_name : ::String, "HumanLoopName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow definition associated with
    # this human loop.
    member flow_definition_arn : ::String, "FlowDefinitionArn", required: true

    # **Required.**
    # An object that contains information about the human loop.
    member human_loop_input : AWS::SageMakerA2IRuntime::HumanLoopInput, "HumanLoopInput", required: true

    # Attributes of the specified data. Use `DataAttributes` to specify if
    # your data is free of personally identifiable information and/or free
    # of adult content.
    member data_attributes : AWS::SageMakerA2IRuntime::HumanLoopDataAttributes, "DataAttributes"

    define_shape_methods
  end

  class StartHumanLoopResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the human loop.
    member human_loop_arn : ::String, "HumanLoopArn"

    define_shape_methods
  end

  class StopHumanLoopRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the human loop that you want to stop.
    member human_loop_name : ::String, "HumanLoopName", required: true

    define_shape_methods
  end

  class StopHumanLoopResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You exceeded the maximum number of requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request isn't valid. Check the syntax and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
