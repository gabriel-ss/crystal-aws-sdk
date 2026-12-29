require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IVSRealTime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("ivsrealtime", config, signing_name: "ivs", sdk_id: "IVS RealTime")
    end

    # Creates an EncoderConfiguration object.
    rest_operation create_encoder_configuration, "CreateEncoderConfiguration", ::AWS::IVSRealTime::CreateEncoderConfigurationRequest, ::AWS::IVSRealTime::CreateEncoderConfigurationResponse, "POST", "/CreateEncoderConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates a new IngestConfiguration resource, used to specify the ingest
    # protocol for a stage.
    rest_operation create_ingest_configuration, "CreateIngestConfiguration", ::AWS::IVSRealTime::CreateIngestConfigurationRequest, ::AWS::IVSRealTime::CreateIngestConfigurationResponse, "POST", "/CreateIngestConfiguration", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an additional token for a specified stage. This can be done
    # after stage creation or when tokens expire. Tokens always are scoped
    # to the stage for which they are created.
    #
    # Encryption keys are owned by Amazon IVS and never used directly by
    # your application.
    rest_operation create_participant_token, "CreateParticipantToken", ::AWS::IVSRealTime::CreateParticipantTokenRequest, ::AWS::IVSRealTime::CreateParticipantTokenResponse, "POST", "/CreateParticipantToken",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new stage (and optionally participant tokens).
    rest_operation create_stage, "CreateStage", ::AWS::IVSRealTime::CreateStageRequest, ::AWS::IVSRealTime::CreateStageResponse, "POST", "/CreateStage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new storage configuration, used to enable recording to
    # Amazon S3. When a StorageConfiguration is created, IVS will modify the
    # S3 bucketPolicy of the provided bucket. This will ensure that IVS has
    # sufficient permissions to write content to the provided bucket.
    rest_operation create_storage_configuration, "CreateStorageConfiguration", ::AWS::IVSRealTime::CreateStorageConfigurationRequest, ::AWS::IVSRealTime::CreateStorageConfigurationResponse, "POST", "/CreateStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Deletes an EncoderConfiguration resource. Ensures that no Compositions
    # are using this template; otherwise, returns an error.
    rest_operation delete_encoder_configuration, "DeleteEncoderConfiguration", ::AWS::IVSRealTime::DeleteEncoderConfigurationRequest, ::AWS::IVSRealTime::DeleteEncoderConfigurationResponse, "POST", "/DeleteEncoderConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Deletes a specified IngestConfiguration, so it can no longer be used
    # to broadcast. An IngestConfiguration cannot be deleted if the
    # publisher is actively streaming to a stage, unless `force` is set to
    # `true`.
    rest_operation delete_ingest_configuration, "DeleteIngestConfiguration", ::AWS::IVSRealTime::DeleteIngestConfigurationRequest, ::AWS::IVSRealTime::DeleteIngestConfigurationResponse, "POST", "/DeleteIngestConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Deletes the specified public key used to sign stage participant
    # tokens. This invalidates future participant tokens generated using the
    # key pair’s private key.
    rest_operation delete_public_key, "DeletePublicKey", ::AWS::IVSRealTime::DeletePublicKeyRequest, ::AWS::IVSRealTime::DeletePublicKeyResponse, "POST", "/DeletePublicKey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Shuts down and deletes the specified stage (disconnecting all
    # participants). This operation also removes the `stageArn` from the
    # associated IngestConfiguration, if there are participants using the
    # IngestConfiguration to publish to the stage.
    rest_operation delete_stage, "DeleteStage", ::AWS::IVSRealTime::DeleteStageRequest, ::AWS::IVSRealTime::DeleteStageResponse, "POST", "/DeleteStage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Deletes the storage configuration for the specified ARN.
    #
    # If you try to delete a storage configuration that is used by a
    # Composition, you will get an error (409 ConflictException). To avoid
    # this, for all Compositions that reference the storage configuration,
    # first use StopComposition and wait for it to complete, then use
    # DeleteStorageConfiguration.
    rest_operation delete_storage_configuration, "DeleteStorageConfiguration", ::AWS::IVSRealTime::DeleteStorageConfigurationRequest, ::AWS::IVSRealTime::DeleteStorageConfigurationResponse, "POST", "/DeleteStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Disconnects a specified participant from a specified stage. If the
    # participant is publishing using an IngestConfiguration,
    # DisconnectParticipant also updates the `stageArn` in the
    # IngestConfiguration to be an empty string.
    rest_operation disconnect_participant, "DisconnectParticipant", ::AWS::IVSRealTime::DisconnectParticipantRequest, ::AWS::IVSRealTime::DisconnectParticipantResponse, "POST", "/DisconnectParticipant",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Get information about the specified Composition resource.
    rest_operation get_composition, "GetComposition", ::AWS::IVSRealTime::GetCompositionRequest, ::AWS::IVSRealTime::GetCompositionResponse, "POST", "/GetComposition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Gets information about the specified EncoderConfiguration resource.
    rest_operation get_encoder_configuration, "GetEncoderConfiguration", ::AWS::IVSRealTime::GetEncoderConfigurationRequest, ::AWS::IVSRealTime::GetEncoderConfigurationResponse, "POST", "/GetEncoderConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Gets information about the specified IngestConfiguration.
    rest_operation get_ingest_configuration, "GetIngestConfiguration", ::AWS::IVSRealTime::GetIngestConfigurationRequest, ::AWS::IVSRealTime::GetIngestConfigurationResponse, "POST", "/GetIngestConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets information about the specified participant token.
    rest_operation get_participant, "GetParticipant", ::AWS::IVSRealTime::GetParticipantRequest, ::AWS::IVSRealTime::GetParticipantResponse, "POST", "/GetParticipant",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets information for the specified public key.
    rest_operation get_public_key, "GetPublicKey", ::AWS::IVSRealTime::GetPublicKeyRequest, ::AWS::IVSRealTime::GetPublicKeyResponse, "POST", "/GetPublicKey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets information for the specified stage.
    rest_operation get_stage, "GetStage", ::AWS::IVSRealTime::GetStageRequest, ::AWS::IVSRealTime::GetStageResponse, "POST", "/GetStage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets information for the specified stage session.
    rest_operation get_stage_session, "GetStageSession", ::AWS::IVSRealTime::GetStageSessionRequest, ::AWS::IVSRealTime::GetStageSessionResponse, "POST", "/GetStageSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets the storage configuration for the specified ARN.
    rest_operation get_storage_configuration, "GetStorageConfiguration", ::AWS::IVSRealTime::GetStorageConfigurationRequest, ::AWS::IVSRealTime::GetStorageConfigurationResponse, "POST", "/GetStorageConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Import a public key to be used for signing stage participant tokens.
    rest_operation import_public_key, "ImportPublicKey", ::AWS::IVSRealTime::ImportPublicKeyRequest, ::AWS::IVSRealTime::ImportPublicKeyResponse, "POST", "/ImportPublicKey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ServiceQuotaExceededException, ValidationException]

    # Gets summary information about all Compositions in your account, in
    # the AWS region where the API request is processed.
    rest_operation list_compositions, "ListCompositions", ::AWS::IVSRealTime::ListCompositionsRequest, ::AWS::IVSRealTime::ListCompositionsResponse, "POST", "/ListCompositions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Gets summary information about all EncoderConfigurations in your
    # account, in the AWS region where the API request is processed.
    rest_operation list_encoder_configurations, "ListEncoderConfigurations", ::AWS::IVSRealTime::ListEncoderConfigurationsRequest, ::AWS::IVSRealTime::ListEncoderConfigurationsResponse, "POST", "/ListEncoderConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Lists all IngestConfigurations in your account, in the AWS region
    # where the API request is processed.
    rest_operation list_ingest_configurations, "ListIngestConfigurations", ::AWS::IVSRealTime::ListIngestConfigurationsRequest, ::AWS::IVSRealTime::ListIngestConfigurationsResponse, "POST", "/ListIngestConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Lists events for a specified participant that occurred during a
    # specified stage session.
    rest_operation list_participant_events, "ListParticipantEvents", ::AWS::IVSRealTime::ListParticipantEventsRequest, ::AWS::IVSRealTime::ListParticipantEventsResponse, "POST", "/ListParticipantEvents",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Lists all the replicas for a participant from a source stage.
    rest_operation list_participant_replicas, "ListParticipantReplicas", ::AWS::IVSRealTime::ListParticipantReplicasRequest, ::AWS::IVSRealTime::ListParticipantReplicasResponse, "POST", "/ListParticipantReplicas",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Lists all participants in a specified stage session.
    rest_operation list_participants, "ListParticipants", ::AWS::IVSRealTime::ListParticipantsRequest, ::AWS::IVSRealTime::ListParticipantsResponse, "POST", "/ListParticipants",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Gets summary information about all public keys in your account, in the
    # AWS region where the API request is processed.
    rest_operation list_public_keys, "ListPublicKeys", ::AWS::IVSRealTime::ListPublicKeysRequest, ::AWS::IVSRealTime::ListPublicKeysResponse, "POST", "/ListPublicKeys",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Gets summary information about all stages in your account, in the AWS
    # region where the API request is processed.
    rest_operation list_stages, "ListStages", ::AWS::IVSRealTime::ListStagesRequest, ::AWS::IVSRealTime::ListStagesResponse, "POST", "/ListStages",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ValidationException]

    # Gets all sessions for a specified stage.
    rest_operation list_stage_sessions, "ListStageSessions", ::AWS::IVSRealTime::ListStageSessionsRequest, ::AWS::IVSRealTime::ListStageSessionsResponse, "POST", "/ListStageSessions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Gets summary information about all storage configurations in your
    # account, in the AWS region where the API request is processed.
    rest_operation list_storage_configurations, "ListStorageConfigurations", ::AWS::IVSRealTime::ListStorageConfigurationsRequest, ::AWS::IVSRealTime::ListStorageConfigurationsResponse, "POST", "/ListStorageConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Gets information about AWS tags for the specified ARN.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IVSRealTime::ListTagsForResourceRequest, ::AWS::IVSRealTime::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Revokes the specified connection token so that it can no longer
    # connect to a stage. This operation disconnects any participant
    # currently connected with the revoked token.
    rest_operation revoke_connection_token, "RevokeConnectionToken", ::AWS::IVSRealTime::RevokeConnectionTokenRequest, ::AWS::IVSRealTime::RevokeConnectionTokenResponse, "POST", "/RevokeConnectionToken",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Starts a Composition from a stage based on the configuration provided
    # in the request.
    #
    # A Composition is an ephemeral resource that exists after this
    # operation returns successfully. Composition stops and the resource is
    # deleted:
    #
    # - When StopComposition is called.
    # - After a 1-minute timeout, when all participants are disconnected
    #   from the stage.
    # - After a 1-minute timeout, if there are no participants in the stage
    #   when StartComposition is called.
    # - When broadcasting to the IVS channel fails and all retries are
    #   exhausted.
    # - When broadcasting is disconnected and all attempts to reconnect are
    #   exhausted.
    rest_operation start_composition, "StartComposition", ::AWS::IVSRealTime::StartCompositionRequest, ::AWS::IVSRealTime::StartCompositionResponse, "POST", "/StartComposition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Starts replicating a publishing participant from a source stage to a
    # destination stage.
    rest_operation start_participant_replication, "StartParticipantReplication", ::AWS::IVSRealTime::StartParticipantReplicationRequest, ::AWS::IVSRealTime::StartParticipantReplicationResponse, "POST", "/StartParticipantReplication", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Stops and deletes a Composition resource. Any broadcast from the
    # Composition resource is stopped.
    rest_operation stop_composition, "StopComposition", ::AWS::IVSRealTime::StopCompositionRequest, ::AWS::IVSRealTime::StopCompositionResponse, "POST", "/StopComposition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Stops a replicated participant session.
    rest_operation stop_participant_replication, "StopParticipantReplication", ::AWS::IVSRealTime::StopParticipantReplicationRequest, ::AWS::IVSRealTime::StopParticipantReplicationResponse, "POST", "/StopParticipantReplication", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds or updates tags for the AWS resource with the specified ARN.
    rest_operation tag_resource, "TagResource", ::AWS::IVSRealTime::TagResourceRequest, ::AWS::IVSRealTime::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from the resource with the specified ARN.
    rest_operation untag_resource, "UntagResource", ::AWS::IVSRealTime::UntagResourceRequest, ::AWS::IVSRealTime::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a specified IngestConfiguration. Only the stage ARN attached
    # to the IngestConfiguration can be updated. An IngestConfiguration that
    # is active cannot be updated.
    rest_operation update_ingest_configuration, "UpdateIngestConfiguration", ::AWS::IVSRealTime::UpdateIngestConfigurationRequest, ::AWS::IVSRealTime::UpdateIngestConfigurationResponse, "POST", "/UpdateIngestConfiguration", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a stage’s configuration.
    rest_operation update_stage, "UpdateStage", ::AWS::IVSRealTime::UpdateStageRequest, ::AWS::IVSRealTime::UpdateStageResponse, "POST", "/UpdateStage",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    def list_compositions_pages(input : ListCompositionsRequest) : ::Iterator(ListCompositionsResponse)
      Paginators::ListCompositions.new(self, input)
    end

    define_kwargs_overload(:list_compositions_pages, ListCompositionsRequest, ::Iterator(ListCompositionsResponse))

    def list_compositions_each_item(input : ListCompositionsRequest) : ::Iterator(CompositionSummary)
      list_compositions_pages(input).flat_map do |page|
        page.compositions || ::Array(CompositionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compositions_each_item, ListCompositionsRequest, ::Iterator(CompositionSummary))

    def list_encoder_configurations_pages(input : ListEncoderConfigurationsRequest) : ::Iterator(ListEncoderConfigurationsResponse)
      Paginators::ListEncoderConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_encoder_configurations_pages, ListEncoderConfigurationsRequest, ::Iterator(ListEncoderConfigurationsResponse))

    def list_encoder_configurations_each_item(input : ListEncoderConfigurationsRequest) : ::Iterator(EncoderConfigurationSummary)
      list_encoder_configurations_pages(input).flat_map do |page|
        page.encoder_configurations || ::Array(EncoderConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_encoder_configurations_each_item, ListEncoderConfigurationsRequest, ::Iterator(EncoderConfigurationSummary))

    def list_ingest_configurations_pages(input : ListIngestConfigurationsRequest) : ::Iterator(ListIngestConfigurationsResponse)
      Paginators::ListIngestConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_ingest_configurations_pages, ListIngestConfigurationsRequest, ::Iterator(ListIngestConfigurationsResponse))

    def list_ingest_configurations_each_item(input : ListIngestConfigurationsRequest) : ::Iterator(IngestConfigurationSummary)
      list_ingest_configurations_pages(input).flat_map do |page|
        page.ingest_configurations || ::Array(IngestConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingest_configurations_each_item, ListIngestConfigurationsRequest, ::Iterator(IngestConfigurationSummary))

    def list_participant_events_pages(input : ListParticipantEventsRequest) : ::Iterator(ListParticipantEventsResponse)
      Paginators::ListParticipantEvents.new(self, input)
    end

    define_kwargs_overload(:list_participant_events_pages, ListParticipantEventsRequest, ::Iterator(ListParticipantEventsResponse))

    def list_participant_events_each_item(input : ListParticipantEventsRequest) : ::Iterator(Event)
      list_participant_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_participant_events_each_item, ListParticipantEventsRequest, ::Iterator(Event))

    def list_participant_replicas_pages(input : ListParticipantReplicasRequest) : ::Iterator(ListParticipantReplicasResponse)
      Paginators::ListParticipantReplicas.new(self, input)
    end

    define_kwargs_overload(:list_participant_replicas_pages, ListParticipantReplicasRequest, ::Iterator(ListParticipantReplicasResponse))

    def list_participant_replicas_each_item(input : ListParticipantReplicasRequest) : ::Iterator(ParticipantReplica)
      list_participant_replicas_pages(input).flat_map do |page|
        page.replicas || ::Array(ParticipantReplica?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_participant_replicas_each_item, ListParticipantReplicasRequest, ::Iterator(ParticipantReplica))

    def list_participants_pages(input : ListParticipantsRequest) : ::Iterator(ListParticipantsResponse)
      Paginators::ListParticipants.new(self, input)
    end

    define_kwargs_overload(:list_participants_pages, ListParticipantsRequest, ::Iterator(ListParticipantsResponse))

    def list_participants_each_item(input : ListParticipantsRequest) : ::Iterator(ParticipantSummary)
      list_participants_pages(input).flat_map do |page|
        page.participants || ::Array(ParticipantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_participants_each_item, ListParticipantsRequest, ::Iterator(ParticipantSummary))

    def list_public_keys_pages(input : ListPublicKeysRequest) : ::Iterator(ListPublicKeysResponse)
      Paginators::ListPublicKeys.new(self, input)
    end

    define_kwargs_overload(:list_public_keys_pages, ListPublicKeysRequest, ::Iterator(ListPublicKeysResponse))

    def list_public_keys_each_item(input : ListPublicKeysRequest) : ::Iterator(PublicKeySummary)
      list_public_keys_pages(input).flat_map do |page|
        page.public_keys || ::Array(PublicKeySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_public_keys_each_item, ListPublicKeysRequest, ::Iterator(PublicKeySummary))

    def list_stages_pages(input : ListStagesRequest) : ::Iterator(ListStagesResponse)
      Paginators::ListStages.new(self, input)
    end

    define_kwargs_overload(:list_stages_pages, ListStagesRequest, ::Iterator(ListStagesResponse))

    def list_stages_each_item(input : ListStagesRequest) : ::Iterator(StageSummary)
      list_stages_pages(input).flat_map do |page|
        page.stages || ::Array(StageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stages_each_item, ListStagesRequest, ::Iterator(StageSummary))

    def list_stage_sessions_pages(input : ListStageSessionsRequest) : ::Iterator(ListStageSessionsResponse)
      Paginators::ListStageSessions.new(self, input)
    end

    define_kwargs_overload(:list_stage_sessions_pages, ListStageSessionsRequest, ::Iterator(ListStageSessionsResponse))

    def list_stage_sessions_each_item(input : ListStageSessionsRequest) : ::Iterator(StageSessionSummary)
      list_stage_sessions_pages(input).flat_map do |page|
        page.stage_sessions || ::Array(StageSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stage_sessions_each_item, ListStageSessionsRequest, ::Iterator(StageSessionSummary))

    def list_storage_configurations_pages(input : ListStorageConfigurationsRequest) : ::Iterator(ListStorageConfigurationsResponse)
      Paginators::ListStorageConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_storage_configurations_pages, ListStorageConfigurationsRequest, ::Iterator(ListStorageConfigurationsResponse))

    def list_storage_configurations_each_item(input : ListStorageConfigurationsRequest) : ::Iterator(StorageConfigurationSummary)
      list_storage_configurations_pages(input).flat_map do |page|
        page.storage_configurations || ::Array(StorageConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_storage_configurations_each_item, ListStorageConfigurationsRequest, ::Iterator(StorageConfigurationSummary))
    OPERATIONS = {
      {name: :create_encoder_configuration, input: CreateEncoderConfigurationRequest, output: CreateEncoderConfigurationResponse, kind: :request},
      {name: :create_ingest_configuration, input: CreateIngestConfigurationRequest, output: CreateIngestConfigurationResponse, kind: :request},
      {name: :create_participant_token, input: CreateParticipantTokenRequest, output: CreateParticipantTokenResponse, kind: :request},
      {name: :create_stage, input: CreateStageRequest, output: CreateStageResponse, kind: :request},
      {name: :create_storage_configuration, input: CreateStorageConfigurationRequest, output: CreateStorageConfigurationResponse, kind: :request},
      {name: :delete_encoder_configuration, input: DeleteEncoderConfigurationRequest, output: DeleteEncoderConfigurationResponse, kind: :request},
      {name: :delete_ingest_configuration, input: DeleteIngestConfigurationRequest, output: DeleteIngestConfigurationResponse, kind: :request},
      {name: :delete_public_key, input: DeletePublicKeyRequest, output: DeletePublicKeyResponse, kind: :request},
      {name: :delete_stage, input: DeleteStageRequest, output: DeleteStageResponse, kind: :request},
      {name: :delete_storage_configuration, input: DeleteStorageConfigurationRequest, output: DeleteStorageConfigurationResponse, kind: :request},
      {name: :disconnect_participant, input: DisconnectParticipantRequest, output: DisconnectParticipantResponse, kind: :request},
      {name: :get_composition, input: GetCompositionRequest, output: GetCompositionResponse, kind: :request},
      {name: :get_encoder_configuration, input: GetEncoderConfigurationRequest, output: GetEncoderConfigurationResponse, kind: :request},
      {name: :get_ingest_configuration, input: GetIngestConfigurationRequest, output: GetIngestConfigurationResponse, kind: :request},
      {name: :get_participant, input: GetParticipantRequest, output: GetParticipantResponse, kind: :request},
      {name: :get_public_key, input: GetPublicKeyRequest, output: GetPublicKeyResponse, kind: :request},
      {name: :get_stage, input: GetStageRequest, output: GetStageResponse, kind: :request},
      {name: :get_stage_session, input: GetStageSessionRequest, output: GetStageSessionResponse, kind: :request},
      {name: :get_storage_configuration, input: GetStorageConfigurationRequest, output: GetStorageConfigurationResponse, kind: :request},
      {name: :import_public_key, input: ImportPublicKeyRequest, output: ImportPublicKeyResponse, kind: :request},
      {name: :list_compositions, input: ListCompositionsRequest, output: ListCompositionsResponse, kind: :request},
      {name: :list_encoder_configurations, input: ListEncoderConfigurationsRequest, output: ListEncoderConfigurationsResponse, kind: :request},
      {name: :list_ingest_configurations, input: ListIngestConfigurationsRequest, output: ListIngestConfigurationsResponse, kind: :request},
      {name: :list_participant_events, input: ListParticipantEventsRequest, output: ListParticipantEventsResponse, kind: :request},
      {name: :list_participant_replicas, input: ListParticipantReplicasRequest, output: ListParticipantReplicasResponse, kind: :request},
      {name: :list_participants, input: ListParticipantsRequest, output: ListParticipantsResponse, kind: :request},
      {name: :list_public_keys, input: ListPublicKeysRequest, output: ListPublicKeysResponse, kind: :request},
      {name: :list_stages, input: ListStagesRequest, output: ListStagesResponse, kind: :request},
      {name: :list_stage_sessions, input: ListStageSessionsRequest, output: ListStageSessionsResponse, kind: :request},
      {name: :list_storage_configurations, input: ListStorageConfigurationsRequest, output: ListStorageConfigurationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :revoke_connection_token, input: RevokeConnectionTokenRequest, output: RevokeConnectionTokenResponse, kind: :request},
      {name: :start_composition, input: StartCompositionRequest, output: StartCompositionResponse, kind: :request},
      {name: :start_participant_replication, input: StartParticipantReplicationRequest, output: StartParticipantReplicationResponse, kind: :request},
      {name: :stop_composition, input: StopCompositionRequest, output: StopCompositionResponse, kind: :request},
      {name: :stop_participant_replication, input: StopParticipantReplicationRequest, output: StopParticipantReplicationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_ingest_configuration, input: UpdateIngestConfigurationRequest, output: UpdateIngestConfigurationResponse, kind: :request},
      {name: :update_stage, input: UpdateStageRequest, output: UpdateStageResponse, kind: :request},
    }
  end
end
