require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::VoiceID
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action. Check the
  # error message and try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AssociateFraudsterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the watchlist you want to associate with the
    # fraudster.
    member watchlist_id : ::String, "WatchlistId", required: true

    # **Required.**
    # The identifier of the fraudster to be associated with the watchlist.
    member fraudster_id : ::String, "FraudsterId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", watchlist_id="
      @watchlist_id.inspect(io)
      io << ", fraudster_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateFraudsterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member fraudster : AWS::VoiceID::Fraudster, "Fraudster"

    define_shape_methods
  end

  # The configuration used to authenticate a speaker during a session.
  class AuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum threshold needed to successfully authenticate a speaker.
    member acceptance_threshold : ::Int32, "AcceptanceThreshold", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::AuthenticationDecision, AuthenticationDecision,
    {Accept, "ACCEPT", ""},
    {Reject, "REJECT", ""},
    {NotEnoughSpeech, "NOT_ENOUGH_SPEECH", ""},
    {SpeakerNotEnrolled, "SPEAKER_NOT_ENROLLED", ""},
    {SpeakerOptedOut, "SPEAKER_OPTED_OUT", ""},
    {SpeakerIdNotProvided, "SPEAKER_ID_NOT_PROVIDED", ""},
    {SpeakerExpired, "SPEAKER_EXPIRED", ""},
  )

  # The authentication result produced by Voice ID, processed against the
  # current session state and streamed audio of the speaker.
  class AuthenticationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for this authentication result. Because there
    # can be multiple authentications for a given session, this field helps
    # to identify if the returned result is from a previous streaming
    # activity or a new result. Note that in absence of any new streaming
    # activity, `AcceptanceThreshold` changes, or `SpeakerId` changes, Voice
    # ID always returns cached Authentication Result for this API.
    member authentication_result_id : ::String, "AuthenticationResultId"

    # A timestamp of when audio aggregation started for this authentication
    # result.
    member audio_aggregation_started_at : ::Time, "AudioAggregationStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of when audio aggregation ended for this authentication
    # result.
    member audio_aggregation_ended_at : ::Time, "AudioAggregationEndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The client-provided identifier for the speaker whose authentication
    # result is produced. Only present if a `SpeakerId` is provided for the
    # session.
    member customer_speaker_id : ::String, "CustomerSpeakerId"

    # The service-generated identifier for the speaker whose authentication
    # result is produced.
    member generated_speaker_id : ::String, "GeneratedSpeakerId"

    # The authentication decision produced by Voice ID, processed against
    # the current session state and streamed audio of the speaker.
    member decision : (AWS::VoiceID::AuthenticationDecision | ::String), "Decision", converter: AWS::VoiceID::Converters::AuthenticationDecision

    # The authentication score for the speaker whose authentication result
    # is produced. This value is only present if the authentication decision
    # is either `ACCEPT` or `REJECT`.
    member score : ::Int32, "Score"

    # The `AuthenticationConfiguration` used to generate this authentication
    # result.
    member configuration : AWS::VoiceID::AuthenticationConfiguration, "Configuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_result_id="
      @authentication_result_id.inspect(io)
      io << ", audio_aggregation_started_at="
      @audio_aggregation_started_at.inspect(io)
      io << ", audio_aggregation_ended_at="
      @audio_aggregation_ended_at.inspect(io)
      io << ", customer_speaker_id="
      io << "[REDACTED]"
      io << ", generated_speaker_id="
      @generated_speaker_id.inspect(io)
      io << ", decision="
      @decision.inspect(io)
      io << ", score="
      @score.inspect(io)
      io << ", configuration="
      @configuration.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of conflict which caused a ConflictException. Possible types
    # and the corresponding error messages are as follows:
    #
    # - `DOMAIN_NOT_ACTIVE`: The domain is not active.
    # - `CANNOT_CHANGE_SPEAKER_AFTER_ENROLLMENT`: You cannot change the
    #   speaker ID after an enrollment has been requested.
    # - `ENROLLMENT_ALREADY_EXISTS`: There is already an enrollment for this
    #   session.
    # - `SPEAKER_NOT_SET`: You must set the speaker ID before requesting an
    #   enrollment.
    # - `SPEAKER_OPTED_OUT`: You cannot request an enrollment for an opted
    #   out speaker.
    # - `CONCURRENT_CHANGES`: The request could not be processed as the
    #   resource was modified by another request during execution.
    member conflict_type : (AWS::VoiceID::ConflictType | ::String), "ConflictType", converter: AWS::VoiceID::Converters::ConflictType

    define_shape_methods
  end

  # The request failed due to a conflict. Check the `ConflictType` and error
  # message for more details.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::ConflictType, ConflictType,
    {AnotherActiveStream, "ANOTHER_ACTIVE_STREAM", ""},
    {DomainNotActive, "DOMAIN_NOT_ACTIVE", ""},
    {CannotChangeSpeakerAfterEnrollment, "CANNOT_CHANGE_SPEAKER_AFTER_ENROLLMENT", ""},
    {EnrollmentAlreadyExists, "ENROLLMENT_ALREADY_EXISTS", ""},
    {SpeakerNotSet, "SPEAKER_NOT_SET", ""},
    {SpeakerOptedOut, "SPEAKER_OPTED_OUT", ""},
    {ConcurrentChanges, "CONCURRENT_CHANGES", ""},
    {DomainLockedFromEncryptionUpdates, "DOMAIN_LOCKED_FROM_ENCRYPTION_UPDATES", ""},
    {CannotDeleteNonEmptyWatchlist, "CANNOT_DELETE_NON_EMPTY_WATCHLIST", ""},
    {FraudsterMustBelongToAtLeastOneWatchlist, "FRAUDSTER_MUST_BELONG_TO_AT_LEAST_ONE_WATCHLIST", ""},
  )

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration, containing the KMS key identifier, to be used by
    # Voice ID for the server-side encryption of your data. Refer to [Amazon
    # Connect Voice ID encryption at
    # rest](https://docs.aws.amazon.com/connect/latest/adminguide/encryption-at-rest.html#encryption-at-rest-voiceid)
    # for more details on how the KMS key is used.
    member server_side_encryption_configuration : AWS::VoiceID::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration", required: true

    # A brief description of this domain.
    member description : ::String, "Description"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # A list of tags you want added to the domain.
    member tags : ::Array(AWS::VoiceID::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the newly created domain.
    member domain : AWS::VoiceID::Domain, "Domain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateWatchlistRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the watchlist.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The name of the watchlist.
    member name : ::String, "Name", required: true

    # A brief description of this watchlist.
    member description : ::String, "Description"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateWatchlistResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the newly created watchlist.
    member watchlist : AWS::VoiceID::Watchlist, "Watchlist"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " watchlist="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain you want to delete.
    member domain_id : ::String, "DomainId", required: true

    define_shape_methods
  end

  class DeleteFraudsterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the fraudster you want to delete.
    member fraudster_id : ::String, "FraudsterId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", fraudster_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteSpeakerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the speaker.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the speaker you want to delete.
    member speaker_id : ::String, "SpeakerId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", speaker_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteWatchlistRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the watchlist.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the watchlist to be deleted.
    member watchlist_id : ::String, "WatchlistId", required: true

    define_shape_methods
  end

  class DescribeDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that you are describing.
    member domain_id : ::String, "DomainId", required: true

    define_shape_methods
  end

  class DescribeDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the specified domain.
    member domain : AWS::VoiceID::Domain, "Domain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeFraudsterRegistrationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster registration
    # job.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the fraudster registration job you are describing.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeFraudsterRegistrationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains details about the specified fraudster registration job.
    member job : AWS::VoiceID::FraudsterRegistrationJob, "Job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeFraudsterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the fraudster you are describing.
    member fraudster_id : ::String, "FraudsterId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", fraudster_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeFraudsterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the specified fraudster.
    member fraudster : AWS::VoiceID::Fraudster, "Fraudster"

    define_shape_methods
  end

  class DescribeSpeakerEnrollmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the speaker enrollment job.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the speaker enrollment job you are describing.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeSpeakerEnrollmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains details about the specified speaker enrollment job.
    member job : AWS::VoiceID::SpeakerEnrollmentJob, "Job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeSpeakerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the speaker.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the speaker you are describing.
    member speaker_id : ::String, "SpeakerId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", speaker_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeSpeakerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the specified speaker.
    member speaker : AWS::VoiceID::Speaker, "Speaker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " speaker="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeWatchlistRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the watchlist.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the watchlist that you are describing.
    member watchlist_id : ::String, "WatchlistId", required: true

    define_shape_methods
  end

  class DescribeWatchlistResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the specified watchlist.
    member watchlist : AWS::VoiceID::Watchlist, "Watchlist"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " watchlist="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateFraudsterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the watchlist that you want to disassociate from the
    # fraudster.
    member watchlist_id : ::String, "WatchlistId", required: true

    # **Required.**
    # The identifier of the fraudster to be disassociated from the
    # watchlist.
    member fraudster_id : ::String, "FraudsterId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", watchlist_id="
      @watchlist_id.inspect(io)
      io << ", fraudster_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateFraudsterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member fraudster : AWS::VoiceID::Fraudster, "Fraudster"

    define_shape_methods
  end

  # Contains all the information about a domain.
  class Domain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain.
    member domain_id : ::String, "DomainId"

    # The Amazon Resource Name (ARN) for the domain.
    member arn : ::String, "Arn"

    # The name for the domain.
    member name : ::String, "Name"

    # The description of the domain.
    member description : ::String, "Description"

    # The current status of the domain.
    member domain_status : (AWS::VoiceID::DomainStatus | ::String), "DomainStatus", converter: AWS::VoiceID::Converters::DomainStatus

    # The server-side encryption configuration containing the KMS key
    # identifier you want Voice ID to use to encrypt your data.
    member server_side_encryption_configuration : AWS::VoiceID::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration"

    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain was last update.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Details about the most recent server-side encryption configuration
    # update. When the server-side encryption configuration is changed,
    # dependency on the old KMS key is removed through an asynchronous
    # process. When this update is complete, the domain's data can only be
    # accessed using the new KMS key.
    member server_side_encryption_update_details : AWS::VoiceID::ServerSideEncryptionUpdateDetails, "ServerSideEncryptionUpdateDetails"

    # The watchlist details of a domain. Contains the default watchlist ID
    # of the domain.
    member watchlist_details : AWS::VoiceID::WatchlistDetails, "WatchlistDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", domain_status="
      @domain_status.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", server_side_encryption_update_details="
      @server_side_encryption_update_details.inspect(io)
      io << ", watchlist_details="
      @watchlist_details.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::DomainStatus, DomainStatus,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # Contains a summary of information about a domain.
  class DomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain.
    member domain_id : ::String, "DomainId"

    # The Amazon Resource Name (ARN) for the domain.
    member arn : ::String, "Arn"

    # The client-provided name for the domain.
    member name : ::String, "Name"

    # The description of the domain.
    member description : ::String, "Description"

    # The current status of the domain.
    member domain_status : (AWS::VoiceID::DomainStatus | ::String), "DomainStatus", converter: AWS::VoiceID::Converters::DomainStatus

    # The server-side encryption configuration containing the KMS key
    # identifier you want Voice ID to use to encrypt your data.
    member server_side_encryption_configuration : AWS::VoiceID::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration"

    # The timestamp of when the domain was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the domain was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Details about the most recent server-side encryption configuration
    # update. When the server-side encryption configuration is changed,
    # dependency on the old KMS key is removed through an asynchronous
    # process. When this update is complete, the domain's data can only be
    # accessed using the new KMS key.
    member server_side_encryption_update_details : AWS::VoiceID::ServerSideEncryptionUpdateDetails, "ServerSideEncryptionUpdateDetails"

    # Provides information about `watchlistDetails` and
    # `DefaultWatchlistID`.
    member watchlist_details : AWS::VoiceID::WatchlistDetails, "WatchlistDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", domain_status="
      @domain_status.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", server_side_encryption_update_details="
      @server_side_encryption_update_details.inspect(io)
      io << ", watchlist_details="
      @watchlist_details.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::DuplicateRegistrationAction, DuplicateRegistrationAction,
    {Skip, "SKIP", ""},
    {RegisterAsNew, "REGISTER_AS_NEW", ""},
  )

  # Contains configurations defining enrollment behavior for the batch job.
  class EnrollmentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action to take when the specified speaker is already enrolled in
    # the specified domain. The default value is `SKIP`, which skips the
    # enrollment for the existing speaker. Setting the value to `OVERWRITE`
    # replaces the existing voice prints and enrollment audio stored for
    # that speaker with new data generated from the latest audio.
    member existing_enrollment_action : (AWS::VoiceID::ExistingEnrollmentAction | ::String), "ExistingEnrollmentAction", converter: AWS::VoiceID::Converters::ExistingEnrollmentAction

    # The fraud detection configuration to use for the speaker enrollment
    # job.
    member fraud_detection_config : AWS::VoiceID::EnrollmentJobFraudDetectionConfig, "FraudDetectionConfig"

    define_shape_methods
  end

  # The fraud detection configuration to be used during the batch speaker
  # enrollment job.
  class EnrollmentJobFraudDetectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action to take when the given speaker is flagged by the fraud
    # detection system. The default value is `FAIL`, which fails the speaker
    # enrollment. Changing this value to `IGNORE` results in the speaker
    # being enrolled even if they are flagged by the fraud detection system.
    member fraud_detection_action : (AWS::VoiceID::FraudDetectionAction | ::String), "FraudDetectionAction", converter: AWS::VoiceID::Converters::FraudDetectionAction

    # Threshold value for determining whether the speaker is a high risk to
    # be fraudulent. If the detected risk score calculated by Voice ID is
    # greater than or equal to the threshold, the speaker is considered a
    # fraudster.
    member risk_threshold : ::Int32, "RiskThreshold"

    # The identifier of watchlists against which fraud detection is
    # performed.
    member watchlist_ids : ::Array(::String), "WatchlistIds"

    define_shape_methods
  end

  class EvaluateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain where the session started.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The session identifier, or name of the session, that you want to
    # evaluate. In Voice ID integration, this is the Contact-Id.
    member session_name_or_id : ::String, "SessionNameOrId", required: true

    define_shape_methods
  end

  class EvaluateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the session.
    member domain_id : ::String, "DomainId"

    # The service-generated identifier of the session.
    member session_id : ::String, "SessionId"

    # The client-provided name of the session.
    member session_name : ::String, "SessionName"

    # The current status of audio streaming for this session. This field is
    # useful to infer next steps when the Authentication or Fraud Detection
    # results are empty or the decision is `NOT_ENOUGH_SPEECH`. In this
    # situation, if the `StreamingStatus` is
    # `ONGOING/PENDING_CONFIGURATION`, it can mean that the client should
    # call the API again later, after Voice ID has enough audio to produce a
    # result. If the decision remains `NOT_ENOUGH_SPEECH` even after
    # `StreamingStatus` is `ENDED`, it means that the previously streamed
    # session did not have enough speech to perform evaluation, and a new
    # streaming session is needed to try again.
    member streaming_status : (AWS::VoiceID::StreamingStatus | ::String), "StreamingStatus", converter: AWS::VoiceID::Converters::StreamingStatus

    # Details resulting from the authentication process, such as
    # authentication decision and authentication score.
    member authentication_result : AWS::VoiceID::AuthenticationResult, "AuthenticationResult"

    # Details resulting from the fraud detection process, such as fraud
    # detection decision and risk score.
    member fraud_detection_result : AWS::VoiceID::FraudDetectionResult, "FraudDetectionResult"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", session_name="
      @session_name.inspect(io)
      io << ", streaming_status="
      @streaming_status.inspect(io)
      io << ", authentication_result="
      io << "[REDACTED]"
      io << ", fraud_detection_result="
      @fraud_detection_result.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::ExistingEnrollmentAction, ExistingEnrollmentAction,
    {Skip, "SKIP", ""},
    {Overwrite, "OVERWRITE", ""},
  )

  # Contains error details for a failed batch job.
  class FailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An HTTP status code representing the nature of the error.
    member status_code : ::Int32, "StatusCode"

    # A description of the error that caused the batch job failure.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::FraudDetectionAction, FraudDetectionAction,
    {Ignore, "IGNORE", ""},
    {Fail, "FAIL", ""},
  )

  # The configuration used for performing fraud detection over a speaker
  # during a session.
  class FraudDetectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Threshold value for determining whether the speaker is a fraudster. If
    # the detected risk score calculated by Voice ID is higher than the
    # threshold, the speaker is considered a fraudster.
    member risk_threshold : ::Int32, "RiskThreshold"

    # The identifier of the watchlist against which fraud detection is
    # performed.
    member watchlist_id : ::String, "WatchlistId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::FraudDetectionDecision, FraudDetectionDecision,
    {HighRisk, "HIGH_RISK", ""},
    {LowRisk, "LOW_RISK", ""},
    {NotEnoughSpeech, "NOT_ENOUGH_SPEECH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::FraudDetectionReason, FraudDetectionReason,
    {KnownFraudster, "KNOWN_FRAUDSTER", ""},
    {VoiceSpoofing, "VOICE_SPOOFING", ""},
  )

  # The fraud detection result produced by Voice ID, processed against the
  # current session state and streamed audio of the speaker.
  class FraudDetectionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for this fraud detection result. Given there can
    # be multiple fraud detections for a given session, this field helps in
    # identifying if the returned result is from previous streaming activity
    # or a new result. Note that in the absence of any new streaming
    # activity or risk threshold changes, Voice ID always returns cached
    # Fraud Detection result for this API.
    member fraud_detection_result_id : ::String, "FraudDetectionResultId"

    # A timestamp of when audio aggregation started for this fraud detection
    # result.
    member audio_aggregation_started_at : ::Time, "AudioAggregationStartedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of when audio aggregation ended for this fraud detection
    # result.
    member audio_aggregation_ended_at : ::Time, "AudioAggregationEndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The `FraudDetectionConfiguration` used to generate this fraud
    # detection result.
    member configuration : AWS::VoiceID::FraudDetectionConfiguration, "Configuration"

    # The fraud detection decision produced by Voice ID, processed against
    # the current session state and streamed audio of the speaker.
    member decision : (AWS::VoiceID::FraudDetectionDecision | ::String), "Decision", converter: AWS::VoiceID::Converters::FraudDetectionDecision

    # The reason speaker was flagged by the fraud detection system. This is
    # only be populated if fraud detection Decision is `HIGH_RISK`, and the
    # following possible values: `KNOWN_FRAUDSTER` and `VOICE_SPOOFING`.
    member reasons : ::Array((AWS::VoiceID::FraudDetectionReason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::VoiceID::Converters::FraudDetectionReason)

    # Details about each risk analyzed for this speaker. Currently, this
    # contains KnownFraudsterRisk and VoiceSpoofingRisk details.
    member risk_details : AWS::VoiceID::FraudRiskDetails, "RiskDetails"

    define_shape_methods
  end

  # Details regarding various fraud risk analyses performed against the
  # current session state and streamed audio of the speaker.
  class FraudRiskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details resulting from 'Known Fraudster Risk' analysis of the
    # speaker.
    member known_fraudster_risk : AWS::VoiceID::KnownFraudsterRisk, "KnownFraudsterRisk", required: true

    # **Required.**
    # The details resulting from 'Voice Spoofing Risk' analysis of the
    # speaker.
    member voice_spoofing_risk : AWS::VoiceID::VoiceSpoofingRisk, "VoiceSpoofingRisk", required: true

    define_shape_methods
  end

  # Contains all the information about a fraudster.
  class Fraudster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the fraudster.
    member domain_id : ::String, "DomainId"

    # The service-generated identifier for the fraudster.
    member generated_fraudster_id : ::String, "GeneratedFraudsterId"

    # The timestamp of when Voice ID identified the fraudster.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the watchlists the fraudster is a part of.
    member watchlist_ids : ::Array(::String), "WatchlistIds"

    define_shape_methods
  end

  # Contains all the information about a fraudster registration job.
  class FraudsterRegistrationJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client-provided name for the fraudster registration job.
    member job_name : ::String, "JobName"

    # The service-generated identifier for the fraudster registration job.
    member job_id : ::String, "JobId"

    # The current status of the fraudster registration job.
    member job_status : (AWS::VoiceID::FraudsterRegistrationJobStatus | ::String), "JobStatus", converter: AWS::VoiceID::Converters::FraudsterRegistrationJobStatus

    # The identifier of the domain that contains the fraudster registration
    # job.
    member domain_id : ::String, "DomainId"

    # The IAM role Amazon Resource Name (ARN) that grants Voice ID
    # permissions to access customer's buckets to read the input manifest
    # file and write the job output file.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The registration config containing details such as the action to take
    # when a duplicate fraudster is detected, and the similarity threshold
    # to use for detecting a duplicate fraudster.
    member registration_config : AWS::VoiceID::RegistrationConfig, "RegistrationConfig"

    # The input data config containing an S3 URI for the input manifest file
    # that contains the list of fraudster registration job requests.
    member input_data_config : AWS::VoiceID::InputDataConfig, "InputDataConfig"

    # The output data config containing the S3 location where you want Voice
    # ID to write your job output file; you must also include a KMS key ID
    # in order to encrypt the file.
    member output_data_config : AWS::VoiceID::OutputDataConfig, "OutputDataConfig"

    # A timestamp of when the fraudster registration job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of when the fraudster registration job ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # Contains details that are populated when an entire batch job fails. In
    # cases of individual registration job failures, the batch job as a
    # whole doesn't fail; it is completed with a `JobStatus` of
    # `COMPLETED_WITH_ERRORS`. You can use the job output file to identify
    # the individual registration requests that failed.
    member failure_details : AWS::VoiceID::FailureDetails, "FailureDetails"

    # Shows the completed percentage of registration requests listed in the
    # input file.
    member job_progress : AWS::VoiceID::JobProgress, "JobProgress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      io << "[REDACTED]"
      io << ", job_id="
      @job_id.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", domain_id="
      @domain_id.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", registration_config="
      @registration_config.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", job_progress="
      @job_progress.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::FraudsterRegistrationJobStatus, FraudsterRegistrationJobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains a summary of information about a fraudster registration job.
  class FraudsterRegistrationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client-provided name for the fraudster registration job.
    member job_name : ::String, "JobName"

    # The service-generated identifier for the fraudster registration job.
    member job_id : ::String, "JobId"

    # The current status of the fraudster registration job.
    member job_status : (AWS::VoiceID::FraudsterRegistrationJobStatus | ::String), "JobStatus", converter: AWS::VoiceID::Converters::FraudsterRegistrationJobStatus

    # The identifier of the domain that contains the fraudster registration
    # job.
    member domain_id : ::String, "DomainId"

    # A timestamp of when the fraudster registration job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of when the fraudster registration job ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # Contains details that are populated when an entire batch job fails. In
    # cases of individual registration job failures, the batch job as a
    # whole doesn't fail; it is completed with a `JobStatus` of
    # `COMPLETED_WITH_ERRORS`. You can use the job output file to identify
    # the individual registration requests that failed.
    member failure_details : AWS::VoiceID::FailureDetails, "FailureDetails"

    # Shows the completed percentage of registration requests listed in the
    # input file.
    member job_progress : AWS::VoiceID::JobProgress, "JobProgress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      io << "[REDACTED]"
      io << ", job_id="
      @job_id.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", domain_id="
      @domain_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", job_progress="
      @job_progress.inspect(io)
      io << ">"
    end
  end

  # Contains a summary of information about a fraudster.
  class FraudsterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the fraudster summary.
    member domain_id : ::String, "DomainId"

    # The service-generated identifier for the fraudster.
    member generated_fraudster_id : ::String, "GeneratedFraudsterId"

    # The timestamp of when the fraudster summary was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the watchlists the fraudster is a part of.
    member watchlist_ids : ::Array(::String), "WatchlistIds"

    define_shape_methods
  end

  # The configuration containing input file information for a batch job.
  class InputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 location for the input manifest file that contains the list of
    # individual enrollment or registration job requests.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed due to an unknown error on the server side.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Indicates the completion progress for a batch job.
  class JobProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows the completed percentage of enrollment or registration requests
    # listed in the input file.
    member percent_complete : ::Int32, "PercentComplete"

    define_shape_methods
  end

  # Contains details produced as a result of performing known fraudster risk
  # analysis on a speaker.
  class KnownFraudsterRisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The score indicating the likelihood the speaker is a known fraudster.
    member risk_score : ::Int32, "RiskScore", required: true

    # The identifier of the fraudster that is the closest match to the
    # speaker. If there are no fraudsters registered in a given domain, or
    # if there are no fraudsters with a non-zero RiskScore, this value is
    # `null`.
    member generated_fraudster_id : ::String, "GeneratedFraudsterId"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results that are returned per call. You can use
    # `NextToken` to obtain more pages of results. The default is 100; the
    # maximum allowed page size is also 100.
    member max_results : ::Int32, "MaxResults"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list containing details about each domain in the Amazon Web Services
    # account.
    member domain_summaries : ::Array(AWS::VoiceID::DomainSummary), "DomainSummaries"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListFraudsterRegistrationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster registration
    # Jobs.
    member domain_id : ::String, "DomainId", required: true

    # Provides the status of your fraudster registration job.
    member job_status : (AWS::VoiceID::FraudsterRegistrationJobStatus | ::String), "JobStatus", converter: AWS::VoiceID::Converters::FraudsterRegistrationJobStatus

    # The maximum number of results that are returned per call. You can use
    # `NextToken` to obtain more pages of results. The default is 100; the
    # maximum allowed page size is also 100.
    member max_results : ::Int32, "MaxResults"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFraudsterRegistrationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list containing details about each specified fraudster registration
    # job.
    member job_summaries : ::Array(AWS::VoiceID::FraudsterRegistrationJobSummary), "JobSummaries"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListFraudstersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain.
    member domain_id : ::String, "DomainId", required: true

    # The identifier of the watchlist. If provided, all fraudsters in the
    # watchlist are listed. If not provided, all fraudsters in the domain
    # are listed.
    member watchlist_id : ::String, "WatchlistId"

    # The maximum number of results that are returned per call. You can use
    # `NextToken` to obtain more pages of results. The default is 100; the
    # maximum allowed page size is also 100.
    member max_results : ::Int32, "MaxResults"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFraudstersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains details about each fraudster in the Amazon Web
    # Services account.
    member fraudster_summaries : ::Array(AWS::VoiceID::FraudsterSummary), "FraudsterSummaries"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSpeakerEnrollmentJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the speaker enrollment
    # jobs.
    member domain_id : ::String, "DomainId", required: true

    # Provides the status of your speaker enrollment Job.
    member job_status : (AWS::VoiceID::SpeakerEnrollmentJobStatus | ::String), "JobStatus", converter: AWS::VoiceID::Converters::SpeakerEnrollmentJobStatus

    # The maximum number of results that are returned per call. You can use
    # `NextToken` to obtain more pages of results. The default is 100; the
    # maximum allowed page size is also 100.
    member max_results : ::Int32, "MaxResults"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSpeakerEnrollmentJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list containing details about each specified speaker enrollment job.
    member job_summaries : ::Array(AWS::VoiceID::SpeakerEnrollmentJobSummary), "JobSummaries"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSpeakersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain.
    member domain_id : ::String, "DomainId", required: true

    # The maximum number of results that are returned per call. You can use
    # `NextToken` to obtain more pages of results. The default is 100; the
    # maximum allowed page size is also 100.
    member max_results : ::Int32, "MaxResults"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSpeakersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list containing details about each speaker in the Amazon Web
    # Services account.
    member speaker_summaries : ::Array(AWS::VoiceID::SpeakerSummary), "SpeakerSummaries"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " speaker_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Voice ID resource for which you
    # want to list the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the specified resource.
    member tags : ::Array(AWS::VoiceID::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListWatchlistsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain.
    member domain_id : ::String, "DomainId", required: true

    # The maximum number of results that are returned per call. You can use
    # `NextToken` to obtain more pages of results. The default is 100; the
    # maximum allowed page size is also 100.
    member max_results : ::Int32, "MaxResults"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWatchlistsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains details about each watchlist in the Amazon Web
    # Services account.
    member watchlist_summaries : ::Array(AWS::VoiceID::WatchlistSummary), "WatchlistSummaries"

    # If `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " watchlist_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class OptOutSpeakerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the speaker.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the speaker you want opted-out.
    member speaker_id : ::String, "SpeakerId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", speaker_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class OptOutSpeakerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the opted-out speaker.
    member speaker : AWS::VoiceID::Speaker, "Speaker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " speaker="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration containing output file information for a batch job.
  class OutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 path of the folder where Voice ID writes the job output file.
    # It has a `*.out` extension. For example, if the input file name is
    # `input-file.json` and the output folder path is
    # `s3://output-bucket/output-folder`, the full output file path is
    # `s3://output-bucket/output-folder/job-Id/input-file.json.out`.
    member s3_uri : ::String, "S3Uri", required: true

    # The identifier of the KMS key you want Voice ID to use to encrypt the
    # output file of a speaker enrollment job/fraudster registration job.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  # The registration configuration to be used during the batch fraudster
  # registration job.
  class RegistrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action to take when a fraudster is identified as a duplicate. The
    # default action is `SKIP`, which skips registering the duplicate
    # fraudster. Setting the value to `REGISTER_AS_NEW` always registers a
    # new fraudster into the specified domain.
    member duplicate_registration_action : (AWS::VoiceID::DuplicateRegistrationAction | ::String), "DuplicateRegistrationAction", converter: AWS::VoiceID::Converters::DuplicateRegistrationAction

    # The minimum similarity score between the new and old fraudsters in
    # order to consider the new fraudster a duplicate.
    member fraudster_similarity_threshold : ::Int32, "FraudsterSimilarityThreshold"

    # The identifiers of watchlists that a fraudster is registered to. If a
    # watchlist isn't provided, the fraudsters are registered to the default
    # watchlist.
    member watchlist_ids : ::Array(::String), "WatchlistIds"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of resource which cannot not be found. Possible types are
    # `BATCH_JOB`, `COMPLIANCE_CONSENT`, `DOMAIN`, `FRAUDSTER`, `SESSION`
    # and `SPEAKER`.
    member resource_type : (AWS::VoiceID::ResourceType | ::String), "ResourceType", converter: AWS::VoiceID::Converters::ResourceType

    define_shape_methods
  end

  # The specified resource cannot be found. Check the `ResourceType` and
  # error message for more details.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::ResourceType, ResourceType,
    {BatchJob, "BATCH_JOB", ""},
    {ComplianceConsent, "COMPLIANCE_CONSENT", ""},
    {Domain, "DOMAIN", ""},
    {Fraudster, "FRAUDSTER", ""},
    {Session, "SESSION", ""},
    {Speaker, "SPEAKER", ""},
    {Watchlist, "WATCHLIST", ""},
  )

  # The configuration containing information about the customer managed key
  # used for encrypting customer data.
  class ServerSideEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the KMS key to use to encrypt data stored by Voice
    # ID. Voice ID doesn't support asymmetric customer managed keys.
    member kms_key_id : ::String, "KmsKeyId", required: true

    define_shape_methods
  end

  # Details about the most recent server-side encryption configuration
  # update. When the server-side encryption configuration is changed,
  # dependency on the old KMS key is removed through an asynchronous
  # process. When this update is complete, the domain’s data can only be
  # accessed using the new KMS key.
  class ServerSideEncryptionUpdateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The previous KMS key ID the domain was encrypted with, before
    # ServerSideEncryptionConfiguration was updated to a new KMS key ID.
    member old_kms_key_id : ::String, "OldKmsKeyId"

    # Status of the server-side encryption update. During an update, if
    # there is an issue with the domain's current or old KMS key ID, such as
    # an inaccessible or disabled key, then the status is FAILED. In order
    # to resolve this, the key needs to be made accessible, and then an
    # UpdateDomain call with the existing server-side encryption
    # configuration will re-attempt this update process.
    member update_status : (AWS::VoiceID::ServerSideEncryptionUpdateStatus | ::String), "UpdateStatus", converter: AWS::VoiceID::Converters::ServerSideEncryptionUpdateStatus

    # Message explaining the current UpdateStatus. When the UpdateStatus is
    # FAILED, this message explains the cause of the failure.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::ServerSideEncryptionUpdateStatus, ServerSideEncryptionUpdateStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeded the service quota. Refer to [Voice ID Service
  # Quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#voiceid-quotas)
  # and try your request again.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Contains all the information about a speaker.
  class Speaker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the speaker.
    member domain_id : ::String, "DomainId"

    # The client-provided identifier for the speaker.
    member customer_speaker_id : ::String, "CustomerSpeakerId"

    # The service-generated identifier for the speaker.
    member generated_speaker_id : ::String, "GeneratedSpeakerId"

    # The current status of the speaker.
    member status : (AWS::VoiceID::SpeakerStatus | ::String), "Status", converter: AWS::VoiceID::Converters::SpeakerStatus

    # A timestamp of when the speaker was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the speaker's last update.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the speaker was last accessed for enrollment,
    # re-enrollment or a successful authentication. This timestamp is
    # accurate to one hour.
    member last_accessed_at : ::Time, "LastAccessedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", customer_speaker_id="
      io << "[REDACTED]"
      io << ", generated_speaker_id="
      @generated_speaker_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", last_accessed_at="
      @last_accessed_at.inspect(io)
      io << ">"
    end
  end

  # Contains all the information about a speaker enrollment job.
  class SpeakerEnrollmentJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client-provided name for the speaker enrollment job.
    member job_name : ::String, "JobName"

    # The service-generated identifier for the speaker enrollment job.
    member job_id : ::String, "JobId"

    # The current status of the speaker enrollment job.
    member job_status : (AWS::VoiceID::SpeakerEnrollmentJobStatus | ::String), "JobStatus", converter: AWS::VoiceID::Converters::SpeakerEnrollmentJobStatus

    # The identifier of the domain that contains the speaker enrollment job.
    member domain_id : ::String, "DomainId"

    # The IAM role Amazon Resource Name (ARN) that grants Voice ID
    # permissions to access customer's buckets to read the input manifest
    # file and write the job output file.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The configuration that defines the action to take when the speaker is
    # already enrolled in Voice ID, and the `FraudDetectionConfig` to use.
    member enrollment_config : AWS::VoiceID::EnrollmentConfig, "EnrollmentConfig"

    # The input data config containing an S3 URI for the input manifest file
    # that contains the list of speaker enrollment job requests.
    member input_data_config : AWS::VoiceID::InputDataConfig, "InputDataConfig"

    # The output data config containing the S3 location where Voice ID
    # writes the job output file; you must also include a KMS key ID to
    # encrypt the file.
    member output_data_config : AWS::VoiceID::OutputDataConfig, "OutputDataConfig"

    # A timestamp of when the speaker enrollment job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of when the speaker enrollment job ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # Contains details that are populated when an entire batch job fails. In
    # cases of individual registration job failures, the batch job as a
    # whole doesn't fail; it is completed with a `JobStatus` of
    # `COMPLETED_WITH_ERRORS`. You can use the job output file to identify
    # the individual registration requests that failed.
    member failure_details : AWS::VoiceID::FailureDetails, "FailureDetails"

    # Provides details on job progress. This field shows the completed
    # percentage of registration requests listed in the input file.
    member job_progress : AWS::VoiceID::JobProgress, "JobProgress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      io << "[REDACTED]"
      io << ", job_id="
      @job_id.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", domain_id="
      @domain_id.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", enrollment_config="
      @enrollment_config.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", job_progress="
      @job_progress.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::SpeakerEnrollmentJobStatus, SpeakerEnrollmentJobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains a summary of information about a speaker enrollment job.
  class SpeakerEnrollmentJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client-provided name for the speaker enrollment job.
    member job_name : ::String, "JobName"

    # The service-generated identifier for the speaker enrollment job.
    member job_id : ::String, "JobId"

    # The current status of the speaker enrollment job.
    member job_status : (AWS::VoiceID::SpeakerEnrollmentJobStatus | ::String), "JobStatus", converter: AWS::VoiceID::Converters::SpeakerEnrollmentJobStatus

    # The identifier of the domain that contains the speaker enrollment job.
    member domain_id : ::String, "DomainId"

    # A timestamp of when of the speaker enrollment job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of when the speaker enrollment job ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # Contains details that are populated when an entire batch job fails. In
    # cases of individual registration job failures, the batch job as a
    # whole doesn't fail; it is completed with a `JobStatus` of
    # `COMPLETED_WITH_ERRORS`. You can use the job output file to identify
    # the individual registration requests that failed.
    member failure_details : AWS::VoiceID::FailureDetails, "FailureDetails"

    # Provides details regarding job progress. This field shows the
    # completed percentage of enrollment requests listed in the input file.
    member job_progress : AWS::VoiceID::JobProgress, "JobProgress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      io << "[REDACTED]"
      io << ", job_id="
      @job_id.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", domain_id="
      @domain_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", failure_details="
      @failure_details.inspect(io)
      io << ", job_progress="
      @job_progress.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::SpeakerStatus, SpeakerStatus,
    {Enrolled, "ENROLLED", ""},
    {Expired, "EXPIRED", ""},
    {OptedOut, "OPTED_OUT", ""},
    {Pending, "PENDING", ""},
  )

  # Contains a summary of information about a speaker.
  class SpeakerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the speaker.
    member domain_id : ::String, "DomainId"

    # The client-provided identifier for the speaker.
    member customer_speaker_id : ::String, "CustomerSpeakerId"

    # The service-generated identifier for the speaker.
    member generated_speaker_id : ::String, "GeneratedSpeakerId"

    # The current status of the speaker.
    member status : (AWS::VoiceID::SpeakerStatus | ::String), "Status", converter: AWS::VoiceID::Converters::SpeakerStatus

    # A timestamp showing the speaker's creation time.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp showing the speaker's last update.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the speaker was last accessed for enrollment,
    # re-enrollment or a successful authentication. This timestamp is
    # accurate to one hour.
    member last_accessed_at : ::Time, "LastAccessedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", customer_speaker_id="
      io << "[REDACTED]"
      io << ", generated_speaker_id="
      @generated_speaker_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", last_accessed_at="
      @last_accessed_at.inspect(io)
      io << ">"
    end
  end

  class StartFraudsterRegistrationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the fraudster registration
    # job and in which the fraudsters are registered.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The IAM role Amazon Resource Name (ARN) that grants Voice ID
    # permissions to access customer's buckets to read the input manifest
    # file and write the Job output file. Refer to the [Create and edit a
    # fraudster
    # watchlist](https://docs.aws.amazon.com/connect/latest/adminguide/voiceid-fraudster-watchlist.html)
    # documentation for the permissions needed in this role.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # **Required.**
    # The input data config containing an S3 URI for the input manifest file
    # that contains the list of fraudster registration requests.
    member input_data_config : AWS::VoiceID::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # The output data config containing the S3 location where Voice ID
    # writes the job output file; you must also include a KMS key ID to
    # encrypt the file.
    member output_data_config : AWS::VoiceID::OutputDataConfig, "OutputDataConfig", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # The name of the new fraudster registration job.
    member job_name : ::String, "JobName"

    # The registration config containing details such as the action to take
    # when a duplicate fraudster is detected, and the similarity threshold
    # to use for detecting a duplicate fraudster.
    member registration_config : AWS::VoiceID::RegistrationConfig, "RegistrationConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", job_name="
      io << "[REDACTED]"
      io << ", registration_config="
      @registration_config.inspect(io)
      io << ">"
    end
  end

  class StartFraudsterRegistrationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the started fraudster registration job.
    member job : AWS::VoiceID::FraudsterRegistrationJob, "Job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSpeakerEnrollmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the speaker enrollment job
    # and in which the speakers are enrolled.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The IAM role Amazon Resource Name (ARN) that grants Voice ID
    # permissions to access customer's buckets to read the input manifest
    # file and write the job output file. Refer to [Batch enrollment using
    # audio data from prior
    # calls](https://docs.aws.amazon.com/connect/latest/adminguide/voiceid-batch-enrollment.html)
    # for the permissions needed in this role.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # **Required.**
    # The input data config containing the S3 location for the input
    # manifest file that contains the list of speaker enrollment requests.
    member input_data_config : AWS::VoiceID::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # The output data config containing the S3 location where Voice ID
    # writes the job output file; you must also include a KMS key ID to
    # encrypt the file.
    member output_data_config : AWS::VoiceID::OutputDataConfig, "OutputDataConfig", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # A name for your speaker enrollment job.
    member job_name : ::String, "JobName"

    # The enrollment config that contains details such as the action to take
    # when a speaker is already enrolled in Voice ID or when a speaker is
    # identified as a fraudster.
    member enrollment_config : AWS::VoiceID::EnrollmentConfig, "EnrollmentConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", job_name="
      io << "[REDACTED]"
      io << ", enrollment_config="
      @enrollment_config.inspect(io)
      io << ">"
    end
  end

  class StartSpeakerEnrollmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the started speaker enrollment job.
    member job : AWS::VoiceID::SpeakerEnrollmentJob, "Job"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VoiceID::StreamingStatus, StreamingStatus,
    {PendingConfiguration, "PENDING_CONFIGURATION", ""},
    {Ongoing, "ONGOING", ""},
    {Ended, "ENDED", ""},
  )

  # The tags used to organize, track, or control access for this resource.
  # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The first part of a key:value pair that forms a tag associated with a
    # given resource. For example, in the tag 'Department':'Sales', the key
    # is 'Department'.
    member key : ::String, "Key", required: true

    # **Required.**
    # The second part of a key:value pair that forms a tag associated with a
    # given resource. For example, in the tag 'Department':'Sales', the
    # value is 'Sales'.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Voice ID resource you want to
    # tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of tags to assign to the specified resource.
    member tags : ::Array(AWS::VoiceID::Tag), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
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

  # The request was denied due to request throttling. Please slow down your
  # request rate. Refer to [Amazon Connect Voice ID Service API throttling
  # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html##voiceid-api-quotas)
  # and try your request again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Voice ID resource you want to
    # remove tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of tag keys you want to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain to be updated.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The name of the domain.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration, containing the KMS key identifier, to be used by
    # Voice ID for the server-side encryption of your data. Changing the
    # domain's associated KMS key immediately triggers an asynchronous
    # process to remove dependency on the old KMS key, such that the
    # domain's data can only be accessed using the new KMS key. The domain's
    # `ServerSideEncryptionUpdateDetails` contains the details for this
    # process.
    member server_side_encryption_configuration : AWS::VoiceID::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration", required: true

    # A brief description about this domain.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated domain
    member domain : AWS::VoiceID::Domain, "Domain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWatchlistRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the domain that contains the watchlist.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The identifier of the watchlist to be updated.
    member watchlist_id : ::String, "WatchlistId", required: true

    # The name of the watchlist.
    member name : ::String, "Name"

    # A brief description about this watchlist.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", watchlist_id="
      @watchlist_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWatchlistResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated watchlist.
    member watchlist : AWS::VoiceID::Watchlist, "Watchlist"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " watchlist="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed one or more validations; check the error message for
  # more details.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The details resulting from 'Voice Spoofing Risk' analysis of the
  # speaker.
  class VoiceSpoofingRisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The score indicating the likelihood of speaker’s voice being
    # spoofed.
    member risk_score : ::Int32, "RiskScore", required: true

    define_shape_methods
  end

  # Contains all the information about a watchlist.
  class Watchlist
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the watchlist.
    member domain_id : ::String, "DomainId"

    # The identifier of the watchlist.
    member watchlist_id : ::String, "WatchlistId"

    # The name for the watchlist.
    member name : ::String, "Name"

    # The description of the watchlist.
    member description : ::String, "Description"

    # Whether the specified watchlist is the default watchlist of a domain.
    member default_watchlist : ::Bool, "DefaultWatchlist", default: false

    # The timestamp of when the watchlist was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the watchlist was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", watchlist_id="
      @watchlist_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", default_watchlist="
      @default_watchlist.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Details of the watchlists in a domain.
  class WatchlistDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the default watchlist.
    member default_watchlist_id : ::String, "DefaultWatchlistId", required: true

    define_shape_methods
  end

  # Contains a summary of information about a watchlist.
  class WatchlistSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the domain that contains the watchlist.
    member domain_id : ::String, "DomainId"

    # The identifier of the watchlist.
    member watchlist_id : ::String, "WatchlistId"

    # The name for the watchlist.
    member name : ::String, "Name"

    # The description of the watchlist.
    member description : ::String, "Description"

    # Whether the specified watchlist is the default watchlist of a domain.
    member default_watchlist : ::Bool, "DefaultWatchlist", default: false

    # The timestamp of when the watchlist was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the watchlist was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_id="
      @domain_id.inspect(io)
      io << ", watchlist_id="
      @watchlist_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", default_watchlist="
      @default_watchlist.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end
end
