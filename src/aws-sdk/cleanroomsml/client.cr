require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CleanRoomsML
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "cleanrooms-ml", sdk_id: "CleanRoomsML")
    end

    # Returns a list of the configured model algorithm associations in a
    # collaboration.
    rest_operation list_collaboration_configured_model_algorithm_associations, "ListCollaborationConfiguredModelAlgorithmAssociations", ::AWS::CleanRoomsML::ListCollaborationConfiguredModelAlgorithmAssociationsRequest, ::AWS::CleanRoomsML::ListCollaborationConfiguredModelAlgorithmAssociationsResponse, "GET", "/collaborations/{collaborationIdentifier}/configured-model-algorithm-associations", path_shape: "ListCollaborationConfiguredModelAlgorithmAssociationsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns a list of the ML input channels in a collaboration.
    rest_operation list_collaboration_ml_input_channels, "ListCollaborationMLInputChannels", ::AWS::CleanRoomsML::ListCollaborationMLInputChannelsRequest, ::AWS::CleanRoomsML::ListCollaborationMLInputChannelsResponse, "GET", "/collaborations/{collaborationIdentifier}/ml-input-channels", path_shape: "ListCollaborationMLInputChannelsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns a list of the export jobs for a trained model in a
    # collaboration.
    rest_operation list_collaboration_trained_model_export_jobs, "ListCollaborationTrainedModelExportJobs", ::AWS::CleanRoomsML::ListCollaborationTrainedModelExportJobsRequest, ::AWS::CleanRoomsML::ListCollaborationTrainedModelExportJobsResponse, "GET", "/collaborations/{collaborationIdentifier}/trained-models/{trainedModelArn}/export-jobs", path_shape: "ListCollaborationTrainedModelExportJobsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns a list of trained model inference jobs in a specified
    # collaboration.
    rest_operation list_collaboration_trained_model_inference_jobs, "ListCollaborationTrainedModelInferenceJobs", ::AWS::CleanRoomsML::ListCollaborationTrainedModelInferenceJobsRequest, ::AWS::CleanRoomsML::ListCollaborationTrainedModelInferenceJobsResponse, "GET", "/collaborations/{collaborationIdentifier}/trained-model-inference-jobs", path_shape: "ListCollaborationTrainedModelInferenceJobsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns a list of the trained models in a collaboration.
    rest_operation list_collaboration_trained_models, "ListCollaborationTrainedModels", ::AWS::CleanRoomsML::ListCollaborationTrainedModelsRequest, ::AWS::CleanRoomsML::ListCollaborationTrainedModelsResponse, "GET", "/collaborations/{collaborationIdentifier}/trained-models", path_shape: "ListCollaborationTrainedModelsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns a list of tags for a provided resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CleanRoomsML::ListTagsForResourceRequest, ::AWS::CleanRoomsML::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Adds metadata tags to a specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::CleanRoomsML::TagResourceRequest, ::AWS::CleanRoomsML::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Removes metadata tags from a specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::CleanRoomsML::UntagResourceRequest, ::AWS::CleanRoomsML::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Export an audience of a specified size after you have generated an
    # audience.
    rest_operation start_audience_export_job, "StartAudienceExportJob", ::AWS::CleanRoomsML::StartAudienceExportJobRequest, nil, "POST", "/audience-export-job", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns a list of the audience export jobs.
    rest_operation list_audience_export_jobs, "ListAudienceExportJobs", ::AWS::CleanRoomsML::ListAudienceExportJobsRequest, ::AWS::CleanRoomsML::ListAudienceExportJobsResponse, "GET", "/audience-export-job",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Information necessary to start the audience generation job.
    rest_operation start_audience_generation_job, "StartAudienceGenerationJob", ::AWS::CleanRoomsML::StartAudienceGenerationJobRequest, ::AWS::CleanRoomsML::StartAudienceGenerationJobResponse, "POST", "/audience-generation-job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about an audience generation job.
    rest_operation get_audience_generation_job, "GetAudienceGenerationJob", ::AWS::CleanRoomsML::GetAudienceGenerationJobRequest, ::AWS::CleanRoomsML::GetAudienceGenerationJobResponse, "GET", "/audience-generation-job/{audienceGenerationJobArn}", path_shape: "GetAudienceGenerationJobRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the specified audience generation job, and removes all data
    # associated with the job.
    rest_operation delete_audience_generation_job, "DeleteAudienceGenerationJob", ::AWS::CleanRoomsML::DeleteAudienceGenerationJobRequest, nil, "DELETE", "/audience-generation-job/{audienceGenerationJobArn}", return_type: Nil, path_shape: "DeleteAudienceGenerationJobRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of audience generation jobs.
    rest_operation list_audience_generation_jobs, "ListAudienceGenerationJobs", ::AWS::CleanRoomsML::ListAudienceGenerationJobsRequest, ::AWS::CleanRoomsML::ListAudienceGenerationJobsResponse, "GET", "/audience-generation-job",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Defines the information necessary to create an audience model. An
    # audience model is a machine learning model that Clean Rooms ML trains
    # to measure similarity between users. Clean Rooms ML manages training
    # and storing the audience model. The audience model can be used in
    # multiple calls to the StartAudienceGenerationJob API.
    rest_operation create_audience_model, "CreateAudienceModel", ::AWS::CleanRoomsML::CreateAudienceModelRequest, ::AWS::CleanRoomsML::CreateAudienceModelResponse, "POST", "/audience-model",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about an audience model
    rest_operation get_audience_model, "GetAudienceModel", ::AWS::CleanRoomsML::GetAudienceModelRequest, ::AWS::CleanRoomsML::GetAudienceModelResponse, "GET", "/audience-model/{audienceModelArn}", path_shape: "GetAudienceModelRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Specifies an audience model that you want to delete. You can't delete
    # an audience model if there are any configured audience models that
    # depend on the audience model.
    rest_operation delete_audience_model, "DeleteAudienceModel", ::AWS::CleanRoomsML::DeleteAudienceModelRequest, nil, "DELETE", "/audience-model/{audienceModelArn}", return_type: Nil, path_shape: "DeleteAudienceModelRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of audience models.
    rest_operation list_audience_models, "ListAudienceModels", ::AWS::CleanRoomsML::ListAudienceModelsRequest, ::AWS::CleanRoomsML::ListAudienceModelsResponse, "GET", "/audience-model",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Defines the information necessary to create a configured audience
    # model.
    rest_operation create_configured_audience_model, "CreateConfiguredAudienceModel", ::AWS::CleanRoomsML::CreateConfiguredAudienceModelRequest, ::AWS::CleanRoomsML::CreateConfiguredAudienceModelResponse, "POST", "/configured-audience-model",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a specified configured audience model.
    rest_operation get_configured_audience_model, "GetConfiguredAudienceModel", ::AWS::CleanRoomsML::GetConfiguredAudienceModelRequest, ::AWS::CleanRoomsML::GetConfiguredAudienceModelResponse, "GET", "/configured-audience-model/{configuredAudienceModelArn}", path_shape: "GetConfiguredAudienceModelRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the information necessary to update a configured audience
    # model. Updates that impact audience generation jobs take effect when a
    # new job starts, but do not impact currently running jobs.
    rest_operation update_configured_audience_model, "UpdateConfiguredAudienceModel", ::AWS::CleanRoomsML::UpdateConfiguredAudienceModelRequest, ::AWS::CleanRoomsML::UpdateConfiguredAudienceModelResponse, "PATCH", "/configured-audience-model/{configuredAudienceModelArn}", path_shape: "UpdateConfiguredAudienceModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified configured audience model. You can't delete a
    # configured audience model if there are any lookalike models that use
    # the configured audience model. If you delete a configured audience
    # model, it will be removed from any collaborations that it is
    # associated to.
    rest_operation delete_configured_audience_model, "DeleteConfiguredAudienceModel", ::AWS::CleanRoomsML::DeleteConfiguredAudienceModelRequest, nil, "DELETE", "/configured-audience-model/{configuredAudienceModelArn}", return_type: Nil, path_shape: "DeleteConfiguredAudienceModelRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the configured audience models.
    rest_operation list_configured_audience_models, "ListConfiguredAudienceModels", ::AWS::CleanRoomsML::ListConfiguredAudienceModelsRequest, ::AWS::CleanRoomsML::ListConfiguredAudienceModelsResponse, "GET", "/configured-audience-model",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns information about a configured audience model policy.
    rest_operation get_configured_audience_model_policy, "GetConfiguredAudienceModelPolicy", ::AWS::CleanRoomsML::GetConfiguredAudienceModelPolicyRequest, ::AWS::CleanRoomsML::GetConfiguredAudienceModelPolicyResponse, "GET", "/configured-audience-model/{configuredAudienceModelArn}/policy", path_shape: "GetConfiguredAudienceModelPolicyRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified configured audience model policy.
    rest_operation delete_configured_audience_model_policy, "DeleteConfiguredAudienceModelPolicy", ::AWS::CleanRoomsML::DeleteConfiguredAudienceModelPolicyRequest, nil, "DELETE", "/configured-audience-model/{configuredAudienceModelArn}/policy", return_type: Nil, path_shape: "DeleteConfiguredAudienceModelPolicyRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Create or update the resource policy for a configured audience model.
    rest_operation put_configured_audience_model_policy, "PutConfiguredAudienceModelPolicy", ::AWS::CleanRoomsML::PutConfiguredAudienceModelPolicyRequest, ::AWS::CleanRoomsML::PutConfiguredAudienceModelPolicyResponse, "PUT", "/configured-audience-model/{configuredAudienceModelArn}/policy", path_shape: "PutConfiguredAudienceModelPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a configured model algorithm using a container image stored in
    # an ECR repository.
    rest_operation create_configured_model_algorithm, "CreateConfiguredModelAlgorithm", ::AWS::CleanRoomsML::CreateConfiguredModelAlgorithmRequest, ::AWS::CleanRoomsML::CreateConfiguredModelAlgorithmResponse, "POST", "/configured-model-algorithms",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a configured model algorithm.
    rest_operation get_configured_model_algorithm, "GetConfiguredModelAlgorithm", ::AWS::CleanRoomsML::GetConfiguredModelAlgorithmRequest, ::AWS::CleanRoomsML::GetConfiguredModelAlgorithmResponse, "GET", "/configured-model-algorithms/{configuredModelAlgorithmArn}", path_shape: "GetConfiguredModelAlgorithmRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a configured model algorithm.
    rest_operation delete_configured_model_algorithm, "DeleteConfiguredModelAlgorithm", ::AWS::CleanRoomsML::DeleteConfiguredModelAlgorithmRequest, nil, "DELETE", "/configured-model-algorithms/{configuredModelAlgorithmArn}", return_type: Nil, path_shape: "DeleteConfiguredModelAlgorithmRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of configured model algorithms.
    rest_operation list_configured_model_algorithms, "ListConfiguredModelAlgorithms", ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmsRequest, ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmsResponse, "GET", "/configured-model-algorithms",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Associates a configured model algorithm to a collaboration for use by
    # any member of the collaboration.
    rest_operation create_configured_model_algorithm_association, "CreateConfiguredModelAlgorithmAssociation", ::AWS::CleanRoomsML::CreateConfiguredModelAlgorithmAssociationRequest, ::AWS::CleanRoomsML::CreateConfiguredModelAlgorithmAssociationResponse, "POST", "/memberships/{membershipIdentifier}/configured-model-algorithm-associations", path_shape: "CreateConfiguredModelAlgorithmAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a configured model algorithm association.
    rest_operation get_configured_model_algorithm_association, "GetConfiguredModelAlgorithmAssociation", ::AWS::CleanRoomsML::GetConfiguredModelAlgorithmAssociationRequest, ::AWS::CleanRoomsML::GetConfiguredModelAlgorithmAssociationResponse, "GET", "/memberships/{membershipIdentifier}/configured-model-algorithm-associations/{configuredModelAlgorithmAssociationArn}", path_shape: "GetConfiguredModelAlgorithmAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a configured model algorithm association.
    rest_operation delete_configured_model_algorithm_association, "DeleteConfiguredModelAlgorithmAssociation", ::AWS::CleanRoomsML::DeleteConfiguredModelAlgorithmAssociationRequest, nil, "DELETE", "/memberships/{membershipIdentifier}/configured-model-algorithm-associations/{configuredModelAlgorithmAssociationArn}", return_type: Nil, path_shape: "DeleteConfiguredModelAlgorithmAssociationRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of configured model algorithm associations.
    rest_operation list_configured_model_algorithm_associations, "ListConfiguredModelAlgorithmAssociations", ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmAssociationsRequest, ::AWS::CleanRoomsML::ListConfiguredModelAlgorithmAssociationsResponse, "GET", "/memberships/{membershipIdentifier}/configured-model-algorithm-associations", path_shape: "ListConfiguredModelAlgorithmAssociationsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns information about the configured model algorithm association
    # in a collaboration.
    rest_operation get_collaboration_configured_model_algorithm_association, "GetCollaborationConfiguredModelAlgorithmAssociation", ::AWS::CleanRoomsML::GetCollaborationConfiguredModelAlgorithmAssociationRequest, ::AWS::CleanRoomsML::GetCollaborationConfiguredModelAlgorithmAssociationResponse, "GET", "/collaborations/{collaborationIdentifier}/configured-model-algorithm-associations/{configuredModelAlgorithmAssociationArn}", path_shape: "GetCollaborationConfiguredModelAlgorithmAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a specific ML configuration.
    rest_operation get_ml_configuration, "GetMLConfiguration", ::AWS::CleanRoomsML::GetMLConfigurationRequest, ::AWS::CleanRoomsML::GetMLConfigurationResponse, "GET", "/memberships/{membershipIdentifier}/ml-configurations", path_shape: "GetMLConfigurationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a ML modeling configuration.
    rest_operation delete_ml_configuration, "DeleteMLConfiguration", ::AWS::CleanRoomsML::DeleteMLConfigurationRequest, nil, "DELETE", "/memberships/{membershipIdentifier}/ml-configurations", return_type: Nil, path_shape: "DeleteMLConfigurationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Assigns information about an ML configuration.
    rest_operation put_ml_configuration, "PutMLConfiguration", ::AWS::CleanRoomsML::PutMLConfigurationRequest, nil, "PUT", "/memberships/{membershipIdentifier}/ml-configurations", return_type: Nil, path_shape: "PutMLConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Provides the information to create an ML input channel. An ML input
    # channel is the result of a query that can be used for ML modeling.
    rest_operation create_ml_input_channel, "CreateMLInputChannel", ::AWS::CleanRoomsML::CreateMLInputChannelRequest, ::AWS::CleanRoomsML::CreateMLInputChannelResponse, "POST", "/memberships/{membershipIdentifier}/ml-input-channels", path_shape: "CreateMLInputChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about an ML input channel.
    rest_operation get_ml_input_channel, "GetMLInputChannel", ::AWS::CleanRoomsML::GetMLInputChannelRequest, ::AWS::CleanRoomsML::GetMLInputChannelResponse, "GET", "/memberships/{membershipIdentifier}/ml-input-channels/{mlInputChannelArn}", path_shape: "GetMLInputChannelRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Provides the information necessary to delete an ML input channel.
    rest_operation delete_ml_input_channel_data, "DeleteMLInputChannelData", ::AWS::CleanRoomsML::DeleteMLInputChannelDataRequest, nil, "DELETE", "/memberships/{membershipIdentifier}/ml-input-channels/{mlInputChannelArn}", return_type: Nil, path_shape: "DeleteMLInputChannelDataRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of ML input channels.
    rest_operation list_ml_input_channels, "ListMLInputChannels", ::AWS::CleanRoomsML::ListMLInputChannelsRequest, ::AWS::CleanRoomsML::ListMLInputChannelsResponse, "GET", "/memberships/{membershipIdentifier}/ml-input-channels", path_shape: "ListMLInputChannelsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns information about a specific ML input channel in a
    # collaboration.
    rest_operation get_collaboration_ml_input_channel, "GetCollaborationMLInputChannel", ::AWS::CleanRoomsML::GetCollaborationMLInputChannelRequest, ::AWS::CleanRoomsML::GetCollaborationMLInputChannelResponse, "GET", "/collaborations/{collaborationIdentifier}/ml-input-channels/{mlInputChannelArn}", path_shape: "GetCollaborationMLInputChannelRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a trained model from an associated configured model algorithm
    # using data from any member of the collaboration.
    rest_operation create_trained_model, "CreateTrainedModel", ::AWS::CleanRoomsML::CreateTrainedModelRequest, ::AWS::CleanRoomsML::CreateTrainedModelResponse, "POST", "/memberships/{membershipIdentifier}/trained-models", path_shape: "CreateTrainedModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a trained model.
    rest_operation get_trained_model, "GetTrainedModel", ::AWS::CleanRoomsML::GetTrainedModelRequest, ::AWS::CleanRoomsML::GetTrainedModelResponse, "GET", "/memberships/{membershipIdentifier}/trained-models/{trainedModelArn}", path_shape: "GetTrainedModelRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the model artifacts stored by the service.
    rest_operation delete_trained_model_output, "DeleteTrainedModelOutput", ::AWS::CleanRoomsML::DeleteTrainedModelOutputRequest, nil, "DELETE", "/memberships/{membershipIdentifier}/trained-models/{trainedModelArn}", return_type: Nil, path_shape: "DeleteTrainedModelOutputRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of trained models.
    rest_operation list_trained_models, "ListTrainedModels", ::AWS::CleanRoomsML::ListTrainedModelsRequest, ::AWS::CleanRoomsML::ListTrainedModelsResponse, "GET", "/memberships/{membershipIdentifier}/trained-models", path_shape: "ListTrainedModelsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Submits a request to cancel the trained model job.
    rest_operation cancel_trained_model, "CancelTrainedModel", ::AWS::CleanRoomsML::CancelTrainedModelRequest, nil, "PATCH", "/memberships/{membershipIdentifier}/trained-models/{trainedModelArn}", return_type: Nil, path_shape: "CancelTrainedModelRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a trained model in a collaboration.
    rest_operation get_collaboration_trained_model, "GetCollaborationTrainedModel", ::AWS::CleanRoomsML::GetCollaborationTrainedModelRequest, ::AWS::CleanRoomsML::GetCollaborationTrainedModelResponse, "GET", "/collaborations/{collaborationIdentifier}/trained-models/{trainedModelArn}", path_shape: "GetCollaborationTrainedModelRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of trained model versions for a specified trained
    # model. This operation allows you to view all versions of a trained
    # model, including information about their status and creation details.
    # You can use this to track the evolution of your trained models and
    # select specific versions for inference or further training.
    rest_operation list_trained_model_versions, "ListTrainedModelVersions", ::AWS::CleanRoomsML::ListTrainedModelVersionsRequest, ::AWS::CleanRoomsML::ListTrainedModelVersionsResponse, "GET", "/memberships/{membershipIdentifier}/trained-models/{trainedModelArn}/versions", path_shape: "ListTrainedModelVersionsRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the information necessary to start a trained model export
    # job.
    rest_operation start_trained_model_export_job, "StartTrainedModelExportJob", ::AWS::CleanRoomsML::StartTrainedModelExportJobRequest, nil, "POST", "/memberships/{membershipIdentifier}/trained-models/{trainedModelArn}/export-jobs", return_type: Nil, path_shape: "StartTrainedModelExportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Defines the information necessary to begin a trained model inference
    # job.
    rest_operation start_trained_model_inference_job, "StartTrainedModelInferenceJob", ::AWS::CleanRoomsML::StartTrainedModelInferenceJobRequest, ::AWS::CleanRoomsML::StartTrainedModelInferenceJobResponse, "POST", "/memberships/{membershipIdentifier}/trained-model-inference-jobs", path_shape: "StartTrainedModelInferenceJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Returns information about a trained model inference job.
    rest_operation get_trained_model_inference_job, "GetTrainedModelInferenceJob", ::AWS::CleanRoomsML::GetTrainedModelInferenceJobRequest, ::AWS::CleanRoomsML::GetTrainedModelInferenceJobResponse, "GET", "/memberships/{membershipIdentifier}/trained-model-inference-jobs/{trainedModelInferenceJobArn}", path_shape: "GetTrainedModelInferenceJobRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of trained model inference jobs that match the request
    # parameters.
    rest_operation list_trained_model_inference_jobs, "ListTrainedModelInferenceJobs", ::AWS::CleanRoomsML::ListTrainedModelInferenceJobsRequest, ::AWS::CleanRoomsML::ListTrainedModelInferenceJobsResponse, "GET", "/memberships/{membershipIdentifier}/trained-model-inference-jobs", path_shape: "ListTrainedModelInferenceJobsRequest",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Submits a request to cancel a trained model inference job.
    rest_operation cancel_trained_model_inference_job, "CancelTrainedModelInferenceJob", ::AWS::CleanRoomsML::CancelTrainedModelInferenceJobRequest, nil, "PATCH", "/memberships/{membershipIdentifier}/trained-model-inference-jobs/{trainedModelInferenceJobArn}", return_type: Nil, path_shape: "CancelTrainedModelInferenceJobRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Defines the information necessary to create a training dataset. In
    # Clean Rooms ML, the `TrainingDataset` is metadata that points to a
    # Glue table, which is read only during `AudienceModel` creation.
    rest_operation create_training_dataset, "CreateTrainingDataset", ::AWS::CleanRoomsML::CreateTrainingDatasetRequest, ::AWS::CleanRoomsML::CreateTrainingDatasetResponse, "POST", "/training-dataset",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ThrottlingException, ValidationException]

    # Returns information about a training dataset.
    rest_operation get_training_dataset, "GetTrainingDataset", ::AWS::CleanRoomsML::GetTrainingDatasetRequest, ::AWS::CleanRoomsML::GetTrainingDatasetResponse, "GET", "/training-dataset/{trainingDatasetArn}", path_shape: "GetTrainingDatasetRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Specifies a training dataset that you want to delete. You can't delete
    # a training dataset if there are any audience models that depend on the
    # training dataset. In Clean Rooms ML, the `TrainingDataset` is metadata
    # that points to a Glue table, which is read only during `AudienceModel`
    # creation. This action deletes the metadata.
    rest_operation delete_training_dataset, "DeleteTrainingDataset", ::AWS::CleanRoomsML::DeleteTrainingDatasetRequest, nil, "DELETE", "/training-dataset/{trainingDatasetArn}", return_type: Nil, path_shape: "DeleteTrainingDatasetRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of training datasets.
    rest_operation list_training_datasets, "ListTrainingDatasets", ::AWS::CleanRoomsML::ListTrainingDatasetsRequest, ::AWS::CleanRoomsML::ListTrainingDatasetsResponse, "GET", "/training-dataset",
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    def list_collaboration_configured_model_algorithm_associations_pages(input : ListCollaborationConfiguredModelAlgorithmAssociationsRequest) : ::Iterator(ListCollaborationConfiguredModelAlgorithmAssociationsResponse)
      Paginators::ListCollaborationConfiguredModelAlgorithmAssociations.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_configured_model_algorithm_associations_pages, ListCollaborationConfiguredModelAlgorithmAssociationsRequest, ::Iterator(ListCollaborationConfiguredModelAlgorithmAssociationsResponse))

    def list_collaboration_configured_model_algorithm_associations_each_item(input : ListCollaborationConfiguredModelAlgorithmAssociationsRequest) : ::Iterator(CollaborationConfiguredModelAlgorithmAssociationSummary)
      list_collaboration_configured_model_algorithm_associations_pages(input).flat_map do |page|
        page.collaboration_configured_model_algorithm_associations || ::Array(CollaborationConfiguredModelAlgorithmAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_configured_model_algorithm_associations_each_item, ListCollaborationConfiguredModelAlgorithmAssociationsRequest, ::Iterator(CollaborationConfiguredModelAlgorithmAssociationSummary))

    def list_collaboration_ml_input_channels_pages(input : ListCollaborationMLInputChannelsRequest) : ::Iterator(ListCollaborationMLInputChannelsResponse)
      Paginators::ListCollaborationMLInputChannels.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_ml_input_channels_pages, ListCollaborationMLInputChannelsRequest, ::Iterator(ListCollaborationMLInputChannelsResponse))

    def list_collaboration_ml_input_channels_each_item(input : ListCollaborationMLInputChannelsRequest) : ::Iterator(CollaborationMLInputChannelSummary)
      list_collaboration_ml_input_channels_pages(input).flat_map do |page|
        page.collaboration_ml_input_channels_list || ::Array(CollaborationMLInputChannelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_ml_input_channels_each_item, ListCollaborationMLInputChannelsRequest, ::Iterator(CollaborationMLInputChannelSummary))

    def list_collaboration_trained_model_export_jobs_pages(input : ListCollaborationTrainedModelExportJobsRequest) : ::Iterator(ListCollaborationTrainedModelExportJobsResponse)
      Paginators::ListCollaborationTrainedModelExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_trained_model_export_jobs_pages, ListCollaborationTrainedModelExportJobsRequest, ::Iterator(ListCollaborationTrainedModelExportJobsResponse))

    def list_collaboration_trained_model_export_jobs_each_item(input : ListCollaborationTrainedModelExportJobsRequest) : ::Iterator(CollaborationTrainedModelExportJobSummary)
      list_collaboration_trained_model_export_jobs_pages(input).flat_map do |page|
        page.collaboration_trained_model_export_jobs || ::Array(CollaborationTrainedModelExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_trained_model_export_jobs_each_item, ListCollaborationTrainedModelExportJobsRequest, ::Iterator(CollaborationTrainedModelExportJobSummary))

    def list_collaboration_trained_model_inference_jobs_pages(input : ListCollaborationTrainedModelInferenceJobsRequest) : ::Iterator(ListCollaborationTrainedModelInferenceJobsResponse)
      Paginators::ListCollaborationTrainedModelInferenceJobs.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_trained_model_inference_jobs_pages, ListCollaborationTrainedModelInferenceJobsRequest, ::Iterator(ListCollaborationTrainedModelInferenceJobsResponse))

    def list_collaboration_trained_model_inference_jobs_each_item(input : ListCollaborationTrainedModelInferenceJobsRequest) : ::Iterator(CollaborationTrainedModelInferenceJobSummary)
      list_collaboration_trained_model_inference_jobs_pages(input).flat_map do |page|
        page.collaboration_trained_model_inference_jobs || ::Array(CollaborationTrainedModelInferenceJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_trained_model_inference_jobs_each_item, ListCollaborationTrainedModelInferenceJobsRequest, ::Iterator(CollaborationTrainedModelInferenceJobSummary))

    def list_collaboration_trained_models_pages(input : ListCollaborationTrainedModelsRequest) : ::Iterator(ListCollaborationTrainedModelsResponse)
      Paginators::ListCollaborationTrainedModels.new(self, input)
    end

    define_kwargs_overload(:list_collaboration_trained_models_pages, ListCollaborationTrainedModelsRequest, ::Iterator(ListCollaborationTrainedModelsResponse))

    def list_collaboration_trained_models_each_item(input : ListCollaborationTrainedModelsRequest) : ::Iterator(CollaborationTrainedModelSummary)
      list_collaboration_trained_models_pages(input).flat_map do |page|
        page.collaboration_trained_models || ::Array(CollaborationTrainedModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_collaboration_trained_models_each_item, ListCollaborationTrainedModelsRequest, ::Iterator(CollaborationTrainedModelSummary))

    def list_audience_export_jobs_pages(input : ListAudienceExportJobsRequest) : ::Iterator(ListAudienceExportJobsResponse)
      Paginators::ListAudienceExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_audience_export_jobs_pages, ListAudienceExportJobsRequest, ::Iterator(ListAudienceExportJobsResponse))

    def list_audience_export_jobs_each_item(input : ListAudienceExportJobsRequest) : ::Iterator(AudienceExportJobSummary)
      list_audience_export_jobs_pages(input).flat_map do |page|
        page.audience_export_jobs || ::Array(AudienceExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audience_export_jobs_each_item, ListAudienceExportJobsRequest, ::Iterator(AudienceExportJobSummary))

    def list_audience_generation_jobs_pages(input : ListAudienceGenerationJobsRequest) : ::Iterator(ListAudienceGenerationJobsResponse)
      Paginators::ListAudienceGenerationJobs.new(self, input)
    end

    define_kwargs_overload(:list_audience_generation_jobs_pages, ListAudienceGenerationJobsRequest, ::Iterator(ListAudienceGenerationJobsResponse))

    def list_audience_generation_jobs_each_item(input : ListAudienceGenerationJobsRequest) : ::Iterator(AudienceGenerationJobSummary)
      list_audience_generation_jobs_pages(input).flat_map do |page|
        page.audience_generation_jobs || ::Array(AudienceGenerationJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audience_generation_jobs_each_item, ListAudienceGenerationJobsRequest, ::Iterator(AudienceGenerationJobSummary))

    def list_audience_models_pages(input : ListAudienceModelsRequest) : ::Iterator(ListAudienceModelsResponse)
      Paginators::ListAudienceModels.new(self, input)
    end

    define_kwargs_overload(:list_audience_models_pages, ListAudienceModelsRequest, ::Iterator(ListAudienceModelsResponse))

    def list_audience_models_each_item(input : ListAudienceModelsRequest) : ::Iterator(AudienceModelSummary)
      list_audience_models_pages(input).flat_map do |page|
        page.audience_models || ::Array(AudienceModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_audience_models_each_item, ListAudienceModelsRequest, ::Iterator(AudienceModelSummary))

    def list_configured_audience_models_pages(input : ListConfiguredAudienceModelsRequest) : ::Iterator(ListConfiguredAudienceModelsResponse)
      Paginators::ListConfiguredAudienceModels.new(self, input)
    end

    define_kwargs_overload(:list_configured_audience_models_pages, ListConfiguredAudienceModelsRequest, ::Iterator(ListConfiguredAudienceModelsResponse))

    def list_configured_audience_models_each_item(input : ListConfiguredAudienceModelsRequest) : ::Iterator(ConfiguredAudienceModelSummary)
      list_configured_audience_models_pages(input).flat_map do |page|
        page.configured_audience_models || ::Array(ConfiguredAudienceModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configured_audience_models_each_item, ListConfiguredAudienceModelsRequest, ::Iterator(ConfiguredAudienceModelSummary))

    def list_configured_model_algorithms_pages(input : ListConfiguredModelAlgorithmsRequest) : ::Iterator(ListConfiguredModelAlgorithmsResponse)
      Paginators::ListConfiguredModelAlgorithms.new(self, input)
    end

    define_kwargs_overload(:list_configured_model_algorithms_pages, ListConfiguredModelAlgorithmsRequest, ::Iterator(ListConfiguredModelAlgorithmsResponse))

    def list_configured_model_algorithms_each_item(input : ListConfiguredModelAlgorithmsRequest) : ::Iterator(ConfiguredModelAlgorithmSummary)
      list_configured_model_algorithms_pages(input).flat_map do |page|
        page.configured_model_algorithms || ::Array(ConfiguredModelAlgorithmSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configured_model_algorithms_each_item, ListConfiguredModelAlgorithmsRequest, ::Iterator(ConfiguredModelAlgorithmSummary))

    def list_configured_model_algorithm_associations_pages(input : ListConfiguredModelAlgorithmAssociationsRequest) : ::Iterator(ListConfiguredModelAlgorithmAssociationsResponse)
      Paginators::ListConfiguredModelAlgorithmAssociations.new(self, input)
    end

    define_kwargs_overload(:list_configured_model_algorithm_associations_pages, ListConfiguredModelAlgorithmAssociationsRequest, ::Iterator(ListConfiguredModelAlgorithmAssociationsResponse))

    def list_configured_model_algorithm_associations_each_item(input : ListConfiguredModelAlgorithmAssociationsRequest) : ::Iterator(ConfiguredModelAlgorithmAssociationSummary)
      list_configured_model_algorithm_associations_pages(input).flat_map do |page|
        page.configured_model_algorithm_associations || ::Array(ConfiguredModelAlgorithmAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configured_model_algorithm_associations_each_item, ListConfiguredModelAlgorithmAssociationsRequest, ::Iterator(ConfiguredModelAlgorithmAssociationSummary))

    def list_ml_input_channels_pages(input : ListMLInputChannelsRequest) : ::Iterator(ListMLInputChannelsResponse)
      Paginators::ListMLInputChannels.new(self, input)
    end

    define_kwargs_overload(:list_ml_input_channels_pages, ListMLInputChannelsRequest, ::Iterator(ListMLInputChannelsResponse))

    def list_ml_input_channels_each_item(input : ListMLInputChannelsRequest) : ::Iterator(MLInputChannelSummary)
      list_ml_input_channels_pages(input).flat_map do |page|
        page.ml_input_channels_list || ::Array(MLInputChannelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ml_input_channels_each_item, ListMLInputChannelsRequest, ::Iterator(MLInputChannelSummary))

    def list_trained_models_pages(input : ListTrainedModelsRequest) : ::Iterator(ListTrainedModelsResponse)
      Paginators::ListTrainedModels.new(self, input)
    end

    define_kwargs_overload(:list_trained_models_pages, ListTrainedModelsRequest, ::Iterator(ListTrainedModelsResponse))

    def list_trained_models_each_item(input : ListTrainedModelsRequest) : ::Iterator(TrainedModelSummary)
      list_trained_models_pages(input).flat_map do |page|
        page.trained_models || ::Array(TrainedModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trained_models_each_item, ListTrainedModelsRequest, ::Iterator(TrainedModelSummary))

    def list_trained_model_versions_pages(input : ListTrainedModelVersionsRequest) : ::Iterator(ListTrainedModelVersionsResponse)
      Paginators::ListTrainedModelVersions.new(self, input)
    end

    define_kwargs_overload(:list_trained_model_versions_pages, ListTrainedModelVersionsRequest, ::Iterator(ListTrainedModelVersionsResponse))

    def list_trained_model_versions_each_item(input : ListTrainedModelVersionsRequest) : ::Iterator(TrainedModelSummary)
      list_trained_model_versions_pages(input).flat_map do |page|
        page.trained_models || ::Array(TrainedModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trained_model_versions_each_item, ListTrainedModelVersionsRequest, ::Iterator(TrainedModelSummary))

    def list_trained_model_inference_jobs_pages(input : ListTrainedModelInferenceJobsRequest) : ::Iterator(ListTrainedModelInferenceJobsResponse)
      Paginators::ListTrainedModelInferenceJobs.new(self, input)
    end

    define_kwargs_overload(:list_trained_model_inference_jobs_pages, ListTrainedModelInferenceJobsRequest, ::Iterator(ListTrainedModelInferenceJobsResponse))

    def list_trained_model_inference_jobs_each_item(input : ListTrainedModelInferenceJobsRequest) : ::Iterator(TrainedModelInferenceJobSummary)
      list_trained_model_inference_jobs_pages(input).flat_map do |page|
        page.trained_model_inference_jobs || ::Array(TrainedModelInferenceJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trained_model_inference_jobs_each_item, ListTrainedModelInferenceJobsRequest, ::Iterator(TrainedModelInferenceJobSummary))

    def list_training_datasets_pages(input : ListTrainingDatasetsRequest) : ::Iterator(ListTrainingDatasetsResponse)
      Paginators::ListTrainingDatasets.new(self, input)
    end

    define_kwargs_overload(:list_training_datasets_pages, ListTrainingDatasetsRequest, ::Iterator(ListTrainingDatasetsResponse))

    def list_training_datasets_each_item(input : ListTrainingDatasetsRequest) : ::Iterator(TrainingDatasetSummary)
      list_training_datasets_pages(input).flat_map do |page|
        page.training_datasets || ::Array(TrainingDatasetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_training_datasets_each_item, ListTrainingDatasetsRequest, ::Iterator(TrainingDatasetSummary))
    OPERATIONS = {
      {name: :list_collaboration_configured_model_algorithm_associations, input: ListCollaborationConfiguredModelAlgorithmAssociationsRequest, output: ListCollaborationConfiguredModelAlgorithmAssociationsResponse, kind: :request},
      {name: :list_collaboration_ml_input_channels, input: ListCollaborationMLInputChannelsRequest, output: ListCollaborationMLInputChannelsResponse, kind: :request},
      {name: :list_collaboration_trained_model_export_jobs, input: ListCollaborationTrainedModelExportJobsRequest, output: ListCollaborationTrainedModelExportJobsResponse, kind: :request},
      {name: :list_collaboration_trained_model_inference_jobs, input: ListCollaborationTrainedModelInferenceJobsRequest, output: ListCollaborationTrainedModelInferenceJobsResponse, kind: :request},
      {name: :list_collaboration_trained_models, input: ListCollaborationTrainedModelsRequest, output: ListCollaborationTrainedModelsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :start_audience_export_job, input: StartAudienceExportJobRequest, output: Nil, kind: :request},
      {name: :list_audience_export_jobs, input: ListAudienceExportJobsRequest, output: ListAudienceExportJobsResponse, kind: :request},
      {name: :start_audience_generation_job, input: StartAudienceGenerationJobRequest, output: StartAudienceGenerationJobResponse, kind: :request},
      {name: :get_audience_generation_job, input: GetAudienceGenerationJobRequest, output: GetAudienceGenerationJobResponse, kind: :request},
      {name: :delete_audience_generation_job, input: DeleteAudienceGenerationJobRequest, output: Nil, kind: :request},
      {name: :list_audience_generation_jobs, input: ListAudienceGenerationJobsRequest, output: ListAudienceGenerationJobsResponse, kind: :request},
      {name: :create_audience_model, input: CreateAudienceModelRequest, output: CreateAudienceModelResponse, kind: :request},
      {name: :get_audience_model, input: GetAudienceModelRequest, output: GetAudienceModelResponse, kind: :request},
      {name: :delete_audience_model, input: DeleteAudienceModelRequest, output: Nil, kind: :request},
      {name: :list_audience_models, input: ListAudienceModelsRequest, output: ListAudienceModelsResponse, kind: :request},
      {name: :create_configured_audience_model, input: CreateConfiguredAudienceModelRequest, output: CreateConfiguredAudienceModelResponse, kind: :request},
      {name: :get_configured_audience_model, input: GetConfiguredAudienceModelRequest, output: GetConfiguredAudienceModelResponse, kind: :request},
      {name: :update_configured_audience_model, input: UpdateConfiguredAudienceModelRequest, output: UpdateConfiguredAudienceModelResponse, kind: :request},
      {name: :delete_configured_audience_model, input: DeleteConfiguredAudienceModelRequest, output: Nil, kind: :request},
      {name: :list_configured_audience_models, input: ListConfiguredAudienceModelsRequest, output: ListConfiguredAudienceModelsResponse, kind: :request},
      {name: :get_configured_audience_model_policy, input: GetConfiguredAudienceModelPolicyRequest, output: GetConfiguredAudienceModelPolicyResponse, kind: :request},
      {name: :delete_configured_audience_model_policy, input: DeleteConfiguredAudienceModelPolicyRequest, output: Nil, kind: :request},
      {name: :put_configured_audience_model_policy, input: PutConfiguredAudienceModelPolicyRequest, output: PutConfiguredAudienceModelPolicyResponse, kind: :request},
      {name: :create_configured_model_algorithm, input: CreateConfiguredModelAlgorithmRequest, output: CreateConfiguredModelAlgorithmResponse, kind: :request},
      {name: :get_configured_model_algorithm, input: GetConfiguredModelAlgorithmRequest, output: GetConfiguredModelAlgorithmResponse, kind: :request},
      {name: :delete_configured_model_algorithm, input: DeleteConfiguredModelAlgorithmRequest, output: Nil, kind: :request},
      {name: :list_configured_model_algorithms, input: ListConfiguredModelAlgorithmsRequest, output: ListConfiguredModelAlgorithmsResponse, kind: :request},
      {name: :create_configured_model_algorithm_association, input: CreateConfiguredModelAlgorithmAssociationRequest, output: CreateConfiguredModelAlgorithmAssociationResponse, kind: :request},
      {name: :get_configured_model_algorithm_association, input: GetConfiguredModelAlgorithmAssociationRequest, output: GetConfiguredModelAlgorithmAssociationResponse, kind: :request},
      {name: :delete_configured_model_algorithm_association, input: DeleteConfiguredModelAlgorithmAssociationRequest, output: Nil, kind: :request},
      {name: :list_configured_model_algorithm_associations, input: ListConfiguredModelAlgorithmAssociationsRequest, output: ListConfiguredModelAlgorithmAssociationsResponse, kind: :request},
      {name: :get_collaboration_configured_model_algorithm_association, input: GetCollaborationConfiguredModelAlgorithmAssociationRequest, output: GetCollaborationConfiguredModelAlgorithmAssociationResponse, kind: :request},
      {name: :get_ml_configuration, input: GetMLConfigurationRequest, output: GetMLConfigurationResponse, kind: :request},
      {name: :delete_ml_configuration, input: DeleteMLConfigurationRequest, output: Nil, kind: :request},
      {name: :put_ml_configuration, input: PutMLConfigurationRequest, output: Nil, kind: :request},
      {name: :create_ml_input_channel, input: CreateMLInputChannelRequest, output: CreateMLInputChannelResponse, kind: :request},
      {name: :get_ml_input_channel, input: GetMLInputChannelRequest, output: GetMLInputChannelResponse, kind: :request},
      {name: :delete_ml_input_channel_data, input: DeleteMLInputChannelDataRequest, output: Nil, kind: :request},
      {name: :list_ml_input_channels, input: ListMLInputChannelsRequest, output: ListMLInputChannelsResponse, kind: :request},
      {name: :get_collaboration_ml_input_channel, input: GetCollaborationMLInputChannelRequest, output: GetCollaborationMLInputChannelResponse, kind: :request},
      {name: :create_trained_model, input: CreateTrainedModelRequest, output: CreateTrainedModelResponse, kind: :request},
      {name: :get_trained_model, input: GetTrainedModelRequest, output: GetTrainedModelResponse, kind: :request},
      {name: :delete_trained_model_output, input: DeleteTrainedModelOutputRequest, output: Nil, kind: :request},
      {name: :list_trained_models, input: ListTrainedModelsRequest, output: ListTrainedModelsResponse, kind: :request},
      {name: :cancel_trained_model, input: CancelTrainedModelRequest, output: Nil, kind: :request},
      {name: :get_collaboration_trained_model, input: GetCollaborationTrainedModelRequest, output: GetCollaborationTrainedModelResponse, kind: :request},
      {name: :list_trained_model_versions, input: ListTrainedModelVersionsRequest, output: ListTrainedModelVersionsResponse, kind: :request},
      {name: :start_trained_model_export_job, input: StartTrainedModelExportJobRequest, output: Nil, kind: :request},
      {name: :start_trained_model_inference_job, input: StartTrainedModelInferenceJobRequest, output: StartTrainedModelInferenceJobResponse, kind: :request},
      {name: :get_trained_model_inference_job, input: GetTrainedModelInferenceJobRequest, output: GetTrainedModelInferenceJobResponse, kind: :request},
      {name: :list_trained_model_inference_jobs, input: ListTrainedModelInferenceJobsRequest, output: ListTrainedModelInferenceJobsResponse, kind: :request},
      {name: :cancel_trained_model_inference_job, input: CancelTrainedModelInferenceJobRequest, output: Nil, kind: :request},
      {name: :create_training_dataset, input: CreateTrainingDatasetRequest, output: CreateTrainingDatasetResponse, kind: :request},
      {name: :get_training_dataset, input: GetTrainingDatasetRequest, output: GetTrainingDatasetResponse, kind: :request},
      {name: :delete_training_dataset, input: DeleteTrainingDatasetRequest, output: Nil, kind: :request},
      {name: :list_training_datasets, input: ListTrainingDatasetsRequest, output: ListTrainingDatasetsResponse, kind: :request},
    }
  end
end
