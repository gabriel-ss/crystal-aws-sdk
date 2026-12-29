require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DataPipeline
  # Contains the parameters for ActivatePipeline.
  class ActivatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # A list of parameter values to pass to the pipeline at activation.
    member parameter_values : ::Array(AWS::DataPipeline::ParameterValue), "parameterValues"

    # The date and time to resume the pipeline. By default, the pipeline
    # resumes from the last completed execution.
    member start_timestamp : ::Time, "startTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the output of ActivatePipeline.
  class ActivatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the parameters for AddTags.
  class AddTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The tags to add, as key/value pairs.
    member tags : ::Array(AWS::DataPipeline::Tag), "tags", required: true

    define_shape_methods
  end

  # Contains the output of AddTags.
  class AddTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the parameters for CreatePipeline.
  class CreatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the pipeline. You can use the same name for multiple
    # pipelines associated with your AWS account, because AWS Data Pipeline
    # assigns each pipeline a unique pipeline identifier.
    member name : ::String, "name", required: true

    # **Required.**
    # A unique identifier. This identifier is not the same as the pipeline
    # identifier assigned by AWS Data Pipeline. You are responsible for
    # defining the format and ensuring the uniqueness of this identifier.
    # You use this parameter to ensure idempotency during repeated calls to
    # `CreatePipeline`. For example, if the first call to `CreatePipeline`
    # does not succeed, you can pass in the same unique identifier and
    # pipeline name combination on a subsequent call to `CreatePipeline`.
    # `CreatePipeline` ensures that if a pipeline already exists with the
    # same name and unique identifier, a new pipeline is not created.
    # Instead, you'll receive the pipeline identifier from the previous
    # attempt. The uniqueness of the name and unique identifier combination
    # is scoped to the AWS account or IAM user credentials.
    member unique_id : ::String, "uniqueId", required: true

    # The description for the pipeline.
    member description : ::String, "description"

    # A list of tags to associate with the pipeline at creation. Tags let
    # you control access to pipelines. For more information, see
    # [Controlling User Access to
    # Pipelines](http://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-control-access.html)
    # in the *AWS Data Pipeline Developer Guide*.
    member tags : ::Array(AWS::DataPipeline::Tag), "tags"

    define_shape_methods
  end

  # Contains the output of CreatePipeline.
  class CreatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID that AWS Data Pipeline assigns the newly created pipeline. For
    # example, `df-06372391ZG65EXAMPLE`.
    member pipeline_id : ::String, "pipelineId", required: true

    define_shape_methods
  end

  # Contains the parameters for DeactivatePipeline.
  class DeactivatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # Indicates whether to cancel any running objects. The default is true,
    # which sets the state of any running objects to `CANCELED`. If this
    # value is false, the pipeline is deactivated after all running objects
    # finish.
    member cancel_active : ::Bool, "cancelActive"

    define_shape_methods
  end

  # Contains the output of DeactivatePipeline.
  class DeactivatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the parameters for DeletePipeline.
  class DeletePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    define_shape_methods
  end

  # Contains the parameters for DescribeObjects.
  class DescribeObjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline that contains the object definitions.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The IDs of the pipeline objects that contain the definitions to be
    # described. You can pass as many as 25 identifiers in a single call to
    # `DescribeObjects`.
    member object_ids : ::Array(::String), "objectIds", required: true

    # Indicates whether any expressions in the object should be evaluated
    # when the object descriptions are returned.
    member evaluate_expressions : ::Bool, "evaluateExpressions"

    # The starting point for the results to be returned. For the first call,
    # this value should be empty. As long as there are more results,
    # continue to call `DescribeObjects` with the marker value from the
    # previous call to retrieve the next set of results.
    member marker : ::String, "marker"

    define_shape_methods
  end

  # Contains the output of DescribeObjects.
  class DescribeObjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of object definitions.
    member pipeline_objects : ::Array(AWS::DataPipeline::PipelineObject), "pipelineObjects", required: true

    # The starting point for the next page of results. To view the next page
    # of results, call `DescribeObjects` again with this marker value. If
    # the value is null, there are no more results.
    member marker : ::String, "marker"

    # Indicates whether there are more results to return.
    member has_more_results : ::Bool, "hasMoreResults", default: false

    define_shape_methods
  end

  # Contains the parameters for DescribePipelines.
  class DescribePipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the pipelines to describe. You can pass as many as 25
    # identifiers in a single call. To obtain pipeline IDs, call
    # ListPipelines.
    member pipeline_ids : ::Array(::String), "pipelineIds", required: true

    define_shape_methods
  end

  # Contains the output of DescribePipelines.
  class DescribePipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of descriptions for the specified pipelines.
    member pipeline_description_list : ::Array(AWS::DataPipeline::PipelineDescription), "pipelineDescriptionList", required: true

    define_shape_methods
  end

  # Contains the parameters for EvaluateExpression.
  class EvaluateExpressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The ID of the object.
    member object_id : ::String, "objectId", accessor: object_id_v, required: true

    # **Required.**
    # The expression to evaluate.
    member expression : ::String, "expression", required: true

    define_shape_methods
  end

  # Contains the output of EvaluateExpression.
  class EvaluateExpressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The evaluated expression.
    member evaluated_expression : ::String, "evaluatedExpression", required: true

    define_shape_methods
  end

  # A key-value pair that describes a property of a pipeline object. The
  # value is specified as either a string value (`StringValue`) or a
  # reference to another object (`RefValue`) but not as both.
  class Field
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field identifier.
    member key : ::String, "key", required: true

    # The field value, expressed as a String.
    member string_value : ::String, "stringValue"

    # The field value, expressed as the identifier of another object.
    member ref_value : ::String, "refValue"

    define_shape_methods
  end

  # Contains the parameters for GetPipelineDefinition.
  class GetPipelineDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # The version of the pipeline definition to retrieve. Set this parameter
    # to `latest` (default) to use the last definition saved to the pipeline
    # or `active` to use the last definition that was activated.
    member version : ::String, "version"

    define_shape_methods
  end

  # Contains the output of GetPipelineDefinition.
  class GetPipelineDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The objects defined in the pipeline.
    member pipeline_objects : ::Array(AWS::DataPipeline::PipelineObject), "pipelineObjects"

    # The parameter objects used in the pipeline definition.
    member parameter_objects : ::Array(AWS::DataPipeline::ParameterObject), "parameterObjects"

    # The parameter values used in the pipeline definition.
    member parameter_values : ::Array(AWS::DataPipeline::ParameterValue), "parameterValues"

    define_shape_methods
  end

  # Identity information for the EC2 instance that is hosting the task
  # runner. You can get this value by calling a metadata URI from the EC2
  # instance. For more information, see [Instance
  # Metadata](http://docs.aws.amazon.com/AWSEC2/latest/UserGuide/AESDG-chapter-instancedata.html)
  # in the *Amazon Elastic Compute Cloud User Guide.* Passing in this value
  # proves that your task runner is running on an EC2 instance, and ensures
  # the proper AWS Data Pipeline service charges are applied to your
  # pipeline.
  class InstanceIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of an EC2 instance that is generated when the instance
    # is launched and exposed to the instance via the instance metadata
    # service in the form of a JSON representation of an object.
    member document : ::String, "document"

    # A signature which can be used to verify the accuracy and authenticity
    # of the information provided in the instance identity document.
    member signature : ::String, "signature"

    define_shape_methods
  end

  struct InternalServiceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Description of the error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal service error occurred.
  class InternalServiceError < ServiceError
    json_error InternalServiceErrorPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Description of the error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was not valid. Verify that your request was properly
  # formatted, that the signature was generated with the correct
  # credentials, and that you haven't exceeded any of the service limits for
  # your account.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  # Contains the parameters for ListPipelines.
  class ListPipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The starting point for the results to be returned. For the first call,
    # this value should be empty. As long as there are more results,
    # continue to call `ListPipelines` with the marker value from the
    # previous call to retrieve the next set of results.
    member marker : ::String, "marker"

    define_shape_methods
  end

  # Contains the output of ListPipelines.
  class ListPipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pipeline identifiers. If you require additional information about
    # the pipelines, you can use these identifiers to call DescribePipelines
    # and GetPipelineDefinition.
    member pipeline_id_list : ::Array(AWS::DataPipeline::PipelineIdName), "pipelineIdList", required: true

    # The starting point for the next page of results. To view the next page
    # of results, call `ListPipelinesOutput` again with this marker value.
    # If the value is null, there are no more results.
    member marker : ::String, "marker"

    # Indicates whether there are more results that can be obtained by a
    # subsequent call.
    member has_more_results : ::Bool, "hasMoreResults", default: false

    define_shape_methods
  end

  # Contains a logical operation for comparing the value of a field with a
  # specified value.
  class Operator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical operation to be performed: equal (`EQ`), equal reference
    # (`REF_EQ`), less than or equal (`LE`), greater than or equal (`GE`),
    # or between (`BETWEEN`). Equal reference (`REF_EQ`) can be used only
    # with reference fields. The other comparison types can be used only
    # with String fields. The comparison types you can use apply only to
    # certain object fields, as detailed below.
    #
    # The comparison operators EQ and REF_EQ act on the following fields:
    #
    # - name
    # - @sphere
    # - parent
    # - @componentParent
    # - @instanceParent
    # - @status
    # - @scheduledStartTime
    # - @scheduledEndTime
    # - @actualStartTime
    # - @actualEndTime
    #
    # The comparison operators `GE`, `LE`, and `BETWEEN` act on the
    # following fields:
    #
    # - @scheduledStartTime
    # - @scheduledEndTime
    # - @actualStartTime
    # - @actualEndTime
    #
    # Note that fields beginning with the at sign (@) are read-only and set
    # by the web service. When you name fields, you should choose names
    # containing only alpha-numeric values, as symbols may be reserved by
    # AWS Data Pipeline. User-defined fields that you add to a pipeline
    # should prefix their name with the string "my".
    member type_ : (AWS::DataPipeline::OperatorType | ::String), "type", converter: AWS::DataPipeline::Converters::OperatorType

    # The value that the actual field value will be compared with.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataPipeline::OperatorType, OperatorType,
    {Equal, "EQ", ""},
    {ReferenceEqual, "REF_EQ", ""},
    {LessThanOrEqual, "LE", ""},
    {GreaterThanOrEqual, "GE", ""},
    {Between, "BETWEEN", ""},
  )

  # The attributes allowed or specified with a parameter object.
  class ParameterAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field identifier.
    member key : ::String, "key", required: true

    # **Required.**
    # The field value, expressed as a String.
    member string_value : ::String, "stringValue", required: true

    define_shape_methods
  end

  # Contains information about a parameter object.
  class ParameterObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the parameter object.
    member id : ::String, "id", required: true

    # **Required.**
    # The attributes of the parameter object.
    member attributes : ::Array(AWS::DataPipeline::ParameterAttribute), "attributes", required: true

    define_shape_methods
  end

  # A value or list of parameter values.
  class ParameterValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the parameter value.
    member id : ::String, "id", required: true

    # **Required.**
    # The field value, expressed as a String.
    member string_value : ::String, "stringValue", required: true

    define_shape_methods
  end

  struct PipelineDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Description of the error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pipeline has been deleted.
  class PipelineDeletedException < ServiceError
    json_error PipelineDeletedExceptionPayload, message: message, message_key: "message"
  end

  # Contains pipeline metadata.
  class PipelineDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pipeline identifier that was assigned by AWS Data Pipeline. This
    # is a string of the form `df-297EG78HU43EEXAMPLE`.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The name of the pipeline.
    member name : ::String, "name", required: true

    # **Required.**
    # A list of read-only fields that contain metadata about the pipeline:
    # @userId, @accountId, and @pipelineState.
    member fields : ::Array(AWS::DataPipeline::Field), "fields", required: true

    # Description of the pipeline.
    member description : ::String, "description"

    # A list of tags to associated with a pipeline. Tags let you control
    # access to pipelines. For more information, see [Controlling User
    # Access to
    # Pipelines](http://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-control-access.html)
    # in the *AWS Data Pipeline Developer Guide*.
    member tags : ::Array(AWS::DataPipeline::Tag), "tags"

    define_shape_methods
  end

  # Contains the name and identifier of a pipeline.
  class PipelineIdName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the pipeline that was assigned by AWS Data Pipeline. This is
    # a string of the form `df-297EG78HU43EEXAMPLE`.
    member id : ::String, "id"

    # The name of the pipeline.
    member name : ::String, "name"

    define_shape_methods
  end

  struct PipelineNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Description of the error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pipeline was not found. Verify that you used the correct
  # user and account identifiers.
  class PipelineNotFoundException < ServiceError
    json_error PipelineNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a pipeline object. This can be a logical,
  # physical, or physical attempt pipeline object. The complete set of
  # components of a pipeline defines the pipeline.
  class PipelineObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the object.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the object.
    member name : ::String, "name", required: true

    # **Required.**
    # Key-value pairs that define the properties of the object.
    member fields : ::Array(AWS::DataPipeline::Field), "fields", required: true

    define_shape_methods
  end

  # Contains the parameters for PollForTask.
  class PollForTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of task the task runner is configured to accept and process.
    # The worker group is set as a field on objects in the pipeline when
    # they are created. You can only specify a single value for
    # `workerGroup` in the call to `PollForTask`. There are no wildcard
    # values permitted in `workerGroup`; the string must be an exact,
    # case-sensitive, match.
    member worker_group : ::String, "workerGroup", required: true

    # The public DNS name of the calling task runner.
    member hostname : ::String, "hostname"

    # Identity information for the EC2 instance that is hosting the task
    # runner. You can get this value from the instance using
    # `http://169.254.169.254/latest/meta-data/instance-id`. For more
    # information, see [Instance
    # Metadata](http://docs.aws.amazon.com/AWSEC2/latest/UserGuide/AESDG-chapter-instancedata.html)
    # in the *Amazon Elastic Compute Cloud User Guide.* Passing in this
    # value proves that your task runner is running on an EC2 instance, and
    # ensures the proper AWS Data Pipeline service charges are applied to
    # your pipeline.
    member instance_identity : AWS::DataPipeline::InstanceIdentity, "instanceIdentity"

    define_shape_methods
  end

  # Contains the output of PollForTask.
  class PollForTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information needed to complete the task that is being assigned to
    # the task runner. One of the fields returned in this object is
    # `taskId`, which contains an identifier for the task being assigned.
    # The calling task runner uses `taskId` in subsequent calls to
    # ReportTaskProgress and SetTaskStatus.
    member task_object : AWS::DataPipeline::TaskObject, "taskObject"

    define_shape_methods
  end

  # Contains the parameters for PutPipelineDefinition.
  class PutPipelineDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The objects that define the pipeline. These objects overwrite the
    # existing pipeline definition.
    member pipeline_objects : ::Array(AWS::DataPipeline::PipelineObject), "pipelineObjects", required: true

    # The parameter objects used with the pipeline.
    member parameter_objects : ::Array(AWS::DataPipeline::ParameterObject), "parameterObjects"

    # The parameter values used with the pipeline.
    member parameter_values : ::Array(AWS::DataPipeline::ParameterValue), "parameterValues"

    define_shape_methods
  end

  # Contains the output of PutPipelineDefinition.
  class PutPipelineDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether there were validation errors, and the pipeline
    # definition is stored but cannot be activated until you correct the
    # pipeline and call `PutPipelineDefinition` to commit the corrected
    # pipeline.
    member errored : ::Bool, "errored", default: false, required: true

    # The validation errors that are associated with the objects defined in
    # `pipelineObjects`.
    member validation_errors : ::Array(AWS::DataPipeline::ValidationError), "validationErrors"

    # The validation warnings that are associated with the objects defined
    # in `pipelineObjects`.
    member validation_warnings : ::Array(AWS::DataPipeline::ValidationWarning), "validationWarnings"

    define_shape_methods
  end

  # Defines the query to run against an object.
  class Query
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of selectors that define the query. An object must satisfy all of
    # the selectors to match the query.
    member selectors : ::Array(AWS::DataPipeline::Selector), "selectors"

    define_shape_methods
  end

  # Contains the parameters for QueryObjects.
  class QueryObjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # The query that defines the objects to be returned. The `Query` object
    # can contain a maximum of ten selectors. The conditions in the query
    # are limited to top-level String fields in the object. These filters
    # can be applied to components, instances, and attempts.
    member query : AWS::DataPipeline::Query, "query"

    # **Required.**
    # Indicates whether the query applies to components or instances. The
    # possible values are: `COMPONENT`, `INSTANCE`, and `ATTEMPT`.
    member sphere : ::String, "sphere", required: true

    # The starting point for the results to be returned. For the first call,
    # this value should be empty. As long as there are more results,
    # continue to call `QueryObjects` with the marker value from the
    # previous call to retrieve the next set of results.
    member marker : ::String, "marker"

    # The maximum number of object names that `QueryObjects` will return in
    # a single call. The default value is 100.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  # Contains the output of QueryObjects.
  class QueryObjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers that match the query selectors.
    member ids : ::Array(::String), "ids"

    # The starting point for the next page of results. To view the next page
    # of results, call `QueryObjects` again with this marker value. If the
    # value is null, there are no more results.
    member marker : ::String, "marker"

    # Indicates whether there are more results that can be obtained by a
    # subsequent call.
    member has_more_results : ::Bool, "hasMoreResults", default: false

    define_shape_methods
  end

  # Contains the parameters for RemoveTags.
  class RemoveTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  # Contains the output of RemoveTags.
  class RemoveTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the parameters for ReportTaskProgress.
  class ReportTaskProgressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the task assigned to the task runner. This value is provided
    # in the response for PollForTask.
    member task_id : ::String, "taskId", required: true

    # Key-value pairs that define the properties of the
    # ReportTaskProgressInput object.
    member fields : ::Array(AWS::DataPipeline::Field), "fields"

    define_shape_methods
  end

  # Contains the output of ReportTaskProgress.
  class ReportTaskProgressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If true, the calling task runner should cancel processing of the task.
    # The task runner does not need to call SetTaskStatus for canceled
    # tasks.
    member canceled : ::Bool, "canceled", default: false, required: true

    define_shape_methods
  end

  # Contains the parameters for ReportTaskRunnerHeartbeat.
  class ReportTaskRunnerHeartbeatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the task runner. This value should be unique across your AWS
    # account. In the case of AWS Data Pipeline Task Runner launched on a
    # resource managed by AWS Data Pipeline, the web service provides a
    # unique identifier when it launches the application. If you have
    # written a custom task runner, you should assign a unique identifier
    # for the task runner.
    member taskrunner_id : ::String, "taskrunnerId", required: true

    # The type of task the task runner is configured to accept and process.
    # The worker group is set as a field on objects in the pipeline when
    # they are created. You can only specify a single value for
    # `workerGroup`. There are no wildcard values permitted in
    # `workerGroup`; the string must be an exact, case-sensitive, match.
    member worker_group : ::String, "workerGroup"

    # The public DNS name of the task runner.
    member hostname : ::String, "hostname"

    define_shape_methods
  end

  # Contains the output of ReportTaskRunnerHeartbeat.
  class ReportTaskRunnerHeartbeatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether the calling task runner should terminate.
    member terminate : ::Bool, "terminate", default: false, required: true

    define_shape_methods
  end

  # A comparision that is used to determine whether a query should return
  # this object.
  class Selector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field that the operator will be applied to. The field
    # name is the "key" portion of the field definition in the pipeline
    # definition syntax that is used by the AWS Data Pipeline API. If the
    # field is not set on the object, the condition fails.
    member field_name : ::String, "fieldName"

    member operator : AWS::DataPipeline::Operator, "operator"

    define_shape_methods
  end

  # Contains the parameters for SetStatus.
  class SetStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline that contains the objects.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The IDs of the objects. The corresponding objects can be either
    # physical or components, but not a mix of both types.
    member object_ids : ::Array(::String), "objectIds", required: true

    # **Required.**
    # The status to be set on all the objects specified in `objectIds`. For
    # components, use `PAUSE` or `RESUME`. For instances, use `TRY_CANCEL`,
    # `RERUN`, or `MARK_FINISHED`.
    member status : ::String, "status", required: true

    define_shape_methods
  end

  # Contains the parameters for SetTaskStatus.
  class SetTaskStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the task assigned to the task runner. This value is provided
    # in the response for PollForTask.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # If `FINISHED`, the task successfully completed. If `FAILED`, the task
    # ended unsuccessfully. Preconditions use false.
    member task_status : (AWS::DataPipeline::TaskStatus | ::String), "taskStatus", converter: AWS::DataPipeline::Converters::TaskStatus, required: true

    # If an error occurred during the task, this value specifies the error
    # code. This value is set on the physical attempt object. It is used to
    # display error information to the user. It should not start with string
    # "Service_" which is reserved by the system.
    member error_id : ::String, "errorId"

    # If an error occurred during the task, this value specifies a text
    # description of the error. This value is set on the physical attempt
    # object. It is used to display error information to the user. The web
    # service does not parse this value.
    member error_message : ::String, "errorMessage"

    # If an error occurred during the task, this value specifies the stack
    # trace associated with the error. This value is set on the physical
    # attempt object. It is used to display error information to the user.
    # The web service does not parse this value.
    member error_stack_trace : ::String, "errorStackTrace"

    define_shape_methods
  end

  # Contains the output of SetTaskStatus.
  class SetTaskStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Tags are key/value pairs defined by a user and associated with a
  # pipeline to control access. AWS Data Pipeline allows you to associate
  # ten tags per pipeline. For more information, see [Controlling User
  # Access to
  # Pipelines](http://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-control-access.html)
  # in the *AWS Data Pipeline Developer Guide*.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key name of a tag defined by a user. For more information, see
    # [Controlling User Access to
    # Pipelines](http://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-control-access.html)
    # in the *AWS Data Pipeline Developer Guide*.
    member key : ::String, "key", required: true

    # **Required.**
    # The optional value portion of a tag defined by a user. For more
    # information, see [Controlling User Access to
    # Pipelines](http://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-control-access.html)
    # in the *AWS Data Pipeline Developer Guide*.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  struct TaskNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Description of the error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified task was not found.
  class TaskNotFoundException < ServiceError
    json_error TaskNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a pipeline task that is assigned to a task
  # runner.
  class TaskObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An internal identifier for the task. This ID is passed to the
    # SetTaskStatus and ReportTaskProgress actions.
    member task_id : ::String, "taskId"

    # The ID of the pipeline that provided the task.
    member pipeline_id : ::String, "pipelineId"

    # The ID of the pipeline task attempt object. AWS Data Pipeline uses
    # this value to track how many times a task is attempted.
    member attempt_id : ::String, "attemptId"

    # Connection information for the location where the task runner will
    # publish the output of the task.
    member objects : ::Hash(::String, AWS::DataPipeline::PipelineObject), "objects"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataPipeline::TaskStatus, TaskStatus,
    {Finished, "FINISHED", ""},
    {Failed, "FAILED", ""},
    {False, "FALSE", ""},
  )

  # Contains the parameters for ValidatePipelineDefinition.
  class ValidatePipelineDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pipeline.
    member pipeline_id : ::String, "pipelineId", required: true

    # **Required.**
    # The objects that define the pipeline changes to validate against the
    # pipeline.
    member pipeline_objects : ::Array(AWS::DataPipeline::PipelineObject), "pipelineObjects", required: true

    # The parameter objects used with the pipeline.
    member parameter_objects : ::Array(AWS::DataPipeline::ParameterObject), "parameterObjects"

    # The parameter values used with the pipeline.
    member parameter_values : ::Array(AWS::DataPipeline::ParameterValue), "parameterValues"

    define_shape_methods
  end

  # Contains the output of ValidatePipelineDefinition.
  class ValidatePipelineDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether there were validation errors.
    member errored : ::Bool, "errored", default: false, required: true

    # Any validation errors that were found.
    member validation_errors : ::Array(AWS::DataPipeline::ValidationError), "validationErrors"

    # Any validation warnings that were found.
    member validation_warnings : ::Array(AWS::DataPipeline::ValidationWarning), "validationWarnings"

    define_shape_methods
  end

  # Defines a validation error. Validation errors prevent pipeline
  # activation. The set of validation errors that can be returned are
  # defined by AWS Data Pipeline.
  class ValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the object that contains the validation error.
    member id : ::String, "id"

    # A description of the validation error.
    member errors : ::Array(::String), "errors"

    define_shape_methods
  end

  # Defines a validation warning. Validation warnings do not prevent
  # pipeline activation. The set of validation warnings that can be returned
  # are defined by AWS Data Pipeline.
  class ValidationWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the object that contains the validation warning.
    member id : ::String, "id"

    # A description of the validation warning.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end
end
