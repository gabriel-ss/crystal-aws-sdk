require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MachineLearning
  class AddTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key-value pairs to use to create tags. If you specify a key
    # without specifying a value, Amazon ML creates a tag with the specified
    # key and a value of null.
    member tags : ::Array(AWS::MachineLearning::Tag), "Tags", required: true

    # **Required.**
    # The ID of the ML object to tag. For example, `exampleModelId`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The type of the ML object to tag.
    member resource_type : (AWS::MachineLearning::TaggableResourceType | ::String), "ResourceType", converter: AWS::MachineLearning::Converters::TaggableResourceType, required: true

    define_shape_methods
  end

  # Amazon ML returns the following elements.
  class AddTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the ML object that was tagged.
    member resource_id : ::String, "ResourceId"

    # The type of the ML object that was tagged.
    member resource_type : (AWS::MachineLearning::TaggableResourceType | ::String), "ResourceType", converter: AWS::MachineLearning::Converters::TaggableResourceType

    define_shape_methods
  end

  # The function used to train an `MLModel`. Training choices supported by
  # Amazon ML include the following:
  #
  # - `SGD` - Stochastic Gradient Descent.
  # - `RandomForest` - Random forest of decision trees.
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::Algorithm, Algorithm,
    {Sgd, "sgd", ""},
  )

  # Represents the output of a `GetBatchPrediction` operation.
  #
  # The content consists of the detailed metadata, the status, and the data
  # file information of a `Batch Prediction`.
  class BatchPrediction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `BatchPrediction` at creation. This value
    # should be identical to the value of the `BatchPredictionID` in the
    # request.
    member batch_prediction_id : ::String, "BatchPredictionId"

    # The ID of the `MLModel` that generated predictions for the
    # `BatchPrediction` request.
    member ml_model_id : ::String, "MLModelId"

    # The ID of the `DataSource` that points to the group of observations to
    # predict.
    member batch_prediction_data_source_id : ::String, "BatchPredictionDataSourceId"

    # The location of the data file or directory in Amazon Simple Storage
    # Service (Amazon S3).
    member input_data_location_s3 : ::String, "InputDataLocationS3"

    # The AWS user account that invoked the `BatchPrediction`. The account
    # type can be either an AWS root account or an AWS Identity and Access
    # Management (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `BatchPrediction` was created. The time is expressed
    # in epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `BatchPrediction`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A user-supplied name or description of the `BatchPrediction`.
    member name : ::String, "Name"

    # The status of the `BatchPrediction`. This element can have one of the
    # following values:
    #
    # - `PENDING` - Amazon Machine Learning (Amazon ML) submitted a request
    #   to generate predictions for a batch of observations.
    # - `INPROGRESS` - The process is underway.
    # - `FAILED` - The request to perform a batch prediction did not run to
    #   completion. It is not usable.
    # - `COMPLETED` - The batch prediction process completed successfully.
    # - `DELETED` - The `BatchPrediction` is marked as deleted. It is not
    #   usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    # The location of an Amazon S3 bucket or directory to receive the
    # operation results. The following substrings are not allowed in the `s3
    # key` portion of the `outputURI` field: ':', '//', '/./', '/../'.
    member output_uri : ::String, "OutputUri"

    # A description of the most recent details about processing the batch
    # prediction request.
    member message : ::String, "Message"

    member compute_time : ::Int64, "ComputeTime"

    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    member total_record_count : ::Int64, "TotalRecordCount"

    member invalid_record_count : ::Int64, "InvalidRecordCount"

    define_shape_methods
  end

  # A list of the variables to use in searching or filtering
  # `BatchPrediction`.
  #
  # - `CreatedAt` - Sets the search criteria to `BatchPrediction` creation
  #   date.
  # - `Status` - Sets the search criteria to `BatchPrediction` status.
  # - `Name` - Sets the search criteria to the contents of `BatchPrediction`
  #   `Name`.
  # - `IAMUser` - Sets the search criteria to the user account that invoked
  #   the `BatchPrediction` creation.
  # - `MLModelId` - Sets the search criteria to the `MLModel` used in the
  #   `BatchPrediction`.
  # - `DataSourceId` - Sets the search criteria to the `DataSource` used in
  #   the `BatchPrediction`.
  # - `DataURI` - Sets the search criteria to the data file(s) used in the
  #   `BatchPrediction`. The URL can identify either a file or an Amazon
  #   Simple Storage Service (Amazon S3) bucket or directory.
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::BatchPredictionFilterVariable, BatchPredictionFilterVariable,
    {CreatedAt, "CreatedAt", ""},
    {LastUpdatedAt, "LastUpdatedAt", ""},
    {Status, "Status", ""},
    {Name, "Name", ""},
    {IamUser, "IAMUser", ""},
    {MlModelId, "MLModelId", ""},
    {DatasourceId, "DataSourceId", ""},
    {DataUri, "DataURI", ""},
  )

  class CreateBatchPredictionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `BatchPrediction`.
    member batch_prediction_id : ::String, "BatchPredictionId", required: true

    # A user-supplied name or description of the `BatchPrediction`.
    # `BatchPredictionName` can only use the UTF-8 character set.
    member batch_prediction_name : ::String, "BatchPredictionName"

    # **Required.**
    # The ID of the `MLModel` that will generate predictions for the group
    # of observations.
    member ml_model_id : ::String, "MLModelId", required: true

    # **Required.**
    # The ID of the `DataSource` that points to the group of observations to
    # predict.
    member batch_prediction_data_source_id : ::String, "BatchPredictionDataSourceId", required: true

    # **Required.**
    # The location of an Amazon Simple Storage Service (Amazon S3) bucket or
    # directory to store the batch prediction results. The following
    # substrings are not allowed in the `s3 key` portion of the `outputURI`
    # field: ':', '//', '/./', '/../'.
    #
    # Amazon ML needs permissions to store and retrieve the logs on your
    # behalf. For information about how to set permissions, see the [Amazon
    # Machine Learning Developer
    # Guide](https://docs.aws.amazon.com/machine-learning/latest/dg).
    member output_uri : ::String, "OutputUri", required: true

    define_shape_methods
  end

  # Represents the output of a `CreateBatchPrediction` operation, and is an
  # acknowledgement that Amazon ML received the request.
  #
  # The `CreateBatchPrediction` operation is asynchronous. You can poll for
  # status updates by using the `>GetBatchPrediction` operation and checking
  # the `Status` parameter of the result.
  class CreateBatchPredictionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `BatchPrediction`.
    # This value is identical to the value of the `BatchPredictionId` in the
    # request.
    member batch_prediction_id : ::String, "BatchPredictionId"

    define_shape_methods
  end

  class CreateDataSourceFromRDSRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `DataSource`.
    # Typically, an Amazon Resource Number (ARN) becomes the ID for a
    # `DataSource`.
    member data_source_id : ::String, "DataSourceId", required: true

    # A user-supplied name or description of the `DataSource`.
    member data_source_name : ::String, "DataSourceName"

    # **Required.**
    # The data specification of an Amazon RDS `DataSource`:
    #
    # - DatabaseInformation - `DatabaseName` - The name of the Amazon RDS
    #   database.
    # - `InstanceIdentifier` - A unique identifier for the Amazon RDS
    #   database instance.
    #
    # DatabaseCredentials - AWS Identity and Access Management (IAM)
    # credentials that are used to connect to the Amazon RDS database.
    #
    # ResourceRole - A role (DataPipelineDefaultResourceRole) assumed by an
    # EC2 instance to carry out the copy task from Amazon RDS to Amazon
    # 			Simple Storage Service (Amazon S3). For more information, see [Role
    # templates](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html)
    # for data pipelines.
    #
    # ServiceRole - A role (DataPipelineDefaultRole) assumed by the AWS Data
    # Pipeline service to monitor the progress of the copy task from Amazon
    # RDS 			to Amazon S3. For more information, see [Role
    # templates](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html)
    # for data pipelines.
    #
    # SecurityInfo - The security information to use to access an RDS DB
    # instance. You need to set up appropriate ingress rules for the
    # security entity IDs provided to allow access to the Amazon RDS
    # instance. Specify a [`SubnetId`, `SecurityGroupIds`] pair for a
    # VPC-based RDS DB instance.
    #
    # SelectSqlQuery - A query that is used to retrieve the observation data
    # for the `Datasource`.
    #
    # S3StagingLocation - The Amazon S3 location for staging Amazon RDS
    # data. The data retrieved from Amazon RDS using `SelectSqlQuery` is
    # stored in this location.
    #
    # DataSchemaUri - The Amazon S3 location of the `DataSchema`.
    #
    # DataSchema - A JSON string representing the schema. This is not
    # required if `DataSchemaUri` is specified.
    #
    # DataRearrangement - A JSON string that represents the splitting and
    # rearrangement requirements for the `Datasource`.
    #
    # Sample - `"{\"splitting\":{\"percentBegin\":10,\"percentEnd\":60}}"`
    member rds_data : AWS::MachineLearning::RDSDataSpec, "RDSData", required: true

    # **Required.**
    # The role that Amazon ML assumes on behalf of the user to create and
    # activate a data pipeline in the user's account and copy data using the
    # `SelectSqlQuery` query from Amazon RDS to Amazon S3.
    member role_arn : ::String, "RoleARN", required: true

    # The compute statistics for a `DataSource`. The statistics are
    # generated from the observation data referenced by a `DataSource`.
    # Amazon ML uses the statistics internally during `MLModel` training.
    # This parameter must be set to `true` if the DataSource needs to be
    # used for `MLModel` training.
    member compute_statistics : ::Bool, "ComputeStatistics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source_id="
      @data_source_id.inspect(io)
      io << ", data_source_name="
      @data_source_name.inspect(io)
      io << ", rds_data="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", compute_statistics="
      @compute_statistics.inspect(io)
      io << ">"
    end
  end

  # Represents the output of a `CreateDataSourceFromRDS` operation, and is
  # an acknowledgement that Amazon ML received the request.
  #
  # The `CreateDataSourceFromRDS`> operation is asynchronous. You can poll
  # for updates by using the `GetBatchPrediction` operation and checking the
  # `Status` parameter. You can inspect the `Message` when `Status` shows up
  # as `FAILED`. You can also check the progress of the copy operation by
  # going to the `DataPipeline` console and looking up the pipeline using
  # the `pipelineId` from the describe call.
  class CreateDataSourceFromRDSResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the datasource. This value
    # should be identical to the value of the `DataSourceID` in the request.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  class CreateDataSourceFromRedshiftRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `DataSource`.
    member data_source_id : ::String, "DataSourceId", required: true

    # A user-supplied name or description of the `DataSource`.
    member data_source_name : ::String, "DataSourceName"

    # **Required.**
    # The data specification of an Amazon Redshift `DataSource`:
    #
    # - DatabaseInformation - `DatabaseName` - The name of the Amazon
    #   Redshift database.
    # - `ClusterIdentifier` - The unique ID for the Amazon Redshift cluster.
    #
    # DatabaseCredentials - The AWS Identity and Access Management (IAM)
    # credentials that are used to connect to the Amazon Redshift database.
    #
    # SelectSqlQuery - The query that is used to retrieve the observation
    # data for the 			`Datasource`.
    #
    # S3StagingLocation - The Amazon Simple Storage Service (Amazon S3)
    # location for staging Amazon Redshift data. The data retrieved from
    # Amazon Redshift using the `SelectSqlQuery` query is stored in this
    # location.
    #
    # DataSchemaUri - The Amazon S3 location of the `DataSchema`.
    #
    # DataSchema - A JSON string representing the schema. This is not
    # required if `DataSchemaUri` is specified.
    #
    # DataRearrangement - A JSON string that represents the splitting and
    # rearrangement requirements for the `DataSource`.
    #
    # Sample - `"{\"splitting\":{\"percentBegin\":10,\"percentEnd\":60}}"`
    member data_spec : AWS::MachineLearning::RedshiftDataSpec, "DataSpec", required: true

    # **Required.**
    # A fully specified role Amazon Resource Name (ARN). Amazon ML assumes
    # the role on behalf of the user to create the following:
    #
    # - A security group to allow Amazon ML to execute the `SelectSqlQuery`
    #   query on an Amazon Redshift cluster
    # - An Amazon S3 bucket policy to grant Amazon ML read/write permissions
    #   on the `S3StagingLocation`
    member role_arn : ::String, "RoleARN", required: true

    # The compute statistics for a `DataSource`. The statistics are
    # generated from the observation data referenced by a `DataSource`.
    # Amazon ML uses the statistics internally during `MLModel` training.
    # This parameter must be set to `true` if the `DataSource` needs to be
    # used for `MLModel` training.
    member compute_statistics : ::Bool, "ComputeStatistics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source_id="
      @data_source_id.inspect(io)
      io << ", data_source_name="
      @data_source_name.inspect(io)
      io << ", data_spec="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", compute_statistics="
      @compute_statistics.inspect(io)
      io << ">"
    end
  end

  # Represents the output of a `CreateDataSourceFromRedshift` operation, and
  # is an acknowledgement that Amazon ML received the request.
  #
  # The `CreateDataSourceFromRedshift` operation is asynchronous. You can
  # poll for updates by using the `GetBatchPrediction` operation and
  # checking the `Status` parameter.
  class CreateDataSourceFromRedshiftResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the datasource. This value
    # should be identical to the value of the `DataSourceID` in the request.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  class CreateDataSourceFromS3Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied identifier that uniquely identifies the `DataSource`.
    member data_source_id : ::String, "DataSourceId", required: true

    # A user-supplied name or description of the `DataSource`.
    member data_source_name : ::String, "DataSourceName"

    # **Required.**
    # The data specification of a `DataSource`:
    #
    # - DataLocationS3 - The Amazon S3 location of the observation data.
    # - DataSchemaLocationS3 - The Amazon S3 location of the `DataSchema`.
    # - DataSchema - A JSON string representing the schema. This is not
    #   required if `DataSchemaUri` is specified.
    # - DataRearrangement - A JSON string that represents the splitting and
    #   rearrangement requirements for the `Datasource`. Sample -
    #   `"{\"splitting\":{\"percentBegin\":10,\"percentEnd\":60}}"`
    member data_spec : AWS::MachineLearning::S3DataSpec, "DataSpec", required: true

    # The compute statistics for a `DataSource`. The statistics are
    # generated from the observation data referenced by a `DataSource`.
    # Amazon ML uses the statistics internally during `MLModel` training.
    # This parameter must be set to `true` if the DataSource needs to be
    # used for `MLModel` training.
    member compute_statistics : ::Bool, "ComputeStatistics"

    define_shape_methods
  end

  # Represents the output of a `CreateDataSourceFromS3` operation, and is an
  # acknowledgement that Amazon ML received the request.
  #
  # The `CreateDataSourceFromS3` operation is asynchronous. You can poll for
  # updates by using the `GetBatchPrediction` operation and checking the
  # `Status` parameter.
  class CreateDataSourceFromS3Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `DataSource`. This
    # value should be identical to the value of the `DataSourceID` in the
    # request.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  class CreateEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `Evaluation`.
    member evaluation_id : ::String, "EvaluationId", required: true

    # A user-supplied name or description of the `Evaluation`.
    member evaluation_name : ::String, "EvaluationName"

    # **Required.**
    # The ID of the `MLModel` to evaluate.
    #
    # The schema used in creating the `MLModel` must match the schema of the
    # `DataSource` used in the `Evaluation`.
    member ml_model_id : ::String, "MLModelId", required: true

    # **Required.**
    # The ID of the `DataSource` for the evaluation. The schema of the
    # `DataSource` must match the schema used to create the `MLModel`.
    member evaluation_data_source_id : ::String, "EvaluationDataSourceId", required: true

    define_shape_methods
  end

  # Represents the output of a `CreateEvaluation` operation, and is an
  # acknowledgement that Amazon ML received the request.
  #
  # `CreateEvaluation` operation is asynchronous. You can poll for status
  # updates by using the `GetEvcaluation` operation and checking the
  # `Status` parameter.
  class CreateEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user-supplied ID that uniquely identifies the `Evaluation`. This
    # value should be identical to the value of the `EvaluationId` in the
    # request.
    member evaluation_id : ::String, "EvaluationId"

    define_shape_methods
  end

  class CreateMLModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `MLModel`.
    member ml_model_id : ::String, "MLModelId", required: true

    # A user-supplied name or description of the `MLModel`.
    member ml_model_name : ::String, "MLModelName"

    # **Required.**
    # The category of supervised learning that this `MLModel` will address.
    # Choose from the following types:
    #
    # - Choose `REGRESSION` if the `MLModel` will be used to predict a
    #   numeric value.
    # - Choose `BINARY` if the `MLModel` result has two possible values.
    # - Choose `MULTICLASS` if the `MLModel` result has a limited number of
    #   values.
    #
    # For more information, see the [Amazon Machine Learning Developer
    # Guide](https://docs.aws.amazon.com/machine-learning/latest/dg).
    member ml_model_type : (AWS::MachineLearning::MLModelType | ::String), "MLModelType", converter: AWS::MachineLearning::Converters::MLModelType, required: true

    # A list of the training parameters in the `MLModel`. The list is
    # implemented as a map of key-value pairs.
    #
    # The following is the current set of training parameters:
    #
    # - `sgd.maxMLModelSizeInBytes` - The maximum allowed size of the model.
    #   Depending on the input data, the size of the model might affect its
    #   performance. The value is an integer that ranges from `100000` to
    #   `2147483648`. The default value is `33554432`.
    # - `sgd.maxPasses` - The number of times that the training process
    #   traverses the observations to build the `MLModel`. The value is an
    #   integer that ranges from `1` to `10000`. The default value is `10`.
    # - `sgd.shuffleType` - Whether Amazon ML shuffles the training data.
    #   Shuffling the data improves a model's ability to find the optimal
    #   solution for a variety of data types. The valid values are `auto`
    #   and `none`. The default value is `none`. We strongly recommend that
    #   you shuffle your data.
    # - `sgd.l1RegularizationAmount` - The coefficient regularization L1
    #   norm. It controls overfitting the data by penalizing large
    #   coefficients. This tends to drive coefficients to zero, resulting in
    #   a sparse feature set. If you use this parameter, start by specifying
    #   a small value, such as `1.0E-08`. The value is a double that ranges
    #   from `0` to `MAX_DOUBLE`. The default is to not use L1
    #   normalization. This parameter can't be used when `L2` is specified.
    #   Use this parameter sparingly.
    # - `sgd.l2RegularizationAmount` - The coefficient regularization L2
    #   norm. It controls overfitting the data by penalizing large
    #   coefficients. This tends to drive coefficients to small, nonzero
    #   values. If you use this parameter, start by specifying a small
    #   value, such as `1.0E-08`. The value is a double that ranges from `0`
    #   to `MAX_DOUBLE`. The default is to not use L2 normalization. This
    #   parameter can't be used when `L1` is specified. Use this parameter
    #   sparingly.
    member parameters : ::Hash(::String, ::String), "Parameters"

    # **Required.**
    # The `DataSource` that points to the training data.
    member training_data_source_id : ::String, "TrainingDataSourceId", required: true

    # The data recipe for creating the `MLModel`. You must specify either
    # the recipe or its URI. If you don't specify a recipe or its URI,
    # Amazon ML creates a default.
    member recipe : ::String, "Recipe"

    # The Amazon Simple Storage Service (Amazon S3) location and file name
    # that contains the `MLModel` recipe. You must specify either the recipe
    # or its URI. If you don't specify a recipe or its URI, Amazon ML
    # creates a default.
    member recipe_uri : ::String, "RecipeUri"

    define_shape_methods
  end

  # Represents the output of a `CreateMLModel` operation, and is an
  # acknowledgement that Amazon ML received the request.
  #
  # The `CreateMLModel` operation is asynchronous. You can poll for status
  # updates by using the `GetMLModel` operation and checking the `Status`
  # parameter.
  class CreateMLModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `MLModel`. This value
    # should be identical to the value of the `MLModelId` in the request.
    member ml_model_id : ::String, "MLModelId"

    define_shape_methods
  end

  class CreateRealtimeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `MLModel` during creation.
    member ml_model_id : ::String, "MLModelId", required: true

    define_shape_methods
  end

  # Represents the output of an `CreateRealtimeEndpoint` operation.
  #
  # The result contains the `MLModelId` and the endpoint information for the
  # `MLModel`.
  #
  # **Note:** The endpoint information includes the URI of the `MLModel`;
  # that is, the location to send online prediction requests for the
  # specified `MLModel`.
  class CreateRealtimeEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `MLModel`. This value
    # should be identical to the value of the `MLModelId` in the request.
    member ml_model_id : ::String, "MLModelId"

    # The endpoint information of the `MLModel`
    member realtime_endpoint_info : AWS::MachineLearning::RealtimeEndpointInfo, "RealtimeEndpointInfo"

    define_shape_methods
  end

  # Represents the output of the `GetDataSource` operation.
  #
  # The content consists of the detailed metadata and data file information
  # and the current status of the `DataSource`.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that is assigned to the `DataSource` during creation.
    member data_source_id : ::String, "DataSourceId"

    # The location and name of the data in Amazon Simple Storage Service
    # (Amazon S3) that is used by a `DataSource`.
    member data_location_s3 : ::String, "DataLocationS3"

    # A JSON string that represents the splitting and rearrangement
    # requirement used when this `DataSource` was created.
    member data_rearrangement : ::String, "DataRearrangement"

    # The AWS user account from which the `DataSource` was created. The
    # account type can be either an AWS root account or an AWS Identity and
    # Access Management (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `DataSource` was created. The time is expressed in
    # epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `BatchPrediction`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total number of observations contained in the data files that the
    # `DataSource` references.
    member data_size_in_bytes : ::Int64, "DataSizeInBytes"

    # The number of data files referenced by the `DataSource`.
    member number_of_files : ::Int64, "NumberOfFiles"

    # A user-supplied name or description of the `DataSource`.
    member name : ::String, "Name"

    # The current status of the `DataSource`. This element can have one of
    # the following values:
    #
    # - PENDING - Amazon Machine Learning (Amazon ML) submitted a request to
    #   create a `DataSource`.
    # - INPROGRESS - The creation process is underway.
    # - FAILED - The request to create a `DataSource` did not run to
    #   completion. It is not usable.
    # - COMPLETED - The creation process completed successfully.
    # - DELETED - The `DataSource` is marked as deleted. It is not usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    # A description of the most recent details about creating the
    # `DataSource`.
    member message : ::String, "Message"

    member redshift_metadata : AWS::MachineLearning::RedshiftMetadata, "RedshiftMetadata"

    member rds_metadata : AWS::MachineLearning::RDSMetadata, "RDSMetadata"

    member role_arn : ::String, "RoleARN"

    # The parameter is `true` if statistics need to be generated from the
    # observation data.
    member compute_statistics : ::Bool, "ComputeStatistics", default: false

    member compute_time : ::Int64, "ComputeTime"

    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A list of the variables to use in searching or filtering `DataSource`.
  #
  # - `CreatedAt` - Sets the search criteria to `DataSource` creation date.
  # - `Status` - Sets the search criteria to `DataSource` status.
  # - `Name` - Sets the search criteria to the contents of `DataSource`
  #   `Name`.
  # - `DataUri` - Sets the search criteria to the URI of data files used to
  #   create the `DataSource`. The URI can identify either a file or an
  #   Amazon Simple Storage Service (Amazon S3) bucket or directory.
  # - `IAMUser` - Sets the search criteria to the user account that invoked
  #   the `DataSource` creation.
  #
  # **Note:** The variable names should match the variable names in the
  # `DataSource`.
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::DataSourceFilterVariable, DataSourceFilterVariable,
    {CreatedAt, "CreatedAt", ""},
    {LastUpdatedAt, "LastUpdatedAt", ""},
    {Status, "Status", ""},
    {Name, "Name", ""},
    {DataUri, "DataLocationS3", ""},
    {IamUser, "IAMUser", ""},
  )

  class DeleteBatchPredictionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `BatchPrediction`.
    member batch_prediction_id : ::String, "BatchPredictionId", required: true

    define_shape_methods
  end

  # Represents the output of a `DeleteBatchPrediction` operation.
  #
  # You can use the `GetBatchPrediction` operation and check the value of
  # the `Status` parameter to see whether a `BatchPrediction` is marked as
  # `DELETED`.
  class DeleteBatchPredictionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `BatchPrediction`.
    # This value should be identical to the value of the `BatchPredictionID`
    # in the request.
    member batch_prediction_id : ::String, "BatchPredictionId"

    define_shape_methods
  end

  class DeleteDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `DataSource`.
    member data_source_id : ::String, "DataSourceId", required: true

    define_shape_methods
  end

  # Represents the output of a `DeleteDataSource` operation.
  class DeleteDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `DataSource`. This
    # value should be identical to the value of the `DataSourceID` in the
    # request.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  class DeleteEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `Evaluation` to
    # delete.
    member evaluation_id : ::String, "EvaluationId", required: true

    define_shape_methods
  end

  # Represents the output of a `DeleteEvaluation` operation. The output
  # indicates that Amazon Machine Learning (Amazon ML) received the request.
  #
  # You can use the `GetEvaluation` operation and check the value of the
  # `Status` parameter to see whether an `Evaluation` is marked as
  # `DELETED`.
  class DeleteEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `Evaluation`. This
    # value should be identical to the value of the `EvaluationId` in the
    # request.
    member evaluation_id : ::String, "EvaluationId"

    define_shape_methods
  end

  class DeleteMLModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-supplied ID that uniquely identifies the `MLModel`.
    member ml_model_id : ::String, "MLModelId", required: true

    define_shape_methods
  end

  # Represents the output of a `DeleteMLModel` operation.
  #
  # You can use the `GetMLModel` operation and check the value of the
  # `Status` parameter to see whether an `MLModel` is marked as `DELETED`.
  class DeleteMLModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `MLModel`. This value
    # should be identical to the value of the `MLModelID` in the request.
    member ml_model_id : ::String, "MLModelId"

    define_shape_methods
  end

  class DeleteRealtimeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `MLModel` during creation.
    member ml_model_id : ::String, "MLModelId", required: true

    define_shape_methods
  end

  # Represents the output of an `DeleteRealtimeEndpoint` operation.
  #
  # The result contains the `MLModelId` and the endpoint information for the
  # `MLModel`.
  class DeleteRealtimeEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-supplied ID that uniquely identifies the `MLModel`. This value
    # should be identical to the value of the `MLModelId` in the request.
    member ml_model_id : ::String, "MLModelId"

    # The endpoint information of the `MLModel`
    member realtime_endpoint_info : AWS::MachineLearning::RealtimeEndpointInfo, "RealtimeEndpointInfo"

    define_shape_methods
  end

  class DeleteTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more tags to delete.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    # **Required.**
    # The ID of the tagged ML object. For example, `exampleModelId`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The type of the tagged ML object.
    member resource_type : (AWS::MachineLearning::TaggableResourceType | ::String), "ResourceType", converter: AWS::MachineLearning::Converters::TaggableResourceType, required: true

    define_shape_methods
  end

  # Amazon ML returns the following elements.
  class DeleteTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the ML object from which tags were deleted.
    member resource_id : ::String, "ResourceId"

    # The type of the ML object from which tags were deleted.
    member resource_type : (AWS::MachineLearning::TaggableResourceType | ::String), "ResourceType", converter: AWS::MachineLearning::Converters::TaggableResourceType

    define_shape_methods
  end

  class DescribeBatchPredictionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use one of the following variables to filter a list of
    # `BatchPrediction`:
    #
    # - `CreatedAt` - Sets the search criteria to the `BatchPrediction`
    #   creation date.
    # - `Status` - Sets the search criteria to the `BatchPrediction` status.
    # - `Name` - Sets the search criteria to the contents of the
    #   `BatchPrediction` `Name`.
    # - `IAMUser` - Sets the search criteria to the user account that
    #   invoked the `BatchPrediction` creation.
    # - `MLModelId` - Sets the search criteria to the `MLModel` used in the
    #   `BatchPrediction`.
    # - `DataSourceId` - Sets the search criteria to the `DataSource` used
    #   in the `BatchPrediction`.
    # - `DataURI` - Sets the search criteria to the data file(s) used in the
    #   `BatchPrediction`. The URL can identify either a file or an Amazon
    #   Simple Storage Solution (Amazon S3) bucket or directory.
    member filter_variable : (AWS::MachineLearning::BatchPredictionFilterVariable | ::String), "FilterVariable", converter: AWS::MachineLearning::Converters::BatchPredictionFilterVariable

    # The equal to operator. The `BatchPrediction` results will have
    # `FilterVariable` values that exactly match the value specified with
    # `EQ`.
    member eq : ::String, "EQ"

    # The greater than operator. The `BatchPrediction` results will have
    # `FilterVariable` values that are greater than the value specified with
    # `GT`.
    member gt : ::String, "GT"

    # The less than operator. The `BatchPrediction` results will have
    # `FilterVariable` values that are less than the value specified with
    # `LT`.
    member lt : ::String, "LT"

    # The greater than or equal to operator. The `BatchPrediction` results
    # will have `FilterVariable` values that are greater than or equal to
    # the value specified with `GE`.
    member ge : ::String, "GE"

    # The less than or equal to operator. The `BatchPrediction` results will
    # have `FilterVariable` values that are less than or equal to the value
    # specified with `LE`.
    member le : ::String, "LE"

    # The not equal to operator. The `BatchPrediction` results will have
    # `FilterVariable` values not equal to the value specified with `NE`.
    member ne : ::String, "NE"

    # A string that is found at the beginning of a variable, such as `Name`
    # or `Id`.
    #
    # For example, a `Batch Prediction` operation could have the `Name`
    # `2014-09-09-HolidayGiftMailer`. To search for this `BatchPrediction`,
    # select `Name` for the `FilterVariable` and any of the following
    # strings for the `Prefix`:
    #
    # - 2014-09
    # - 2014-09-09
    # - 2014-09-09-Holiday
    member prefix : ::String, "Prefix"

    # A two-value parameter that determines the sequence of the resulting
    # list of `MLModel`s.
    #
    # - `asc` - Arranges the list in ascending order (A-Z, 0-9).
    # - `dsc` - Arranges the list in descending order (Z-A, 9-0).
    #
    # Results are sorted by `FilterVariable`.
    member sort_order : (AWS::MachineLearning::SortOrder | ::String), "SortOrder", converter: AWS::MachineLearning::Converters::SortOrder

    # An ID of the page in the paginated results.
    member next_token : ::String, "NextToken"

    # The number of pages of information to include in the result. The range
    # of acceptable values is `1` through `100`. The default value is `100`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Represents the output of a `DescribeBatchPredictions` operation. The
  # content is essentially a list of `BatchPrediction`s.
  class DescribeBatchPredictionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `BatchPrediction` objects that meet the search criteria.
    member results : ::Array(AWS::MachineLearning::BatchPrediction), "Results"

    # The ID of the next page in the paginated results that indicates at
    # least one more page follows.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use one of the following variables to filter a list of `DataSource`:
    #
    # - `CreatedAt` - Sets the search criteria to `DataSource` creation
    #   dates.
    # - `Status` - Sets the search criteria to `DataSource` statuses.
    # - `Name` - Sets the search criteria to the contents of `DataSource`
    #   `Name`.
    # - `DataUri` - Sets the search criteria to the URI of data files used
    #   to create the `DataSource`. The URI can identify either a file or an
    #   Amazon Simple Storage Service (Amazon S3) bucket or directory.
    # - `IAMUser` - Sets the search criteria to the user account that
    #   invoked the `DataSource` creation.
    member filter_variable : (AWS::MachineLearning::DataSourceFilterVariable | ::String), "FilterVariable", converter: AWS::MachineLearning::Converters::DataSourceFilterVariable

    # The equal to operator. The `DataSource` results will have
    # `FilterVariable` values that exactly match the value specified with
    # `EQ`.
    member eq : ::String, "EQ"

    # The greater than operator. The `DataSource` results will have
    # `FilterVariable` values that are greater than the value specified with
    # `GT`.
    member gt : ::String, "GT"

    # The less than operator. The `DataSource` results will have
    # `FilterVariable` values that are less than the value specified with
    # `LT`.
    member lt : ::String, "LT"

    # The greater than or equal to operator. The `DataSource` results will
    # have `FilterVariable` values that are greater than or equal to the
    # value specified with `GE`.
    member ge : ::String, "GE"

    # The less than or equal to operator. The `DataSource` results will have
    # `FilterVariable` values that are less than or equal to the value
    # specified with `LE`.
    member le : ::String, "LE"

    # The not equal to operator. The `DataSource` results will have
    # `FilterVariable` values not equal to the value specified with `NE`.
    member ne : ::String, "NE"

    # A string that is found at the beginning of a variable, such as `Name`
    # or `Id`.
    #
    # For example, a `DataSource` could have the `Name`
    # `2014-09-09-HolidayGiftMailer`. To search for this `DataSource`,
    # select `Name` for the `FilterVariable` and any of the following
    # strings for the `Prefix`:
    #
    # - 2014-09
    # - 2014-09-09
    # - 2014-09-09-Holiday
    member prefix : ::String, "Prefix"

    # A two-value parameter that determines the sequence of the resulting
    # list of `DataSource`.
    #
    # - `asc` - Arranges the list in ascending order (A-Z, 0-9).
    # - `dsc` - Arranges the list in descending order (Z-A, 9-0).
    #
    # Results are sorted by `FilterVariable`.
    member sort_order : (AWS::MachineLearning::SortOrder | ::String), "SortOrder", converter: AWS::MachineLearning::Converters::SortOrder

    # The ID of the page in the paginated results.
    member next_token : ::String, "NextToken"

    # The maximum number of `DataSource` to include in the result.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Represents the query results from a DescribeDataSources operation. The
  # content is essentially a list of `DataSource`.
  class DescribeDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `DataSource` that meet the search criteria.
    member results : ::Array(AWS::MachineLearning::DataSource), "Results"

    # An ID of the next page in the paginated results that indicates at
    # least one more page follows.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeEvaluationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use one of the following variable to filter a list of `Evaluation`
    # objects:
    #
    # - `CreatedAt` - Sets the search criteria to the `Evaluation` creation
    #   date.
    # - `Status` - Sets the search criteria to the `Evaluation` status.
    # - `Name` - Sets the search criteria to the contents of `Evaluation`
    #   `Name`.
    # - `IAMUser` - Sets the search criteria to the user account that
    #   invoked an `Evaluation`.
    # - `MLModelId` - Sets the search criteria to the `MLModel` that was
    #   evaluated.
    # - `DataSourceId` - Sets the search criteria to the `DataSource` used
    #   in `Evaluation`.
    # - `DataUri` - Sets the search criteria to the data file(s) used in
    #   `Evaluation`. The URL can identify either a file or an Amazon Simple
    #   Storage Solution (Amazon S3) bucket or directory.
    member filter_variable : (AWS::MachineLearning::EvaluationFilterVariable | ::String), "FilterVariable", converter: AWS::MachineLearning::Converters::EvaluationFilterVariable

    # The equal to operator. The `Evaluation` results will have
    # `FilterVariable` values that exactly match the value specified with
    # `EQ`.
    member eq : ::String, "EQ"

    # The greater than operator. The `Evaluation` results will have
    # `FilterVariable` values that are greater than the value specified with
    # `GT`.
    member gt : ::String, "GT"

    # The less than operator. The `Evaluation` results will have
    # `FilterVariable` values that are less than the value specified with
    # `LT`.
    member lt : ::String, "LT"

    # The greater than or equal to operator. The `Evaluation` results will
    # have `FilterVariable` values that are greater than or equal to the
    # value specified with `GE`.
    member ge : ::String, "GE"

    # The less than or equal to operator. The `Evaluation` results will have
    # `FilterVariable` values that are less than or equal to the value
    # specified with `LE`.
    member le : ::String, "LE"

    # The not equal to operator. The `Evaluation` results will have
    # `FilterVariable` values not equal to the value specified with `NE`.
    member ne : ::String, "NE"

    # A string that is found at the beginning of a variable, such as `Name`
    # or `Id`.
    #
    # For example, an `Evaluation` could have the `Name`
    # `2014-09-09-HolidayGiftMailer`. To search for this `Evaluation`,
    # select `Name` for the `FilterVariable` and any of the following
    # strings for the `Prefix`:
    #
    # - 2014-09
    # - 2014-09-09
    # - 2014-09-09-Holiday
    member prefix : ::String, "Prefix"

    # A two-value parameter that determines the sequence of the resulting
    # list of `Evaluation`.
    #
    # - `asc` - Arranges the list in ascending order (A-Z, 0-9).
    # - `dsc` - Arranges the list in descending order (Z-A, 9-0).
    #
    # Results are sorted by `FilterVariable`.
    member sort_order : (AWS::MachineLearning::SortOrder | ::String), "SortOrder", converter: AWS::MachineLearning::Converters::SortOrder

    # The ID of the page in the paginated results.
    member next_token : ::String, "NextToken"

    # The maximum number of `Evaluation` to include in the result.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Represents the query results from a `DescribeEvaluations` operation. The
  # content is essentially a list of `Evaluation`.
  class DescribeEvaluationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `Evaluation` that meet the search criteria.
    member results : ::Array(AWS::MachineLearning::Evaluation), "Results"

    # The ID of the next page in the paginated results that indicates at
    # least one more page follows.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMLModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use one of the following variables to filter a list of `MLModel`:
    #
    # - `CreatedAt` - Sets the search criteria to `MLModel` creation date.
    # - `Status` - Sets the search criteria to `MLModel` status.
    # - `Name` - Sets the search criteria to the contents of `MLModel`
    #   `Name`.
    # - `IAMUser` - Sets the search criteria to the user account that
    #   invoked the `MLModel` creation.
    # - `TrainingDataSourceId` - Sets the search criteria to the
    #   `DataSource` used to train one or more `MLModel`.
    # - `RealtimeEndpointStatus` - Sets the search criteria to the `MLModel`
    #   real-time endpoint status.
    # - `MLModelType` - Sets the search criteria to `MLModel` type: binary,
    #   regression, or multi-class.
    # - `Algorithm` - Sets the search criteria to the algorithm that the
    #   `MLModel` uses.
    # - `TrainingDataURI` - Sets the search criteria to the data file(s)
    #   used in training a `MLModel`. The URL can identify either a file or
    #   an Amazon Simple Storage Service (Amazon S3) bucket or directory.
    member filter_variable : (AWS::MachineLearning::MLModelFilterVariable | ::String), "FilterVariable", converter: AWS::MachineLearning::Converters::MLModelFilterVariable

    # The equal to operator. The `MLModel` results will have
    # `FilterVariable` values that exactly match the value specified with
    # `EQ`.
    member eq : ::String, "EQ"

    # The greater than operator. The `MLModel` results will have
    # `FilterVariable` values that are greater than the value specified with
    # `GT`.
    member gt : ::String, "GT"

    # The less than operator. The `MLModel` results will have
    # `FilterVariable` values that are less than the value specified with
    # `LT`.
    member lt : ::String, "LT"

    # The greater than or equal to operator. The `MLModel` results will have
    # `FilterVariable` values that are greater than or equal to the value
    # specified with `GE`.
    member ge : ::String, "GE"

    # The less than or equal to operator. The `MLModel` results will have
    # `FilterVariable` values that are less than or equal to the value
    # specified with `LE`.
    member le : ::String, "LE"

    # The not equal to operator. The `MLModel` results will have
    # `FilterVariable` values not equal to the value specified with `NE`.
    member ne : ::String, "NE"

    # A string that is found at the beginning of a variable, such as `Name`
    # or `Id`.
    #
    # For example, an `MLModel` could have the `Name`
    # `2014-09-09-HolidayGiftMailer`. To search for this `MLModel`, select
    # `Name` for the `FilterVariable` and any of the following strings for
    # the `Prefix`:
    #
    # - 2014-09
    # - 2014-09-09
    # - 2014-09-09-Holiday
    member prefix : ::String, "Prefix"

    # A two-value parameter that determines the sequence of the resulting
    # list of `MLModel`.
    #
    # - `asc` - Arranges the list in ascending order (A-Z, 0-9).
    # - `dsc` - Arranges the list in descending order (Z-A, 9-0).
    #
    # Results are sorted by `FilterVariable`.
    member sort_order : (AWS::MachineLearning::SortOrder | ::String), "SortOrder", converter: AWS::MachineLearning::Converters::SortOrder

    # The ID of the page in the paginated results.
    member next_token : ::String, "NextToken"

    # The number of pages of information to include in the result. The range
    # of acceptable values is `1` through `100`. The default value is `100`.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  # Represents the output of a `DescribeMLModels` operation. The content is
  # essentially a list of `MLModel`.
  class DescribeMLModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `MLModel` that meet the search criteria.
    member results : ::Array(AWS::MachineLearning::MLModel), "Results"

    # The ID of the next page in the paginated results that indicates at
    # least one more page follows.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the ML object. For example, `exampleModelId`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The type of the ML object.
    member resource_type : (AWS::MachineLearning::TaggableResourceType | ::String), "ResourceType", converter: AWS::MachineLearning::Converters::TaggableResourceType, required: true

    define_shape_methods
  end

  # Amazon ML returns the following elements.
  class DescribeTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the tagged ML object.
    member resource_id : ::String, "ResourceId"

    # The type of the tagged ML object.
    member resource_type : (AWS::MachineLearning::TaggableResourceType | ::String), "ResourceType", converter: AWS::MachineLearning::Converters::TaggableResourceType

    # A list of tags associated with the ML object.
    member tags : ::Array(AWS::MachineLearning::Tag), "Tags"

    define_shape_methods
  end

  # Contains the key values of `DetailsMap`:
  #
  # - `PredictiveModelType` - Indicates the type of the `MLModel`.
  # - `Algorithm` - Indicates the algorithm that was used for the `MLModel`.
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::DetailsAttributes, DetailsAttributes,
    {PredictiveModelType, "PredictiveModelType", ""},
    {Algorithm, "Algorithm", ""},
  )

  # Object status with the following possible values:
  #
  # - `PENDING`
  # - `INPROGRESS`
  # - `FAILED`
  # - `COMPLETED`
  # - `DELETED`
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::EntityStatus, EntityStatus,
    {Pending, "PENDING", ""},
    {Inprogress, "INPROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {Deleted, "DELETED", ""},
  )

  # Represents the output of `GetEvaluation` operation.
  #
  # The content consists of the detailed metadata and data file information
  # and the current status of the `Evaluation`.
  class Evaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that is assigned to the `Evaluation` at creation.
    member evaluation_id : ::String, "EvaluationId"

    # The ID of the `MLModel` that is the focus of the evaluation.
    member ml_model_id : ::String, "MLModelId"

    # The ID of the `DataSource` that is used to evaluate the `MLModel`.
    member evaluation_data_source_id : ::String, "EvaluationDataSourceId"

    # The location and name of the data in Amazon Simple Storage Server
    # (Amazon S3) that is used in the evaluation.
    member input_data_location_s3 : ::String, "InputDataLocationS3"

    # The AWS user account that invoked the evaluation. The account type can
    # be either an AWS root account or an AWS Identity and Access Management
    # (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `Evaluation` was created. The time is expressed in
    # epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `Evaluation`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A user-supplied name or description of the `Evaluation`.
    member name : ::String, "Name"

    # The status of the evaluation. This element can have one of the
    # following values:
    #
    # - `PENDING` - Amazon Machine Learning (Amazon ML) submitted a request
    #   to evaluate an `MLModel`.
    # - `INPROGRESS` - The evaluation is underway.
    # - `FAILED` - The request to evaluate an `MLModel` did not run to
    #   completion. It is not usable.
    # - `COMPLETED` - The evaluation process completed successfully.
    # - `DELETED` - The `Evaluation` is marked as deleted. It is not usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    # Measurements of how well the `MLModel` performed, using observations
    # referenced by the `DataSource`. One of the following metrics is
    # returned, based on the type of the `MLModel`:
    #
    # - BinaryAUC: A binary `MLModel` uses the Area Under the Curve (AUC)
    #   technique to measure performance.
    # - RegressionRMSE: A regression `MLModel` uses the Root Mean Square
    #   Error (RMSE) technique to measure performance. RMSE measures the
    #   difference between predicted and actual values for a single
    #   variable.
    # - MulticlassAvgFScore: A multiclass `MLModel` uses the F1 score
    #   technique to measure performance.
    #
    # For more information about performance metrics, please see the [Amazon
    # Machine Learning Developer
    # Guide](https://docs.aws.amazon.com/machine-learning/latest/dg).
    member performance_metrics : AWS::MachineLearning::PerformanceMetrics, "PerformanceMetrics"

    # A description of the most recent details about evaluating the
    # `MLModel`.
    member message : ::String, "Message"

    member compute_time : ::Int64, "ComputeTime"

    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A list of the variables to use in searching or filtering `Evaluation`.
  #
  # - `CreatedAt` - Sets the search criteria to `Evaluation` creation date.
  # - `Status` - Sets the search criteria to `Evaluation` status.
  # - `Name` - Sets the search criteria to the contents of `Evaluation`
  #   `Name`.
  # - `IAMUser` - Sets the search criteria to the user account that invoked
  #   an evaluation.
  # - `MLModelId` - Sets the search criteria to the `Predictor` that was
  #   evaluated.
  # - `DataSourceId` - Sets the search criteria to the `DataSource` used in
  #   evaluation.
  # - `DataUri` - Sets the search criteria to the data file(s) used in
  #   evaluation. The URL can identify either a file or an Amazon Simple
  #   Storage Service (Amazon S3) bucket or directory.
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::EvaluationFilterVariable, EvaluationFilterVariable,
    {CreatedAt, "CreatedAt", ""},
    {LastUpdatedAt, "LastUpdatedAt", ""},
    {Status, "Status", ""},
    {Name, "Name", ""},
    {IamUser, "IAMUser", ""},
    {MlModelId, "MLModelId", ""},
    {DatasourceId, "DataSourceId", ""},
    {DataUri, "DataURI", ""},
  )

  class GetBatchPredictionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An ID assigned to the `BatchPrediction` at creation.
    member batch_prediction_id : ::String, "BatchPredictionId", required: true

    define_shape_methods
  end

  # Represents the output of a `GetBatchPrediction` operation and describes
  # a `BatchPrediction`.
  class GetBatchPredictionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ID assigned to the `BatchPrediction` at creation. This value should
    # be identical to the value of the `BatchPredictionID` in the request.
    member batch_prediction_id : ::String, "BatchPredictionId"

    # The ID of the `MLModel` that generated predictions for the
    # `BatchPrediction` request.
    member ml_model_id : ::String, "MLModelId"

    # The ID of the `DataSource` that was used to create the
    # `BatchPrediction`.
    member batch_prediction_data_source_id : ::String, "BatchPredictionDataSourceId"

    # The location of the data file or directory in Amazon Simple Storage
    # Service (Amazon S3).
    member input_data_location_s3 : ::String, "InputDataLocationS3"

    # The AWS user account that invoked the `BatchPrediction`. The account
    # type can be either an AWS root account or an AWS Identity and Access
    # Management (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time when the `BatchPrediction` was created. The time is expressed
    # in epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to `BatchPrediction`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A user-supplied name or description of the `BatchPrediction`.
    member name : ::String, "Name"

    # The status of the `BatchPrediction`, which can be one of the following
    # values:
    #
    # - `PENDING` - Amazon Machine Learning (Amazon ML) submitted a request
    #   to generate batch predictions.
    # - `INPROGRESS` - The batch predictions are in progress.
    # - `FAILED` - The request to perform a batch prediction did not run to
    #   completion. It is not usable.
    # - `COMPLETED` - The batch prediction process completed successfully.
    # - `DELETED` - The `BatchPrediction` is marked as deleted. It is not
    #   usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    # The location of an Amazon S3 bucket or directory to receive the
    # operation results.
    member output_uri : ::String, "OutputUri"

    # A link to the file that contains logs of the `CreateBatchPrediction`
    # operation.
    member log_uri : ::String, "LogUri"

    # A description of the most recent details about processing the batch
    # prediction request.
    member message : ::String, "Message"

    # The approximate CPU time in milliseconds that Amazon Machine Learning
    # spent processing the `BatchPrediction`, normalized and scaled on
    # computation resources. `ComputeTime` is only available if the
    # `BatchPrediction` is in the `COMPLETED` state.
    member compute_time : ::Int64, "ComputeTime"

    # The epoch time when Amazon Machine Learning marked the
    # `BatchPrediction` as `COMPLETED` or `FAILED`. `FinishedAt` is only
    # available when the `BatchPrediction` is in the `COMPLETED` or `FAILED`
    # state.
    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The epoch time when Amazon Machine Learning marked the
    # `BatchPrediction` as `INPROGRESS`. `StartedAt` isn't available if the
    # `BatchPrediction` is in the `PENDING` state.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of total records that Amazon Machine Learning saw while
    # processing the `BatchPrediction`.
    member total_record_count : ::Int64, "TotalRecordCount"

    # The number of invalid records that Amazon Machine Learning saw while
    # processing the `BatchPrediction`.
    member invalid_record_count : ::Int64, "InvalidRecordCount"

    define_shape_methods
  end

  class GetDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `DataSource` at creation.
    member data_source_id : ::String, "DataSourceId", required: true

    # Specifies whether the `GetDataSource` operation should return
    # `DataSourceSchema`.
    #
    # If true, `DataSourceSchema` is returned.
    #
    # If false, `DataSourceSchema` is not returned.
    member verbose : ::Bool, "Verbose"

    define_shape_methods
  end

  # Represents the output of a `GetDataSource` operation and describes a
  # `DataSource`.
  class GetDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `DataSource` at creation. This value should be
    # identical to the value of the `DataSourceId` in the request.
    member data_source_id : ::String, "DataSourceId"

    # The location of the data file or directory in Amazon Simple Storage
    # Service (Amazon S3).
    member data_location_s3 : ::String, "DataLocationS3"

    # A JSON string that represents the splitting and rearrangement
    # requirement used when this `DataSource` was created.
    member data_rearrangement : ::String, "DataRearrangement"

    # The AWS user account from which the `DataSource` was created. The
    # account type can be either an AWS root account or an AWS Identity and
    # Access Management (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `DataSource` was created. The time is expressed in
    # epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `DataSource`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The total size of observations in the data files.
    member data_size_in_bytes : ::Int64, "DataSizeInBytes"

    # The number of data files referenced by the `DataSource`.
    member number_of_files : ::Int64, "NumberOfFiles"

    # A user-supplied name or description of the `DataSource`.
    member name : ::String, "Name"

    # The current status of the `DataSource`. This element can have one of
    # the following values:
    #
    # - `PENDING` - Amazon ML submitted a request to create a `DataSource`.
    # - `INPROGRESS` - The creation process is underway.
    # - `FAILED` - The request to create a `DataSource` did not run to
    #   completion. It is not usable.
    # - `COMPLETED` - The creation process completed successfully.
    # - `DELETED` - The `DataSource` is marked as deleted. It is not usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    # A link to the file containing logs of `CreateDataSourceFrom*`
    # operations.
    member log_uri : ::String, "LogUri"

    # The user-supplied description of the most recent details about
    # creating the `DataSource`.
    member message : ::String, "Message"

    member redshift_metadata : AWS::MachineLearning::RedshiftMetadata, "RedshiftMetadata"

    member rds_metadata : AWS::MachineLearning::RDSMetadata, "RDSMetadata"

    member role_arn : ::String, "RoleARN"

    # The parameter is `true` if statistics need to be generated from the
    # observation data.
    member compute_statistics : ::Bool, "ComputeStatistics", default: false

    # The approximate CPU time in milliseconds that Amazon Machine Learning
    # spent processing the `DataSource`, normalized and scaled on
    # computation resources. `ComputeTime` is only available if the
    # `DataSource` is in the `COMPLETED` state and the `ComputeStatistics`
    # is set to true.
    member compute_time : ::Int64, "ComputeTime"

    # The epoch time when Amazon Machine Learning marked the `DataSource` as
    # `COMPLETED` or `FAILED`. `FinishedAt` is only available when the
    # `DataSource` is in the `COMPLETED` or `FAILED` state.
    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The epoch time when Amazon Machine Learning marked the `DataSource` as
    # `INPROGRESS`. `StartedAt` isn't available if the `DataSource` is in
    # the `PENDING` state.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The schema used by all of the data files of this `DataSource`.
    #
    # **Note:** This parameter is provided as part of the verbose format.
    member data_source_schema : ::String, "DataSourceSchema"

    define_shape_methods
  end

  class GetEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `Evaluation` to retrieve. The evaluation of each
    # `MLModel` is recorded and cataloged. The ID provides the means to
    # access the information.
    member evaluation_id : ::String, "EvaluationId", required: true

    define_shape_methods
  end

  # Represents the output of a `GetEvaluation` operation and describes an
  # `Evaluation`.
  class GetEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The evaluation ID which is same as the `EvaluationId` in the request.
    member evaluation_id : ::String, "EvaluationId"

    # The ID of the `MLModel` that was the focus of the evaluation.
    member ml_model_id : ::String, "MLModelId"

    # The `DataSource` used for this evaluation.
    member evaluation_data_source_id : ::String, "EvaluationDataSourceId"

    # The location of the data file or directory in Amazon Simple Storage
    # Service (Amazon S3).
    member input_data_location_s3 : ::String, "InputDataLocationS3"

    # The AWS user account that invoked the evaluation. The account type can
    # be either an AWS root account or an AWS Identity and Access Management
    # (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `Evaluation` was created. The time is expressed in
    # epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `Evaluation`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A user-supplied name or description of the `Evaluation`.
    member name : ::String, "Name"

    # The status of the evaluation. This element can have one of the
    # following values:
    #
    # - `PENDING` - Amazon Machine Language (Amazon ML) submitted a request
    #   to evaluate an `MLModel`.
    # - `INPROGRESS` - The evaluation is underway.
    # - `FAILED` - The request to evaluate an `MLModel` did not run to
    #   completion. It is not usable.
    # - `COMPLETED` - The evaluation process completed successfully.
    # - `DELETED` - The `Evaluation` is marked as deleted. It is not usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    # Measurements of how well the `MLModel` performed using observations
    # referenced by the `DataSource`. One of the following metric is
    # returned based on the type of the `MLModel`:
    #
    # - BinaryAUC: A binary `MLModel` uses the Area Under the Curve (AUC)
    #   technique to measure performance.
    # - RegressionRMSE: A regression `MLModel` uses the Root Mean Square
    #   Error (RMSE) technique to measure performance. RMSE measures the
    #   difference between predicted and actual values for a single
    #   variable.
    # - MulticlassAvgFScore: A multiclass `MLModel` uses the F1 score
    #   technique to measure performance.
    #
    # For more information about performance metrics, please see the [Amazon
    # Machine Learning Developer
    # Guide](https://docs.aws.amazon.com/machine-learning/latest/dg).
    member performance_metrics : AWS::MachineLearning::PerformanceMetrics, "PerformanceMetrics"

    # A link to the file that contains logs of the `CreateEvaluation`
    # operation.
    member log_uri : ::String, "LogUri"

    # A description of the most recent details about evaluating the
    # `MLModel`.
    member message : ::String, "Message"

    # The approximate CPU time in milliseconds that Amazon Machine Learning
    # spent processing the `Evaluation`, normalized and scaled on
    # computation resources. `ComputeTime` is only available if the
    # `Evaluation` is in the `COMPLETED` state.
    member compute_time : ::Int64, "ComputeTime"

    # The epoch time when Amazon Machine Learning marked the `Evaluation` as
    # `COMPLETED` or `FAILED`. `FinishedAt` is only available when the
    # `Evaluation` is in the `COMPLETED` or `FAILED` state.
    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The epoch time when Amazon Machine Learning marked the `Evaluation` as
    # `INPROGRESS`. `StartedAt` isn't available if the `Evaluation` is in
    # the `PENDING` state.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetMLModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `MLModel` at creation.
    member ml_model_id : ::String, "MLModelId", required: true

    # Specifies whether the `GetMLModel` operation should return `Recipe`.
    #
    # If true, `Recipe` is returned.
    #
    # If false, `Recipe` is not returned.
    member verbose : ::Bool, "Verbose"

    define_shape_methods
  end

  # Represents the output of a `GetMLModel` operation, and provides detailed
  # information about a `MLModel`.
  class GetMLModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MLModel ID, which is same as the `MLModelId` in the request.
    member ml_model_id : ::String, "MLModelId"

    # The ID of the training `DataSource`.
    member training_data_source_id : ::String, "TrainingDataSourceId"

    # The AWS user account from which the `MLModel` was created. The account
    # type can be either an AWS root account or an AWS Identity and Access
    # Management (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `MLModel` was created. The time is expressed in
    # epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `MLModel`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A user-supplied name or description of the `MLModel`.
    member name : ::String, "Name"

    # The current status of the `MLModel`. This element can have one of the
    # following values:
    #
    # - `PENDING` - Amazon Machine Learning (Amazon ML) submitted a request
    #   to describe a `MLModel`.
    # - `INPROGRESS` - The request is processing.
    # - `FAILED` - The request did not run to completion. The ML model isn't
    #   usable.
    # - `COMPLETED` - The request completed successfully.
    # - `DELETED` - The `MLModel` is marked as deleted. It isn't usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    member size_in_bytes : ::Int64, "SizeInBytes"

    # The current endpoint of the `MLModel`
    member endpoint_info : AWS::MachineLearning::RealtimeEndpointInfo, "EndpointInfo"

    # A list of the training parameters in the `MLModel`. The list is
    # implemented as a map of key-value pairs.
    #
    # The following is the current set of training parameters:
    #
    # - `sgd.maxMLModelSizeInBytes` - The maximum allowed size of the model.
    #   Depending on the input data, the size of the model might affect its
    #   performance. The value is an integer that ranges from `100000` to
    #   `2147483648`. The default value is `33554432`.
    # - `sgd.maxPasses` - The number of times that the training process
    #   traverses the observations to build the `MLModel`. The value is an
    #   integer that ranges from `1` to `10000`. The default value is `10`.
    # - `sgd.shuffleType` - Whether Amazon ML shuffles the training data.
    #   Shuffling data improves a model's ability to find the optimal
    #   solution for a variety of data types. The valid values are `auto`
    #   and `none`. The default value is `none`. We strongly recommend that
    #   you shuffle your data.
    # - `sgd.l1RegularizationAmount` - The coefficient regularization L1
    #   norm. It controls overfitting the data by penalizing large
    #   coefficients. This tends to drive coefficients to zero, resulting in
    #   a sparse feature set. If you use this parameter, start by specifying
    #   a small value, such as `1.0E-08`. The value is a double that ranges
    #   from `0` to `MAX_DOUBLE`. The default is to not use L1
    #   normalization. This parameter can't be used when `L2` is specified.
    #   Use this parameter sparingly.
    # - `sgd.l2RegularizationAmount` - The coefficient regularization L2
    #   norm. It controls overfitting the data by penalizing large
    #   coefficients. This tends to drive coefficients to small, nonzero
    #   values. If you use this parameter, start by specifying a small
    #   value, such as `1.0E-08`. The value is a double that ranges from `0`
    #   to `MAX_DOUBLE`. The default is to not use L2 normalization. This
    #   parameter can't be used when `L1` is specified. Use this parameter
    #   sparingly.
    member training_parameters : ::Hash(::String, ::String), "TrainingParameters"

    # The location of the data file or directory in Amazon Simple Storage
    # Service (Amazon S3).
    member input_data_location_s3 : ::String, "InputDataLocationS3"

    # Identifies the `MLModel` category. The following are the available
    # types:
    #
    # - REGRESSION -- Produces a numeric result. For example, "What price
    #   should a house be listed at?"
    # - BINARY -- Produces one of two possible results. For example, "Is
    #   this an e-commerce website?"
    # - MULTICLASS -- Produces one of several possible results. For example,
    #   "Is this a HIGH, LOW or MEDIUM risk trade?"
    member ml_model_type : (AWS::MachineLearning::MLModelType | ::String), "MLModelType", converter: AWS::MachineLearning::Converters::MLModelType

    # The scoring threshold is used in binary classification `MLModel`
    # models. It marks the boundary between a positive prediction and a
    # negative prediction.
    #
    # Output values greater than or equal to the threshold receive a
    # positive result from the MLModel, such as `true`. Output values less
    # than the threshold receive a negative response from the MLModel, such
    # as `false`.
    member score_threshold : ::Float32, "ScoreThreshold", converter: AWS::JSON::Float32Converter

    # The time of the most recent edit to the `ScoreThreshold`. The time is
    # expressed in epoch time.
    member score_threshold_last_updated_at : ::Time, "ScoreThresholdLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A link to the file that contains logs of the `CreateMLModel`
    # operation.
    member log_uri : ::String, "LogUri"

    # A description of the most recent details about accessing the
    # `MLModel`.
    member message : ::String, "Message"

    # The approximate CPU time in milliseconds that Amazon Machine Learning
    # spent processing the `MLModel`, normalized and scaled on computation
    # resources. `ComputeTime` is only available if the `MLModel` is in the
    # `COMPLETED` state.
    member compute_time : ::Int64, "ComputeTime"

    # The epoch time when Amazon Machine Learning marked the `MLModel` as
    # `COMPLETED` or `FAILED`. `FinishedAt` is only available when the
    # `MLModel` is in the `COMPLETED` or `FAILED` state.
    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The epoch time when Amazon Machine Learning marked the `MLModel` as
    # `INPROGRESS`. `StartedAt` isn't available if the `MLModel` is in the
    # `PENDING` state.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The recipe to use when training the `MLModel`. The `Recipe` provides
    # detailed information about the observation data to use during
    # training, and manipulations to perform on the observation data during
    # training.
    #
    # **Note:** This parameter is provided as part of the verbose format.
    member recipe : ::String, "Recipe"

    # The schema used by all of the data files referenced by the
    # `DataSource`.
    #
    # **Note:** This parameter is provided as part of the verbose format.
    member schema : ::String, "Schema"

    define_shape_methods
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # A second request to use or change an object was not allowed. This can
  # result from retrying a request using a parameter that was not present in
  # the original request.
  class IdempotentParameterMismatchException < ServiceError
    json_error IdempotentParameterMismatchExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # An error on the server occurred when trying to process a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # An error on the client occurred. Typically, the cause is an invalid
  # input value.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class InvalidTagException < ServiceError
    json_error InvalidTagExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # The subscriber exceeded the maximum number of operations. This exception
  # can occur when listing objects such as `DataSource`.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Represents the output of a `GetMLModel` operation.
  #
  # The content consists of the detailed metadata and the current status of
  # the `MLModel`.
  class MLModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `MLModel` at creation.
    member ml_model_id : ::String, "MLModelId"

    # The ID of the training `DataSource`. The `CreateMLModel` operation
    # uses the `TrainingDataSourceId`.
    member training_data_source_id : ::String, "TrainingDataSourceId"

    # The AWS user account from which the `MLModel` was created. The account
    # type can be either an AWS root account or an AWS Identity and Access
    # Management (IAM) user account.
    member created_by_iam_user : ::String, "CreatedByIamUser"

    # The time that the `MLModel` was created. The time is expressed in
    # epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time of the most recent edit to the `MLModel`. The time is
    # expressed in epoch time.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A user-supplied name or description of the `MLModel`.
    member name : ::String, "Name"

    # The current status of an `MLModel`. This element can have one of the
    # following values:
    #
    # - `PENDING` - Amazon Machine Learning (Amazon ML) submitted a request
    #   to create an `MLModel`.
    # - `INPROGRESS` - The creation process is underway.
    # - `FAILED` - The request to create an `MLModel` didn't run to
    #   completion. The model isn't usable.
    # - `COMPLETED` - The creation process completed successfully.
    # - `DELETED` - The `MLModel` is marked as deleted. It isn't usable.
    member status : (AWS::MachineLearning::EntityStatus | ::String), "Status", converter: AWS::MachineLearning::Converters::EntityStatus

    member size_in_bytes : ::Int64, "SizeInBytes"

    # The current endpoint of the `MLModel`.
    member endpoint_info : AWS::MachineLearning::RealtimeEndpointInfo, "EndpointInfo"

    # A list of the training parameters in the `MLModel`. The list is
    # implemented as a map of key-value pairs.
    #
    # The following is the current set of training parameters:
    #
    # - `sgd.maxMLModelSizeInBytes` - The maximum allowed size of the model.
    #   Depending on the input data, the size of the model might affect its
    #   performance. The value is an integer that ranges from `100000` to
    #   `2147483648`. The default value is `33554432`.
    # - `sgd.maxPasses` - The number of times that the training process
    #   traverses the observations to build the `MLModel`. The value is an
    #   integer that ranges from `1` to `10000`. The default value is `10`.
    # - `sgd.shuffleType` - Whether Amazon ML shuffles the training data.
    #   Shuffling the data improves a model's ability to find the optimal
    #   solution for a variety of data types. The valid values are `auto`
    #   and `none`. The default value is `none`.
    # - `sgd.l1RegularizationAmount` - The coefficient regularization L1
    #   norm, which controls overfitting the data by penalizing large
    #   coefficients. This parameter tends to drive coefficients to zero,
    #   resulting in sparse feature set. If you use this parameter, start by
    #   specifying a small value, such as `1.0E-08`. The value is a double
    #   that ranges from `0` to `MAX_DOUBLE`. The default is to not use L1
    #   normalization. This parameter can't be used when `L2` is specified.
    #   Use this parameter sparingly.
    # - `sgd.l2RegularizationAmount` - The coefficient regularization L2
    #   norm, which controls overfitting the data by penalizing large
    #   coefficients. This tends to drive coefficients to small, nonzero
    #   values. If you use this parameter, start by specifying a small
    #   value, such as `1.0E-08`. The value is a double that ranges from `0`
    #   to `MAX_DOUBLE`. The default is to not use L2 normalization. This
    #   parameter can't be used when `L1` is specified. Use this parameter
    #   sparingly.
    member training_parameters : ::Hash(::String, ::String), "TrainingParameters"

    # The location of the data file or directory in Amazon Simple Storage
    # Service (Amazon S3).
    member input_data_location_s3 : ::String, "InputDataLocationS3"

    # The algorithm used to train the `MLModel`. The following algorithm is
    # supported:
    #
    # - `SGD` -- Stochastic gradient descent. The goal of `SGD` is to
    #   minimize the gradient of the loss function.
    member algorithm : (AWS::MachineLearning::Algorithm | ::String), "Algorithm", converter: AWS::MachineLearning::Converters::Algorithm

    # Identifies the `MLModel` category. The following are the available
    # types:
    #
    # - `REGRESSION` - Produces a numeric result. For example, "What price
    #   should a house be listed at?"
    # - `BINARY` - Produces one of two possible results. For example, "Is
    #   this a child-friendly web site?".
    # - `MULTICLASS` - Produces one of several possible results. For
    #   example, "Is this a HIGH-, LOW-, or MEDIUM-risk trade?".
    member ml_model_type : (AWS::MachineLearning::MLModelType | ::String), "MLModelType", converter: AWS::MachineLearning::Converters::MLModelType

    member score_threshold : ::Float32, "ScoreThreshold", converter: AWS::JSON::Float32Converter

    # The time of the most recent edit to the `ScoreThreshold`. The time is
    # expressed in epoch time.
    member score_threshold_last_updated_at : ::Time, "ScoreThresholdLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A description of the most recent details about accessing the
    # `MLModel`.
    member message : ::String, "Message"

    member compute_time : ::Int64, "ComputeTime"

    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::MLModelFilterVariable, MLModelFilterVariable,
    {CreatedAt, "CreatedAt", ""},
    {LastUpdatedAt, "LastUpdatedAt", ""},
    {Status, "Status", ""},
    {Name, "Name", ""},
    {IamUser, "IAMUser", ""},
    {TrainingDatasourceId, "TrainingDataSourceId", ""},
    {RealTimeEndpointStatus, "RealtimeEndpointStatus", ""},
    {MlModelType, "MLModelType", ""},
    {Algorithm, "Algorithm", ""},
    {TrainingDataUri, "TrainingDataURI", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::MLModelType, MLModelType,
    {Regression, "REGRESSION", ""},
    {Binary, "BINARY", ""},
    {Multiclass, "MULTICLASS", ""},
  )

  # Measurements of how well the `MLModel` performed on known observations.
  # One of the following metrics is returned, based on the type of the
  # `MLModel`:
  #
  # - BinaryAUC: The binary `MLModel` uses the Area Under the Curve (AUC)
  #   technique to measure performance.
  # - RegressionRMSE: The regression `MLModel` uses the Root Mean Square
  #   Error (RMSE) technique to measure performance. RMSE measures the
  #   difference between predicted and actual values for a single variable.
  # - MulticlassAvgFScore: The multiclass `MLModel` uses the F1 score
  #   technique to measure performance.
  #
  # For more information about performance metrics, please see the [Amazon
  # Machine Learning Developer
  # Guide](https://docs.aws.amazon.com/machine-learning/latest/dg).
  class PerformanceMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member properties : ::Hash(::String, ::String), "Properties"

    define_shape_methods
  end

  class PredictRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier of the `MLModel`.
    member ml_model_id : ::String, "MLModelId", required: true

    # **Required.**
    member record : ::Hash(::String, ::String), "Record", required: true

    # **Required.**
    member predict_endpoint : ::String, "PredictEndpoint", required: true

    define_shape_methods
  end

  class PredictResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member prediction : AWS::MachineLearning::Prediction, "Prediction"

    define_shape_methods
  end

  # The output from a `Predict` operation:
  #
  # - `Details` - Contains the following attributes:
  #   `DetailsAttributes.PREDICTIVE_MODEL_TYPE - REGRESSION | BINARY |
  #   MULTICLASS` `DetailsAttributes.ALGORITHM - SGD`
  # - `PredictedLabel` - Present for either a `BINARY` or `MULTICLASS`
  #   `MLModel` request.
  # - `PredictedScores` - Contains the raw classification score
  #   corresponding to each label.
  # - `PredictedValue` - Present for a `REGRESSION` `MLModel` request.
  class Prediction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The prediction label for either a `BINARY` or `MULTICLASS` `MLModel`.
    member predicted_label : ::String, "predictedLabel"

    # The prediction value for `REGRESSION` `MLModel`.
    member predicted_value : ::Float32, "predictedValue", converter: AWS::JSON::Float32Converter

    member predicted_scores : ::Hash(::String, ::Float32), "predictedScores", converter: ::JSON::HashValueConverter(AWS::JSON::Float32Converter)

    member details : ::Hash((AWS::MachineLearning::DetailsAttributes | ::String), ::String), "details", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MachineLearning::DetailsAttributes, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  struct PredictorNotMountedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception is thrown when a predict request is made to an unmounted
  # `MLModel`.
  class PredictorNotMountedException < ServiceError
    json_error PredictorNotMountedExceptionPayload, message: message, message_key: "message"
  end

  # The data specification of an Amazon Relational Database Service (Amazon
  # RDS) `DataSource`.
  class RDSDataSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the `DatabaseName` and `InstanceIdentifier` of an Amazon RDS
    # database.
    member database_information : AWS::MachineLearning::RDSDatabase, "DatabaseInformation", required: true

    # **Required.**
    # The query that is used to retrieve the observation data for the
    # `DataSource`.
    member select_sql_query : ::String, "SelectSqlQuery", required: true

    # **Required.**
    # The AWS Identity and Access Management (IAM) credentials that are used
    # connect to the Amazon RDS database.
    member database_credentials : AWS::MachineLearning::RDSDatabaseCredentials, "DatabaseCredentials", required: true

    # **Required.**
    # The Amazon S3 location for staging Amazon RDS data. The data retrieved
    # from Amazon RDS using `SelectSqlQuery` is stored in this location.
    member s3_staging_location : ::String, "S3StagingLocation", required: true

    # **Required.**
    # The role (DataPipelineDefaultResourceRole) assumed by an Amazon
    # Elastic Compute Cloud (Amazon EC2) instance to carry out the copy
    # operation from Amazon RDS to an Amazon S3 task. For more information,
    # see [Role
    # templates](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html)
    # for data pipelines.
    member resource_role : ::String, "ResourceRole", required: true

    # **Required.**
    # The role (DataPipelineDefaultRole) assumed by AWS Data Pipeline
    # service to monitor the progress of the copy task from Amazon RDS to
    # Amazon S3. For more information, see [Role
    # templates](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html)
    # for data pipelines.
    member service_role : ::String, "ServiceRole", required: true

    # **Required.**
    # The subnet ID to be used to access a VPC-based RDS DB instance. This
    # attribute is used by Data Pipeline to carry out the copy task from
    # Amazon RDS to Amazon S3.
    member subnet_id : ::String, "SubnetId", required: true

    # **Required.**
    # The security group IDs to be used to access a VPC-based RDS DB
    # instance. Ensure that there are appropriate ingress rules set up to
    # allow access to the RDS DB instance. This attribute is used by Data
    # Pipeline to carry out the copy operation from Amazon RDS to an Amazon
    # S3 task.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # A JSON string that represents the splitting and rearrangement
    # processing to be applied to a `DataSource`. If the `DataRearrangement`
    # parameter is not provided, all of the input data is used to create the
    # `Datasource`.
    #
    # There are multiple parameters that control what data is used to create
    # a datasource:
    #
    # - **`percentBegin`** Use `percentBegin` to indicate the beginning of
    #   the range of the data used to create the Datasource. If you do not
    #   include `percentBegin` and `percentEnd`, Amazon ML includes all of
    #   the data when creating the datasource.
    # - **`percentEnd`** Use `percentEnd` to indicate the end of the range
    #   of the data used to create the Datasource. If you do not include
    #   `percentBegin` and `percentEnd`, Amazon ML includes all of the data
    #   when creating the datasource.
    # - **`complement`** The `complement` parameter instructs Amazon ML to
    #   use the data that is not included in the range of `percentBegin` to
    #   `percentEnd` to create a datasource. The `complement` parameter is
    #   useful if you need to create complementary datasources for training
    #   and evaluation. To create a complementary datasource, use the same
    #   values for `percentBegin` and `percentEnd`, along with the
    #   `complement` parameter. For example, the following two datasources
    #   do not share any data, and can be used to train and evaluate a
    #   model. The first datasource has 25 percent of the data, and the
    #   second one has 75 percent of the data. Datasource for evaluation:
    #   `{"splitting":{"percentBegin":0, "percentEnd":25}}` Datasource for
    #   training: `{"splitting":{"percentBegin":0, "percentEnd":25,
    #   "complement":"true"}}`
    # - **`strategy`** To change how Amazon ML splits the data for a
    #   datasource, use the `strategy` parameter. The default value for the
    #   `strategy` parameter is `sequential`, meaning that Amazon ML takes
    #   all of the data records between the `percentBegin` and `percentEnd`
    #   parameters for the datasource, in the order that the records appear
    #   in the input data. The following two `DataRearrangement` lines are
    #   examples of sequentially ordered training and evaluation
    #   datasources: Datasource for evaluation:
    #   `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"sequential"}}` Datasource for training:
    #   `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"sequential", "complement":"true"}}` To randomly split
    #   the input data into the proportions indicated by the percentBegin
    #   and percentEnd parameters, set the `strategy` parameter to `random`
    #   and provide a string that is used as the seed value for the random
    #   data splitting (for example, you can use the S3 path to your data as
    #   the random seed string). If you choose the random split strategy,
    #   Amazon ML assigns each row of data a pseudo-random number between 0
    #   and 100, and then selects the rows that have an assigned number
    #   between `percentBegin` and `percentEnd`. Pseudo-random numbers are
    #   assigned using both the input seed string value and the byte offset
    #   as a seed, so changing the data results in a different split. Any
    #   existing ordering is preserved. The random splitting strategy
    #   ensures that variables in the training and evaluation data are
    #   distributed similarly. It is useful in the cases where the input
    #   data may have an implicit sort order, which would otherwise result
    #   in training and evaluation datasources containing non-similar data
    #   records. The following two `DataRearrangement` lines are examples of
    #   non-sequentially ordered training and evaluation datasources:
    #   Datasource for evaluation: `{"splitting":{"percentBegin":70,
    #   "percentEnd":100, "strategy":"random",
    #   "randomSeed"="s3://my_s3_path/bucket/file.csv"}}` Datasource for
    #   training: `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"random", "randomSeed"="s3://my_s3_path/bucket/file.csv",
    #   "complement":"true"}}`
    member data_rearrangement : ::String, "DataRearrangement"

    # A JSON string that represents the schema for an Amazon RDS
    # `DataSource`. The `DataSchema` defines the structure of the
    # observation data in the data file(s) referenced in the `DataSource`.
    #
    # A `DataSchema` is not required if you specify a `DataSchemaUri`
    #
    # Define your `DataSchema` as a series of key-value pairs. `attributes`
    # and `excludedVariableNames` have an array of key-value pairs for their
    # value. Use the following format to define your `DataSchema`.
    #
    # { "version": "1.0",
    #
    # "recordAnnotationFieldName": "F1",
    #
    # "recordWeightFieldName": "F2",
    #
    # "targetFieldName": "F3",
    #
    # "dataFormat": "CSV",
    #
    # "dataFileContainsHeader": true,
    #
    # "attributes": [
    #
    # { "fieldName": "F1", "fieldType": "TEXT" }, { "fieldName": "F2",
    # "fieldType": "NUMERIC" }, { "fieldName": "F3", "fieldType":
    # "CATEGORICAL" }, { "fieldName": "F4", "fieldType": "NUMERIC" }, {
    # "fieldName": "F5", "fieldType": "CATEGORICAL" }, { "fieldName": "F6",
    # "fieldType": "TEXT" }, { "fieldName": "F7", "fieldType":
    # "WEIGHTED_INT_SEQUENCE" }, { "fieldName": "F8", "fieldType":
    # "WEIGHTED_STRING_SEQUENCE" } ],
    #
    # "excludedVariableNames": [ "F6" ] }
    member data_schema : ::String, "DataSchema"

    # The Amazon S3 location of the `DataSchema`.
    member data_schema_uri : ::String, "DataSchemaUri"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database_information="
      @database_information.inspect(io)
      io << ", select_sql_query="
      @select_sql_query.inspect(io)
      io << ", database_credentials="
      io << "[REDACTED]"
      io << ", s3_staging_location="
      @s3_staging_location.inspect(io)
      io << ", resource_role="
      @resource_role.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", subnet_id="
      @subnet_id.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", data_rearrangement="
      @data_rearrangement.inspect(io)
      io << ", data_schema="
      @data_schema.inspect(io)
      io << ", data_schema_uri="
      @data_schema_uri.inspect(io)
      io << ">"
    end
  end

  # The database details of an Amazon RDS database.
  class RDSDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an RDS DB instance.
    member instance_identifier : ::String, "InstanceIdentifier", required: true

    # **Required.**
    member database_name : ::String, "DatabaseName", required: true

    define_shape_methods
  end

  # The database credentials to connect to a database on an RDS DB instance.
  class RDSDatabaseCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member username : ::String, "Username", required: true

    # **Required.**
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The datasource details that are specific to Amazon RDS.
  class RDSMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The database details required to connect to an Amazon RDS.
    member database : AWS::MachineLearning::RDSDatabase, "Database"

    member database_user_name : ::String, "DatabaseUserName"

    # The SQL query that is supplied during CreateDataSourceFromRDS. Returns
    # only if `Verbose` is true in `GetDataSourceInput`.
    member select_sql_query : ::String, "SelectSqlQuery"

    # The role (DataPipelineDefaultResourceRole) assumed by an Amazon EC2
    # instance to carry out the copy task from Amazon RDS to Amazon S3. For
    # more information, see [Role
    # templates](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html)
    # for data pipelines.
    member resource_role : ::String, "ResourceRole"

    # The role (DataPipelineDefaultRole) assumed by the Data Pipeline
    # service to monitor the progress of the copy task from Amazon RDS to
    # Amazon S3. For more information, see [Role
    # templates](https://docs.aws.amazon.com/datapipeline/latest/DeveloperGuide/dp-iam-roles.html)
    # for data pipelines.
    member service_role : ::String, "ServiceRole"

    # The ID of the Data Pipeline instance that is used to carry to copy
    # data from Amazon RDS to Amazon S3. You can use the ID to find details
    # about the instance in the Data Pipeline console.
    member data_pipeline_id : ::String, "DataPipelineId"

    define_shape_methods
  end

  # Describes the real-time endpoint information for an `MLModel`.
  class RealtimeEndpointInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum processing rate for the real-time endpoint for `MLModel`,
    # measured in incoming requests per second.
    member peak_requests_per_second : ::Int32, "PeakRequestsPerSecond", default: 0

    # The time that the request to create the real-time endpoint for the
    # `MLModel` was received. The time is expressed in epoch time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The URI that specifies where to send real-time prediction requests for
    # the `MLModel`.
    #
    # **Note:** The application must wait until the real-time endpoint is
    # ready before using this URI.
    member endpoint_url : ::String, "EndpointUrl"

    # The current status of the real-time endpoint for the `MLModel`. This
    # element can have one of the following values:
    #
    # - `NONE` - Endpoint does not exist or was previously deleted.
    # - `READY` - Endpoint is ready to be used for real-time predictions.
    # - `UPDATING` - Updating/creating the endpoint.
    member endpoint_status : (AWS::MachineLearning::RealtimeEndpointStatus | ::String), "EndpointStatus", converter: AWS::MachineLearning::Converters::RealtimeEndpointStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::RealtimeEndpointStatus, RealtimeEndpointStatus,
    {None, "NONE", ""},
    {Ready, "READY", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the data specification of an Amazon Redshift `DataSource`.
  class RedshiftDataSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the `DatabaseName` and `ClusterIdentifier` for an Amazon
    # Redshift `DataSource`.
    member database_information : AWS::MachineLearning::RedshiftDatabase, "DatabaseInformation", required: true

    # **Required.**
    # Describes the SQL Query to execute on an Amazon Redshift database for
    # an Amazon Redshift `DataSource`.
    member select_sql_query : ::String, "SelectSqlQuery", required: true

    # **Required.**
    # Describes AWS Identity and Access Management (IAM) credentials that
    # are used connect to the Amazon Redshift database.
    member database_credentials : AWS::MachineLearning::RedshiftDatabaseCredentials, "DatabaseCredentials", required: true

    # **Required.**
    # Describes an Amazon S3 location to store the result set of the
    # `SelectSqlQuery` query.
    member s3_staging_location : ::String, "S3StagingLocation", required: true

    # A JSON string that represents the splitting and rearrangement
    # processing to be applied to a `DataSource`. If the `DataRearrangement`
    # parameter is not provided, all of the input data is used to create the
    # `Datasource`.
    #
    # There are multiple parameters that control what data is used to create
    # a datasource:
    #
    # - **`percentBegin`** Use `percentBegin` to indicate the beginning of
    #   the range of the data used to create the Datasource. If you do not
    #   include `percentBegin` and `percentEnd`, Amazon ML includes all of
    #   the data when creating the datasource.
    # - **`percentEnd`** Use `percentEnd` to indicate the end of the range
    #   of the data used to create the Datasource. If you do not include
    #   `percentBegin` and `percentEnd`, Amazon ML includes all of the data
    #   when creating the datasource.
    # - **`complement`** The `complement` parameter instructs Amazon ML to
    #   use the data that is not included in the range of `percentBegin` to
    #   `percentEnd` to create a datasource. The `complement` parameter is
    #   useful if you need to create complementary datasources for training
    #   and evaluation. To create a complementary datasource, use the same
    #   values for `percentBegin` and `percentEnd`, along with the
    #   `complement` parameter. For example, the following two datasources
    #   do not share any data, and can be used to train and evaluate a
    #   model. The first datasource has 25 percent of the data, and the
    #   second one has 75 percent of the data. Datasource for evaluation:
    #   `{"splitting":{"percentBegin":0, "percentEnd":25}}` Datasource for
    #   training: `{"splitting":{"percentBegin":0, "percentEnd":25,
    #   "complement":"true"}}`
    # - **`strategy`** To change how Amazon ML splits the data for a
    #   datasource, use the `strategy` parameter. The default value for the
    #   `strategy` parameter is `sequential`, meaning that Amazon ML takes
    #   all of the data records between the `percentBegin` and `percentEnd`
    #   parameters for the datasource, in the order that the records appear
    #   in the input data. The following two `DataRearrangement` lines are
    #   examples of sequentially ordered training and evaluation
    #   datasources: Datasource for evaluation:
    #   `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"sequential"}}` Datasource for training:
    #   `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"sequential", "complement":"true"}}` To randomly split
    #   the input data into the proportions indicated by the percentBegin
    #   and percentEnd parameters, set the `strategy` parameter to `random`
    #   and provide a string that is used as the seed value for the random
    #   data splitting (for example, you can use the S3 path to your data as
    #   the random seed string). If you choose the random split strategy,
    #   Amazon ML assigns each row of data a pseudo-random number between 0
    #   and 100, and then selects the rows that have an assigned number
    #   between `percentBegin` and `percentEnd`. Pseudo-random numbers are
    #   assigned using both the input seed string value and the byte offset
    #   as a seed, so changing the data results in a different split. Any
    #   existing ordering is preserved. The random splitting strategy
    #   ensures that variables in the training and evaluation data are
    #   distributed similarly. It is useful in the cases where the input
    #   data may have an implicit sort order, which would otherwise result
    #   in training and evaluation datasources containing non-similar data
    #   records. The following two `DataRearrangement` lines are examples of
    #   non-sequentially ordered training and evaluation datasources:
    #   Datasource for evaluation: `{"splitting":{"percentBegin":70,
    #   "percentEnd":100, "strategy":"random",
    #   "randomSeed"="s3://my_s3_path/bucket/file.csv"}}` Datasource for
    #   training: `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"random", "randomSeed"="s3://my_s3_path/bucket/file.csv",
    #   "complement":"true"}}`
    member data_rearrangement : ::String, "DataRearrangement"

    # A JSON string that represents the schema for an Amazon Redshift
    # `DataSource`. The `DataSchema` defines the structure of the
    # observation data in the data file(s) referenced in the `DataSource`.
    #
    # A `DataSchema` is not required if you specify a `DataSchemaUri`.
    #
    # Define your `DataSchema` as a series of key-value pairs. `attributes`
    # and `excludedVariableNames` have an array of key-value pairs for their
    # value. Use the following format to define your `DataSchema`.
    #
    # { "version": "1.0",
    #
    # "recordAnnotationFieldName": "F1",
    #
    # "recordWeightFieldName": "F2",
    #
    # "targetFieldName": "F3",
    #
    # "dataFormat": "CSV",
    #
    # "dataFileContainsHeader": true,
    #
    # "attributes": [
    #
    # { "fieldName": "F1", "fieldType": "TEXT" }, { "fieldName": "F2",
    # "fieldType": "NUMERIC" }, { "fieldName": "F3", "fieldType":
    # "CATEGORICAL" }, { "fieldName": "F4", "fieldType": "NUMERIC" }, {
    # "fieldName": "F5", "fieldType": "CATEGORICAL" }, { "fieldName": "F6",
    # "fieldType": "TEXT" }, { "fieldName": "F7", "fieldType":
    # "WEIGHTED_INT_SEQUENCE" }, { "fieldName": "F8", "fieldType":
    # "WEIGHTED_STRING_SEQUENCE" } ],
    #
    # "excludedVariableNames": [ "F6" ] }
    member data_schema : ::String, "DataSchema"

    # Describes the schema location for an Amazon Redshift `DataSource`.
    member data_schema_uri : ::String, "DataSchemaUri"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database_information="
      @database_information.inspect(io)
      io << ", select_sql_query="
      @select_sql_query.inspect(io)
      io << ", database_credentials="
      io << "[REDACTED]"
      io << ", s3_staging_location="
      @s3_staging_location.inspect(io)
      io << ", data_rearrangement="
      @data_rearrangement.inspect(io)
      io << ", data_schema="
      @data_schema.inspect(io)
      io << ", data_schema_uri="
      @data_schema_uri.inspect(io)
      io << ">"
    end
  end

  # Describes the database details required to connect to an Amazon Redshift
  # database.
  class RedshiftDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    member cluster_identifier : ::String, "ClusterIdentifier", required: true

    define_shape_methods
  end

  # Describes the database credentials for connecting to a database on an
  # Amazon Redshift cluster.
  class RedshiftDatabaseCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member username : ::String, "Username", required: true

    # **Required.**
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the `DataSource` details specific to Amazon Redshift.
  class RedshiftMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member redshift_database : AWS::MachineLearning::RedshiftDatabase, "RedshiftDatabase"

    member database_user_name : ::String, "DatabaseUserName"

    # The SQL query that is specified during CreateDataSourceFromRedshift.
    # Returns only if `Verbose` is true in GetDataSourceInput.
    member select_sql_query : ::String, "SelectSqlQuery"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::Int32, "code"

    define_shape_methods
  end

  # A specified resource cannot be located.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Describes the data specification of a `DataSource`.
  class S3DataSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location of the data file(s) used by a `DataSource`. The URI
    # specifies a data file or an Amazon Simple Storage Service (Amazon S3)
    # directory or bucket containing data files.
    member data_location_s3 : ::String, "DataLocationS3", required: true

    # A JSON string that represents the splitting and rearrangement
    # processing to be applied to a `DataSource`. If the `DataRearrangement`
    # parameter is not provided, all of the input data is used to create the
    # `Datasource`.
    #
    # There are multiple parameters that control what data is used to create
    # a datasource:
    #
    # - **`percentBegin`** Use `percentBegin` to indicate the beginning of
    #   the range of the data used to create the Datasource. If you do not
    #   include `percentBegin` and `percentEnd`, Amazon ML includes all of
    #   the data when creating the datasource.
    # - **`percentEnd`** Use `percentEnd` to indicate the end of the range
    #   of the data used to create the Datasource. If you do not include
    #   `percentBegin` and `percentEnd`, Amazon ML includes all of the data
    #   when creating the datasource.
    # - **`complement`** The `complement` parameter instructs Amazon ML to
    #   use the data that is not included in the range of `percentBegin` to
    #   `percentEnd` to create a datasource. The `complement` parameter is
    #   useful if you need to create complementary datasources for training
    #   and evaluation. To create a complementary datasource, use the same
    #   values for `percentBegin` and `percentEnd`, along with the
    #   `complement` parameter. For example, the following two datasources
    #   do not share any data, and can be used to train and evaluate a
    #   model. The first datasource has 25 percent of the data, and the
    #   second one has 75 percent of the data. Datasource for evaluation:
    #   `{"splitting":{"percentBegin":0, "percentEnd":25}}` Datasource for
    #   training: `{"splitting":{"percentBegin":0, "percentEnd":25,
    #   "complement":"true"}}`
    # - **`strategy`** To change how Amazon ML splits the data for a
    #   datasource, use the `strategy` parameter. The default value for the
    #   `strategy` parameter is `sequential`, meaning that Amazon ML takes
    #   all of the data records between the `percentBegin` and `percentEnd`
    #   parameters for the datasource, in the order that the records appear
    #   in the input data. The following two `DataRearrangement` lines are
    #   examples of sequentially ordered training and evaluation
    #   datasources: Datasource for evaluation:
    #   `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"sequential"}}` Datasource for training:
    #   `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"sequential", "complement":"true"}}` To randomly split
    #   the input data into the proportions indicated by the percentBegin
    #   and percentEnd parameters, set the `strategy` parameter to `random`
    #   and provide a string that is used as the seed value for the random
    #   data splitting (for example, you can use the S3 path to your data as
    #   the random seed string). If you choose the random split strategy,
    #   Amazon ML assigns each row of data a pseudo-random number between 0
    #   and 100, and then selects the rows that have an assigned number
    #   between `percentBegin` and `percentEnd`. Pseudo-random numbers are
    #   assigned using both the input seed string value and the byte offset
    #   as a seed, so changing the data results in a different split. Any
    #   existing ordering is preserved. The random splitting strategy
    #   ensures that variables in the training and evaluation data are
    #   distributed similarly. It is useful in the cases where the input
    #   data may have an implicit sort order, which would otherwise result
    #   in training and evaluation datasources containing non-similar data
    #   records. The following two `DataRearrangement` lines are examples of
    #   non-sequentially ordered training and evaluation datasources:
    #   Datasource for evaluation: `{"splitting":{"percentBegin":70,
    #   "percentEnd":100, "strategy":"random",
    #   "randomSeed"="s3://my_s3_path/bucket/file.csv"}}` Datasource for
    #   training: `{"splitting":{"percentBegin":70, "percentEnd":100,
    #   "strategy":"random", "randomSeed"="s3://my_s3_path/bucket/file.csv",
    #   "complement":"true"}}`
    member data_rearrangement : ::String, "DataRearrangement"

    # A JSON string that represents the schema for an Amazon S3
    # `DataSource`. The `DataSchema` defines the structure of the
    # observation data in the data file(s) referenced in the `DataSource`.
    #
    # You must provide either the `DataSchema` or the
    # `DataSchemaLocationS3`.
    #
    # Define your `DataSchema` as a series of key-value pairs. `attributes`
    # and `excludedVariableNames` have an array of key-value pairs for their
    # value. Use the following format to define your `DataSchema`.
    #
    # { "version": "1.0",
    #
    # "recordAnnotationFieldName": "F1",
    #
    # "recordWeightFieldName": "F2",
    #
    # "targetFieldName": "F3",
    #
    # "dataFormat": "CSV",
    #
    # "dataFileContainsHeader": true,
    #
    # "attributes": [
    #
    # { "fieldName": "F1", "fieldType": "TEXT" }, { "fieldName": "F2",
    # "fieldType": "NUMERIC" }, { "fieldName": "F3", "fieldType":
    # "CATEGORICAL" }, { "fieldName": "F4", "fieldType": "NUMERIC" }, {
    # "fieldName": "F5", "fieldType": "CATEGORICAL" }, { "fieldName": "F6",
    # "fieldType": "TEXT" }, { "fieldName": "F7", "fieldType":
    # "WEIGHTED_INT_SEQUENCE" }, { "fieldName": "F8", "fieldType":
    # "WEIGHTED_STRING_SEQUENCE" } ],
    #
    # "excludedVariableNames": [ "F6" ] }
    member data_schema : ::String, "DataSchema"

    # Describes the schema location in Amazon S3. You must provide either
    # the `DataSchema` or the `DataSchemaLocationS3`.
    member data_schema_location_s3 : ::String, "DataSchemaLocationS3"

    define_shape_methods
  end

  # The sort order specified in a listing condition. Possible values include
  # the following:
  #
  # - `asc` - Present the information in ascending order (from A-Z).
  # - `dsc` - Present the information in descending order (from Z-A).
  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::SortOrder, SortOrder,
    {Asc, "asc", ""},
    {Dsc, "dsc", ""},
  )

  # A custom key-value pair associated with an ML object, such as an ML
  # model.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the tag. Valid characters include Unicode
    # letters, digits, white space, _, ., /, =, +, -, %, and @.
    member key : ::String, "Key"

    # An optional string, typically used to describe or define the tag.
    # Valid characters include Unicode letters, digits, white space, _, .,
    # /, =, +, -, %, and @.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct TagLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class TagLimitExceededException < ServiceError
    json_error TagLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MachineLearning::TaggableResourceType, TaggableResourceType,
    {BatchPrediction, "BatchPrediction", ""},
    {Datasource, "DataSource", ""},
    {Evaluation, "Evaluation", ""},
    {MlModel, "MLModel", ""},
  )

  class UpdateBatchPredictionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `BatchPrediction` during creation.
    member batch_prediction_id : ::String, "BatchPredictionId", required: true

    # **Required.**
    # A new user-supplied name or description of the `BatchPrediction`.
    member batch_prediction_name : ::String, "BatchPredictionName", required: true

    define_shape_methods
  end

  # Represents the output of an `UpdateBatchPrediction` operation.
  #
  # You can see the updated content by using the `GetBatchPrediction`
  # operation.
  class UpdateBatchPredictionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `BatchPrediction` during creation. This value
    # should be identical to the value of the `BatchPredictionId` in the
    # request.
    member batch_prediction_id : ::String, "BatchPredictionId"

    define_shape_methods
  end

  class UpdateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `DataSource` during creation.
    member data_source_id : ::String, "DataSourceId", required: true

    # **Required.**
    # A new user-supplied name or description of the `DataSource` that will
    # replace the current description.
    member data_source_name : ::String, "DataSourceName", required: true

    define_shape_methods
  end

  # Represents the output of an `UpdateDataSource` operation.
  #
  # You can see the updated content by using the `GetBatchPrediction`
  # operation.
  class UpdateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `DataSource` during creation. This value should
    # be identical to the value of the `DataSourceID` in the request.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  class UpdateEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `Evaluation` during creation.
    member evaluation_id : ::String, "EvaluationId", required: true

    # **Required.**
    # A new user-supplied name or description of the `Evaluation` that will
    # replace the current content.
    member evaluation_name : ::String, "EvaluationName", required: true

    define_shape_methods
  end

  # Represents the output of an `UpdateEvaluation` operation.
  #
  # You can see the updated content by using the `GetEvaluation` operation.
  class UpdateEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `Evaluation` during creation. This value should
    # be identical to the value of the `Evaluation` in the request.
    member evaluation_id : ::String, "EvaluationId"

    define_shape_methods
  end

  class UpdateMLModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the `MLModel` during creation.
    member ml_model_id : ::String, "MLModelId", required: true

    # A user-supplied name or description of the `MLModel`.
    member ml_model_name : ::String, "MLModelName"

    # The `ScoreThreshold` used in binary classification `MLModel` that
    # marks the boundary between a positive prediction and a negative
    # prediction.
    #
    # Output values greater than or equal to the `ScoreThreshold` receive a
    # positive result from the `MLModel`, such as `true`. Output values less
    # than the `ScoreThreshold` receive a negative response from the
    # `MLModel`, such as `false`.
    member score_threshold : ::Float32, "ScoreThreshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Represents the output of an `UpdateMLModel` operation.
  #
  # You can see the updated content by using the `GetMLModel` operation.
  class UpdateMLModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the `MLModel` during creation. This value should be
    # identical to the value of the `MLModelID` in the request.
    member ml_model_id : ::String, "MLModelId"

    define_shape_methods
  end
end
