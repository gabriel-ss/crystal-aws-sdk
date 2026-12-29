require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Neptunedata
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised in case of an authentication or authorization failure.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::Action, Action,
    {InitializeReset, "initiateDatabaseReset", ""},
    {PerformReset, "performDatabaseReset", ""},
  )

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the bad request.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request is submitted that cannot be processed.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload
  end

  struct BulkLoadIdNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The bulk-load job ID that could not be found.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a specified bulk-load job ID cannot be found.
  class BulkLoadIdNotFoundException < ServiceError
    json_error BulkLoadIdNotFoundExceptionPayload
  end

  class CancelGremlinQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier that identifies the query to be canceled.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class CancelGremlinQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the cancelation
    member status : ::String, "status"

    define_shape_methods
  end

  class CancelIndexRebuildRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the index rebuild job to cancel.
    member rebuild_id : ::String, "rebuildId", ignore_serialize: true, required: true, http: {location: :label, wire: "rebuildId"}

    define_shape_methods
  end

  class CancelIndexRebuildResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the cancellation request.
    member status : (AWS::Neptunedata::RebuildStatus | ::String), "status", converter: AWS::Neptunedata::Converters::RebuildStatus, required: true

    # **Required.**
    # The concurrency of the rebuild being cancelled, echoed from the
    # original `StartIndexRebuild` request.
    member concurrency : ::Int32, "concurrency", required: true

    # **Required.**
    # The `WriteBufferSize` of the rebuild being cancelled, echoed from the
    # original `StartIndexRebuild` request.
    member write_buffer_size : (AWS::Neptunedata::WriteBufferSize | ::String), "writeBufferSize", converter: AWS::Neptunedata::Converters::WriteBufferSize, required: true

    define_shape_methods
  end

  class CancelLoaderJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the load job to be deleted.
    member load_id : ::String, "loadId", ignore_serialize: true, required: true, http: {location: :label, wire: "loadId"}

    define_shape_methods
  end

  class CancelLoaderJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cancellation status.
    member status : ::String, "status"

    define_shape_methods
  end

  class CancelMLDataProcessingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the data-processing job.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    # If set to `TRUE`, this flag specifies that all Neptune ML S3 artifacts
    # should be deleted when the job is stopped. The default is `FALSE`.
    member clean : ::Bool, "clean", ignore_serialize: true, http: {location: :query, wire: "clean"}

    define_shape_methods
  end

  class CancelMLDataProcessingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the cancellation request.
    member status : ::String, "status"

    define_shape_methods
  end

  class CancelMLModelTrainingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the model-training job to be canceled.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    # If set to `TRUE`, this flag specifies that all Amazon S3 artifacts
    # should be deleted when the job is stopped. The default is `FALSE`.
    member clean : ::Bool, "clean", ignore_serialize: true, http: {location: :query, wire: "clean"}

    define_shape_methods
  end

  class CancelMLModelTrainingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the cancellation.
    member status : ::String, "status"

    define_shape_methods
  end

  class CancelMLModelTransformJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the model transform job to be canceled.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    # If this flag is set to `TRUE`, all Neptune ML S3 artifacts should be
    # deleted when the job is stopped. The default is `FALSE`.
    member clean : ::Bool, "clean", ignore_serialize: true, http: {location: :query, wire: "clean"}

    define_shape_methods
  end

  class CancelMLModelTransformJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # the status of the cancelation.
    member status : ::String, "status"

    define_shape_methods
  end

  class CancelOpenCypherQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the openCypher query to cancel.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    # If set to `TRUE`, causes the cancelation of the openCypher query to
    # happen silently.
    member silent : ::Bool, "silent", ignore_serialize: true, http: {location: :query, wire: "silent"}

    define_shape_methods
  end

  class CancelOpenCypherQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cancellation status of the openCypher query.
    member status : ::String, "status"

    # The cancelation payload for the openCypher query.
    member payload : ::Bool, "payload"

    define_shape_methods
  end

  struct CancelledByMaintenanceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request is cancelled because the storage layer entered
  # maintenance mode. This typically happens during a customer-initiated
  # operation such as an index rebuild. It should be treated like
  # `ConcurrentModificationException`.
  class CancelledByMaintenanceException < ServiceError
    json_error CancelledByMaintenanceExceptionPayload
  end

  struct CancelledByUserExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a user cancelled a request.
  class CancelledByUserException < ServiceError
    json_error CancelledByUserExceptionPayload
  end

  struct ClientTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request timed out in the client.
  class ClientTimeoutException < ServiceError
    json_error ClientTimeoutExceptionPayload
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request attempts to modify data that is concurrently being
  # modified by another process.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload
  end

  struct ConstraintViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a value in a request field did not satisfy required
  # constraints.
  class ConstraintViolationException < ServiceError
    json_error ConstraintViolationExceptionPayload
  end

  class CreateMLEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for the new inference endpoint. The default is an
    # autogenerated timestamped name.
    member id : ::String, "id"

    # The job Id of the completed model-training job that has created the
    # model that the inference endpoint will point to. You must supply
    # either the `mlModelTrainingJobId` or the `mlModelTransformJobId`.
    member ml_model_training_job_id : ::String, "mlModelTrainingJobId"

    # The job Id of the completed model-transform job. You must supply
    # either the `mlModelTrainingJobId` or the `mlModelTransformJobId`.
    member ml_model_transform_job_id : ::String, "mlModelTransformJobId"

    # If set to `true`, `update` indicates that this is an update request.
    # The default is `false`. You must supply either the
    # `mlModelTrainingJobId` or the `mlModelTransformJobId`.
    member update : ::Bool, "update"

    # The ARN of an IAM role providing Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will be thrown.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn"

    # Model type for training. By default the Neptune ML model is
    # automatically based on the `modelType` used in data processing, but
    # you can specify a different model type here. The default is `rgcn` for
    # heterogeneous graphs and `kge` for knowledge graphs. The only valid
    # value for heterogeneous graphs is `rgcn`. Valid values for knowledge
    # graphs are: `kge`, `transe`, `distmult`, and `rotate`.
    member model_name : ::String, "modelName"

    # The type of Neptune ML instance to use for online servicing. The
    # default is `ml.m5.xlarge`. Choosing the ML instance for an inference
    # endpoint depends on the task type, the graph size, and your budget.
    member instance_type : ::String, "instanceType"

    # The minimum number of Amazon EC2 instances to deploy to an endpoint
    # for prediction. The default is 1
    member instance_count : ::Int32, "instanceCount"

    # The Amazon Key Management Service (Amazon KMS) key that SageMaker uses
    # to encrypt data on the storage volume attached to the ML compute
    # instances that run the training job. The default is None.
    member volume_encryption_kms_key : ::String, "volumeEncryptionKMSKey"

    define_shape_methods
  end

  class CreateMLEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the new inference endpoint.
    member id : ::String, "id"

    # The ARN for the new inference endpoint.
    member arn : ::String, "arn"

    # The endpoint creation time, in milliseconds.
    member creation_time_in_millis : ::Int64, "creationTimeInMillis"

    define_shape_methods
  end

  # Contains custom model training parameters. See [Custom models in Neptune
  # ML](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-custom-models.html).
  class CustomModelTrainingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the Amazon S3 location where the Python module
    # implementing your model is located. This must point to a valid
    # existing Amazon S3 location that contains, at a minimum, a training
    # script, a transform script, and a `model-hpo-configuration.json` file.
    member source_s3_directory_path : ::String, "sourceS3DirectoryPath", required: true

    # The name of the entry point in your module of a script that performs
    # model training and takes hyperparameters as command-line arguments,
    # including fixed hyperparameters. The default is `training.py`.
    member training_entry_point_script : ::String, "trainingEntryPointScript"

    # The name of the entry point in your module of a script that should be
    # run after the best model from the hyperparameter search has been
    # identified, to compute the model artifacts necessary for model
    # deployment. It should be able to run with no command-line
    # arguments.The default is `transform.py`.
    member transform_entry_point_script : ::String, "transformEntryPointScript"

    define_shape_methods
  end

  # Contains custom model transform parameters. See [Use a trained model to
  # generate new model
  # artifacts](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-model-transform.html).
  class CustomModelTransformParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the Amazon S3 location where the Python module
    # implementing your model is located. This must point to a valid
    # existing Amazon S3 location that contains, at a minimum, a training
    # script, a transform script, and a `model-hpo-configuration.json` file.
    member source_s3_directory_path : ::String, "sourceS3DirectoryPath", required: true

    # The name of the entry point in your module of a script that should be
    # run after the best model from the hyperparameter search has been
    # identified, to compute the model artifacts necessary for model
    # deployment. It should be able to run with no command-line arguments.
    # The default is `transform.py`.
    member transform_entry_point_script : ::String, "transformEntryPointScript"

    define_shape_methods
  end

  class DeleteMLEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the inference endpoint.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role providing Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will be thrown.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    # If this flag is set to `TRUE`, all Neptune ML S3 artifacts should be
    # deleted when the job is stopped. The default is `FALSE`.
    member clean : ::Bool, "clean", ignore_serialize: true, http: {location: :query, wire: "clean"}

    define_shape_methods
  end

  class DeleteMLEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the cancellation.
    member status : ::String, "status"

    define_shape_methods
  end

  class DeletePropertygraphStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP response code: 200 if the delete was successful, or 204 if
    # there were no statistics to delete.
    member status_code : ::Int32, "statusCode", ignore_serialize: true, http: {location: :status}

    # The cancel status.
    member status : ::String, "status"

    # The deletion payload.
    member payload : AWS::Neptunedata::DeleteStatisticsValueMap, "payload"

    define_shape_methods
  end

  class DeleteSparqlStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP response code: 200 if the delete was successful, or 204 if
    # there were no statistics to delete.
    member status_code : ::Int32, "statusCode", ignore_serialize: true, http: {location: :status}

    # The cancel status.
    member status : ::String, "status"

    # The deletion payload.
    member payload : AWS::Neptunedata::DeleteStatisticsValueMap, "payload"

    define_shape_methods
  end

  # The payload for DeleteStatistics.
  class DeleteStatisticsValueMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the statistics.
    member active : ::Bool, "active"

    # The ID of the statistics generation run that is currently occurring.
    member statistics_id : ::String, "statisticsId"

    define_shape_methods
  end

  # Contains dictionary storage metrics for the Neptune database, including
  # total dictionary size and entry count, and the size and count for blob
  # (large value) entries.
  class DictionariesInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total size and entry count across all dictionary entries.
    member total : AWS::Neptunedata::StorageMetrics, "total"

    # The size and entry count for the blob (large value) dictionary
    # entries.
    member blobs : AWS::Neptunedata::StorageMetrics, "blobs"

    define_shape_methods
  end

  # An edge structure.
  class EdgeStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of edges that have this specific structure.
    member count : ::Int64, "count"

    # A list of edge properties present in this specific structure.
    member edge_properties : ::Array(::String), "edgeProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::Encoding, Encoding,
    {Gzip, "gzip", ""},
  )

  class ExecuteFastResetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fast reset action. One of the following values:
    #
    # - **`initiateDatabaseReset`** - This action generates a unique token
    #   needed to actually perform the fast reset.
    # - **`performDatabaseReset`** - This action uses the token generated by
    #   the `initiateDatabaseReset` action to actually perform the fast
    #   reset.
    member action : (AWS::Neptunedata::Action | ::String), "action", converter: AWS::Neptunedata::Converters::Action, required: true

    # The fast-reset token to initiate the reset.
    member token : ::String, "token"

    define_shape_methods
  end

  class ExecuteFastResetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `status` is only returned for the `performDatabaseReset` action,
    # and indicates whether or not the fast reset rquest is accepted.
    member status : ::String, "status", required: true

    # The `payload` is only returned by the `initiateDatabaseReset` action,
    # and contains the unique token to use with the `performDatabaseReset`
    # action to make the reset occur.
    member payload : AWS::Neptunedata::FastResetToken, "payload"

    define_shape_methods
  end

  class ExecuteGremlinExplainQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Gremlin explain query string.
    member gremlin_query : ::String, "gremlin", required: true

    define_shape_methods
  end

  class ExecuteGremlinExplainQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A text blob containing the Gremlin explain result, as described in
    # [Tuning Gremlin
    # queries](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-traversal-tuning.html).
    member output : ::Bytes, "output", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class ExecuteGremlinProfileQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Gremlin query string to profile.
    member gremlin_query : ::String, "gremlin", required: true

    # If this flag is set to `TRUE`, the query results are gathered and
    # displayed as part of the profile report. If `FALSE`, only the result
    # count is displayed.
    member results : ::Bool, "profile.results"

    # If non-zero, causes the results string to be truncated at that number
    # of characters. If set to zero, the string contains all the results.
    member chop : ::Int32, "profile.chop"

    # If non-null, the gathered results are returned in a serialized
    # response message in the format specified by this parameter. See
    # [Gremlin profile API in
    # Neptune](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-profile-api.html)
    # for more information.
    member serializer : ::String, "profile.serializer"

    # If this flag is set to `TRUE`, the results include a detailed report
    # of all index operations that took place during query execution and
    # serialization.
    member index_ops : ::Bool, "profile.indexOps"

    define_shape_methods
  end

  class ExecuteGremlinProfileQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A text blob containing the Gremlin Profile result. See [Gremlin
    # profile API in
    # Neptune](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-profile-api.html)
    # for details.
    member output : ::Bytes, "output", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class ExecuteGremlinQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Using this API, you can run Gremlin queries in string format much as
    # you can using the HTTP endpoint. The interface is compatible with
    # whatever Gremlin version your DB cluster is using (see the [Tinkerpop
    # client
    # section](https://docs.aws.amazon.com/neptune/latest/userguide/access-graph-gremlin-client.html#best-practices-gremlin-java-latest)
    # to determine which Gremlin releases your engine version supports).
    member gremlin_query : ::String, "gremlin", required: true

    # If non-null, the query results are returned in a serialized response
    # message in the format specified by this parameter. See the
    # [GraphSON](https://tinkerpop.apache.org/docs/current/reference/#_graphson)
    # section in the TinkerPop documentation for a list of the formats that
    # are currently supported.
    member serializer : ::String, "serializer", ignore_serialize: true, http: {location: :header, wire: "accept"}

    define_shape_methods
  end

  class ExecuteGremlinQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the Gremlin query.
    member request_id : ::String, "requestId"

    # The status of the Gremlin query.
    member status : AWS::Neptunedata::GremlinQueryStatusAttributes, "status"

    # The Gremlin query output from the server.
    member result : ::AWS::Document, "result"

    # Metadata about the Gremlin query.
    member meta : ::AWS::Document, "meta"

    define_shape_methods
  end

  class ExecuteOpenCypherExplainQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The openCypher query string.
    member open_cypher_query : ::String, "query", required: true

    # The openCypher query parameters.
    member parameters : ::String, "parameters"

    # **Required.**
    # The openCypher `explain` mode. Can be one of: `static`, `dynamic`, or
    # `details`.
    member explain_mode : (AWS::Neptunedata::OpenCypherExplainMode | ::String), "explain", converter: AWS::Neptunedata::Converters::OpenCypherExplainMode, required: true

    define_shape_methods
  end

  class ExecuteOpenCypherExplainQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A text blob containing the openCypher `explain` results.
    member results : ::Bytes, "results", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    define_shape_methods
  end

  class ExecuteOpenCypherQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The openCypher query string to be executed.
    member open_cypher_query : ::String, "query", required: true

    # The openCypher query parameters for query execution. See [Examples of
    # openCypher parameterized
    # queries](https://docs.aws.amazon.com/neptune/latest/userguide/opencypher-parameterized-queries.html)
    # for more information.
    member parameters : ::String, "parameters"

    define_shape_methods
  end

  class ExecuteOpenCypherQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The openCypherquery results.
    member results : ::AWS::Document, "results", required: true

    define_shape_methods
  end

  struct ExpiredStreamExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request attempts to access an stream that has expired.
  class ExpiredStreamException < ServiceError
    json_error ExpiredStreamExceptionPayload
  end

  struct FailureByQueryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request fails.
  class FailureByQueryException < ServiceError
    json_error FailureByQueryExceptionPayload
  end

  # A structure containing the fast reset token used to initiate a fast
  # reset.
  class FastResetToken
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A UUID generated by the database in the `initiateDatabaseReset`
    # action, and then consumed by the `performDatabaseReset` to reset the
    # database.
    member token : ::String, "token"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::Format, Format,
    {Csv, "csv", ""},
    {Opencypher, "opencypher", ""},
    {Ntriples, "ntriples", ""},
    {Nquads, "nquads", ""},
    {Rdfxml, "rdfxml", ""},
    {Turtle, "turtle", ""},
  )

  class GetEngineStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set to `healthy` if the instance is not experiencing problems. If the
    # instance is recovering from a crash or from being rebooted and there
    # are active transactions running from the latest server shutdown,
    # status is set to `recovery`.
    member status : ::String, "status"

    # Set to the UTC time at which the current server process started.
    member start_time : ::String, "startTime"

    # Set to the Neptune engine version running on your DB cluster. If this
    # engine version has been manually patched since it was released, the
    # version number is prefixed by `Patch-`.
    member db_engine_version : ::String, "dbEngineVersion"

    # Set to `reader` if the instance is a read-replica, or to `writer` if
    # the instance is the primary instance.
    member role : ::String, "role"

    # Set to `enabled` if the DFE engine is fully enabled, or to
    # `viaQueryHint` (the default) if the DFE engine is only used with
    # queries that have the `useDFE` query hint set to `true`.
    member dfe_query_engine : ::String, "dfeQueryEngine"

    # Contains information about the Gremlin query language available on
    # your cluster. Specifically, it contains a version field that specifies
    # the current TinkerPop version being used by the engine.
    member gremlin : AWS::Neptunedata::QueryLanguageVersion, "gremlin"

    # Contains information about the SPARQL query language available on your
    # cluster. Specifically, it contains a version field that specifies the
    # current SPARQL version being used by the engine.
    member sparql : AWS::Neptunedata::QueryLanguageVersion, "sparql"

    # Contains information about the openCypher query language available on
    # your cluster. Specifically, it contains a version field that specifies
    # the current operCypher version being used by the engine.
    member opencypher : AWS::Neptunedata::QueryLanguageVersion, "opencypher"

    # Contains Lab Mode settings being used by the engine.
    member lab_mode : ::Hash(::String, ::String), "labMode"

    # If there are transactions being rolled back, this field is set to the
    # number of such transactions. If there are none, the field doesn't
    # appear at all.
    member rolling_back_trx_count : ::Int32, "rollingBackTrxCount"

    # Set to the start time of the earliest transaction being rolled back.
    # If no transactions are being rolled back, the field doesn't appear at
    # all.
    member rolling_back_trx_earliest_start_time : ::String, "rollingBackTrxEarliestStartTime"

    # Contains status information about the features enabled on your DB
    # cluster.
    member features : ::Hash(::String, ::AWS::Document), "features"

    # Contains information about the current settings on your DB cluster.
    # For example, contains the current cluster query timeout setting
    # (`clusterQueryTimeoutInMs`).
    member settings : ::Hash(::String, ::String), "settings"

    define_shape_methods
  end

  class GetGremlinQueryStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier that identifies the Gremlin query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetGremlinQueryStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the query for which status is being returned.
    member query_id : ::String, "queryId"

    # The Gremlin query string.
    member query_string : ::String, "queryString"

    # The evaluation status of the Gremlin query.
    member query_eval_stats : AWS::Neptunedata::QueryEvalStats, "queryEvalStats"

    define_shape_methods
  end

  class GetIndexRebuildStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the index rebuild job returned by the
    # StartIndexRebuild operation.
    member rebuild_id : ::String, "rebuildId", ignore_serialize: true, required: true, http: {location: :label, wire: "rebuildId"}

    define_shape_methods
  end

  class GetIndexRebuildStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the rebuild operation. See `RebuildStatus` for
    # possible values: `PREPARING`, `REBUILDING`, `COMPLETED`, `FAILED`,
    # `CANCELLING` or `CANCELLED`.
    member status : (AWS::Neptunedata::RebuildStatus | ::String), "status", converter: AWS::Neptunedata::Converters::RebuildStatus, required: true

    # **Required.**
    # The scope of the rebuild operation. See `Scope` for possible values:
    # `ALL`, `QUADS`, or `DICTIONARIES`.
    member scope : (AWS::Neptunedata::Scope | ::String), "scope", converter: AWS::Neptunedata::Converters::Scope, required: true

    # **Required.**
    # The concurrency in effect for this rebuild, as echoed from the
    # original `StartIndexRebuild` request.
    member concurrency : ::Int32, "concurrency", required: true

    # **Required.**
    # The `WriteBufferSize` in effect for this rebuild, as echoed from the
    # original `StartIndexRebuild` request.
    member write_buffer_size : (AWS::Neptunedata::WriteBufferSize | ::String), "writeBufferSize", converter: AWS::Neptunedata::Converters::WriteBufferSize, required: true

    # **Required.**
    # The ISO-8601 timestamp indicating when the index rebuild operation
    # started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The percentage of the index rebuild operation that has been completed,
    # expressed as an integer from 0 to 100.
    member progress_percentage : ::Int32, "progressPercentage", required: true

    # The estimated ISO-8601 timestamp for when the index rebuild operation
    # will complete. The estimate may change as the operation progresses.
    member estimated_end_time : ::Time, "estimatedEndTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 timestamp indicating when the index rebuild operation
    # completed. This field is only present when the operation has completed
    # (status is `COMPLETED`, `FAILED`, or `CANCELLED`).
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The reason for the failure, if the rebuild operation failed. This
    # field is only populated when the status is `FAILED`.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  class GetLoaderJobStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The load ID of the load job to get the status of.
    member load_id : ::String, "loadId", ignore_serialize: true, required: true, http: {location: :label, wire: "loadId"}

    # Flag indicating whether or not to include details beyond the overall
    # status (`TRUE` or `FALSE`; the default is `FALSE`).
    member details : ::Bool, "details", ignore_serialize: true, http: {location: :query, wire: "details"}

    # Flag indicating whether or not to include a list of errors encountered
    # (`TRUE` or `FALSE`; the default is `FALSE`).
    #
    # The list of errors is paged. The `page` and `errorsPerPage` parameters
    # allow you to page through all the errors.
    member errors : ::Bool, "errors", ignore_serialize: true, http: {location: :query, wire: "errors"}

    # The error page number (a positive integer; the default is `1`). Only
    # valid when the `errors` parameter is set to `TRUE`.
    member page : ::Int32, "page", ignore_serialize: true, http: {location: :query, wire: "page"}

    # The number of errors returned in each page (a positive integer; the
    # default is `10`). Only valid when the `errors` parameter set to
    # `TRUE`.
    member errors_per_page : ::Int32, "errorsPerPage", ignore_serialize: true, http: {location: :query, wire: "errorsPerPage"}

    define_shape_methods
  end

  class GetLoaderJobStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP response code for the request.
    member status : ::String, "status", required: true

    # **Required.**
    # Status information about the load job, in a layout that could look
    # like this:
    member payload : ::AWS::Document, "payload", required: true

    define_shape_methods
  end

  class GetMLDataProcessingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the data-processing job to be retrieved.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class GetMLDataProcessingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of the data processing job.
    member status : ::String, "status"

    # The unique identifier of this data-processing job.
    member id : ::String, "id"

    # Definition of the data processing job.
    member processing_job : AWS::Neptunedata::MlResourceDefinition, "processingJob"

    define_shape_methods
  end

  class GetMLEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the inference endpoint.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class GetMLEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the inference endpoint.
    member status : ::String, "status"

    # The unique identifier of the inference endpoint.
    member id : ::String, "id"

    # The endpoint definition.
    member endpoint : AWS::Neptunedata::MlResourceDefinition, "endpoint"

    # The endpoint configuration
    member endpoint_config : AWS::Neptunedata::MlConfigDefinition, "endpointConfig"

    define_shape_methods
  end

  class GetMLModelTrainingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the model-training job to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class GetMLModelTrainingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the model training job.
    member status : ::String, "status"

    # The unique identifier of this model-training job.
    member id : ::String, "id"

    # The data processing job.
    member processing_job : AWS::Neptunedata::MlResourceDefinition, "processingJob"

    # The HPO job.
    member hpo_job : AWS::Neptunedata::MlResourceDefinition, "hpoJob"

    # The model transform job.
    member model_transform_job : AWS::Neptunedata::MlResourceDefinition, "modelTransformJob"

    # A list of the configurations of the ML models being used.
    member ml_models : ::Array(AWS::Neptunedata::MlConfigDefinition), "mlModels"

    define_shape_methods
  end

  class GetMLModelTransformJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the model-transform job to be reetrieved.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class GetMLModelTransformJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the model-transform job.
    member status : ::String, "status"

    # The unique identifier of the model-transform job to be retrieved.
    member id : ::String, "id"

    # The base data processing job.
    member base_processing_job : AWS::Neptunedata::MlResourceDefinition, "baseProcessingJob"

    # The remote model transform job.
    member remote_model_transform_job : AWS::Neptunedata::MlResourceDefinition, "remoteModelTransformJob"

    # A list of the configuration information for the models being used.
    member models : ::Array(AWS::Neptunedata::MlConfigDefinition), "models"

    define_shape_methods
  end

  class GetOpenCypherQueryStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the openCypher query for which to retrieve the query
    # status.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetOpenCypherQueryStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the query for which status is being returned.
    member query_id : ::String, "queryId"

    # The openCypher query string.
    member query_string : ::String, "queryString"

    # The openCypher query evaluation status.
    member query_eval_stats : AWS::Neptunedata::QueryEvalStats, "queryEvalStats"

    define_shape_methods
  end

  class GetPropertygraphStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP return code of the request. If the request succeeded, the
    # code is 200. See [Common error codes for DFE statistics
    # request](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-dfe-statistics.html#neptune-dfe-statistics-errors)
    # for a list of common errors.
    member status : ::String, "status", required: true

    # **Required.**
    # Statistics for property-graph data.
    member payload : AWS::Neptunedata::Statistics, "payload", required: true

    define_shape_methods
  end

  class GetPropertygraphStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the maximum number of records to return. There is also a
    # size limit of 10 MB on the response that can't be modified and that
    # takes precedence over the number of records specified in the `limit`
    # parameter. The response does include a threshold-breaching record if
    # the 10 MB limit was reached.
    #
    # The range for `limit` is 1 to 100,000, with a default of 10.
    member limit : ::Int64, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # Can be one of:
    #
    # - `AT_SEQUENCE_NUMBER` - Indicates that reading should start from the
    #   event sequence number specified jointly by the `commitNum` and
    #   `opNum` parameters.
    # - `AFTER_SEQUENCE_NUMBER` - Indicates that reading should start right
    #   after the event sequence number specified jointly by the `commitNum`
    #   and `opNum` parameters.
    # - `TRIM_HORIZON` - Indicates that reading should start at the last
    #   untrimmed record in the system, which is the oldest unexpired (not
    #   yet deleted) record in the change-log stream.
    # - `LATEST` - Indicates that reading should start at the most recent
    #   record in the system, which is the latest unexpired (not yet
    #   deleted) record in the change-log stream.
    member iterator_type : (AWS::Neptunedata::IteratorType | ::String), "iteratorType", converter: AWS::Neptunedata::Converters::IteratorType, ignore_serialize: true, http: {location: :query, wire: "iteratorType"}

    # The commit number of the starting record to read from the change-log
    # stream. This parameter is required when `iteratorType`
    # is`AT_SEQUENCE_NUMBER` or `AFTER_SEQUENCE_NUMBER`, and ignored when
    # `iteratorType` is `TRIM_HORIZON` or `LATEST`.
    member commit_num : ::Int64, "commitNum", ignore_serialize: true, http: {location: :query, wire: "commitNum"}

    # The operation sequence number within the specified commit to start
    # reading from in the change-log stream data. The default is `1`.
    member op_num : ::Int64, "opNum", ignore_serialize: true, http: {location: :query, wire: "opNum"}

    # If set to TRUE, Neptune compresses the response using gzip encoding.
    member encoding : (AWS::Neptunedata::Encoding | ::String), "encoding", converter: AWS::Neptunedata::Converters::Encoding, ignore_serialize: true, http: {location: :header, wire: "Accept-Encoding"}

    define_shape_methods
  end

  class GetPropertygraphStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sequence identifier of the last change in the stream response.
    #
    # An event ID is composed of two fields: a `commitNum`, which identifies
    # a transaction that changed the graph, and an `opNum`, which identifies
    # a specific operation within that transaction:
    member last_event_id : ::Hash(::String, ::String), "lastEventId", required: true

    # **Required.**
    # The time at which the commit for the transaction was requested, in
    # milliseconds from the Unix epoch.
    member last_trx_timestamp_in_millis : ::Int64, "lastTrxTimestamp", required: true

    # **Required.**
    # Serialization format for the change records being returned. Currently,
    # the only supported value is `PG_JSON`.
    member format : ::String, "format", required: true

    # **Required.**
    # An array of serialized change-log stream records included in the
    # response.
    member records : ::Array(AWS::Neptunedata::PropertygraphRecord), "records", required: true

    # **Required.**
    # The total number of records in the response.
    member total_records : ::Int32, "totalRecords", required: true

    define_shape_methods
  end

  class GetPropertygraphSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Mode can take one of two values: `BASIC` (the default), and
    # `DETAILED`.
    member mode : (AWS::Neptunedata::GraphSummaryType | ::String), "mode", converter: AWS::Neptunedata::Converters::GraphSummaryType, ignore_serialize: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class GetPropertygraphSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP return code of the request. If the request succeeded, the
    # code is 200.
    member status_code : ::Int32, "statusCode", ignore_serialize: true, http: {location: :status}

    # Payload containing the property graph summary response.
    member payload : AWS::Neptunedata::PropertygraphSummaryValueMap, "payload"

    define_shape_methods
  end

  class GetRDFGraphSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Mode can take one of two values: `BASIC` (the default), and
    # `DETAILED`.
    member mode : (AWS::Neptunedata::GraphSummaryType | ::String), "mode", converter: AWS::Neptunedata::Converters::GraphSummaryType, ignore_serialize: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class GetRDFGraphSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP return code of the request. If the request succeeded, the
    # code is 200.
    member status_code : ::Int32, "statusCode", ignore_serialize: true, http: {location: :status}

    # Payload for an RDF graph summary response
    member payload : AWS::Neptunedata::RDFGraphSummaryValueMap, "payload"

    define_shape_methods
  end

  class GetSparqlStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP return code of the request. If the request succeeded, the
    # code is 200. See [Common error codes for DFE statistics
    # request](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-dfe-statistics.html#neptune-dfe-statistics-errors)
    # for a list of common errors.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetStatisticsStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getstatisticsstatus)
    # IAM action in that cluster.
    member status : ::String, "status", required: true

    # **Required.**
    # Statistics for RDF data.
    member payload : AWS::Neptunedata::Statistics, "payload", required: true

    define_shape_methods
  end

  class GetSparqlStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the maximum number of records to return. There is also a
    # size limit of 10 MB on the response that can't be modified and that
    # takes precedence over the number of records specified in the `limit`
    # parameter. The response does include a threshold-breaching record if
    # the 10 MB limit was reached.
    #
    # The range for `limit` is 1 to 100,000, with a default of 10.
    member limit : ::Int64, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # Can be one of:
    #
    # - `AT_SEQUENCE_NUMBER` - Indicates that reading should start from the
    #   event sequence number specified jointly by the `commitNum` and
    #   `opNum` parameters.
    # - `AFTER_SEQUENCE_NUMBER` - Indicates that reading should start right
    #   after the event sequence number specified jointly by the `commitNum`
    #   and `opNum` parameters.
    # - `TRIM_HORIZON` - Indicates that reading should start at the last
    #   untrimmed record in the system, which is the oldest unexpired (not
    #   yet deleted) record in the change-log stream.
    # - `LATEST` - Indicates that reading should start at the most recent
    #   record in the system, which is the latest unexpired (not yet
    #   deleted) record in the change-log stream.
    member iterator_type : (AWS::Neptunedata::IteratorType | ::String), "iteratorType", converter: AWS::Neptunedata::Converters::IteratorType, ignore_serialize: true, http: {location: :query, wire: "iteratorType"}

    # The commit number of the starting record to read from the change-log
    # stream. This parameter is required when `iteratorType`
    # is`AT_SEQUENCE_NUMBER` or `AFTER_SEQUENCE_NUMBER`, and ignored when
    # `iteratorType` is `TRIM_HORIZON` or `LATEST`.
    member commit_num : ::Int64, "commitNum", ignore_serialize: true, http: {location: :query, wire: "commitNum"}

    # The operation sequence number within the specified commit to start
    # reading from in the change-log stream data. The default is `1`.
    member op_num : ::Int64, "opNum", ignore_serialize: true, http: {location: :query, wire: "opNum"}

    # If set to TRUE, Neptune compresses the response using gzip encoding.
    member encoding : (AWS::Neptunedata::Encoding | ::String), "encoding", converter: AWS::Neptunedata::Converters::Encoding, ignore_serialize: true, http: {location: :header, wire: "Accept-Encoding"}

    define_shape_methods
  end

  class GetSparqlStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sequence identifier of the last change in the stream response.
    #
    # An event ID is composed of two fields: a `commitNum`, which identifies
    # a transaction that changed the graph, and an `opNum`, which identifies
    # a specific operation within that transaction:
    member last_event_id : ::Hash(::String, ::String), "lastEventId", required: true

    # **Required.**
    # The time at which the commit for the transaction was requested, in
    # milliseconds from the Unix epoch.
    member last_trx_timestamp_in_millis : ::Int64, "lastTrxTimestamp", required: true

    # **Required.**
    # Serialization format for the change records being returned. Currently,
    # the only supported value is `NQUADS`.
    member format : ::String, "format", required: true

    # **Required.**
    # An array of serialized change-log stream records included in the
    # response.
    member records : ::Array(AWS::Neptunedata::SparqlRecord), "records", required: true

    # **Required.**
    # The total number of records in the response.
    member total_records : ::Int32, "totalRecords", required: true

    define_shape_methods
  end

  class GetStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate total amount of storage used by the Neptune database
    # instance, in bytes.
    member total_storage_bytes_used : ::Int64, "totalStorageBytesUsed"

    # Contains information about the quad indexes, including counts and
    # sizes for both RDF (SPARQL) and Property Graph (Gremlin/openCypher)
    # data.
    member quads : AWS::Neptunedata::QuadsIndexesInfo, "quads"

    # Contains information about the dictionaries, including total
    # dictionary storage and the portion used by blob entries. For
    # additional details on the storage of the Neptune dictionary, see
    # [Neptune Storage
    # Billing](https://docs.aws.amazon.com/neptune/latest/userguide/feature-overview-storage.html#feature-overview-storage-billing).
    member dictionaries : AWS::Neptunedata::DictionariesInfo, "dictionaries"

    # Contains information about the undo logs. The `sizeInBytes` field
    # represents the total size of the undo logs in bytes, and the
    # `listSize` field represents the number of entries in the undo log
    # list.
    member undo_logs : AWS::Neptunedata::UndoLogsMetrics, "undoLogs"

    # Contains storage metrics for the Neptune change-log streams, including
    # size in bytes and entry count.
    member streams : AWS::Neptunedata::StorageMetrics, "streams"

    # Contains storage metrics for the Neptune DFE engine statistics,
    # including size in bytes and entry count.
    member dfe_statistics : AWS::Neptunedata::StorageMetrics, "dfeStatistics"

    # Contains storage metrics for the Neptune schema, including size in
    # bytes and entry count.
    member schema : AWS::Neptunedata::StorageMetrics, "schema"

    # Contains storage metrics for Neptune system metadata, including size
    # in bytes and entry count.
    member internals : AWS::Neptunedata::StorageMetrics, "internals"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::GraphSummaryType, GraphSummaryType,
    {Basic, "basic", ""},
    {Detailed, "detailed", ""},
  )

  # Captures the status of a Gremlin query (see the [Gremlin query status
  # API](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-api-status.html)
  # page).
  class GremlinQueryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Gremlin query.
    member query_id : ::String, "queryId"

    # The query string of the Gremlin query.
    member query_string : ::String, "queryString"

    # The query statistics of the Gremlin query.
    member query_eval_stats : AWS::Neptunedata::QueryEvalStats, "queryEvalStats"

    define_shape_methods
  end

  # Contains status components of a Gremlin query.
  class GremlinQueryStatusAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status message.
    member message : ::String, "message"

    # The HTTP response code returned fro the Gremlin query request..
    member code : ::Int32, "code"

    # Attributes of the Gremlin query status.
    member attributes : ::AWS::Document, "attributes"

    define_shape_methods
  end

  struct IllegalArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when an argument in a request is not supported.
  class IllegalArgumentException < ServiceError
    json_error IllegalArgumentExceptionPayload
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the processing of the request failed unexpectedly.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when an argument in a request has an invalid value.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload
  end

  struct InvalidNumericDataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when invalid numerical data is encountered when servicing a
  # request.
  class InvalidNumericDataException < ServiceError
    json_error InvalidNumericDataExceptionPayload
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that includes an invalid parameter.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a parameter value is not valid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::IteratorType, IteratorType,
    {AtSequenceNumber, "AT_SEQUENCE_NUMBER", ""},
    {AfterSequenceNumber, "AFTER_SEQUENCE_NUMBER", ""},
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
  )

  class ListGremlinQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If set to `TRUE`, the list returned includes waiting queries. The
    # default is `FALSE`;
    member include_waiting : ::Bool, "includeWaiting", ignore_serialize: true, http: {location: :query, wire: "includeWaiting"}

    define_shape_methods
  end

  class ListGremlinQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of queries that have been accepted but not yet completed,
    # including queries in the queue.
    member accepted_query_count : ::Int32, "acceptedQueryCount"

    # The number of Gremlin queries currently running.
    member running_query_count : ::Int32, "runningQueryCount"

    # A list of the current queries.
    member queries : ::Array(AWS::Neptunedata::GremlinQueryStatus), "queries"

    define_shape_methods
  end

  class ListIndexRebuildsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of unique identifiers for index rebuild operations. Use each ID
    # with the GetIndexRebuildStatus operation to retrieve detailed status
    # information.
    member rebuild_ids : ::Array(::String), "rebuildIds", required: true

    define_shape_methods
  end

  class ListLoaderJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of load IDs to list. Must be a positive integer greater
    # than zero and not more than `100` (which is the default).
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # An optional parameter that can be used to exclude the load IDs of
    # queued load requests when requesting a list of load IDs by setting the
    # parameter to `FALSE`. The default value is `TRUE`.
    member include_queued_loads : ::Bool, "includeQueuedLoads", ignore_serialize: true, http: {location: :query, wire: "includeQueuedLoads"}

    define_shape_methods
  end

  class ListLoaderJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the status of the job list request.
    member status : ::String, "status", required: true

    # **Required.**
    # The requested list of job IDs.
    member payload : AWS::Neptunedata::LoaderIdResult, "payload", required: true

    define_shape_methods
  end

  class ListMLDataProcessingJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return (from 1 to 1024; the default is
    # 10).
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class ListMLDataProcessingJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A page listing data processing job IDs.
    member ids : ::Array(::String), "ids"

    define_shape_methods
  end

  class ListMLEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return (from 1 to 1024; the default is
    # 10.
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class ListMLEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A page from the list of inference endpoint IDs.
    member ids : ::Array(::String), "ids"

    define_shape_methods
  end

  class ListMLModelTrainingJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return (from 1 to 1024; the default is
    # 10).
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class ListMLModelTrainingJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A page of the list of model training job IDs.
    member ids : ::Array(::String), "ids"

    define_shape_methods
  end

  class ListMLModelTransformJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return (from 1 to 1024; the default is
    # 10).
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn", ignore_serialize: true, http: {location: :query, wire: "neptuneIamRoleArn"}

    define_shape_methods
  end

  class ListMLModelTransformJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A page from the list of model transform IDs.
    member ids : ::Array(::String), "ids"

    define_shape_methods
  end

  class ListOpenCypherQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When set to `TRUE` and other parameters are not present, causes status
    # information to be returned for waiting queries as well as for running
    # queries.
    member include_waiting : ::Bool, "includeWaiting", ignore_serialize: true, http: {location: :query, wire: "includeWaiting"}

    define_shape_methods
  end

  class ListOpenCypherQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of queries that have been accepted but not yet completed,
    # including queries in the queue.
    member accepted_query_count : ::Int32, "acceptedQueryCount"

    # The number of currently running openCypher queries.
    member running_query_count : ::Int32, "runningQueryCount"

    # A list of current openCypher queries.
    member queries : ::Array(AWS::Neptunedata::GremlinQueryStatus), "queries"

    define_shape_methods
  end

  struct LoadUrlAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when access is denied to a specified load URL.
  class LoadUrlAccessDeniedException < ServiceError
    json_error LoadUrlAccessDeniedExceptionPayload
  end

  # Contains a list of load IDs.
  class LoaderIdResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of load IDs.
    member load_ids : ::Array(::String), "loadIds"

    define_shape_methods
  end

  struct MLResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a specified machine-learning resource could not be found.
  class MLResourceNotFoundException < ServiceError
    json_error MLResourceNotFoundExceptionPayload
  end

  struct MalformedQueryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the malformed query request.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a query is submitted that is syntactically incorrect or does
  # not pass additional validation.
  class MalformedQueryException < ServiceError
    json_error MalformedQueryExceptionPayload
  end

  class ManagePropertygraphStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The statistics generation mode. One of: `DISABLE_AUTOCOMPUTE`,
    # `ENABLE_AUTOCOMPUTE`, or `REFRESH`, the last of which manually
    # triggers DFE statistics generation.
    member mode : (AWS::Neptunedata::StatisticsAutoGenerationMode | ::String), "mode", converter: AWS::Neptunedata::Converters::StatisticsAutoGenerationMode

    define_shape_methods
  end

  class ManagePropertygraphStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP return code of the request. If the request succeeded, the
    # code is 200.
    member status : ::String, "status", required: true

    # This is only returned for refresh mode.
    member payload : AWS::Neptunedata::RefreshStatisticsIdMap, "payload"

    define_shape_methods
  end

  class ManageSparqlStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The statistics generation mode. One of: `DISABLE_AUTOCOMPUTE`,
    # `ENABLE_AUTOCOMPUTE`, or `REFRESH`, the last of which manually
    # triggers DFE statistics generation.
    member mode : (AWS::Neptunedata::StatisticsAutoGenerationMode | ::String), "mode", converter: AWS::Neptunedata::Converters::StatisticsAutoGenerationMode

    define_shape_methods
  end

  class ManageSparqlStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP return code of the request. If the request succeeded, the
    # code is 200.
    member status : ::String, "status", required: true

    # This is only returned for refresh mode.
    member payload : AWS::Neptunedata::RefreshStatisticsIdMap, "payload"

    define_shape_methods
  end

  struct MemoryLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that failed.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request fails because of insufficient memory resources.
  # The request can be retried.
  class MemoryLimitExceededException < ServiceError
    json_error MemoryLimitExceededExceptionPayload
  end

  struct MethodNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the HTTP method used by a request is not supported by the
  # endpoint being used.
  class MethodNotAllowedException < ServiceError
    json_error MethodNotAllowedExceptionPayload
  end

  struct MissingParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in which the parameter is missing.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a required parameter is missing.
  class MissingParameterException < ServiceError
    json_error MissingParameterExceptionPayload
  end

  # Contains a Neptune ML configuration.
  class MlConfigDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration name.
    member name : ::String, "name"

    # The ARN for the configuration.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Defines a Neptune ML resource.
  class MlResourceDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource name.
    member name : ::String, "name"

    # The resource ARN.
    member arn : ::String, "arn"

    # The resource status.
    member status : ::String, "status"

    # The output location.
    member output_location : ::String, "outputLocation"

    # The failure reason, in case of a failure.
    member failure_reason : ::String, "failureReason"

    # The CloudWatch log URL for the resource.
    member cloudwatch_log_url : ::String, "cloudwatchLogUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::Mode, Mode,
    {Resume, "RESUME", ""},
    {New, "NEW", ""},
    {Auto, "AUTO", ""},
  )

  # A node structure.
  class NodeStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of nodes that have this specific structure.
    member count : ::Int64, "count"

    # A list of the node properties present in this specific structure.
    member node_properties : ::Array(::String), "nodeProperties"

    # A list of distinct outgoing edge labels present in this specific
    # structure.
    member distinct_outgoing_edge_labels : ::Array(::String), "distinctOutgoingEdgeLabels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::OpenCypherExplainMode, OpenCypherExplainMode,
    {Static, "static", ""},
    {Dynamic, "dynamic", ""},
    {Details, "details", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::Parallelism, Parallelism,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Oversubscribe, "OVERSUBSCRIBE", ""},
  )

  struct ParsingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a parsing issue is encountered.
  class ParsingException < ServiceError
    json_error ParsingExceptionPayload
  end

  struct PreconditionsFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a precondition for processing a request is not satisfied.
  class PreconditionsFailedException < ServiceError
    json_error PreconditionsFailedExceptionPayload
  end

  # A Gremlin or openCypher change record.
  class PropertygraphData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Gremlin or openCypher element.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of this Gremlin or openCypher element. Must be one of:
    #
    # - **`v1`** - Vertex label for Gremlin, or node label for openCypher.
    # - **`vp`** - Vertex properties for Gremlin, or node properties for
    #   openCypher.
    # - **`e`** - Edge and edge label for Gremlin, or relationship and
    #   relationship type for openCypher.
    # - **`ep`** - Edge properties for Gremlin, or relationship properties
    #   for openCypher.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The property name. For element labels, this is `label`.
    member key : ::String, "key", required: true

    # **Required.**
    # This is a JSON object that contains a value field for the value
    # itself, and a datatype field for the JSON data type of that value:
    member value : ::AWS::Document, "value", required: true

    # If this is an edge (type = `e`), the ID of the corresponding `from`
    # vertex or source node.
    member from : ::String, "from"

    # If this is an edge (type = `e`), the ID of the corresponding `to`
    # vertex or target node.
    member to : ::String, "to"

    define_shape_methods
  end

  # Structure of a property graph record.
  class PropertygraphRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the commit for the transaction was requested, in
    # milliseconds from the Unix epoch.
    member commit_timestamp_in_millis : ::Int64, "commitTimestamp", required: true

    # **Required.**
    # The sequence identifier of the stream change record.
    member event_id : ::Hash(::String, ::String), "eventId", required: true

    # **Required.**
    # The serialized Gremlin or openCypher change record.
    member data : AWS::Neptunedata::PropertygraphData, "data", required: true

    # **Required.**
    # The operation that created the change.
    member op : ::String, "op", required: true

    # Only present if this operation is the last one in its transaction. If
    # present, it is set to true. It is useful for ensuring that an entire
    # transaction is consumed.
    member is_last_op : ::Bool, "isLastOp"

    define_shape_methods
  end

  # The graph summary API returns a read-only list of node and edge labels
  # and property keys, along with counts of nodes, edges, and properties.
  # See [Graph summary response for a property graph
  # (PG)](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-graph-summary.html#neptune-graph-summary-pg-response).
  class PropertygraphSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of nodes in the graph.
    member num_nodes : ::Int64, "numNodes"

    # The number of edges in the graph.
    member num_edges : ::Int64, "numEdges"

    # The number of distinct node labels in the graph.
    member num_node_labels : ::Int64, "numNodeLabels"

    # The number of distinct edge labels in the graph.
    member num_edge_labels : ::Int64, "numEdgeLabels"

    # A list of the distinct node labels in the graph.
    member node_labels : ::Array(::String), "nodeLabels"

    # A list of the distinct edge labels in the graph.
    member edge_labels : ::Array(::String), "edgeLabels"

    # A list of the distinct node properties in the graph, along with the
    # count of nodes where each property is used.
    member num_node_properties : ::Int64, "numNodeProperties"

    # The number of distinct edge properties in the graph.
    member num_edge_properties : ::Int64, "numEdgeProperties"

    # The number of distinct node properties in the graph.
    member node_properties : ::Array(::Hash(::String, ::Int64)), "nodeProperties"

    # A list of the distinct edge properties in the graph, along with the
    # count of edges where each property is used.
    member edge_properties : ::Array(::Hash(::String, ::Int64)), "edgeProperties"

    # The total number of usages of all node properties.
    member total_node_property_values : ::Int64, "totalNodePropertyValues"

    # The total number of usages of all edge properties.
    member total_edge_property_values : ::Int64, "totalEdgePropertyValues"

    # This field is only present when the requested mode is `DETAILED`. It
    # contains a list of node structures.
    member node_structures : ::Array(AWS::Neptunedata::NodeStructure), "nodeStructures"

    # This field is only present when the requested mode is `DETAILED`. It
    # contains a list of edge structures.
    member edge_structures : ::Array(AWS::Neptunedata::EdgeStructure), "edgeStructures"

    define_shape_methods
  end

  # Payload for the property graph summary response.
  class PropertygraphSummaryValueMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of this graph summary response.
    member version : ::String, "version"

    # The timestamp, in ISO 8601 format, of the time at which Neptune last
    # computed statistics.
    member last_statistics_computation_time : ::Time, "lastStatisticsComputationTime", converter: AWS::JSON::DateTimeStringConverter

    # The graph summary.
    member graph_summary : AWS::Neptunedata::PropertygraphSummary, "graphSummary"

    define_shape_methods
  end

  # Contains storage information about quad indexes for both RDF and
  # Property Graph data models.
  class QuadsIndexesInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains quad index information for the RDF (SPARQL) data model.
    member rdf : AWS::Neptunedata::QuadsInfo, "RDF"

    # Contains quad index information for the Property Graph
    # (Gremlin/openCypher) data model.
    member pg : AWS::Neptunedata::QuadsInfo, "PG"

    define_shape_methods
  end

  # Contains storage information about quad indexes.
  class QuadsInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Size and count information for the SPOG quad index.
    member spog : AWS::Neptunedata::StorageMetrics, "SPOG"

    # Size and count information for the POGS quad index.
    member pogs : AWS::Neptunedata::StorageMetrics, "POGS"

    # Size and count information for the GPSO quad index.
    member gpso : AWS::Neptunedata::StorageMetrics, "GPSO"

    # Size and count information for the OSGP quad index. This index is
    # optional. For details on how to enable it and evaluate the benefits
    # and costs, see [Neptune Data
    # Model](https://docs.aws.amazon.com/neptune/latest/userguide/feature-overview-data-model.html).
    member osgp : AWS::Neptunedata::StorageMetrics, "OSGP"

    # Size and count information for the PZSOG quad index.
    member pzsog : AWS::Neptunedata::StorageMetrics, "PZSOG"

    define_shape_methods
  end

  # Structure to capture query statistics such as how many queries are
  # running, accepted or waiting and their details.
  class QueryEvalStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates how long the query waited, in milliseconds.
    member waited : ::Int32, "waited"

    # The number of milliseconds the query has been running so far.
    member elapsed : ::Int32, "elapsed"

    # Set to `TRUE` if the query was cancelled, or FALSE otherwise.
    member cancelled : ::Bool, "cancelled"

    # The number of subqueries in this query.
    member subqueries : ::AWS::Document, "subqueries"

    define_shape_methods
  end

  # Structure for expressing the query language version.
  class QueryLanguageVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the query language.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  struct QueryLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request which exceeded the limit.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the number of active queries exceeds what the server can
  # process. The query in question can be retried when the system is less
  # busy.
  class QueryLimitExceededException < ServiceError
    json_error QueryLimitExceededExceptionPayload
  end

  struct QueryLimitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that exceeded the limit.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the size of a query exceeds the system limit.
  class QueryLimitException < ServiceError
    json_error QueryLimitExceptionPayload
  end

  struct QueryTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that is too large.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the body of a query is too large.
  class QueryTooLargeException < ServiceError
    json_error QueryTooLargeExceptionPayload
  end

  # The RDF graph summary API returns a read-only list of classes and
  # predicate keys, along with counts of quads, subjects, and predicates.
  class RDFGraphSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of distinct subjects in the graph.
    member num_distinct_subjects : ::Int64, "numDistinctSubjects"

    # The number of distinct predicates in the graph.
    member num_distinct_predicates : ::Int64, "numDistinctPredicates"

    # The number of quads in the graph.
    member num_quads : ::Int64, "numQuads"

    # The number of classes in the graph.
    member num_classes : ::Int64, "numClasses"

    # A list of the classes in the graph.
    member classes : ::Array(::String), "classes"

    # "A list of predicates in the graph, along with the predicate counts.
    member predicates : ::Array(::Hash(::String, ::Int64)), "predicates"

    # This field is only present when the request mode is `DETAILED`. It
    # contains a list of subject structures.
    member subject_structures : ::Array(AWS::Neptunedata::SubjectStructure), "subjectStructures"

    define_shape_methods
  end

  # Payload for an RDF graph summary response.
  class RDFGraphSummaryValueMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of this graph summary response.
    member version : ::String, "version"

    # The timestamp, in ISO 8601 format, of the time at which Neptune last
    # computed statistics.
    member last_statistics_computation_time : ::Time, "lastStatisticsComputationTime", converter: AWS::JSON::DateTimeStringConverter

    # The graph summary of an RDF graph. See [Graph summary response for an
    # RDF
    # graph](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-graph-summary.html#neptune-graph-summary-rdf-response).
    member graph_summary : AWS::Neptunedata::RDFGraphSummary, "graphSummary"

    define_shape_methods
  end

  struct ReadOnlyViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in which the parameter is missing.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request attempts to write to a read-only resource.
  class ReadOnlyViolationException < ServiceError
    json_error ReadOnlyViolationExceptionPayload
  end

  # Indicates the current state of a rebuild operation.
  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::RebuildStatus, RebuildStatus,
    {Preparing, "PREPARING", "The rebuild operation is being prepared."},
    {Rebuilding, "REBUILDING", "The rebuild operation is actively rebuilding indexes."},
    {Completed, "COMPLETED", "The rebuild operation has completed successfully."},
    {Failed, "FAILED", "The rebuild operation has failed (completely or partially)."},
    {Cancelled, "CANCELLED", "The rebuild operation was cancelled by the user."},
    {Cancelling, "CANCELLING", "The rebuild operation was cancelled by the user and is in cancelling\nphase."},
  )

  # Statistics for `REFRESH` mode.
  class RefreshStatisticsIdMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the statistics generation run that is currently occurring.
    member statistics_id : ::String, "statisticsId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the specified resource could not be found. The resource
  # might have been deleted or the identifier might be incorrect.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::S3BucketRegion, S3BucketRegion,
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {SaEast1, "sa-east-1", ""},
    {EuNorth1, "eu-north-1", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {EuWest3, "eu-west-3", ""},
    {EuCentral1, "eu-central-1", ""},
    {MeSouth1, "me-south-1", ""},
    {AfSouth1, "af-south-1", ""},
    {ApEast1, "ap-east-1", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApSouth1, "ap-south-1", ""},
    {CnNorth1, "cn-north-1", ""},
    {CnNorthwest1, "cn-northwest-1", ""},
    {UsGovWest1, "us-gov-west-1", ""},
    {UsGovEast1, "us-gov-east-1", ""},
    {CaWest1, "ca-west-1", ""},
    {EuSouth2, "eu-south-2", ""},
    {IlCentral1, "il-central-1", ""},
    {MeCentral1, "me-central-1", ""},
    {ApNortheast3, "ap-northeast-3", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApSoutheast4, "ap-southeast-4", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {ApSoutheast7, "ap-southeast-7", ""},
    {MxCentral1, "mx-central-1", ""},
    {ApEast2, "ap-east-2", ""},
    {ApSouth2, "ap-south-2", ""},
    {EuCentral2, "eu-central-2", ""},
  )

  struct S3ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when there is a problem accessing Amazon S3.
  class S3Exception < ServiceError
    json_error S3ExceptionPayload
  end

  # Specifies the scope of the storage rebuild operation.
  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::Scope, Scope,
    {All, "ALL", "Rebuild all (quads and dictionaries). This is the default option."},
    {Quads, "QUADS", "Rebuild only the quad indexes."},
    {Dictionaries, "DICTIONARIES", "Rebuild only the dictionaries."},
  )

  struct ServerShutdownExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the server shuts down while processing a request.
  class ServerShutdownException < ServiceError
    json_error ServerShutdownExceptionPayload
  end

  # Neptune logs are converted to SPARQL quads in the graph using the
  # Resource Description Framework (RDF)
  # [N-QUADS](https://www.w3.org/TR/n-quads/) language defined in the W3C
  # RDF 1.1 N-Quads specification
  class SparqlData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Holds an [N-QUADS](https://www.w3.org/TR/n-quads/) statement
    # expressing the changed quad.
    member stmt : ::String, "stmt", required: true

    define_shape_methods
  end

  # A serialized SPARQL stream record capturing a change-log entry for the
  # RDF graph.
  class SparqlRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the commit for the transaction was requested, in
    # milliseconds from the Unix epoch.
    member commit_timestamp_in_millis : ::Int64, "commitTimestamp", required: true

    # **Required.**
    # The sequence identifier of the stream change record.
    member event_id : ::Hash(::String, ::String), "eventId", required: true

    # **Required.**
    # The serialized SPARQL change record. The serialization formats of each
    # record are described in more detail in [Serialization Formats in
    # Neptune
    # Streams](https://docs.aws.amazon.com/neptune/latest/userguide/streams-change-formats.html).
    member data : AWS::Neptunedata::SparqlData, "data", required: true

    # **Required.**
    # The operation that created the change.
    member op : ::String, "op", required: true

    # Only present if this operation is the last one in its transaction. If
    # present, it is set to true. It is useful for ensuring that an entire
    # transaction is consumed.
    member is_last_op : ::Bool, "isLastOp"

    define_shape_methods
  end

  class StartIndexRebuildRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the scope of the rebuild operation. Possible values are:
    #
    # - `ALL` - Rebuild all (quads and dictionaries). This is the default if
    #   not specified.
    # - `QUADS` - Rebuild only the quad indexes.
    # - `DICTIONARIES` - Rebuild only the dictionaries.
    member scope : (AWS::Neptunedata::Scope | ::String), "scope", converter: AWS::Neptunedata::Converters::Scope, ignore_serialize: true, http: {location: :query, wire: "scope"}

    # The number of concurrent indexes to rebuild in parallel. If not
    # specified, defaults to `1`.
    #
    # Valid values are between `1` and the number of vCPUs available on the
    # writer instance. If the value exceeds the available vCPUs, it is
    # capped at the maximum instead of returning an
    # `InvalidParameterException`. The effective (capped) value is returned
    # in the response.
    #
    # Higher concurrency can shorten the overall rebuild, but also increases
    # CPU and I/O load during the operation.
    member concurrency : ::Int32, "concurrency", ignore_serialize: true, http: {location: :query, wire: "concurrency"}

    # Controls the buffer size used for tracking concurrent write operations
    # during the index rebuild. If your database has high write traffic
    # during the rebuild, a larger buffer prevents the operation from
    # failing due to buffer overflow. Possible values are:
    #
    # - `LOW` - Suitable for databases with light to moderate write
    #   activity. This is the default.
    # - `MEDIUM` - Recommended for databases with sustained write traffic or
    #   bulk loading.
    # - `HIGH` - Use when rebuilding indexes during heavy write workloads or
    #   continuous bulk data ingestion.
    #
    # If your rebuild fails and you are actively writing data to the
    # database, retry with a higher `writeBufferSize` value. For bulk load
    # operations, consider using `HIGH`.
    member write_buffer_size : (AWS::Neptunedata::WriteBufferSize | ::String), "writeBufferSize", converter: AWS::Neptunedata::Converters::WriteBufferSize, ignore_serialize: true, http: {location: :query, wire: "writeBufferSize"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, the
    # SDK automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartIndexRebuildResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the rebuild operation. See `RebuildStatus` for
    # possible values.
    member status : (AWS::Neptunedata::RebuildStatus | ::String), "status", converter: AWS::Neptunedata::Converters::RebuildStatus, required: true

    # **Required.**
    # The unique identifier for the index rebuild job. Use this ID with the
    # GetIndexRebuildStatus operation to check the progress of the rebuild.
    member rebuild_id : ::String, "rebuildId", required: true

    # **Required.**
    # The scope of the rebuild operation that was requested. See `Scope` for
    # possible values: `ALL`, `QUADS`, or `DICTIONARIES`.
    member scope : (AWS::Neptunedata::Scope | ::String), "scope", converter: AWS::Neptunedata::Converters::Scope, required: true

    # **Required.**
    # The effective concurrency used for this rebuild. This is the value
    # supplied in the request, capped at the number of vCPUs on the writer
    # instance.
    member concurrency : ::Int32, "concurrency", required: true

    # **Required.**
    # The `WriteBufferSize` applied to this rebuild. See the
    # `WriteBufferSize` enum for possible values.
    member write_buffer_size : (AWS::Neptunedata::WriteBufferSize | ::String), "writeBufferSize", converter: AWS::Neptunedata::Converters::WriteBufferSize, required: true

    define_shape_methods
  end

  class StartLoaderJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `source` parameter accepts an S3 URI that identifies a single
    # file, multiple files, a folder, or multiple folders. Neptune loads
    # every data file in any folder that is specified.
    #
    # The URI can be in any of the following formats.
    #
    # - `s3://(bucket_name)/(object-key-name)`
    # - `https://s3.amazonaws.com/(bucket_name)/(object-key-name)`
    # - `https://s3.us-east-1.amazonaws.com/(bucket_name)/(object-key-name)`
    #
    # The `object-key-name` element of the URI is equivalent to the
    # [prefix](https://docs.aws.amazon.com/AmazonS3/latest/API/API_ListObjects.html#API_ListObjects_RequestParameters)
    # parameter in an S3
    # [ListObjects](https://docs.aws.amazon.com/AmazonS3/latest/API/API_ListObjects.html)
    # API call. It identifies all the objects in the specified S3 bucket
    # whose names begin with that prefix. That can be a single file or
    # folder, or multiple files and/or folders.
    #
    # The specified folder or folders can contain multiple vertex files and
    # multiple edge files.
    member source : ::String, "source", required: true

    # **Required.**
    # The format of the data. For more information about data formats for
    # the Neptune `Loader` command, see [Load Data
    # Formats](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format.html).
    #
    # **Allowed values**
    #
    # - **`csv`** for the [Gremlin CSV data
    #   format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html).
    # - **`opencypher`** for the [openCypher CSV data
    #   format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html).
    # - **`ntriples`** for the [N-Triples RDF data
    #   format](https://www.w3.org/TR/n-triples/).
    # - **`nquads`** for the [N-Quads RDF data
    #   format](https://www.w3.org/TR/n-quads/).
    # - **`rdfxml`** for the [RDF\XML RDF data
    #   format](https://www.w3.org/TR/rdf-syntax-grammar/).
    # - **`turtle`** for the [Turtle RDF data
    #   format](https://www.w3.org/TR/turtle/).
    member format : (AWS::Neptunedata::Format | ::String), "format", converter: AWS::Neptunedata::Converters::Format, required: true

    # **Required.**
    # The Amazon region of the S3 bucket. This must match the Amazon Region
    # of the DB cluster.
    member s3_bucket_region : (AWS::Neptunedata::S3BucketRegion | ::String), "region", converter: AWS::Neptunedata::Converters::S3BucketRegion, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for an IAM role to be assumed by the
    # Neptune DB instance for access to the S3 bucket. The IAM role ARN
    # provided here should be attached to the DB cluster (see [Adding the
    # IAM Role to an Amazon Neptune
    # Cluster](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-IAM-add-role-cluster.html).
    member iam_role_arn : ::String, "iamRoleArn", required: true

    # The load job mode.
    #
    # *Allowed values*: `RESUME`, `NEW`, `AUTO`.
    #
    # *Default value*: `AUTO`.
    #
    # - `RESUME` - In RESUME mode, the loader looks for a previous load from
    #   this source, and if it finds one, resumes that load job. If no
    #   previous load job is found, the loader stops. The loader avoids
    #   reloading files that were successfully loaded in a previous job. It
    #   only tries to process failed files. If you dropped previously loaded
    #   data from your Neptune cluster, that data is not reloaded in this
    #   mode. If a previous load job loaded all files from the same source
    #   successfully, nothing is reloaded, and the loader returns success.
    # - `NEW` - In NEW mode, the creates a new load request regardless of
    #   any previous loads. You can use this mode to reload all the data
    #   from a source after dropping previously loaded data from your
    #   Neptune cluster, or to load new data available at the same source.
    # - `AUTO` - In AUTO mode, the loader looks for a previous load job from
    #   the same source, and if it finds one, resumes that job, just as in
    #   `RESUME` mode. If the loader doesn't find a previous load job from
    #   the same source, it loads all data from the source, just as in `NEW`
    #   mode.
    member mode : (AWS::Neptunedata::Mode | ::String), "mode", converter: AWS::Neptunedata::Converters::Mode

    # **`failOnError`** - A flag to toggle a complete stop on an error.
    #
    # *Allowed values*: `"TRUE"`, `"FALSE"`.
    #
    # *Default value*: `"TRUE"`.
    #
    # When this parameter is set to `"FALSE"`, the loader tries to load all
    # the data in the location specified, skipping any entries with errors.
    #
    # When this parameter is set to `"TRUE"`, the loader stops as soon as it
    # encounters an error. Data loaded up to that point persists.
    member fail_on_error : ::Bool, "failOnError"

    # The optional `parallelism` parameter can be set to reduce the number
    # of threads used by the bulk load process.
    #
    # *Allowed values*:
    #
    # - `LOW` – The number of threads used is the number of available
    #   vCPUs divided by 8.
    # - `MEDIUM` – The number of threads used is the number of available
    #   vCPUs divided by 2.
    # - `HIGH` – The number of threads used is the same as the number of
    #   available vCPUs.
    # - `OVERSUBSCRIBE` – The number of threads used is the number of
    #   available vCPUs multiplied by 2. If this value is used, the bulk
    #   loader takes up all available resources. This does not mean,
    #   however, that the `OVERSUBSCRIBE` setting results in 100% CPU
    #   utilization. Because the load operation is I/O bound, the highest
    #   CPU utilization to expect is in the 60% to 70% range.
    #
    # *Default value*: `HIGH`
    #
    # The `parallelism` setting can sometimes result in a deadlock between
    # threads when loading openCypher data. When this happens, Neptune
    # returns the `LOAD_DATA_DEADLOCK` error. You can generally fix the
    # issue by setting `parallelism` to a lower setting and retrying the
    # load command.
    member parallelism : (AWS::Neptunedata::Parallelism | ::String), "parallelism", converter: AWS::Neptunedata::Converters::Parallelism

    # **`parserConfiguration`**   –   An optional object with additional
    # parser configuration values. Each of the child parameters is also
    # optional:
    #
    # **`namedGraphUri`** - The default graph for all RDF formats when no
    # graph is specified (for non-quads formats and NQUAD entries with no
    # graph).
    #
    # The default is
    # `https://aws.amazon.com/neptune/vocab/v01/DefaultNamedGraph`.
    #
    # **`baseUri`** - The base URI for RDF/XML and Turtle formats.
    #
    # The default is `https://aws.amazon.com/neptune/default`.
    #
    # **`allowEmptyStrings`** - Gremlin users need to be able to pass empty
    # string values("") as node and edge properties when loading CSV data.
    # If `allowEmptyStrings` is set to `false` (the default), such empty
    # strings are treated as nulls and are not loaded.
    #
    # If `allowEmptyStrings` is set to `true`, the loader treats empty
    # strings as valid property values and loads them accordingly.
    member parser_configuration : ::Hash(::String, ::String), "parserConfiguration"

    # `updateSingleCardinalityProperties` is an optional parameter that
    # controls how the bulk loader treats a new value for single-cardinality
    # vertex or edge properties. This is not supported for loading
    # openCypher data.
    #
    # *Allowed values*: `"TRUE"`, `"FALSE"`.
    #
    # *Default value*: `"FALSE"`.
    #
    # By default, or when `updateSingleCardinalityProperties` is explicitly
    # set to `"FALSE"`, the loader treats a new value as an error, because
    # it violates single cardinality.
    #
    # When `updateSingleCardinalityProperties` is set to `"TRUE"`, on the
    # other hand, the bulk loader replaces the existing value with the new
    # one. If multiple edge or single-cardinality vertex property values are
    # provided in the source file(s) being loaded, the final value at the
    # end of the bulk load could be any one of those new values. The loader
    # only guarantees that the existing value has been replaced by one of
    # the new ones.
    member update_single_cardinality_properties : ::Bool, "updateSingleCardinalityProperties"

    # This is an optional flag parameter that indicates whether the load
    # request can be queued up or not.
    #
    # You don't have to wait for one load job to complete before issuing the
    # next one, because Neptune can queue up as many as 64 jobs at a time,
    # provided that their `queueRequest` parameters are all set to `"TRUE"`.
    # The queue order of the jobs will be first-in-first-out (FIFO).
    #
    # If the `queueRequest` parameter is omitted or set to `"FALSE"`, the
    # load request will fail if another load job is already running.
    #
    # *Allowed values*: `"TRUE"`, `"FALSE"`.
    #
    # *Default value*: `"FALSE"`.
    member queue_request : ::Bool, "queueRequest"

    # This is an optional parameter that can make a queued load request
    # contingent on the successful completion of one or more previous jobs
    # in the queue.
    #
    # Neptune can queue up as many as 64 load requests at a time, if their
    # `queueRequest` parameters are set to `"TRUE"`. The `dependencies`
    # parameter lets you make execution of such a queued request dependent
    # on the successful completion of one or more specified previous
    # requests in the queue.
    #
    # For example, if load `Job-A` and `Job-B` are independent of each
    # other, but load `Job-C` needs `Job-A` and `Job-B` to be finished
    # before it begins, proceed as follows:
    #
    # - Submit `load-job-A` and `load-job-B` one after another in any order,
    #   and save their load-ids.
    # - Submit `load-job-C` with the load-ids of the two jobs in its
    #   `dependencies` field:
    #
    # Because of the `dependencies` parameter, the bulk loader will not
    # start `Job-C` until `Job-A` and `Job-B` have completed successfully.
    # If either one of them fails, Job-C will not be executed, and its
    # status will be set to `LOAD_FAILED_BECAUSE_DEPENDENCY_NOT_SATISFIED`.
    #
    # You can set up multiple levels of dependency in this way, so that the
    # failure of one job will cause all requests that are directly or
    # indirectly dependent on it to be cancelled.
    member dependencies : ::Array(::String), "dependencies"

    # This parameter is required only when loading openCypher data that
    # contains relationship IDs. It must be included and set to `True` when
    # openCypher relationship IDs are explicitly provided in the load data
    # (recommended).
    #
    # When `userProvidedEdgeIds` is absent or set to `True`, an `:ID` column
    # must be present in every relationship file in the load.
    #
    # When `userProvidedEdgeIds` is present and set to `False`, relationship
    # files in the load **must not** contain an `:ID` column. Instead, the
    # Neptune loader automatically generates an ID for each relationship.
    #
    # It's useful to provide relationship IDs explicitly so that the loader
    # can resume loading after error in the CSV data have been fixed,
    # without having to reload any relationships that have already been
    # loaded. If relationship IDs have not been explicitly assigned, the
    # loader cannot resume a failed load if any relationship file has had to
    # be corrected, and must instead reload all the relationships.
    member user_provided_edge_ids : ::Bool, "userProvidedEdgeIds"

    # **`edgeOnlyLoad`** - A flag that controls file processing order during
    # bulk loading.
    #
    # *Allowed values*: `"TRUE"`, `"FALSE"`.
    #
    # *Default value*: `"FALSE"`.
    #
    # When this parameter is set to "FALSE", the loader automatically loads
    # vertex files first, then edge files afterwards. It does this by first
    # scanning all files to determine their contents (vertices or edges).
    # When this parameter is set to "TRUE", the loader skips the initial
    # scanning phase and immediately loads all files in the order they
    # appear.
    member edge_only_load : ::Bool, "edgeOnlyLoad"

    define_shape_methods
  end

  class StartLoaderJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP return code indicating the status of the load job.
    member status : ::String, "status", required: true

    # **Required.**
    # Contains a `loadId` name-value pair that provides an identifier for
    # the load operation.
    member payload : ::Hash(::String, ::String), "payload", required: true

    define_shape_methods
  end

  class StartMLDataProcessingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for the new job. The default is an autogenerated
    # UUID.
    member id : ::String, "id"

    # The job ID of a completed data processing job run on an earlier
    # version of the data.
    member previous_data_processing_job_id : ::String, "previousDataProcessingJobId"

    # **Required.**
    # The URI of the Amazon S3 location where you want SageMaker to download
    # the data needed to run the data processing job.
    member input_data_s3_location : ::String, "inputDataS3Location", required: true

    # **Required.**
    # The URI of the Amazon S3 location where you want SageMaker to save the
    # results of a data processing job.
    member processed_data_s3_location : ::String, "processedDataS3Location", required: true

    # The ARN of an IAM role for SageMaker execution. This must be listed in
    # your DB cluster parameter group or an error will occur.
    member sagemaker_iam_role_arn : ::String, "sagemakerIamRoleArn"

    # The Amazon Resource Name (ARN) of an IAM role that SageMaker can
    # assume to perform tasks on your behalf. This must be listed in your DB
    # cluster parameter group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn"

    # The type of ML instance used during data processing. Its memory should
    # be large enough to hold the processed dataset. The default is the
    # smallest ml.r5 type whose memory is ten times larger than the size of
    # the exported graph data on disk.
    member processing_instance_type : ::String, "processingInstanceType"

    # The disk volume size of the processing instance. Both input data and
    # processed data are stored on disk, so the volume size must be large
    # enough to hold both data sets. The default is 0. If not specified or
    # 0, Neptune ML chooses the volume size automatically based on the data
    # size.
    member processing_instance_volume_size_in_gb : ::Int32, "processingInstanceVolumeSizeInGB"

    # Timeout in seconds for the data processing job. The default is 86,400
    # (1 day).
    member processing_time_out_in_seconds : ::Int32, "processingTimeOutInSeconds"

    # One of the two model types that Neptune ML currently supports:
    # heterogeneous graph models (`heterogeneous`), and knowledge graph
    # (`kge`). The default is none. If not specified, Neptune ML chooses the
    # model type automatically based on the data.
    member model_type : ::String, "modelType"

    # A data specification file that describes how to load the exported
    # graph data for training. The file is automatically generated by the
    # Neptune export toolkit. The default is
    # `training-data-configuration.json`.
    member config_file_name : ::String, "configFileName"

    # The IDs of the subnets in the Neptune VPC. The default is None.
    member subnets : ::Array(::String), "subnets"

    # The VPC security group IDs. The default is None.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The Amazon Key Management Service (Amazon KMS) key that SageMaker uses
    # to encrypt data on the storage volume attached to the ML compute
    # instances that run the training job. The default is None.
    member volume_encryption_kms_key : ::String, "volumeEncryptionKMSKey"

    # The Amazon Key Management Service (Amazon KMS) key that SageMaker uses
    # to encrypt the output of the processing job. The default is none.
    member s3_output_encryption_kms_key : ::String, "s3OutputEncryptionKMSKey"

    define_shape_methods
  end

  class StartMLDataProcessingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the new data processing job.
    member id : ::String, "id"

    # The ARN of the data processing job.
    member arn : ::String, "arn"

    # The time it took to create the new processing job, in milliseconds.
    member creation_time_in_millis : ::Int64, "creationTimeInMillis"

    define_shape_methods
  end

  class StartMLModelTrainingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for the new job. The default is An autogenerated
    # UUID.
    member id : ::String, "id"

    # The job ID of a completed model-training job that you want to update
    # incrementally based on updated data.
    member previous_model_training_job_id : ::String, "previousModelTrainingJobId"

    # **Required.**
    # The job ID of the completed data-processing job that has created the
    # data that the training will work with.
    member data_processing_job_id : ::String, "dataProcessingJobId", required: true

    # **Required.**
    # The location in Amazon S3 where the model artifacts are to be stored.
    member train_model_s3_location : ::String, "trainModelS3Location", required: true

    # The ARN of an IAM role for SageMaker execution.This must be listed in
    # your DB cluster parameter group or an error will occur.
    member sagemaker_iam_role_arn : ::String, "sagemakerIamRoleArn"

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn"

    # The type of ML instance used in preparing and managing training of ML
    # models. This is a CPU instance chosen based on memory requirements for
    # processing the training data and model.
    member base_processing_instance_type : ::String, "baseProcessingInstanceType"

    # The type of ML instance used for model training. All Neptune ML models
    # support CPU, GPU, and multiGPU training. The default is
    # `ml.p3.2xlarge`. Choosing the right instance type for training depends
    # on the task type, graph size, and your budget.
    member training_instance_type : ::String, "trainingInstanceType"

    # The disk volume size of the training instance. Both input data and the
    # output model are stored on disk, so the volume size must be large
    # enough to hold both data sets. The default is 0. If not specified or
    # 0, Neptune ML selects a disk volume size based on the recommendation
    # generated in the data processing step.
    member training_instance_volume_size_in_gb : ::Int32, "trainingInstanceVolumeSizeInGB"

    # Timeout in seconds for the training job. The default is 86,400 (1
    # day).
    member training_time_out_in_seconds : ::Int32, "trainingTimeOutInSeconds"

    # Maximum total number of training jobs to start for the hyperparameter
    # tuning job. The default is 2. Neptune ML automatically tunes the
    # hyperparameters of the machine learning model. To obtain a model that
    # performs well, use at least 10 jobs (in other words, set
    # `maxHPONumberOfTrainingJobs` to 10). In general, the more tuning runs,
    # the better the results.
    member max_hpo_number_of_training_jobs : ::Int32, "maxHPONumberOfTrainingJobs"

    # Maximum number of parallel training jobs to start for the
    # hyperparameter tuning job. The default is 2. The number of parallel
    # jobs you can run is limited by the available resources on your
    # training instance.
    member max_hpo_parallel_training_jobs : ::Int32, "maxHPOParallelTrainingJobs"

    # The IDs of the subnets in the Neptune VPC. The default is None.
    member subnets : ::Array(::String), "subnets"

    # The VPC security group IDs. The default is None.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The Amazon Key Management Service (KMS) key that SageMaker uses to
    # encrypt data on the storage volume attached to the ML compute
    # instances that run the training job. The default is None.
    member volume_encryption_kms_key : ::String, "volumeEncryptionKMSKey"

    # The Amazon Key Management Service (KMS) key that SageMaker uses to
    # encrypt the output of the processing job. The default is none.
    member s3_output_encryption_kms_key : ::String, "s3OutputEncryptionKMSKey"

    # Optimizes the cost of training machine-learning models by using Amazon
    # Elastic Compute Cloud spot instances. The default is `False`.
    member enable_managed_spot_training : ::Bool, "enableManagedSpotTraining"

    # The configuration for custom model training. This is a JSON object.
    member custom_model_training_parameters : AWS::Neptunedata::CustomModelTrainingParameters, "customModelTrainingParameters"

    define_shape_methods
  end

  class StartMLModelTrainingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the new model training job.
    member id : ::String, "id"

    # The ARN of the new model training job.
    member arn : ::String, "arn"

    # The model training job creation time, in milliseconds.
    member creation_time_in_millis : ::Int64, "creationTimeInMillis"

    define_shape_methods
  end

  class StartMLModelTransformJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for the new job. The default is an autogenerated
    # UUID.
    member id : ::String, "id"

    # The job ID of a completed data-processing job. You must include either
    # `dataProcessingJobId` and a `mlModelTrainingJobId`, or a
    # `trainingJobName`.
    member data_processing_job_id : ::String, "dataProcessingJobId"

    # The job ID of a completed model-training job. You must include either
    # `dataProcessingJobId` and a `mlModelTrainingJobId`, or a
    # `trainingJobName`.
    member ml_model_training_job_id : ::String, "mlModelTrainingJobId"

    # The name of a completed SageMaker training job. You must include
    # either `dataProcessingJobId` and a `mlModelTrainingJobId`, or a
    # `trainingJobName`.
    member training_job_name : ::String, "trainingJobName"

    # **Required.**
    # The location in Amazon S3 where the model artifacts are to be stored.
    member model_transform_output_s3_location : ::String, "modelTransformOutputS3Location", required: true

    # The ARN of an IAM role for SageMaker execution. This must be listed in
    # your DB cluster parameter group or an error will occur.
    member sagemaker_iam_role_arn : ::String, "sagemakerIamRoleArn"

    # The ARN of an IAM role that provides Neptune access to SageMaker and
    # Amazon S3 resources. This must be listed in your DB cluster parameter
    # group or an error will occur.
    member neptune_iam_role_arn : ::String, "neptuneIamRoleArn"

    # Configuration information for a model transform using a custom model.
    # The `customModelTransformParameters` object contains the following
    # fields, which must have values compatible with the saved model
    # parameters from the training job:
    member custom_model_transform_parameters : AWS::Neptunedata::CustomModelTransformParameters, "customModelTransformParameters"

    # The type of ML instance used in preparing and managing training of ML
    # models. This is an ML compute instance chosen based on memory
    # requirements for processing the training data and model.
    member base_processing_instance_type : ::String, "baseProcessingInstanceType"

    # The disk volume size of the training instance in gigabytes. The
    # default is 0. Both input data and the output model are stored on disk,
    # so the volume size must be large enough to hold both data sets. If not
    # specified or 0, Neptune ML selects a disk volume size based on the
    # recommendation generated in the data processing step.
    member base_processing_instance_volume_size_in_gb : ::Int32, "baseProcessingInstanceVolumeSizeInGB"

    # The IDs of the subnets in the Neptune VPC. The default is None.
    member subnets : ::Array(::String), "subnets"

    # The VPC security group IDs. The default is None.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The Amazon Key Management Service (KMS) key that SageMaker uses to
    # encrypt data on the storage volume attached to the ML compute
    # instances that run the training job. The default is None.
    member volume_encryption_kms_key : ::String, "volumeEncryptionKMSKey"

    # The Amazon Key Management Service (KMS) key that SageMaker uses to
    # encrypt the output of the processing job. The default is none.
    member s3_output_encryption_kms_key : ::String, "s3OutputEncryptionKMSKey"

    define_shape_methods
  end

  class StartMLModelTransformJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the new model transform job.
    member id : ::String, "id"

    # The ARN of the model transform job.
    member arn : ::String, "arn"

    # The creation time of the model transform job, in milliseconds.
    member creation_time_in_millis : ::Int64, "creationTimeInMillis"

    define_shape_methods
  end

  # Contains statistics information. The DFE engine uses information about
  # the data in your Neptune graph to make effective trade-offs when
  # planning query execution. This information takes the form of statistics
  # that include so-called characteristic sets and predicate statistics that
  # can guide query planning. See [Managing statistics for the Neptune DFE
  # to
  # use](https://docs.aws.amazon.com/neptune/latest/userguide/neptune-dfe-statistics.html).
  class Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether or not automatic statistics generation is enabled.
    member auto_compute : ::Bool, "autoCompute"

    # Indicates whether or not DFE statistics generation is enabled at all.
    member active : ::Bool, "active"

    # Reports the ID of the current statistics generation run. A value of -1
    # indicates that no statistics have been generated.
    member statistics_id : ::String, "statisticsId"

    # The UTC time at which DFE statistics have most recently been
    # generated.
    member date : ::Time, "date", converter: AWS::JSON::DateTimeStringConverter

    # A note about problems in the case where statistics are invalid.
    member note : ::String, "note"

    # A StatisticsSummary structure that contains:
    #
    # - `signatureCount` - The total number of signatures across all
    #   characteristic sets.
    # - `instanceCount` - The total number of characteristic-set instances.
    # - `predicateCount` - The total number of unique predicates.
    member signature_info : AWS::Neptunedata::StatisticsSummary, "signatureInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::StatisticsAutoGenerationMode, StatisticsAutoGenerationMode,
    {DisableAutocompute, "disableAutoCompute", ""},
    {EnableAutocompute, "enableAutoCompute", ""},
    {Refresh, "refresh", ""},
  )

  struct StatisticsNotAvailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when statistics needed to satisfy a request are not available.
  class StatisticsNotAvailableException < ServiceError
    json_error StatisticsNotAvailableExceptionPayload
  end

  # Information about the characteristic sets generated in the statistics.
  class StatisticsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of signatures across all characteristic sets.
    member signature_count : ::Int32, "signatureCount"

    # The total number of characteristic-set instances.
    member instance_count : ::Int32, "instanceCount"

    # The total number of unique predicates.
    member predicate_count : ::Int32, "predicateCount"

    define_shape_methods
  end

  # Contains storage size and entry count metrics.
  class StorageMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Storage size in bytes.
    member size_in_bytes : ::Int64, "sizeInBytes", required: true

    # **Required.**
    # The number of entries.
    member count : ::Int64, "count", required: true

    define_shape_methods
  end

  struct StreamRecordsNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when stream records requested by a query cannot be found.
  class StreamRecordsNotFoundException < ServiceError
    json_error StreamRecordsNotFoundExceptionPayload
  end

  # A subject structure.
  class SubjectStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of occurrences of this specific structure.
    member count : ::Int64, "count"

    # A list of predicates present in this specific structure.
    member predicates : ::Array(::String), "predicates"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that could not be processed for this reason.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the rate of requests exceeds the maximum throughput.
  # Requests can be retried after encountering this exception.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload
  end

  struct TimeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that could not be processed for this reason.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the an operation exceeds the time limit allowed for it.
  class TimeLimitExceededException < ServiceError
    json_error TimeLimitExceededExceptionPayload
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request that could not be processed for this reason.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when the number of requests being processed exceeds the limit.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload
  end

  # Contains storage metrics for the Neptune undo logs, including the total
  # size in bytes and the number of entries in the undo log list.
  class UndoLogsMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total size of the undo logs in bytes.
    member size_in_bytes : ::Int64, "sizeInBytes", required: true

    # **Required.**
    # The number of entries in the undo log list.
    member list_size : ::Int64, "listSize", required: true

    define_shape_methods
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a request attempts to initiate an operation that is not
  # supported.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed message describing the problem.
    member detailed_message : ::String, "detailedMessage"

    # **Required.**
    # The ID of the request in question.
    member request_id : ::String, "requestId"

    # **Required.**
    # The HTTP status code returned with the exception.
    member code : ::String, "code"

    define_shape_methods
  end

  # Raised when a parameter value is not valid or is malformed.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload
  end

  # Controls the buffer size used during an index rebuild to track
  # concurrent write operations. Larger values allow the rebuild to tolerate
  # heavier concurrent write traffic.
  ::AWS::Core.define_aws_enum(::AWS::Neptunedata::WriteBufferSize, WriteBufferSize,
    {Low, "LOW", "Suitable for databases with light to moderate write activity. This is the\ndefault."},
    {Medium, "MEDIUM", "Recommended for databases with sustained write traffic or bulk loading."},
    {High, "HIGH", "Use when rebuilding indexes during heavy write workloads or continuous\nbulk data ingestion."},
  )
end
