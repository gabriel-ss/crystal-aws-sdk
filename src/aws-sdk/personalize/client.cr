require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Personalize
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonPersonalize", "personalize", "1.1", config, sdk_id: "Personalize")
    end

    # Generates batch recommendations based on a list of items or users
    # stored in Amazon S3 and exports the recommendations to an Amazon S3
    # bucket.
    #
    # To generate batch recommendations, specify the ARN of a solution
    # version and an Amazon S3 URI for the input and output data. For user
    # personalization, popular items, and personalized ranking solutions,
    # the batch inference job generates a list of recommended items for each
    # user ID in the input file. For related items solutions, the job
    # generates a list of recommended items for each item ID in the input
    # file.
    #
    # For more information, see [Creating a batch inference
    # job](https://docs.aws.amazon.com/personalize/latest/dg/getting-batch-recommendations.html).
    #
    # If you use the Similar-Items recipe, Amazon Personalize can add
    # descriptive themes to batch recommendations. To generate themes, set
    # the job's mode to `THEME_GENERATION` and specify the name of the field
    # that contains item names in the input data.
    #
    # For more information about generating themes, see [Batch
    # recommendations with themes from Content
    # Generator](https://docs.aws.amazon.com/personalize/latest/dg/themed-batch-recommendations.html).
    #
    # You can't get batch recommendations with the Trending-Now or
    # Next-Best-Action recipes.
    json_operation create_batch_inference_job, "CreateBatchInferenceJob", ::AWS::Personalize::CreateBatchInferenceJobRequest, ::AWS::Personalize::CreateBatchInferenceJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates a batch segment job. The operation can handle up to 50 million
    # records and the input file must be in JSON format. For more
    # information, see [Getting batch recommendations and user
    # segments](https://docs.aws.amazon.com/personalize/latest/dg/recommendations-batch.html).
    json_operation create_batch_segment_job, "CreateBatchSegmentJob", ::AWS::Personalize::CreateBatchSegmentJobRequest, ::AWS::Personalize::CreateBatchSegmentJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # **Important:**
    #
    # You incur campaign costs while it is active. To avoid unnecessary
    # costs, make sure to delete the campaign when you are finished. For
    # information about campaign costs, see [Amazon Personalize
    # pricing](https://aws.amazon.com/personalize/pricing/).
    #
    # Creates a campaign that deploys a solution version. When a client
    # calls the
    # [GetRecommendations](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetRecommendations.html)
    # and
    # [GetPersonalizedRanking](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetPersonalizedRanking.html)
    # APIs, a campaign is specified in the request.
    #
    # **Minimum Provisioned TPS and Auto-Scaling**
    #
    # **Important:**
    #
    # A high `minProvisionedTPS` will increase your cost. We recommend
    # starting with 1 for `minProvisionedTPS` (the default). Track your
    # usage using Amazon CloudWatch metrics, and increase the
    # `minProvisionedTPS` as necessary.
    #
    # When you create an Amazon Personalize campaign, you can specify the
    # minimum provisioned transactions per second (`minProvisionedTPS`) for
    # the campaign. This is the baseline transaction throughput for the
    # campaign provisioned by Amazon Personalize. It sets the minimum
    # billing charge for the campaign while it is active. A transaction is a
    # single `GetRecommendations` or `GetPersonalizedRanking` request. The
    # default `minProvisionedTPS` is 1.
    #
    # If your TPS increases beyond the `minProvisionedTPS`, Amazon
    # Personalize auto-scales the provisioned capacity up and down, but
    # never below `minProvisionedTPS`. There's a short time delay while the
    # capacity is increased that might cause loss of transactions. When your
    # traffic reduces, capacity returns to the `minProvisionedTPS`.
    #
    # You are charged for the the minimum provisioned TPS or, if your
    # requests exceed the `minProvisionedTPS`, the actual TPS. The actual
    # TPS is the total number of recommendation requests you make. We
    # recommend starting with a low `minProvisionedTPS`, track your usage
    # using Amazon CloudWatch metrics, and then increase the
    # `minProvisionedTPS` as necessary.
    #
    # For more information about campaign costs, see [Amazon Personalize
    # pricing](https://aws.amazon.com/personalize/pricing/).
    #
    # **Status**
    #
    # A campaign can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # To get the campaign status, call
    # [DescribeCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeCampaign.html).
    #
    # **Note:**
    #
    # Wait until the `status` of the campaign is `ACTIVE` before asking the
    # campaign for recommendations.
    #
    # **Related APIs**
    #
    # - [ListCampaigns](https://docs.aws.amazon.com/personalize/latest/dg/API_ListCampaigns.html)
    # - [DescribeCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeCampaign.html)
    # - [UpdateCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_UpdateCampaign.html)
    # - [DeleteCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteCampaign.html)
    json_operation create_campaign, "CreateCampaign", ::AWS::Personalize::CreateCampaignRequest, ::AWS::Personalize::CreateCampaignResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates a batch job that deletes all references to specific users from
    # an Amazon Personalize dataset group in batches. You specify the users
    # to delete in a CSV file of userIds in an Amazon S3 bucket. After a job
    # completes, Amazon Personalize no longer trains on the users’ data
    # and no longer considers the users when generating user segments. For
    # more information about creating a data deletion job, see [Deleting
    # users](https://docs.aws.amazon.com/personalize/latest/dg/delete-records.html).
    #
    # - Your input file must be a CSV file with a single USER_ID column that
    #   lists the users IDs. For more information about preparing the CSV
    #   file, see [Preparing your data deletion file and uploading it to
    #   Amazon
    #   S3](https://docs.aws.amazon.com/personalize/latest/dg/prepare-deletion-input-file.html).
    # - To give Amazon Personalize permission to access your input CSV file
    #   of userIds, you must specify an IAM service role that has permission
    #   to read from the data source. This role needs `GetObject` and
    #   `ListBucket` permissions for the bucket and its content. These
    #   permissions are the same as importing data. For information on
    #   granting access to your Amazon S3 bucket, see [Giving Amazon
    #   Personalize Access to Amazon S3
    #   Resources](https://docs.aws.amazon.com/personalize/latest/dg/granting-personalize-s3-access.html).
    #
    # After you create a job, it can take up to a day to delete all
    # references to the users from datasets and models. Until the job
    # completes, Amazon Personalize continues to use the data when training.
    # And if you use a User Segmentation recipe, the users might appear in
    # user segments.
    #
    # **Status**
    #
    # A data deletion job can have one of the following statuses:
    #
    # - PENDING > IN_PROGRESS > COMPLETED -or- FAILED
    #
    # To get the status of the data deletion job, call
    # [DescribeDataDeletionJob](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDataDeletionJob.html)
    # API operation and specify the Amazon Resource Name (ARN) of the job.
    # If the status is FAILED, the response includes a `failureReason` key,
    # which describes why the job failed.
    #
    # **Related APIs**
    #
    # - [ListDataDeletionJobs](https://docs.aws.amazon.com/personalize/latest/dg/API_ListDataDeletionJobs.html)
    # - [DescribeDataDeletionJob](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDataDeletionJob.html)
    json_operation create_data_deletion_job, "CreateDataDeletionJob", ::AWS::Personalize::CreateDataDeletionJobRequest, ::AWS::Personalize::CreateDataDeletionJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates an empty dataset and adds it to the specified dataset group.
    # Use
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetImportJob.html)
    # to import your training data to a dataset.
    #
    # There are 5 types of datasets:
    #
    # - Item interactions
    # - Items
    # - Users
    # - Action interactions
    # - Actions
    #
    # Each dataset type has an associated schema with required field types.
    # Only the `Item interactions` dataset is required in order to train a
    # model (also referred to as creating a solution).
    #
    # A dataset can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # To get the status of the dataset, call
    # [DescribeDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDataset.html).
    #
    # **Related APIs**
    #
    # - [CreateDatasetGroup](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetGroup.html)
    # - [ListDatasets](https://docs.aws.amazon.com/personalize/latest/dg/API_ListDatasets.html)
    # - [DescribeDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDataset.html)
    # - [DeleteDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteDataset.html)
    json_operation create_dataset, "CreateDataset", ::AWS::Personalize::CreateDatasetRequest, ::AWS::Personalize::CreateDatasetResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates a job that exports data from your dataset to an Amazon S3
    # bucket. To allow Amazon Personalize to export the training data, you
    # must specify an service-linked IAM role that gives Amazon Personalize
    # `PutObject` permissions for your Amazon S3 bucket. For information,
    # see [Exporting a
    # dataset](https://docs.aws.amazon.com/personalize/latest/dg/export-data.html)
    # in the Amazon Personalize developer guide.
    #
    # **Status**
    #
    # A dataset export job can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    #
    # To get the status of the export job, call
    # [DescribeDatasetExportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDatasetExportJob.html),
    # and specify the Amazon Resource Name (ARN) of the dataset export job.
    # The dataset export is complete when the status shows as ACTIVE. If the
    # status shows as CREATE FAILED, the response includes a `failureReason`
    # key, which describes why the job failed.
    json_operation create_dataset_export_job, "CreateDatasetExportJob", ::AWS::Personalize::CreateDatasetExportJobRequest, ::AWS::Personalize::CreateDatasetExportJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates an empty dataset group. A dataset group is a container for
    # Amazon Personalize resources. A dataset group can contain at most
    # three datasets, one for each type of dataset:
    #
    # - Item interactions
    # - Items
    # - Users
    # - Actions
    # - Action interactions
    #
    # A dataset group can be a Domain dataset group, where you specify a
    # domain and use pre-configured resources like recommenders, or a Custom
    # dataset group, where you use custom resources, such as a solution with
    # a solution version, that you deploy with a campaign. If you start with
    # a Domain dataset group, you can still add custom resources such as
    # solutions and solution versions trained with recipes for custom use
    # cases and deployed with campaigns.
    #
    # A dataset group can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - DELETE PENDING
    #
    # To get the status of the dataset group, call
    # [DescribeDatasetGroup](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDatasetGroup.html).
    # If the status shows as CREATE FAILED, the response includes a
    # `failureReason` key, which describes why the creation failed.
    #
    # **Note:**
    #
    # You must wait until the `status` of the dataset group is `ACTIVE`
    # before adding a dataset to the group.
    #
    # You can specify an Key Management Service (KMS) key to encrypt the
    # datasets in the group. If you specify a KMS key, you must also include
    # an Identity and Access Management (IAM) role that has permission to
    # access the key.
    #
    # **APIs that require a dataset group ARN in the request**
    #
    # - [CreateDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataset.html)
    # - [CreateEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateEventTracker.html)
    # - [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html)
    #
    # **Related APIs**
    #
    # - [ListDatasetGroups](https://docs.aws.amazon.com/personalize/latest/dg/API_ListDatasetGroups.html)
    # - [DescribeDatasetGroup](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDatasetGroup.html)
    # - [DeleteDatasetGroup](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteDatasetGroup.html)
    json_operation create_dataset_group, "CreateDatasetGroup", ::AWS::Personalize::CreateDatasetGroupRequest, ::AWS::Personalize::CreateDatasetGroupResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, TooManyTagsException]

    # Creates a job that imports training data from your data source (an
    # Amazon S3 bucket) to an Amazon Personalize dataset. To allow Amazon
    # Personalize to import the training data, you must specify an IAM
    # service role that has permission to read from the data source, as
    # Amazon Personalize makes a copy of your data and processes it
    # internally. For information on granting access to your Amazon S3
    # bucket, see [Giving Amazon Personalize Access to Amazon S3
    # Resources](https://docs.aws.amazon.com/personalize/latest/dg/granting-personalize-s3-access.html).
    #
    # If you already created a recommender or deployed a custom solution
    # version with a campaign, how new bulk records influence
    # recommendations depends on the domain use case or recipe that you use.
    # For more information, see [How new data influences real-time
    # recommendations](https://docs.aws.amazon.com/personalize/latest/dg/how-new-data-influences-recommendations.html).
    #
    # **Important:**
    #
    # By default, a dataset import job replaces any existing data in the
    # dataset that you imported in bulk. To add new records without
    # replacing existing data, specify INCREMENTAL for the import mode in
    # the CreateDatasetImportJob operation.
    #
    # **Status**
    #
    # A dataset import job can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    #
    # To get the status of the import job, call
    # [DescribeDatasetImportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDatasetImportJob.html),
    # providing the Amazon Resource Name (ARN) of the dataset import job.
    # The dataset import is complete when the status shows as ACTIVE. If the
    # status shows as CREATE FAILED, the response includes a `failureReason`
    # key, which describes why the job failed.
    #
    # **Note:**
    #
    # Importing takes time. You must wait until the status shows as ACTIVE
    # before training a model using the dataset.
    #
    # **Related APIs**
    #
    # - [ListDatasetImportJobs](https://docs.aws.amazon.com/personalize/latest/dg/API_ListDatasetImportJobs.html)
    # - [DescribeDatasetImportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeDatasetImportJob.html)
    json_operation create_dataset_import_job, "CreateDatasetImportJob", ::AWS::Personalize::CreateDatasetImportJobRequest, ::AWS::Personalize::CreateDatasetImportJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates an event tracker that you use when adding event data to a
    # specified dataset group using the
    # [PutEvents](https://docs.aws.amazon.com/personalize/latest/dg/API_UBS_PutEvents.html)
    # API.
    #
    # **Note:**
    #
    # Only one event tracker can be associated with a dataset group. You
    # will get an error if you call `CreateEventTracker` using the same
    # dataset group as an existing event tracker.
    #
    # When you create an event tracker, the response includes a tracking ID,
    # which you pass as a parameter when you use the
    # [PutEvents](https://docs.aws.amazon.com/personalize/latest/dg/API_UBS_PutEvents.html)
    # operation. Amazon Personalize then appends the event data to the Item
    # interactions dataset of the dataset group you specify in your event
    # tracker.
    #
    # The event tracker can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # To get the status of the event tracker, call
    # [DescribeEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeEventTracker.html).
    #
    # **Note:**
    #
    # The event tracker must be in the ACTIVE state before using the
    # tracking ID.
    #
    # **Related APIs**
    #
    # - [ListEventTrackers](https://docs.aws.amazon.com/personalize/latest/dg/API_ListEventTrackers.html)
    # - [DescribeEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeEventTracker.html)
    # - [DeleteEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteEventTracker.html)
    json_operation create_event_tracker, "CreateEventTracker", ::AWS::Personalize::CreateEventTrackerRequest, ::AWS::Personalize::CreateEventTrackerResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates a recommendation filter. For more information, see [Filtering
    # recommendations and user
    # segments](https://docs.aws.amazon.com/personalize/latest/dg/filter.html).
    json_operation create_filter, "CreateFilter", ::AWS::Personalize::CreateFilterRequest, ::AWS::Personalize::CreateFilterResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, TooManyTagsException]

    # Creates a metric attribution. A metric attribution creates reports on
    # the data that you import into Amazon Personalize. Depending on how you
    # imported the data, you can view reports in Amazon CloudWatch or Amazon
    # S3. For more information, see [Measuring impact of
    # recommendations](https://docs.aws.amazon.com/personalize/latest/dg/measuring-recommendation-impact.html).
    json_operation create_metric_attribution, "CreateMetricAttribution", ::AWS::Personalize::CreateMetricAttributionRequest, ::AWS::Personalize::CreateMetricAttributionResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Creates a recommender with the recipe (a Domain dataset group use
    # case) you specify. You create recommenders for a Domain dataset group
    # and specify the recommender's Amazon Resource Name (ARN) when you make
    # a
    # [GetRecommendations](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetRecommendations.html)
    # request.
    #
    # **Minimum recommendation requests per second**
    #
    # **Important:**
    #
    # A high `minRecommendationRequestsPerSecond` will increase your bill.
    # We recommend starting with 1 for `minRecommendationRequestsPerSecond`
    # (the default). Track your usage using Amazon CloudWatch metrics, and
    # increase the `minRecommendationRequestsPerSecond` as necessary.
    #
    # When you create a recommender, you can configure the recommender's
    # minimum recommendation requests per second. The minimum recommendation
    # requests per second (`minRecommendationRequestsPerSecond`) specifies
    # the baseline recommendation request throughput provisioned by Amazon
    # Personalize. The default minRecommendationRequestsPerSecond is `1`. A
    # recommendation request is a single `GetRecommendations` operation.
    # Request throughput is measured in requests per second and Amazon
    # Personalize uses your requests per second to derive your requests per
    # hour and the price of your recommender usage.
    #
    # If your requests per second increases beyond
    # `minRecommendationRequestsPerSecond`, Amazon Personalize auto-scales
    # the provisioned capacity up and down, but never below
    # `minRecommendationRequestsPerSecond`. There's a short time delay while
    # the capacity is increased that might cause loss of requests.
    #
    # Your bill is the greater of either the minimum requests per hour
    # (based on minRecommendationRequestsPerSecond) or the actual number of
    # requests. The actual request throughput used is calculated as the
    # average requests/second within a one-hour window.
    #
    # We recommend starting with the default
    # `minRecommendationRequestsPerSecond`, track your usage using Amazon
    # CloudWatch metrics, and then increase the
    # `minRecommendationRequestsPerSecond` as necessary.
    #
    # **Status**
    #
    # A recommender can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - STOP PENDING > STOP IN_PROGRESS > INACTIVE > START PENDING > START
    #   IN_PROGRESS > ACTIVE
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # To get the recommender status, call
    # [DescribeRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeRecommender.html).
    #
    # **Note:**
    #
    # Wait until the `status` of the recommender is `ACTIVE` before asking
    # the recommender for recommendations.
    #
    # **Related APIs**
    #
    # - [ListRecommenders](https://docs.aws.amazon.com/personalize/latest/dg/API_ListRecommenders.html)
    # - [DescribeRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeRecommender.html)
    # - [UpdateRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_UpdateRecommender.html)
    # - [DeleteRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteRecommender.html)
    json_operation create_recommender, "CreateRecommender", ::AWS::Personalize::CreateRecommenderRequest, ::AWS::Personalize::CreateRecommenderResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Creates an Amazon Personalize schema from the specified schema string.
    # The schema you create must be in Avro JSON format.
    #
    # Amazon Personalize recognizes three schema variants. Each schema is
    # associated with a dataset type and has a set of required field and
    # keywords. If you are creating a schema for a dataset in a Domain
    # dataset group, you provide the domain of the Domain dataset group. You
    # specify a schema when you call
    # [CreateDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataset.html).
    #
    # **Related APIs**
    #
    # - [ListSchemas](https://docs.aws.amazon.com/personalize/latest/dg/API_ListSchemas.html)
    # - [DescribeSchema](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSchema.html)
    # - [DeleteSchema](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteSchema.html)
    json_operation create_schema, "CreateSchema", ::AWS::Personalize::CreateSchemaRequest, ::AWS::Personalize::CreateSchemaResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException]

    # **Important:**
    #
    # By default, all new solutions use automatic training. With automatic
    # training, you incur training costs while your solution is active. To
    # avoid unnecessary costs, when you are finished you can [update the
    # solution](https://docs.aws.amazon.com/personalize/latest/dg/API_UpdateSolution.html)
    # to turn off automatic training. For information about training costs,
    # see [Amazon Personalize
    # pricing](https://aws.amazon.com/personalize/pricing/).
    #
    # Creates the configuration for training a model (creating a solution
    # version). This configuration includes the recipe to use for model
    # training and optional training configuration, such as columns to use
    # in training and feature transformation parameters. For more
    # information about configuring a solution, see [Creating and
    # configuring a
    # solution](https://docs.aws.amazon.com/personalize/latest/dg/customizing-solution-config.html).
    #
    # By default, new solutions use automatic training to create solution
    # versions every 7 days. You can change the training frequency.
    # Automatic solution version creation starts within one hour after the
    # solution is ACTIVE. If you manually create a solution version within
    # the hour, the solution skips the first automatic training. For more
    # information, see [Configuring automatic
    # training](https://docs.aws.amazon.com/personalize/latest/dg/solution-config-auto-training.html).
    #
    # To turn off automatic training, set `performAutoTraining` to false. If
    # you turn off automatic training, you must manually create a solution
    # version by calling the
    # [CreateSolutionVersion](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolutionVersion.html)
    # operation.
    #
    # After training starts, you can get the solution version's Amazon
    # Resource Name (ARN) with the
    # [ListSolutionVersions](https://docs.aws.amazon.com/personalize/latest/dg/API_ListSolutionVersions.html)
    # API operation. To get its status, use the
    # [DescribeSolutionVersion](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolutionVersion.html).
    #
    # After training completes you can evaluate model accuracy by calling
    # [GetSolutionMetrics](https://docs.aws.amazon.com/personalize/latest/dg/API_GetSolutionMetrics.html).
    # When you are satisfied with the solution version, you deploy it using
    # [CreateCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateCampaign.html).
    # The campaign provides recommendations to a client through the
    # [GetRecommendations](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetRecommendations.html)
    # API.
    #
    # **Note:**
    #
    # Amazon Personalize doesn't support configuring the `hpoObjective` for
    # solution hyperparameter optimization at this time.
    #
    # **Status**
    #
    # A solution can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # To get the status of the solution, call
    # [DescribeSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolution.html).
    # If you use manual training, the status must be ACTIVE before you call
    # `CreateSolutionVersion`.
    #
    # **Related APIs**
    #
    # - [UpdateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_UpdateSolution.html)
    # - [ListSolutions](https://docs.aws.amazon.com/personalize/latest/dg/API_ListSolutions.html)
    # - [CreateSolutionVersion](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolutionVersion.html)
    # - [DescribeSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolution.html)
    # - [DeleteSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteSolution.html)
    #
    # - [ListSolutionVersions](https://docs.aws.amazon.com/personalize/latest/dg/API_ListSolutionVersions.html)
    # - [DescribeSolutionVersion](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolutionVersion.html)
    json_operation create_solution, "CreateSolution", ::AWS::Personalize::CreateSolutionRequest, ::AWS::Personalize::CreateSolutionResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Trains or retrains an active solution in a Custom dataset group. A
    # solution is created using the
    # [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html)
    # operation and must be in the ACTIVE state before calling
    # `CreateSolutionVersion`. A new version of the solution is created
    # every time you call this operation.
    #
    # **Status**
    #
    # A solution version can be in one of the following states:
    #
    # - CREATE PENDING
    # - CREATE IN_PROGRESS
    # - ACTIVE
    # - CREATE FAILED
    # - CREATE STOPPING
    # - CREATE STOPPED
    #
    # To get the status of the version, call
    # [DescribeSolutionVersion](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolutionVersion.html).
    # Wait until the status shows as ACTIVE before calling `CreateCampaign`.
    #
    # If the status shows as CREATE FAILED, the response includes a
    # `failureReason` key, which describes why the job failed.
    #
    # **Related APIs**
    #
    # - [ListSolutionVersions](https://docs.aws.amazon.com/personalize/latest/dg/API_ListSolutionVersions.html)
    # - [DescribeSolutionVersion](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolutionVersion.html)
    # - [ListSolutions](https://docs.aws.amazon.com/personalize/latest/dg/API_ListSolutions.html)
    # - [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html)
    # - [DescribeSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolution.html)
    # - [DeleteSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_DeleteSolution.html)
    json_operation create_solution_version, "CreateSolutionVersion", ::AWS::Personalize::CreateSolutionVersionRequest, ::AWS::Personalize::CreateSolutionVersionResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Removes a campaign by deleting the solution deployment. The solution
    # that the campaign is based on is not deleted and can be redeployed
    # when needed. A deleted campaign can no longer be specified in a
    # [GetRecommendations](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetRecommendations.html)
    # request. For information on creating campaigns, see
    # [CreateCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateCampaign.html).
    json_operation delete_campaign, "DeleteCampaign", ::AWS::Personalize::DeleteCampaignRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a dataset. You can't delete a dataset if an associated
    # `DatasetImportJob` or `SolutionVersion` is in the CREATE PENDING or IN
    # PROGRESS state. For more information about deleting datasets, see
    # [Deleting a
    # dataset](https://docs.aws.amazon.com/personalize/latest/dg/delete-dataset.html).
    json_operation delete_dataset, "DeleteDataset", ::AWS::Personalize::DeleteDatasetRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a dataset group. Before you delete a dataset group, you must
    # delete the following:
    #
    # - All associated event trackers.
    # - All associated solutions.
    # - All datasets in the dataset group.
    json_operation delete_dataset_group, "DeleteDatasetGroup", ::AWS::Personalize::DeleteDatasetGroupRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes the event tracker. Does not delete the dataset from the
    # dataset group. For more information on event trackers, see
    # [CreateEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateEventTracker.html).
    json_operation delete_event_tracker, "DeleteEventTracker", ::AWS::Personalize::DeleteEventTrackerRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a filter.
    json_operation delete_filter, "DeleteFilter", ::AWS::Personalize::DeleteFilterRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a metric attribution.
    json_operation delete_metric_attribution, "DeleteMetricAttribution", ::AWS::Personalize::DeleteMetricAttributionRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deactivates and removes a recommender. A deleted recommender can no
    # longer be specified in a
    # [GetRecommendations](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetRecommendations.html)
    # request.
    json_operation delete_recommender, "DeleteRecommender", ::AWS::Personalize::DeleteRecommenderRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a schema. Before deleting a schema, you must delete all
    # datasets referencing the schema. For more information on schemas, see
    # [CreateSchema](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSchema.html).
    json_operation delete_schema, "DeleteSchema", ::AWS::Personalize::DeleteSchemaRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes all versions of a solution and the `Solution` object itself.
    # Before deleting a solution, you must delete all campaigns based on the
    # solution. To determine what campaigns are using the solution, call
    # [ListCampaigns](https://docs.aws.amazon.com/personalize/latest/dg/API_ListCampaigns.html)
    # and supply the Amazon Resource Name (ARN) of the solution. You can't
    # delete a solution if an associated `SolutionVersion` is in the CREATE
    # PENDING or IN PROGRESS state. For more information on solutions, see
    # [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html).
    json_operation delete_solution, "DeleteSolution", ::AWS::Personalize::DeleteSolutionRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Describes the given algorithm.
    json_operation describe_algorithm, "DescribeAlgorithm", ::AWS::Personalize::DescribeAlgorithmRequest, ::AWS::Personalize::DescribeAlgorithmResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets the properties of a batch inference job including name, Amazon
    # Resource Name (ARN), status, input and output configurations, and the
    # ARN of the solution version used to generate the recommendations.
    json_operation describe_batch_inference_job, "DescribeBatchInferenceJob", ::AWS::Personalize::DescribeBatchInferenceJobRequest, ::AWS::Personalize::DescribeBatchInferenceJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets the properties of a batch segment job including name, Amazon
    # Resource Name (ARN), status, input and output configurations, and the
    # ARN of the solution version used to generate segments.
    json_operation describe_batch_segment_job, "DescribeBatchSegmentJob", ::AWS::Personalize::DescribeBatchSegmentJobRequest, ::AWS::Personalize::DescribeBatchSegmentJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the given campaign, including its status.
    #
    # A campaign can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # When the `status` is `CREATE FAILED`, the response includes the
    # `failureReason` key, which describes why.
    #
    # For more information on campaigns, see
    # [CreateCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateCampaign.html).
    json_operation describe_campaign, "DescribeCampaign", ::AWS::Personalize::DescribeCampaignRequest, ::AWS::Personalize::DescribeCampaignResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the data deletion job created by
    # [CreateDataDeletionJob](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataDeletionJob.html),
    # including the job status.
    json_operation describe_data_deletion_job, "DescribeDataDeletionJob", ::AWS::Personalize::DescribeDataDeletionJobRequest, ::AWS::Personalize::DescribeDataDeletionJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the given dataset. For more information on datasets, see
    # [CreateDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataset.html).
    json_operation describe_dataset, "DescribeDataset", ::AWS::Personalize::DescribeDatasetRequest, ::AWS::Personalize::DescribeDatasetResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the dataset export job created by
    # [CreateDatasetExportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetExportJob.html),
    # including the export job status.
    json_operation describe_dataset_export_job, "DescribeDatasetExportJob", ::AWS::Personalize::DescribeDatasetExportJobRequest, ::AWS::Personalize::DescribeDatasetExportJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the given dataset group. For more information on dataset
    # groups, see
    # [CreateDatasetGroup](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetGroup.html).
    json_operation describe_dataset_group, "DescribeDatasetGroup", ::AWS::Personalize::DescribeDatasetGroupRequest, ::AWS::Personalize::DescribeDatasetGroupResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the dataset import job created by
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetImportJob.html),
    # including the import job status.
    json_operation describe_dataset_import_job, "DescribeDatasetImportJob", ::AWS::Personalize::DescribeDatasetImportJobRequest, ::AWS::Personalize::DescribeDatasetImportJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes an event tracker. The response includes the `trackingId` and
    # `status` of the event tracker. For more information on event trackers,
    # see
    # [CreateEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateEventTracker.html).
    json_operation describe_event_tracker, "DescribeEventTracker", ::AWS::Personalize::DescribeEventTrackerRequest, ::AWS::Personalize::DescribeEventTrackerResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the given feature transformation.
    json_operation describe_feature_transformation, "DescribeFeatureTransformation", ::AWS::Personalize::DescribeFeatureTransformationRequest, ::AWS::Personalize::DescribeFeatureTransformationResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a filter's properties.
    json_operation describe_filter, "DescribeFilter", ::AWS::Personalize::DescribeFilterRequest, ::AWS::Personalize::DescribeFilterResponse,
      errors: [InvalidInputException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Describes a metric attribution.
    json_operation describe_metric_attribution, "DescribeMetricAttribution", ::AWS::Personalize::DescribeMetricAttributionRequest, ::AWS::Personalize::DescribeMetricAttributionResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a recipe.
    #
    # A recipe contains three items:
    #
    # - An algorithm that trains a model.
    # - Hyperparameters that govern the training.
    # - Feature transformation information for modifying the input data
    #   before training.
    #
    # Amazon Personalize provides a set of predefined recipes. You specify a
    # recipe when you create a solution with the
    # [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html)
    # API. `CreateSolution` trains a model by using the algorithm in the
    # specified recipe and a training dataset. The solution, when deployed
    # as a campaign, can provide recommendations using the
    # [GetRecommendations](https://docs.aws.amazon.com/personalize/latest/dg/API_RS_GetRecommendations.html)
    # API.
    json_operation describe_recipe, "DescribeRecipe", ::AWS::Personalize::DescribeRecipeRequest, ::AWS::Personalize::DescribeRecipeResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the given recommender, including its status.
    #
    # A recommender can be in one of the following states:
    #
    # - CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    # - STOP PENDING > STOP IN_PROGRESS > INACTIVE > START PENDING > START
    #   IN_PROGRESS > ACTIVE
    # - DELETE PENDING > DELETE IN_PROGRESS
    #
    # When the `status` is `CREATE FAILED`, the response includes the
    # `failureReason` key, which describes why.
    #
    # The `modelMetrics` key is null when the recommender is being created
    # or deleted.
    #
    # For more information on recommenders, see
    # [CreateRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateRecommender.html).
    json_operation describe_recommender, "DescribeRecommender", ::AWS::Personalize::DescribeRecommenderRequest, ::AWS::Personalize::DescribeRecommenderResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a schema. For more information on schemas, see
    # [CreateSchema](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSchema.html).
    json_operation describe_schema, "DescribeSchema", ::AWS::Personalize::DescribeSchemaRequest, ::AWS::Personalize::DescribeSchemaResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a solution. For more information on solutions, see
    # [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html).
    json_operation describe_solution, "DescribeSolution", ::AWS::Personalize::DescribeSolutionRequest, ::AWS::Personalize::DescribeSolutionResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a specific version of a solution. For more information on
    # solutions, see
    # [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html)
    json_operation describe_solution_version, "DescribeSolutionVersion", ::AWS::Personalize::DescribeSolutionVersionRequest, ::AWS::Personalize::DescribeSolutionVersionResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets the metrics for the specified solution version.
    json_operation get_solution_metrics, "GetSolutionMetrics", ::AWS::Personalize::GetSolutionMetricsRequest, ::AWS::Personalize::GetSolutionMetricsResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Gets a list of the batch inference jobs that have been performed off
    # of a solution version.
    json_operation list_batch_inference_jobs, "ListBatchInferenceJobs", ::AWS::Personalize::ListBatchInferenceJobsRequest, ::AWS::Personalize::ListBatchInferenceJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Gets a list of the batch segment jobs that have been performed off of
    # a solution version that you specify.
    json_operation list_batch_segment_jobs, "ListBatchSegmentJobs", ::AWS::Personalize::ListBatchSegmentJobsRequest, ::AWS::Personalize::ListBatchSegmentJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of campaigns that use the given solution. When a
    # solution is not specified, all the campaigns associated with the
    # account are listed. The response provides the properties for each
    # campaign, including the Amazon Resource Name (ARN). For more
    # information on campaigns, see
    # [CreateCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateCampaign.html).
    json_operation list_campaigns, "ListCampaigns", ::AWS::Personalize::ListCampaignsRequest, ::AWS::Personalize::ListCampaignsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of data deletion jobs for a dataset group ordered by
    # creation time, with the most recent first. When a dataset group is not
    # specified, all the data deletion jobs associated with the account are
    # listed. The response provides the properties for each job, including
    # the Amazon Resource Name (ARN). For more information on data deletion
    # jobs, see [Deleting
    # users](https://docs.aws.amazon.com/personalize/latest/dg/delete-records.html).
    json_operation list_data_deletion_jobs, "ListDataDeletionJobs", ::AWS::Personalize::ListDataDeletionJobsRequest, ::AWS::Personalize::ListDataDeletionJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of dataset export jobs that use the given dataset. When
    # a dataset is not specified, all the dataset export jobs associated
    # with the account are listed. The response provides the properties for
    # each dataset export job, including the Amazon Resource Name (ARN). For
    # more information on dataset export jobs, see
    # [CreateDatasetExportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetExportJob.html).
    # For more information on datasets, see
    # [CreateDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataset.html).
    json_operation list_dataset_export_jobs, "ListDatasetExportJobs", ::AWS::Personalize::ListDatasetExportJobsRequest, ::AWS::Personalize::ListDatasetExportJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of dataset groups. The response provides the properties
    # for each dataset group, including the Amazon Resource Name (ARN). For
    # more information on dataset groups, see
    # [CreateDatasetGroup](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetGroup.html).
    json_operation list_dataset_groups, "ListDatasetGroups", ::AWS::Personalize::ListDatasetGroupsRequest, ::AWS::Personalize::ListDatasetGroupsResponse,
      errors: [InvalidNextTokenException]

    # Returns a list of dataset import jobs that use the given dataset. When
    # a dataset is not specified, all the dataset import jobs associated
    # with the account are listed. The response provides the properties for
    # each dataset import job, including the Amazon Resource Name (ARN). For
    # more information on dataset import jobs, see
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDatasetImportJob.html).
    # For more information on datasets, see
    # [CreateDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataset.html).
    json_operation list_dataset_import_jobs, "ListDatasetImportJobs", ::AWS::Personalize::ListDatasetImportJobsRequest, ::AWS::Personalize::ListDatasetImportJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns the list of datasets contained in the given dataset group. The
    # response provides the properties for each dataset, including the
    # Amazon Resource Name (ARN). For more information on datasets, see
    # [CreateDataset](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateDataset.html).
    json_operation list_datasets, "ListDatasets", ::AWS::Personalize::ListDatasetsRequest, ::AWS::Personalize::ListDatasetsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns the list of event trackers associated with the account. The
    # response provides the properties for each event tracker, including the
    # Amazon Resource Name (ARN) and tracking ID. For more information on
    # event trackers, see
    # [CreateEventTracker](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateEventTracker.html).
    json_operation list_event_trackers, "ListEventTrackers", ::AWS::Personalize::ListEventTrackersRequest, ::AWS::Personalize::ListEventTrackersResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Lists all filters that belong to a given dataset group.
    json_operation list_filters, "ListFilters", ::AWS::Personalize::ListFiltersRequest, ::AWS::Personalize::ListFiltersResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Lists the metrics for the metric attribution.
    json_operation list_metric_attribution_metrics, "ListMetricAttributionMetrics", ::AWS::Personalize::ListMetricAttributionMetricsRequest, ::AWS::Personalize::ListMetricAttributionMetricsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Lists metric attributions.
    json_operation list_metric_attributions, "ListMetricAttributions", ::AWS::Personalize::ListMetricAttributionsRequest, ::AWS::Personalize::ListMetricAttributionsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of available recipes. The response provides the
    # properties for each recipe, including the recipe's Amazon Resource
    # Name (ARN).
    json_operation list_recipes, "ListRecipes", ::AWS::Personalize::ListRecipesRequest, ::AWS::Personalize::ListRecipesResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of recommenders in a given Domain dataset group. When a
    # Domain dataset group is not specified, all the recommenders associated
    # with the account are listed. The response provides the properties for
    # each recommender, including the Amazon Resource Name (ARN). For more
    # information on recommenders, see
    # [CreateRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateRecommender.html).
    json_operation list_recommenders, "ListRecommenders", ::AWS::Personalize::ListRecommendersRequest, ::AWS::Personalize::ListRecommendersResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns the list of schemas associated with the account. The response
    # provides the properties for each schema, including the Amazon Resource
    # Name (ARN). For more information on schemas, see
    # [CreateSchema](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSchema.html).
    json_operation list_schemas, "ListSchemas", ::AWS::Personalize::ListSchemasRequest, ::AWS::Personalize::ListSchemasResponse,
      errors: [InvalidNextTokenException]

    # Returns a list of solutions in a given dataset group. When a dataset
    # group is not specified, all the solutions associated with the account
    # are listed. The response provides the properties for each solution,
    # including the Amazon Resource Name (ARN). For more information on
    # solutions, see
    # [CreateSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_CreateSolution.html).
    json_operation list_solutions, "ListSolutions", ::AWS::Personalize::ListSolutionsRequest, ::AWS::Personalize::ListSolutionsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of solution versions for the given solution. When a
    # solution is not specified, all the solution versions associated with
    # the account are listed. The response provides the properties for each
    # solution version, including the Amazon Resource Name (ARN).
    json_operation list_solution_versions, "ListSolutionVersions", ::AWS::Personalize::ListSolutionVersionsRequest, ::AWS::Personalize::ListSolutionVersionsResponse,
      errors: [InvalidInputException, InvalidNextTokenException, ResourceNotFoundException]

    # Get a list of
    # [tags](https://docs.aws.amazon.com/personalize/latest/dg/tagging-resources.html)
    # attached to a resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Personalize::ListTagsForResourceRequest, ::AWS::Personalize::ListTagsForResourceResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Starts a recommender that is INACTIVE. Starting a recommender does not
    # create any new models, but resumes billing and automatic retraining
    # for the recommender.
    json_operation start_recommender, "StartRecommender", ::AWS::Personalize::StartRecommenderRequest, ::AWS::Personalize::StartRecommenderResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Stops a recommender that is ACTIVE. Stopping a recommender halts
    # billing and automatic retraining for the recommender.
    json_operation stop_recommender, "StopRecommender", ::AWS::Personalize::StopRecommenderRequest, ::AWS::Personalize::StopRecommenderResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Stops creating a solution version that is in a state of CREATE_PENDING
    # or CREATE IN_PROGRESS.
    #
    # Depending on the current state of the solution version, the solution
    # version state changes as follows:
    #
    # - CREATE_PENDING > CREATE_STOPPED or
    # - CREATE_IN_PROGRESS > CREATE_STOPPING > CREATE_STOPPED
    #
    # You are billed for all of the training completed up until you stop the
    # solution version creation. You cannot resume creating a solution
    # version once it has been stopped.
    json_operation stop_solution_version_creation, "StopSolutionVersionCreation", ::AWS::Personalize::StopSolutionVersionCreationRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Add a list of tags to a resource.
    json_operation tag_resource, "TagResource", ::AWS::Personalize::TagResourceRequest, ::AWS::Personalize::TagResourceResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Removes the specified tags that are attached to a resource. For more
    # information, see [Removing tags from Amazon Personalize
    # resources](https://docs.aws.amazon.com/personalize/latest/dg/tags-remove.html).
    json_operation untag_resource, "UntagResource", ::AWS::Personalize::UntagResourceRequest, ::AWS::Personalize::UntagResourceResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException, TooManyTagKeysException]

    # Updates a campaign to deploy a retrained solution version with an
    # existing campaign, change your campaign's `minProvisionedTPS`, or
    # modify your campaign's configuration. For example, you can set
    # `enableMetadataWithRecommendations` to true for an existing campaign.
    #
    # To update a campaign to start automatically using the latest solution
    # version, specify the following:
    #
    # - For the `SolutionVersionArn` parameter, specify the Amazon Resource
    #   Name (ARN) of your solution in `SolutionArn/$LATEST` format.
    # - In the `campaignConfig`, set `syncWithLatestSolutionVersion` to
    #   `true`.
    #
    # To update a campaign, the campaign status must be ACTIVE or CREATE
    # FAILED. Check the campaign status using the
    # [DescribeCampaign](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeCampaign.html)
    # operation.
    #
    # **Note:**
    #
    # You can still get recommendations from a campaign while an update is
    # in progress. The campaign will use the previous solution version and
    # campaign configuration to generate recommendations until the latest
    # campaign update status is `Active`.
    #
    # For more information about updating a campaign, including code
    # samples, see [Updating a
    # campaign](https://docs.aws.amazon.com/personalize/latest/dg/update-campaigns.html).
    # For more information about campaigns, see [Creating a
    # campaign](https://docs.aws.amazon.com/personalize/latest/dg/campaigns.html).
    json_operation update_campaign, "UpdateCampaign", ::AWS::Personalize::UpdateCampaignRequest, ::AWS::Personalize::UpdateCampaignResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Update a dataset to replace its schema with a new or existing one. For
    # more information, see [Replacing a dataset's
    # schema](https://docs.aws.amazon.com/personalize/latest/dg/updating-dataset-schema.html).
    json_operation update_dataset, "UpdateDataset", ::AWS::Personalize::UpdateDatasetRequest, ::AWS::Personalize::UpdateDatasetResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Updates a metric attribution.
    json_operation update_metric_attribution, "UpdateMetricAttribution", ::AWS::Personalize::UpdateMetricAttributionRequest, ::AWS::Personalize::UpdateMetricAttributionResponse,
      errors: [InvalidInputException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Updates the recommender to modify the recommender configuration. If
    # you update the recommender to modify the columns used in training,
    # Amazon Personalize automatically starts a full retraining of the
    # models backing your recommender. While the update completes, you can
    # still get recommendations from the recommender. The recommender uses
    # the previous configuration until the update completes. To track the
    # status of this update, use the `latestRecommenderUpdate` returned in
    # the
    # [DescribeRecommender](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeRecommender.html)
    # operation.
    json_operation update_recommender, "UpdateRecommender", ::AWS::Personalize::UpdateRecommenderRequest, ::AWS::Personalize::UpdateRecommenderResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Updates an Amazon Personalize solution to use a different automatic
    # training configuration. When you update a solution, you can change
    # whether the solution uses automatic training, and you can change the
    # training frequency. For more information about updating a solution,
    # see [Updating a
    # solution](https://docs.aws.amazon.com/personalize/latest/dg/updating-solution.html).
    #
    # A solution update can be in one of the following states:
    #
    # CREATE PENDING > CREATE IN_PROGRESS > ACTIVE -or- CREATE FAILED
    #
    # To get the status of a solution update, call the
    # [DescribeSolution](https://docs.aws.amazon.com/personalize/latest/dg/API_DescribeSolution.html)
    # API operation and find the status in the `latestSolutionUpdate`.
    json_operation update_solution, "UpdateSolution", ::AWS::Personalize::UpdateSolutionRequest, ::AWS::Personalize::UpdateSolutionResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceInUseException, ResourceNotFoundException]

    def list_batch_inference_jobs_pages(input : ListBatchInferenceJobsRequest) : ::Iterator(ListBatchInferenceJobsResponse)
      Paginators::ListBatchInferenceJobs.new(self, input)
    end

    define_kwargs_overload(:list_batch_inference_jobs_pages, ListBatchInferenceJobsRequest, ::Iterator(ListBatchInferenceJobsResponse))

    def list_batch_inference_jobs_each_item(input : ListBatchInferenceJobsRequest) : ::Iterator(BatchInferenceJobSummary)
      list_batch_inference_jobs_pages(input).flat_map do |page|
        page.batch_inference_jobs || ::Array(BatchInferenceJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_inference_jobs_each_item, ListBatchInferenceJobsRequest, ::Iterator(BatchInferenceJobSummary))

    def list_batch_segment_jobs_pages(input : ListBatchSegmentJobsRequest) : ::Iterator(ListBatchSegmentJobsResponse)
      Paginators::ListBatchSegmentJobs.new(self, input)
    end

    define_kwargs_overload(:list_batch_segment_jobs_pages, ListBatchSegmentJobsRequest, ::Iterator(ListBatchSegmentJobsResponse))

    def list_batch_segment_jobs_each_item(input : ListBatchSegmentJobsRequest) : ::Iterator(BatchSegmentJobSummary)
      list_batch_segment_jobs_pages(input).flat_map do |page|
        page.batch_segment_jobs || ::Array(BatchSegmentJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_segment_jobs_each_item, ListBatchSegmentJobsRequest, ::Iterator(BatchSegmentJobSummary))

    def list_campaigns_pages(input : ListCampaignsRequest) : ::Iterator(ListCampaignsResponse)
      Paginators::ListCampaigns.new(self, input)
    end

    define_kwargs_overload(:list_campaigns_pages, ListCampaignsRequest, ::Iterator(ListCampaignsResponse))

    def list_campaigns_each_item(input : ListCampaignsRequest) : ::Iterator(CampaignSummary)
      list_campaigns_pages(input).flat_map do |page|
        page.campaigns || ::Array(CampaignSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_campaigns_each_item, ListCampaignsRequest, ::Iterator(CampaignSummary))

    def list_dataset_export_jobs_pages(input : ListDatasetExportJobsRequest) : ::Iterator(ListDatasetExportJobsResponse)
      Paginators::ListDatasetExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_dataset_export_jobs_pages, ListDatasetExportJobsRequest, ::Iterator(ListDatasetExportJobsResponse))

    def list_dataset_export_jobs_each_item(input : ListDatasetExportJobsRequest) : ::Iterator(DatasetExportJobSummary)
      list_dataset_export_jobs_pages(input).flat_map do |page|
        page.dataset_export_jobs || ::Array(DatasetExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_export_jobs_each_item, ListDatasetExportJobsRequest, ::Iterator(DatasetExportJobSummary))

    def list_dataset_groups_pages(input : ListDatasetGroupsRequest) : ::Iterator(ListDatasetGroupsResponse)
      Paginators::ListDatasetGroups.new(self, input)
    end

    define_kwargs_overload(:list_dataset_groups_pages, ListDatasetGroupsRequest, ::Iterator(ListDatasetGroupsResponse))

    def list_dataset_groups_each_item(input : ListDatasetGroupsRequest) : ::Iterator(DatasetGroupSummary)
      list_dataset_groups_pages(input).flat_map do |page|
        page.dataset_groups || ::Array(DatasetGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_groups_each_item, ListDatasetGroupsRequest, ::Iterator(DatasetGroupSummary))

    def list_dataset_import_jobs_pages(input : ListDatasetImportJobsRequest) : ::Iterator(ListDatasetImportJobsResponse)
      Paginators::ListDatasetImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_dataset_import_jobs_pages, ListDatasetImportJobsRequest, ::Iterator(ListDatasetImportJobsResponse))

    def list_dataset_import_jobs_each_item(input : ListDatasetImportJobsRequest) : ::Iterator(DatasetImportJobSummary)
      list_dataset_import_jobs_pages(input).flat_map do |page|
        page.dataset_import_jobs || ::Array(DatasetImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_import_jobs_each_item, ListDatasetImportJobsRequest, ::Iterator(DatasetImportJobSummary))

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(DatasetSummary)
      list_datasets_pages(input).flat_map do |page|
        page.datasets || ::Array(DatasetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(DatasetSummary))

    def list_event_trackers_pages(input : ListEventTrackersRequest) : ::Iterator(ListEventTrackersResponse)
      Paginators::ListEventTrackers.new(self, input)
    end

    define_kwargs_overload(:list_event_trackers_pages, ListEventTrackersRequest, ::Iterator(ListEventTrackersResponse))

    def list_event_trackers_each_item(input : ListEventTrackersRequest) : ::Iterator(EventTrackerSummary)
      list_event_trackers_pages(input).flat_map do |page|
        page.event_trackers || ::Array(EventTrackerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_trackers_each_item, ListEventTrackersRequest, ::Iterator(EventTrackerSummary))

    def list_filters_pages(input : ListFiltersRequest) : ::Iterator(ListFiltersResponse)
      Paginators::ListFilters.new(self, input)
    end

    define_kwargs_overload(:list_filters_pages, ListFiltersRequest, ::Iterator(ListFiltersResponse))

    def list_filters_each_item(input : ListFiltersRequest) : ::Iterator(FilterSummary)
      list_filters_pages(input).flat_map do |page|
        page.filters || ::Array(FilterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_filters_each_item, ListFiltersRequest, ::Iterator(FilterSummary))

    def list_metric_attribution_metrics_pages(input : ListMetricAttributionMetricsRequest) : ::Iterator(ListMetricAttributionMetricsResponse)
      Paginators::ListMetricAttributionMetrics.new(self, input)
    end

    define_kwargs_overload(:list_metric_attribution_metrics_pages, ListMetricAttributionMetricsRequest, ::Iterator(ListMetricAttributionMetricsResponse))

    def list_metric_attribution_metrics_each_item(input : ListMetricAttributionMetricsRequest) : ::Iterator(MetricAttribute)
      list_metric_attribution_metrics_pages(input).flat_map do |page|
        page.metrics || ::Array(MetricAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metric_attribution_metrics_each_item, ListMetricAttributionMetricsRequest, ::Iterator(MetricAttribute))

    def list_metric_attributions_pages(input : ListMetricAttributionsRequest) : ::Iterator(ListMetricAttributionsResponse)
      Paginators::ListMetricAttributions.new(self, input)
    end

    define_kwargs_overload(:list_metric_attributions_pages, ListMetricAttributionsRequest, ::Iterator(ListMetricAttributionsResponse))

    def list_metric_attributions_each_item(input : ListMetricAttributionsRequest) : ::Iterator(MetricAttributionSummary)
      list_metric_attributions_pages(input).flat_map do |page|
        page.metric_attributions || ::Array(MetricAttributionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metric_attributions_each_item, ListMetricAttributionsRequest, ::Iterator(MetricAttributionSummary))

    def list_recipes_pages(input : ListRecipesRequest) : ::Iterator(ListRecipesResponse)
      Paginators::ListRecipes.new(self, input)
    end

    define_kwargs_overload(:list_recipes_pages, ListRecipesRequest, ::Iterator(ListRecipesResponse))

    def list_recipes_each_item(input : ListRecipesRequest) : ::Iterator(RecipeSummary)
      list_recipes_pages(input).flat_map do |page|
        page.recipes || ::Array(RecipeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recipes_each_item, ListRecipesRequest, ::Iterator(RecipeSummary))

    def list_recommenders_pages(input : ListRecommendersRequest) : ::Iterator(ListRecommendersResponse)
      Paginators::ListRecommenders.new(self, input)
    end

    define_kwargs_overload(:list_recommenders_pages, ListRecommendersRequest, ::Iterator(ListRecommendersResponse))

    def list_recommenders_each_item(input : ListRecommendersRequest) : ::Iterator(RecommenderSummary)
      list_recommenders_pages(input).flat_map do |page|
        page.recommenders || ::Array(RecommenderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommenders_each_item, ListRecommendersRequest, ::Iterator(RecommenderSummary))

    def list_schemas_pages(input : ListSchemasRequest) : ::Iterator(ListSchemasResponse)
      Paginators::ListSchemas.new(self, input)
    end

    define_kwargs_overload(:list_schemas_pages, ListSchemasRequest, ::Iterator(ListSchemasResponse))

    def list_schemas_each_item(input : ListSchemasRequest) : ::Iterator(DatasetSchemaSummary)
      list_schemas_pages(input).flat_map do |page|
        page.schemas || ::Array(DatasetSchemaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schemas_each_item, ListSchemasRequest, ::Iterator(DatasetSchemaSummary))

    def list_solutions_pages(input : ListSolutionsRequest) : ::Iterator(ListSolutionsResponse)
      Paginators::ListSolutions.new(self, input)
    end

    define_kwargs_overload(:list_solutions_pages, ListSolutionsRequest, ::Iterator(ListSolutionsResponse))

    def list_solutions_each_item(input : ListSolutionsRequest) : ::Iterator(SolutionSummary)
      list_solutions_pages(input).flat_map do |page|
        page.solutions || ::Array(SolutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_solutions_each_item, ListSolutionsRequest, ::Iterator(SolutionSummary))

    def list_solution_versions_pages(input : ListSolutionVersionsRequest) : ::Iterator(ListSolutionVersionsResponse)
      Paginators::ListSolutionVersions.new(self, input)
    end

    define_kwargs_overload(:list_solution_versions_pages, ListSolutionVersionsRequest, ::Iterator(ListSolutionVersionsResponse))

    def list_solution_versions_each_item(input : ListSolutionVersionsRequest) : ::Iterator(SolutionVersionSummary)
      list_solution_versions_pages(input).flat_map do |page|
        page.solution_versions || ::Array(SolutionVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_solution_versions_each_item, ListSolutionVersionsRequest, ::Iterator(SolutionVersionSummary))
    OPERATIONS = {
      {name: :create_batch_inference_job, input: CreateBatchInferenceJobRequest, output: CreateBatchInferenceJobResponse, kind: :request},
      {name: :create_batch_segment_job, input: CreateBatchSegmentJobRequest, output: CreateBatchSegmentJobResponse, kind: :request},
      {name: :create_campaign, input: CreateCampaignRequest, output: CreateCampaignResponse, kind: :request},
      {name: :create_data_deletion_job, input: CreateDataDeletionJobRequest, output: CreateDataDeletionJobResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_dataset_export_job, input: CreateDatasetExportJobRequest, output: CreateDatasetExportJobResponse, kind: :request},
      {name: :create_dataset_group, input: CreateDatasetGroupRequest, output: CreateDatasetGroupResponse, kind: :request},
      {name: :create_dataset_import_job, input: CreateDatasetImportJobRequest, output: CreateDatasetImportJobResponse, kind: :request},
      {name: :create_event_tracker, input: CreateEventTrackerRequest, output: CreateEventTrackerResponse, kind: :request},
      {name: :create_filter, input: CreateFilterRequest, output: CreateFilterResponse, kind: :request},
      {name: :create_metric_attribution, input: CreateMetricAttributionRequest, output: CreateMetricAttributionResponse, kind: :request},
      {name: :create_recommender, input: CreateRecommenderRequest, output: CreateRecommenderResponse, kind: :request},
      {name: :create_schema, input: CreateSchemaRequest, output: CreateSchemaResponse, kind: :request},
      {name: :create_solution, input: CreateSolutionRequest, output: CreateSolutionResponse, kind: :request},
      {name: :create_solution_version, input: CreateSolutionVersionRequest, output: CreateSolutionVersionResponse, kind: :request},
      {name: :delete_campaign, input: DeleteCampaignRequest, output: Nil, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: Nil, kind: :request},
      {name: :delete_dataset_group, input: DeleteDatasetGroupRequest, output: Nil, kind: :request},
      {name: :delete_event_tracker, input: DeleteEventTrackerRequest, output: Nil, kind: :request},
      {name: :delete_filter, input: DeleteFilterRequest, output: Nil, kind: :request},
      {name: :delete_metric_attribution, input: DeleteMetricAttributionRequest, output: Nil, kind: :request},
      {name: :delete_recommender, input: DeleteRecommenderRequest, output: Nil, kind: :request},
      {name: :delete_schema, input: DeleteSchemaRequest, output: Nil, kind: :request},
      {name: :delete_solution, input: DeleteSolutionRequest, output: Nil, kind: :request},
      {name: :describe_algorithm, input: DescribeAlgorithmRequest, output: DescribeAlgorithmResponse, kind: :request},
      {name: :describe_batch_inference_job, input: DescribeBatchInferenceJobRequest, output: DescribeBatchInferenceJobResponse, kind: :request},
      {name: :describe_batch_segment_job, input: DescribeBatchSegmentJobRequest, output: DescribeBatchSegmentJobResponse, kind: :request},
      {name: :describe_campaign, input: DescribeCampaignRequest, output: DescribeCampaignResponse, kind: :request},
      {name: :describe_data_deletion_job, input: DescribeDataDeletionJobRequest, output: DescribeDataDeletionJobResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_dataset_export_job, input: DescribeDatasetExportJobRequest, output: DescribeDatasetExportJobResponse, kind: :request},
      {name: :describe_dataset_group, input: DescribeDatasetGroupRequest, output: DescribeDatasetGroupResponse, kind: :request},
      {name: :describe_dataset_import_job, input: DescribeDatasetImportJobRequest, output: DescribeDatasetImportJobResponse, kind: :request},
      {name: :describe_event_tracker, input: DescribeEventTrackerRequest, output: DescribeEventTrackerResponse, kind: :request},
      {name: :describe_feature_transformation, input: DescribeFeatureTransformationRequest, output: DescribeFeatureTransformationResponse, kind: :request},
      {name: :describe_filter, input: DescribeFilterRequest, output: DescribeFilterResponse, kind: :request},
      {name: :describe_metric_attribution, input: DescribeMetricAttributionRequest, output: DescribeMetricAttributionResponse, kind: :request},
      {name: :describe_recipe, input: DescribeRecipeRequest, output: DescribeRecipeResponse, kind: :request},
      {name: :describe_recommender, input: DescribeRecommenderRequest, output: DescribeRecommenderResponse, kind: :request},
      {name: :describe_schema, input: DescribeSchemaRequest, output: DescribeSchemaResponse, kind: :request},
      {name: :describe_solution, input: DescribeSolutionRequest, output: DescribeSolutionResponse, kind: :request},
      {name: :describe_solution_version, input: DescribeSolutionVersionRequest, output: DescribeSolutionVersionResponse, kind: :request},
      {name: :get_solution_metrics, input: GetSolutionMetricsRequest, output: GetSolutionMetricsResponse, kind: :request},
      {name: :list_batch_inference_jobs, input: ListBatchInferenceJobsRequest, output: ListBatchInferenceJobsResponse, kind: :request},
      {name: :list_batch_segment_jobs, input: ListBatchSegmentJobsRequest, output: ListBatchSegmentJobsResponse, kind: :request},
      {name: :list_campaigns, input: ListCampaignsRequest, output: ListCampaignsResponse, kind: :request},
      {name: :list_data_deletion_jobs, input: ListDataDeletionJobsRequest, output: ListDataDeletionJobsResponse, kind: :request},
      {name: :list_dataset_export_jobs, input: ListDatasetExportJobsRequest, output: ListDatasetExportJobsResponse, kind: :request},
      {name: :list_dataset_groups, input: ListDatasetGroupsRequest, output: ListDatasetGroupsResponse, kind: :request},
      {name: :list_dataset_import_jobs, input: ListDatasetImportJobsRequest, output: ListDatasetImportJobsResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_event_trackers, input: ListEventTrackersRequest, output: ListEventTrackersResponse, kind: :request},
      {name: :list_filters, input: ListFiltersRequest, output: ListFiltersResponse, kind: :request},
      {name: :list_metric_attribution_metrics, input: ListMetricAttributionMetricsRequest, output: ListMetricAttributionMetricsResponse, kind: :request},
      {name: :list_metric_attributions, input: ListMetricAttributionsRequest, output: ListMetricAttributionsResponse, kind: :request},
      {name: :list_recipes, input: ListRecipesRequest, output: ListRecipesResponse, kind: :request},
      {name: :list_recommenders, input: ListRecommendersRequest, output: ListRecommendersResponse, kind: :request},
      {name: :list_schemas, input: ListSchemasRequest, output: ListSchemasResponse, kind: :request},
      {name: :list_solutions, input: ListSolutionsRequest, output: ListSolutionsResponse, kind: :request},
      {name: :list_solution_versions, input: ListSolutionVersionsRequest, output: ListSolutionVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_recommender, input: StartRecommenderRequest, output: StartRecommenderResponse, kind: :request},
      {name: :stop_recommender, input: StopRecommenderRequest, output: StopRecommenderResponse, kind: :request},
      {name: :stop_solution_version_creation, input: StopSolutionVersionCreationRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_campaign, input: UpdateCampaignRequest, output: UpdateCampaignResponse, kind: :request},
      {name: :update_dataset, input: UpdateDatasetRequest, output: UpdateDatasetResponse, kind: :request},
      {name: :update_metric_attribution, input: UpdateMetricAttributionRequest, output: UpdateMetricAttributionResponse, kind: :request},
      {name: :update_recommender, input: UpdateRecommenderRequest, output: UpdateRecommenderResponse, kind: :request},
      {name: :update_solution, input: UpdateSolutionRequest, output: UpdateSolutionResponse, kind: :request},
    }
  end
end
