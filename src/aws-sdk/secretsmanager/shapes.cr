require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SecretsManager
  # The error Secrets Manager encountered while retrieving an individual
  # secret as part of BatchGetSecretValue.
  class APIErrorType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN or name of the secret.
    member secret_id : ::String, "SecretId"

    # The error Secrets Manager encountered while retrieving an individual
    # secret as part of BatchGetSecretValue, for example
    # `ResourceNotFoundException`,`InvalidParameterException`,
    # `InvalidRequestException`, `DecryptionFailure`, or
    # `AccessDeniedException`.
    member error_code : ::String, "ErrorCode"

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  class AssociateCrossAccountReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the primary secret in your account to replicate.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # The ARN of the replica secret in the other Amazon Web Services
    # account. The replica secret must be in the same Region and partition
    # as the primary secret. Additionally, the replica account owner must
    # have created the replica secret as a cross-account replica of the
    # primary secret. For more information see CreateSecret.
    member cross_account_replica_arn : ::String, "CrossAccountReplicaARN", required: true

    # Whether the replica account must belong to the same Amazon Web
    # Services organization as the primary account:
    #
    # - `SameOrg`, which requires the replica account to be in the same
    #   organization as the primary account. This is the default.
    # - `NoRestriction`, which allows the replica account to be in any
    #   organization.
    member replica_restriction : (AWS::SecretsManager::ReplicaRestrictionType | ::String), "ReplicaRestriction", converter: AWS::SecretsManager::Converters::ReplicaRestrictionType

    # The ARN of an IAM role in the primary account that Secrets Manager
    # assumes to perform replication. If you don't include this field,
    # Secrets Manager replicates using the credentials of caller who updates
    # the primary secret. For more information, see [Cross-account
    # replication
    # permissions](https://docs.aws.amazon.com/secretsmanager/latest/userguide/cross-account-replicate-permissions.html).
    member replication_role_arn : ::String, "ReplicationRoleARN"

    define_shape_methods
  end

  class AssociateCrossAccountReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the primary secret.
    member arn : ::String, "ARN"

    # The ARN of the replica secret in the other account.
    member cross_account_replica_arn : ::String, "CrossAccountReplicaARN"

    # The status of replication to the replica secret. Possible values:
    #
    # - `InSync`, which indicates that replication to the replica completed
    #   successfully and the replica is up to date.
    # - `Failed`, which indicates that replication to the replica did not
    #   succeed.
    # - `InProgress`, which indicates that Secrets Manager is replicating to
    #   the replica.
    # - `Pending`, which indicates that replication has not yet started.
    # - `Detached`, which indicates that primary secret is no longer linked
    #   to the replica secret.
    member replication_status : (AWS::SecretsManager::StatusType | ::String), "ReplicationStatus", converter: AWS::SecretsManager::Converters::StatusType

    define_shape_methods
  end

  class BatchGetSecretValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN or names of the secrets to retrieve. You must include
    # `Filters` or `SecretIdList`, but not both.
    member secret_id_list : ::Array(::String), "SecretIdList"

    # The filters to choose which secrets to retrieve. You must include
    # `Filters` or `SecretIdList`, but not both.
    member filters : ::Array(AWS::SecretsManager::Filter), "Filters"

    # The number of results to include in the response.
    #
    # If there are more results available, in the response, Secrets Manager
    # includes `NextToken`. To get the next results, call
    # `BatchGetSecretValue` again with the value from `NextToken`. To use
    # this parameter, you must also use the `Filters` parameter.
    member max_results : ::Int32, "MaxResults"

    # A token that indicates where the output should continue from, if a
    # previous call did not show all results. To get the next results, call
    # `BatchGetSecretValue` again with this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class BatchGetSecretValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of secret values.
    member secret_values : ::Array(AWS::SecretsManager::SecretValueEntry), "SecretValues"

    # Secrets Manager includes this value if there's more output available
    # than what is included in the current response. This can occur even
    # when the response includes no values at all, such as when you ask for
    # a filtered view of a long list. To get the next results, call
    # `BatchGetSecretValue` again with this value.
    member next_token : ::String, "NextToken"

    # A list of errors Secrets Manager encountered while attempting to
    # retrieve individual secrets.
    member errors : ::Array(AWS::SecretsManager::APIErrorType), "Errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " secret_values="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  class CancelRotateSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    define_shape_methods
  end

  class CancelRotateSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    # The unique identifier of the version of the secret created during the
    # rotation. This version might not be complete, and should be evaluated
    # for possible deletion. We recommend that you remove the `VersionStage`
    # value `AWSPENDING` from this version so that Secrets Manager can
    # delete it. Failing to clean up a cancelled rotation can block you from
    # starting future rotations.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class CreateSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new secret.
    #
    # The secret name can contain ASCII letters, numbers, and the following
    # characters: /_+=.@-
    #
    # Do not end your secret name with a hyphen followed by six characters.
    # If you do so, you risk confusion and unexpected results when searching
    # for a secret by partial ARN. Secrets Manager automatically adds a
    # hyphen and six random characters after the secret name at the end of
    # the ARN.
    member name : ::String, "Name", required: true

    # If you include `SecretString` or `SecretBinary`, then Secrets Manager
    # creates an initial version for the secret, and this parameter
    # specifies the unique identifier for the new version.
    #
    # **Note:**
    #
    # If you use the Amazon Web Services CLI or one of the Amazon Web
    # Services SDKs to call this operation, then you can leave this
    # parameter empty. The CLI or SDK generates a random UUID for you and
    # includes it as the value for this parameter in the request.
    #
    # If you generate a raw HTTP request to the Secrets Manager service
    # endpoint, then you must generate a `ClientRequestToken` and include it
    # in the request.
    #
    # This value helps ensure idempotency. Secrets Manager uses this value
    # to prevent the accidental creation of duplicate versions if there are
    # failures and retries during a rotation. We recommend that you generate
    # a
    # [UUID-type](https://wikipedia.org/wiki/Universally_unique_identifier)
    # value to ensure uniqueness of your versions within the specified
    # secret.
    #
    # - If the `ClientRequestToken` value isn't already associated with a
    #   version of the secret then a new version of the secret is created.
    # - If a version with this value already exists and the version
    #   `SecretString` and `SecretBinary` values are the same as those in
    #   the request, then the request is ignored.
    # - If a version with this value already exists and that version's
    #   `SecretString` and `SecretBinary` values are different from those in
    #   the request, then the request fails because you cannot modify an
    #   existing version. Instead, use PutSecretValue to create a new
    #   version.
    #
    # This value becomes the `VersionId` of the new version.
    member client_request_token : ::String, "ClientRequestToken"

    # The description of the secret.
    member description : ::String, "Description"

    # The ARN, key ID, or alias of the KMS key that Secrets Manager uses to
    # encrypt the secret value in the secret. An alias is always prefixed by
    # `alias/`, for example `alias/aws/secretsmanager`. For more
    # information, see [About
    # aliases](https://docs.aws.amazon.com/kms/latest/developerguide/alias-about.html).
    #
    # To use a KMS key in a different account, use the key ARN or the alias
    # ARN.
    #
    # If you don't specify this value, then Secrets Manager uses the key
    # `aws/secretsmanager`. If that key doesn't yet exist, then Secrets
    # Manager creates it for you automatically the first time it encrypts
    # the secret value.
    #
    # If the secret is in a different Amazon Web Services account from the
    # credentials calling the API, then you can't use `aws/secretsmanager`
    # to encrypt the secret, and you must create and use a customer managed
    # KMS key.
    member kms_key_id : ::String, "KmsKeyId"

    # The binary data to encrypt and store in the new version of the secret.
    # We recommend that you store your binary data in a file and then pass
    # the contents of the file as a parameter.
    #
    # Either `SecretString` or `SecretBinary` must have a value, but not
    # both.
    #
    # This parameter is not available in the Secrets Manager console.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_binary : ::Bytes, "SecretBinary", converter: AWS::JSON::Base64Converter

    # The text data to encrypt and store in this new version of the secret.
    # We recommend you use a JSON structure of key/value pairs for your
    # secret value.
    #
    # Either `SecretString` or `SecretBinary` must have a value, but not
    # both.
    #
    # If you create a secret by using the Secrets Manager console then
    # Secrets Manager puts the protected secret text in only the
    # `SecretString` parameter. The Secrets Manager console stores the
    # information as a JSON structure of key/value pairs that a Lambda
    # rotation function can parse.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_string : ::String, "SecretString"

    # A list of tags to attach to the secret. Each tag is a key and value
    # pair of strings in a JSON text string, for example:
    #
    # `[{"Key":"CostCenter","Value":"12345"},{"Key":"environment","Value":"production"}]`
    #
    # Secrets Manager tag key names are case sensitive. A tag with the key
    # "ABC" is a different tag from one with key "abc".
    #
    # If you check tags in permissions policies as part of your security
    # strategy, then adding or removing a tag can change permissions. If the
    # completion of this operation would result in you losing your
    # permissions for this secret, then Secrets Manager blocks the operation
    # and returns an `Access Denied` error. For more information, see
    # [Control access to secrets using
    # tags](https://docs.aws.amazon.com/secretsmanager/latest/userguide/auth-and-access_examples.html#tag-secrets-abac)
    # and [Limit access to identities with tags that match secrets'
    # tags](https://docs.aws.amazon.com/secretsmanager/latest/userguide/auth-and-access_examples.html#auth-and-access_tags2).
    #
    # For information about how to format a JSON parameter for the various
    # command line tool environments, see [Using JSON for
    # Parameters](https://docs.aws.amazon.com/cli/latest/userguide/cli-using-param.html#cli-using-param-json).
    # If your command-line tool or SDK requires quotation marks around the
    # parameter, you should use single quotes to avoid confusion with the
    # double quotes required in the JSON text.
    #
    # For tag quotas and naming restrictions, see [Service quotas for
    # Tagging](https://docs.aws.amazon.com/general/latest/gr/arg.html#taged-reference-quotas)
    # in the *Amazon Web Services General Reference guide*.
    member tags : ::Array(AWS::SecretsManager::Tag), "Tags"

    # A list of Regions and KMS keys to replicate secrets.
    member add_replica_regions : ::Array(AWS::SecretsManager::ReplicaRegionType), "AddReplicaRegions"

    # Specifies whether to overwrite a secret with the same name in the
    # destination Region. By default, secrets aren't overwritten.
    member force_overwrite_replica_secret : ::Bool, "ForceOverwriteReplicaSecret"

    # The exact string that identifies the partner that holds the external
    # secret. For more information, see [Using Secrets Manager managed
    # external
    # secrets](https://docs.aws.amazon.com/secretsmanager/latest/userguide/managed-external-secrets.html).
    member type_ : ::String, "Type"

    # The ARN of a primary secret in another Amazon Web Services account.
    # Include this field to create a cross-account replica secret that
    # receives replicated data from that primary secret. The primary secret
    # must be in the same Amazon Web Services Region and partition as the
    # replica, and you must specify a customer managed KMS key in
    # `KmsKeyId`. You can't include `SecretString`, `SecretBinary`,
    # `Description`, `AddReplicaRegions`, or `Type`.
    member cross_account_primary_arn : ::String, "CrossAccountPrimaryARN"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", secret_binary="
      io << "[REDACTED]"
      io << ", secret_string="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", add_replica_regions="
      @add_replica_regions.inspect(io)
      io << ", force_overwrite_replica_secret="
      @force_overwrite_replica_secret.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", cross_account_primary_arn="
      @cross_account_primary_arn.inspect(io)
      io << ">"
    end
  end

  class CreateSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the new secret. The ARN includes the name of the secret
    # followed by six random characters. This ensures that if you create a
    # new secret with the same name as a deleted secret, then users with
    # access to the old secret don't get access to the new secret because
    # the ARNs are different.
    member arn : ::String, "ARN"

    # The name of the new secret.
    member name : ::String, "Name"

    # The unique identifier associated with the version of the new secret.
    member version_id : ::String, "VersionId"

    # A list of the replicas of this secret and their status:
    #
    # - `Failed`, which indicates that the replica was not created.
    # - `InProgress`, which indicates that Secrets Manager is in the process
    #   of creating the replica.
    # - `InSync`, which indicates that the replica was created.
    member replication_status : ::Array(AWS::SecretsManager::ReplicationStatusType), "ReplicationStatus"

    define_shape_methods
  end

  # Contains information about the primary secret that a cross-account
  # replica secret replicates from, including its ARN and replication
  # status. This information is only available for cross-account replica
  # secrets.
  class CrossAccountPrimaryType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the primary secret replicating into this replica secret.
    member primary_secret_arn : ::String, "PrimarySecretARN"

    # The status of replication from the primary secret to this replica. The
    # status can be:
    #
    # - `InSync`: Replication to the replica secret is complete.
    # - `Failed`: Replication to the replica secret was unable to be
    #   completed.
    # - `InProgress`: Replication to the replica secret has started but is
    #   not complete.
    # - `Pending`: Replication has not yet started for the replica secret.
    # - `Detached`: Replication to the replica secret was stopped by the
    #   primary.
    member replication_status : (AWS::SecretsManager::StatusType | ::String), "ReplicationStatus", converter: AWS::SecretsManager::Converters::StatusType

    # A message that describes the replication status, if Secrets Manager
    # has more information to provide.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # Information about a cross-account replica secret. This information is
  # only available for cross-account primary secrets.
  class CrossAccountReplicaEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the replica secret.
    member replica_secret_arn : ::String, "ReplicaSecretARN"

    # The ARN of the IAM role that Secrets Manager assumes to replicate to
    # this replica, if one was specified when the replica was associated.
    member replication_role_arn : ::String, "ReplicationRoleARN"

    # The status of replication from this primary secret. The status can be:
    #
    # - `InSync`: Replication from the primary secret is complete.
    # - `Failed`: Replication from the primary secret was unable to be
    #   completed.
    # - `InProgress`: Replication from the primary secret has started but is
    #   not complete.
    # - `Detached`: Replication from the primary secret was stopped by the
    #   replica.
    member replication_status : (AWS::SecretsManager::StatusType | ::String), "ReplicationStatus", converter: AWS::SecretsManager::Converters::StatusType

    # A message that describes the replication status, if Secrets Manager
    # has more information to provide.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  struct DecryptionFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Secrets Manager can't decrypt the protected secret text using the
  # provided KMS key.
  class DecryptionFailure < ServiceError
    json_error DecryptionFailurePayload, message: message, message_key: "Message"
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to delete the attached resource-based
    # policy for.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # The name of the resource policy to delete. If you don't specify this
    # field, Secrets Manager uses `default`. You can only delete the
    # `default` policy; if you specify any other name, the operation returns
    # an `InvalidParameterException`.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret that the resource-based policy was deleted for.
    member arn : ::String, "ARN"

    # The name of the secret that the resource-based policy was deleted for.
    member name : ::String, "Name"

    # The name of the deleted resource policy. If you didn't specify
    # `PolicyName` in the request, this is `default`.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class DeleteSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to delete.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # The number of days from 7 to 30 that Secrets Manager waits before
    # permanently deleting the secret. You can't use both this parameter and
    # `ForceDeleteWithoutRecovery` in the same call. If you don't use
    # either, then by default Secrets Manager uses a 30 day recovery window.
    member recovery_window_in_days : ::Int64, "RecoveryWindowInDays"

    # Specifies whether to delete the secret without any recovery window.
    # You can't use both this parameter and `RecoveryWindowInDays` in the
    # same call. If you don't use either, then by default Secrets Manager
    # uses a 30 day recovery window.
    #
    # Secrets Manager performs the actual deletion with an asynchronous
    # background process, so there might be a short delay before the secret
    # is permanently deleted. If you delete a secret and then immediately
    # create a secret with the same name, use appropriate back off and retry
    # logic.
    #
    # If you forcibly delete an already deleted or nonexistent secret, the
    # operation does not return `ResourceNotFoundException`.
    #
    # **Important:**
    #
    # Use this parameter with caution. This parameter causes the operation
    # to skip the normal recovery window before the permanent deletion that
    # Secrets Manager would normally impose with the `RecoveryWindowInDays`
    # parameter. If you delete a secret with the
    # `ForceDeleteWithoutRecovery` parameter, then you have no opportunity
    # to recover the secret. You lose the secret permanently.
    member force_delete_without_recovery : ::Bool, "ForceDeleteWithoutRecovery"

    define_shape_methods
  end

  class DeleteSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    # The date and time after which this secret Secrets Manager can
    # permanently delete this secret, and it can no longer be restored. This
    # value is the date and time of the delete request plus the number of
    # days in `RecoveryWindowInDays`.
    member deletion_date : ::Time, "DeletionDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    define_shape_methods
  end

  class DescribeSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    # The exact string that identifies the partner that holds the external
    # secret. For more information, see [Using Secrets Manager managed
    # external
    # secrets](https://docs.aws.amazon.com/secretsmanager/latest/userguide/managed-external-secrets.html).
    member type_ : ::String, "Type"

    # The description of the secret.
    member description : ::String, "Description"

    # The key ID or alias ARN of the KMS key that Secrets Manager uses to
    # encrypt the secret value. If the secret is encrypted with the Amazon
    # Web Services managed key `aws/secretsmanager`, this field is omitted.
    # Secrets created using the console use an KMS key ID.
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies whether automatic rotation is turned on for this secret. If
    # the secret has never been configured for rotation, Secrets Manager
    # returns null.
    #
    # To turn on rotation, use RotateSecret. To turn off rotation, use
    # CancelRotateSecret.
    member rotation_enabled : ::Bool, "RotationEnabled"

    # The ARN of the Lambda function that Secrets Manager invokes to rotate
    # the secret.
    member rotation_lambda_arn : ::String, "RotationLambdaARN"

    # The rotation schedule and Lambda function for this secret. If the
    # secret previously had rotation turned on, but it is now turned off,
    # this field shows the previous rotation schedule and rotation function.
    # If the secret never had rotation turned on, this field is omitted.
    member rotation_rules : AWS::SecretsManager::RotationRulesType, "RotationRules"

    # The metadata needed to successfully rotate a managed external secret.
    # A list of key value pairs in JSON format specified by the partner. For
    # more information about the required information, see [Managed external
    # secrets
    # partners](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-partners.html).
    member external_secret_rotation_metadata : ::Array(AWS::SecretsManager::ExternalSecretRotationMetadataItem), "ExternalSecretRotationMetadata"

    # The Amazon Resource Name (ARN) of the role that allows Secrets Manager
    # to rotate a secret held by a third-party partner. For more
    # information, see [Security and
    # permissions](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-security.html).
    member external_secret_rotation_role_arn : ::String, "ExternalSecretRotationRoleArn"

    # The last date and time that Secrets Manager rotated the secret. If the
    # secret isn't configured for rotation or rotation has been disabled,
    # Secrets Manager returns null.
    member last_rotated_date : ::Time, "LastRotatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The last date and time that this secret was modified in any way.
    member last_changed_date : ::Time, "LastChangedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the secret was last accessed in the Region. This field
    # is omitted if the secret has never been retrieved in the Region.
    member last_accessed_date : ::Time, "LastAccessedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the secret is scheduled for deletion. If it is not scheduled
    # for deletion, this field is omitted. When you delete a secret, Secrets
    # Manager requires a recovery window of at least 7 days before deleting
    # the secret. Some time after the deleted date, Secrets Manager deletes
    # the secret, including all of its versions.
    #
    # If a secret is scheduled for deletion, then its details, including the
    # encrypted secret value, is not accessible. To cancel a scheduled
    # deletion and restore access to the secret, use RestoreSecret.
    member deleted_date : ::Time, "DeletedDate", converter: AWS::JSON::EpochSecondsConverter

    # The next rotation is scheduled to occur on or before this date. If the
    # secret isn't configured for rotation or rotation has been disabled,
    # Secrets Manager returns null. If rotation fails, Secrets Manager
    # retries the entire rotation process multiple times. If rotation is
    # unsuccessful, this date may be in the past.
    #
    # This date represents the latest date that rotation will occur, but it
    # is not an approximate rotation date. In some cases, for example if you
    # turn off automatic rotation and then turn it back on, the next
    # rotation may occur much sooner than this date.
    member next_rotation_date : ::Time, "NextRotationDate", converter: AWS::JSON::EpochSecondsConverter

    # The list of tags attached to the secret. To add tags to a secret, use
    # TagResource. To remove tags, use UntagResource.
    member tags : ::Array(AWS::SecretsManager::Tag), "Tags"

    # A list of the versions of the secret that have staging labels
    # attached. Versions that don't have staging labels are considered
    # deprecated and Secrets Manager can delete them.
    #
    # Secrets Manager uses staging labels to indicate the status of a secret
    # version during rotation. The three staging labels for rotation are:
    #
    # - `AWSCURRENT`, which indicates the current version of the secret.
    # - `AWSPENDING`, which indicates the version of the secret that
    #   contains new secret information that will become the next current
    #   version when rotation finishes. During rotation, Secrets Manager
    #   creates an `AWSPENDING` version ID before creating the new secret
    #   version. To check if a secret version exists, call GetSecretValue.
    # - `AWSPREVIOUS`, which indicates the previous current version of the
    #   secret. You can use this as the *last known good* version.
    #
    # For more information about rotation and staging labels, see [How
    # rotation
    # works](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_how.html).
    member version_ids_to_stages : ::Hash(::String, ::Array(::String)), "VersionIdsToStages"

    # The ID of the service that created this secret. For more information,
    # see [Secrets managed by other Amazon Web Services
    # services](https://docs.aws.amazon.com/secretsmanager/latest/userguide/service-linked-secrets.html).
    member owning_service : ::String, "OwningService"

    # The date the secret was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Region the secret is in. If a secret is replicated to other
    # Regions, the replicas are listed in `ReplicationStatus`.
    member primary_region : ::String, "PrimaryRegion"

    # A list of the replicas of this secret and their status:
    #
    # - `Failed`, which indicates that the replica was not created.
    # - `InProgress`, which indicates that Secrets Manager is in the process
    #   of creating the replica.
    # - `InSync`, which indicates that the replica was created.
    member replication_status : ::Array(AWS::SecretsManager::ReplicationStatusType), "ReplicationStatus"

    # Information about the primary secret in the other Amazon Web Services
    # account that this cross-account replica secret replicates from,
    # including the primary secret ARN and the replication status. This
    # field is omitted if the secret is not a cross-account replica.
    member cross_account_primary : AWS::SecretsManager::CrossAccountPrimaryType, "CrossAccountPrimary"

    # A list of this secret's cross-account replica secrets and their
    # replication status, if this secret is the primary for cross-account
    # replication. This field is omitted if the secret has no cross-account
    # replicas.
    member cross_account_replicas : ::Array(AWS::SecretsManager::CrossAccountReplicaEntry), "CrossAccountReplicas"

    define_shape_methods
  end

  class DisassociateCrossAccountReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the primary secret in your account.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # The ARN of the cross-account replica secret to unlink from the primary
    # secret.
    member cross_account_replica_arn : ::String, "CrossAccountReplicaARN", required: true

    define_shape_methods
  end

  class DisassociateCrossAccountReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the primary secret.
    member arn : ::String, "ARN"

    # The ARN of the replica secret that was unlinked from the primary
    # secret.
    member cross_account_replica_arn : ::String, "CrossAccountReplicaARN"

    define_shape_methods
  end

  struct EncryptionFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Secrets Manager can't encrypt the protected secret text using the
  # provided KMS key. Check that the KMS key is available, enabled, and not
  # in an invalid state. For more information, see [Key state: Effect on
  # your KMS
  # key](https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html).
  class EncryptionFailure < ServiceError
    json_error EncryptionFailurePayload, message: message, message_key: "Message"
  end

  # The metadata needed to successfully rotate a managed external secret. A
  # list of key value pairs in JSON format specified by the partner. For
  # more information, see [Managed external secret
  # partners](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-partners.html).
  class ExternalSecretRotationMetadataItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key that identifies the item.
    member key : ::String, "Key"

    # The value of the specified item.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Allows you to add filters when you use the search function in Secrets
  # Manager. For more information, see [Find secrets in Secrets
  # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/manage_search-secret.html).
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The following are keys you can use:
    #
    # - **description**: Prefix match, not case-sensitive.
    # - **name**: Prefix match, case-sensitive.
    # - **tag-key**: Prefix match, case-sensitive.
    # - **tag-value**: Prefix match, case-sensitive.
    # - **primary-region**: Prefix match, case-sensitive.
    # - **owning-service**: Prefix match, case-sensitive.
    # - **all**: Breaks the filter value string into words and then searches
    #   all attributes for matches. Not case-sensitive.
    member key : (AWS::SecretsManager::FilterNameStringType | ::String), "Key", converter: AWS::SecretsManager::Converters::FilterNameStringType

    # The keyword to filter for.
    #
    # You can prefix your search value with an exclamation mark (`!`) in
    # order to perform negation filters.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecretsManager::FilterNameStringType, FilterNameStringType,
    {Description, "description", ""},
    {Name, "name", ""},
    {TagKey, "tag-key", ""},
    {TagValue, "tag-value", ""},
    {PrimaryRegion, "primary-region", ""},
    {OwningService, "owning-service", ""},
    {All, "all", ""},
  )

  class GetRandomPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The length of the password. If you don't include this parameter, the
    # default length is 32 characters.
    member password_length : ::Int64, "PasswordLength"

    # A string of the characters that you don't want in the password.
    member exclude_characters : ::String, "ExcludeCharacters"

    # Specifies whether to exclude numbers from the password. If you don't
    # include this switch, the password can contain numbers.
    member exclude_numbers : ::Bool, "ExcludeNumbers"

    # Specifies whether to exclude the following punctuation characters from
    # the password: `! " # $ % & ' ( ) * + , - . / : ; ? @ [ \ ] ^ _ ` { | }
    # ~`. If you don't include this switch, the password can contain
    # punctuation.
    member exclude_punctuation : ::Bool, "ExcludePunctuation"

    # Specifies whether to exclude uppercase letters from the password. If
    # you don't include this switch, the password can contain uppercase
    # letters.
    member exclude_uppercase : ::Bool, "ExcludeUppercase"

    # Specifies whether to exclude lowercase letters from the password. If
    # you don't include this switch, the password can contain lowercase
    # letters.
    member exclude_lowercase : ::Bool, "ExcludeLowercase"

    # Specifies whether to include the space character. If you include this
    # switch, the password can contain space characters.
    member include_space : ::Bool, "IncludeSpace"

    # Specifies whether to include at least one upper and lowercase letter,
    # one number, and one punctuation. If you don't include this switch, the
    # password contains at least one of every character type.
    member require_each_included_type : ::Bool, "RequireEachIncludedType"

    define_shape_methods
  end

  class GetRandomPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string with the password.
    member random_password : ::String, "RandomPassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " random_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to retrieve the attached resource-based
    # policy for.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # The name of the resource policy to retrieve. If you don't specify this
    # field, Secrets Manager uses `default`. If you specify a name other
    # than `default` and no policy with that name exists, the operation
    # returns a `ResourceNotFoundException`.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret that the resource-based policy was retrieved
    # for.
    member arn : ::String, "ARN"

    # The name of the secret that the resource-based policy was retrieved
    # for.
    member name : ::String, "Name"

    # A JSON-formatted string that contains the permissions policy attached
    # to the secret. For more information about permissions policies, see
    # [Authentication and access control for Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/auth-and-access.html).
    member resource_policy : ::String, "ResourcePolicy"

    # The name of the resource policy. If you didn't specify `PolicyName` in
    # the request, this is `default`.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class GetSecretValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to retrieve. To retrieve a secret from
    # another account, you must use an ARN.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # The unique identifier of the version of the secret to retrieve. If you
    # include both this parameter and `VersionStage`, the two parameters
    # must refer to the same secret version. If you don't specify either a
    # `VersionStage` or `VersionId`, then Secrets Manager returns the
    # `AWSCURRENT` version.
    #
    # This value is typically a
    # [UUID-type](https://wikipedia.org/wiki/Universally_unique_identifier)
    # value with 32 hexadecimal digits.
    member version_id : ::String, "VersionId"

    # The staging label of the version of the secret to retrieve.
    #
    # Secrets Manager uses staging labels to keep track of different
    # versions during the rotation process. If you include both this
    # parameter and `VersionId`, the two parameters must refer to the same
    # secret version. If you don't specify either a `VersionStage` or
    # `VersionId`, Secrets Manager returns the `AWSCURRENT` version.
    member version_stage : ::String, "VersionStage"

    define_shape_methods
  end

  class GetSecretValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The friendly name of the secret.
    member name : ::String, "Name"

    # The unique identifier of this version of the secret.
    member version_id : ::String, "VersionId"

    # The decrypted secret value, if the secret value was originally
    # provided as binary data in the form of a byte array. When you retrieve
    # a `SecretBinary` using the HTTP API, the Python SDK, or the Amazon Web
    # Services CLI, the value is Base64-encoded. Otherwise, it is not
    # encoded.
    #
    # If the secret was created by using the Secrets Manager console, or if
    # the secret value was originally provided as a string, then this field
    # is omitted. The secret value appears in `SecretString` instead.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_binary : ::Bytes, "SecretBinary", converter: AWS::JSON::Base64Converter

    # The decrypted secret value, if the secret value was originally
    # provided as a string or through the Secrets Manager console.
    #
    # If this secret was created by using the console, then Secrets Manager
    # stores the information as a JSON structure of key/value pairs.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_string : ::String, "SecretString"

    # A list of all of the staging labels currently attached to this version
    # of the secret.
    member version_stages : ::Array(::String), "VersionStages"

    # The date and time that this version of the secret was created. If you
    # don't specify which version in `VersionId` or `VersionStage`, then
    # Secrets Manager uses the `AWSCURRENT` version.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", secret_binary="
      io << "[REDACTED]"
      io << ", secret_string="
      io << "[REDACTED]"
      io << ", version_stages="
      @version_stages.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ">"
    end
  end

  struct InternalServiceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error occurred on the server side.
  class InternalServiceError < ServiceError
    json_error InternalServiceErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The `NextToken` value is invalid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The parameter name or value is invalid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A parameter value is not valid for the current state of the resource.
  #
  # Possible causes:
  #
  # - The secret is scheduled for deletion.
  # - You tried to enable rotation on a secret that doesn't already have a
  #   Lambda function ARN configured and you didn't include such an ARN as a
  #   parameter in this call.
  # - The secret is managed by another service, and you must use that
  #   service to update it. For more information, see [Secrets managed by
  #   other Amazon Web Services
  #   services](https://docs.aws.amazon.com/secretsmanager/latest/userguide/service-linked-secrets.html).
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because it would exceed one of the Secrets Manager
  # quotas.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # The number of results to include in the response. If you don't specify
    # this value, the service returns up to 100 results.
    #
    # If there are more results available, in the response, Secrets Manager
    # includes `NextToken`. To get the next results, call
    # `ListResourcePolicies` again with the value from `NextToken`.
    member max_results : ::Int32, "MaxResults"

    # A token that indicates where the output should continue from, if a
    # previous call did not show all results. To get the next results, call
    # `ListResourcePolicies` again with this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the resource policies attached to the secret.
    member resource_policies : ::Array(AWS::SecretsManager::ResourcePolicySummary), "ResourcePolicies", required: true

    # Secrets Manager includes this value if there's more output available
    # than what is included in the current response. To get the next
    # results, call `ListResourcePolicies` again with this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSecretVersionIdsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret whose versions you want to list.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # The number of results to include in the response.
    #
    # If there are more results available, in the response, Secrets Manager
    # includes `NextToken`. To get the next results, call
    # `ListSecretVersionIds` again with the value from `NextToken`.
    member max_results : ::Int32, "MaxResults"

    # A token that indicates where the output should continue from, if a
    # previous call did not show all results. To get the next results, call
    # `ListSecretVersionIds` again with this value.
    member next_token : ::String, "NextToken"

    # Specifies whether to include versions of secrets that don't have any
    # staging labels attached to them. Versions without staging labels are
    # considered deprecated and are subject to deletion by Secrets Manager.
    # By default, versions without staging labels aren't included.
    member include_deprecated : ::Bool, "IncludeDeprecated"

    define_shape_methods
  end

  class ListSecretVersionIdsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the versions of the secret.
    member versions : ::Array(AWS::SecretsManager::SecretVersionsListEntry), "Versions"

    # Secrets Manager includes this value if there's more output available
    # than what is included in the current response. This can occur even
    # when the response includes no values at all, such as when you ask for
    # a filtered view of a long list. To get the next results, call
    # `ListSecretVersionIds` again with this value.
    member next_token : ::String, "NextToken"

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    define_shape_methods
  end

  class ListSecretsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether to include secrets scheduled for deletion. By
    # default, secrets scheduled for deletion aren't included.
    member include_planned_deletion : ::Bool, "IncludePlannedDeletion"

    # The number of results to include in the response.
    #
    # If there are more results available, in the response, Secrets Manager
    # includes `NextToken`. To get the next results, call `ListSecrets`
    # again with the value from `NextToken`.
    member max_results : ::Int32, "MaxResults"

    # A token that indicates where the output should continue from, if a
    # previous call did not show all results. To get the next results, call
    # `ListSecrets` again with this value.
    member next_token : ::String, "NextToken"

    # The filters to apply to the list of secrets.
    member filters : ::Array(AWS::SecretsManager::Filter), "Filters"

    # Secrets are listed by `CreatedDate`.
    member sort_order : (AWS::SecretsManager::SortOrderType | ::String), "SortOrder", converter: AWS::SecretsManager::Converters::SortOrderType

    # If not specified, secrets are listed by `CreatedDate`.
    member sort_by : (AWS::SecretsManager::SortByType | ::String), "SortBy", converter: AWS::SecretsManager::Converters::SortByType

    define_shape_methods
  end

  class ListSecretsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the secrets in the account.
    member secret_list : ::Array(AWS::SecretsManager::SecretListEntry), "SecretList"

    # Secrets Manager includes this value if there's more output available
    # than what is included in the current response. This can occur even
    # when the response includes no values at all, such as when you ask for
    # a filtered view of a long list. To get the next results, call
    # `ListSecrets` again with this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MalformedPolicyDocumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource policy has syntax errors.
  class MalformedPolicyDocumentException < ServiceError
    json_error MalformedPolicyDocumentExceptionPayload, message: message, message_key: "Message"
  end

  struct PreconditionNotMetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because you did not complete all the prerequisite
  # steps.
  class PreconditionNotMetException < ServiceError
    json_error PreconditionNotMetExceptionPayload, message: message, message_key: "Message"
  end

  struct PublicPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The `BlockPublicPolicy` parameter is set to true, and the resource
  # policy did not prevent broad access to the secret.
  class PublicPolicyException < ServiceError
    json_error PublicPolicyExceptionPayload, message: message, message_key: "Message"
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to attach the resource-based policy.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # A JSON-formatted string for an Amazon Web Services resource-based
    # policy. For example policies, see [Permissions policy
    # examples](https://docs.aws.amazon.com/secretsmanager/latest/userguide/auth-and-access_examples.html).
    member resource_policy : ::String, "ResourcePolicy", required: true

    # The name of the resource policy to attach. If you don't specify this
    # field, Secrets Manager uses `default`. You can only attach the
    # `default` policy; if you specify any other name, the operation returns
    # an `InvalidParameterException`.
    member policy_name : ::String, "PolicyName"

    # Specifies whether to block resource-based policies that allow broad
    # access to the secret, for example those that use a wildcard for the
    # principal. By default, public policies aren't blocked.
    #
    # **Important:**
    #
    # Resource policy validation and the BlockPublicPolicy parameter help
    # protect your resources by preventing public access from being granted
    # through the resource policies that are directly attached to your
    # secrets. In addition to using these features, carefully inspect the
    # following policies to confirm that they do not grant public access:
    #
    # - Identity-based policies attached to associated Amazon Web Services
    #   principals (for example, IAM roles)
    # - Resource-based policies attached to associated Amazon Web Services
    #   resources (for example, Key Management Service (KMS) keys)
    #
    # To review permissions to your secrets, see [Determine who has
    # permissions to your
    # secrets](https://docs.aws.amazon.com/secretsmanager/latest/userguide/determine-acccess_examine-iam-policies.html).
    member block_public_policy : ::Bool, "BlockPublicPolicy"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    # The name of the resource policy. If you didn't specify `PolicyName` in
    # the request, this is `default`.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class PutSecretValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to add a new version to.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    #
    # If the secret doesn't already exist, use `CreateSecret` instead.
    member secret_id : ::String, "SecretId", required: true

    # A unique identifier for the new version of the secret.
    #
    # **Note:**
    #
    # If you use the Amazon Web Services CLI or one of the Amazon Web
    # Services SDKs to call this operation, then you can leave this
    # parameter empty. The CLI or SDK generates a random UUID for you and
    # includes it as the value for this parameter in the request.
    #
    # If you generate a raw HTTP request to the Secrets Manager service
    # endpoint, then you must generate a `ClientRequestToken` and include it
    # in the request.
    #
    # This value helps ensure idempotency. Secrets Manager uses this value
    # to prevent the accidental creation of duplicate versions if there are
    # failures and retries during a rotation. We recommend that you generate
    # a
    # [UUID-type](https://wikipedia.org/wiki/Universally_unique_identifier)
    # value to ensure uniqueness of your versions within the specified
    # secret.
    #
    # - If the `ClientRequestToken` value isn't already associated with a
    #   version of the secret then a new version of the secret is created.
    # - If a version with this value already exists and that version's
    #   `SecretString` or `SecretBinary` values are the same as those in the
    #   request then the request is ignored. The operation is idempotent.
    # - If a version with this value already exists and the version of the
    #   `SecretString` and `SecretBinary` values are different from those in
    #   the request, then the request fails because you can't modify a
    #   secret version. You can only create new versions to store new secret
    #   values.
    #
    # This value becomes the `VersionId` of the new version.
    member client_request_token : ::String, "ClientRequestToken"

    # The binary data to encrypt and store in the new version of the secret.
    # To use this parameter in the command-line tools, we recommend that you
    # store your binary data in a file and then pass the contents of the
    # file as a parameter.
    #
    # You must include `SecretBinary` or `SecretString`, but not both.
    #
    # You can't access this value from the Secrets Manager console.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_binary : ::Bytes, "SecretBinary", converter: AWS::JSON::Base64Converter

    # The text to encrypt and store in the new version of the secret.
    #
    # You must include `SecretBinary` or `SecretString`, but not both.
    #
    # We recommend you create the secret string as JSON key/value pairs, as
    # shown in the example.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_string : ::String, "SecretString"

    # A list of staging labels to attach to this version of the secret.
    # Secrets Manager uses staging labels to track versions of a secret
    # through the rotation process.
    #
    # If you specify a staging label that's already associated with a
    # different version of the same secret, then Secrets Manager removes the
    # label from the other version and attaches it to this version. If you
    # specify `AWSCURRENT`, and it is already attached to another version,
    # then Secrets Manager also moves the staging label `AWSPREVIOUS` to the
    # version that `AWSCURRENT` was removed from.
    #
    # If you don't include `VersionStages`, then Secrets Manager
    # automatically moves the staging label `AWSCURRENT` to this version.
    member version_stages : ::Array(::String), "VersionStages"

    # A unique identifier that indicates the source of the request. Required
    # for secret rotations using an IAM assumed role or cross-account
    # rotation, in which you rotate a secret in one account by using a
    # Lambda rotation function in another account. In both cases, the
    # rotation function assumes an IAM role to call Secrets Manager, and
    # then Secrets Manager validates the identity using the token. For more
    # information, see [How rotation
    # works](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotating-secrets.html)
    # and [Rotation by Lambda
    # functions](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_lambda).
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member rotation_token : ::String, "RotationToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " secret_id="
      @secret_id.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", secret_binary="
      io << "[REDACTED]"
      io << ", secret_string="
      io << "[REDACTED]"
      io << ", version_stages="
      @version_stages.inspect(io)
      io << ", rotation_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSecretValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    # The unique identifier of the version of the secret.
    member version_id : ::String, "VersionId"

    # The list of staging labels that are currently attached to this version
    # of the secret. Secrets Manager uses staging labels to track a version
    # as it progresses through the secret rotation process.
    member version_stages : ::Array(::String), "VersionStages"

    define_shape_methods
  end

  class RemoveRegionsFromReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret.
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # The Regions of the replicas to remove.
    member remove_replica_regions : ::Array(::String), "RemoveReplicaRegions", required: true

    define_shape_methods
  end

  class RemoveRegionsFromReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the primary secret.
    member arn : ::String, "ARN"

    # The status of replicas for this secret after you remove Regions.
    member replication_status : ::Array(AWS::SecretsManager::ReplicationStatusType), "ReplicationStatus"

    define_shape_methods
  end

  # A custom type that specifies a `Region` and the `KmsKeyId` for a replica
  # secret.
  class ReplicaRegionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Region code. For a list of Region codes, see [Name and code of
    # Regions](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
    member region : ::String, "Region"

    # The ARN, key ID, or alias of the KMS key to encrypt the secret. If you
    # don't include this field, Secrets Manager uses `aws/secretsmanager`.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecretsManager::ReplicaRestrictionType, ReplicaRestrictionType,
    {SameOrg, "SameOrg", ""},
    {NoRestriction, "NoRestriction", ""},
  )

  class ReplicateSecretToRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to replicate.
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # A list of Regions in which to replicate the secret.
    member add_replica_regions : ::Array(AWS::SecretsManager::ReplicaRegionType), "AddReplicaRegions", required: true

    # Specifies whether to overwrite a secret with the same name in the
    # destination Region. By default, secrets aren't overwritten.
    member force_overwrite_replica_secret : ::Bool, "ForceOverwriteReplicaSecret"

    define_shape_methods
  end

  class ReplicateSecretToRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the primary secret.
    member arn : ::String, "ARN"

    # The status of replication.
    member replication_status : ::Array(AWS::SecretsManager::ReplicationStatusType), "ReplicationStatus"

    define_shape_methods
  end

  # A replication object consisting of a `RegionReplicationStatus` object
  # and includes a Region, KMSKeyId, status, and status message.
  class ReplicationStatusType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Region where replication occurs.
    member region : ::String, "Region"

    # Can be an `ARN`, `Key ID`, or `Alias`.
    member kms_key_id : ::String, "KmsKeyId"

    # The status can be `InProgress`, `Failed`, or `InSync`.
    member status : (AWS::SecretsManager::StatusType | ::String), "Status", converter: AWS::SecretsManager::Converters::StatusType

    # Status message such as "*Secret with this name already exists in this
    # region*".
    member status_message : ::String, "StatusMessage"

    # The date that the secret was last accessed in the Region. This field
    # is omitted if the secret has never been retrieved in the Region.
    member last_accessed_date : ::Time, "LastAccessedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource with the ID you requested already exists.
  class ResourceExistsException < ServiceError
    json_error ResourceExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Secrets Manager can't find the resource that you asked for.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that contains details about a resource policy attached to a
  # secret. It does not contain the contents of the resource policy. To view
  # the contents of the policy, use
  # [GetResourcePolicy](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_GetResourcePolicy.html)
  # .
  class ResourcePolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource policy.
    member policy_name : ::String, "PolicyName"

    define_shape_methods
  end

  class RestoreSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to restore.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    define_shape_methods
  end

  class RestoreSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret that was restored.
    member arn : ::String, "ARN"

    # The name of the secret that was restored.
    member name : ::String, "Name"

    define_shape_methods
  end

  class RotateSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret to rotate.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # A unique identifier for the new version of the secret. You only need
    # to specify this value if you implement your own retry logic and you
    # want to ensure that Secrets Manager doesn't attempt to create a secret
    # version twice.
    #
    # **Note:**
    #
    # If you use the Amazon Web Services CLI or one of the Amazon Web
    # Services SDKs to call this operation, then you can leave this
    # parameter empty. The CLI or SDK generates a random UUID for you and
    # includes it as the value for this parameter in the request.
    #
    # If you generate a raw HTTP request to the Secrets Manager service
    # endpoint, then you must generate a `ClientRequestToken` and include it
    # in the request.
    #
    # This value helps ensure idempotency. Secrets Manager uses this value
    # to prevent the accidental creation of duplicate versions if there are
    # failures and retries during a rotation. We recommend that you generate
    # a
    # [UUID-type](https://wikipedia.org/wiki/Universally_unique_identifier)
    # value to ensure uniqueness of your versions within the specified
    # secret.
    member client_request_token : ::String, "ClientRequestToken"

    # For secrets that use a Lambda rotation function to rotate, the ARN of
    # the Lambda rotation function.
    #
    # For secrets that use *managed rotation*, omit this field. For more
    # information, see [Managed
    # rotation](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_managed.html)
    # in the *Secrets Manager User Guide*.
    member rotation_lambda_arn : ::String, "RotationLambdaARN"

    # A structure that defines the rotation configuration for this secret.
    #
    # **Important:**
    #
    # When changing an existing rotation schedule and setting
    # `RotateImmediately` to `false`:
    #
    # - If using `AutomaticallyAfterDays` or a `ScheduleExpression` with
    #   `rate()`, the previously scheduled rotation might still occur.
    # - To prevent unintended rotations, use a `ScheduleExpression` with
    #   `cron()` for granular control over rotation windows.
    member rotation_rules : AWS::SecretsManager::RotationRulesType, "RotationRules"

    # The metadata needed to successfully rotate a managed external secret.
    # A list of key value pairs in JSON format specified by the partner. For
    # more information about the required information, see [Using Secrets
    # Manager managed external
    # secrets](https://docs.aws.amazon.com/secretsmanager/latest/userguide/managed-external-secrets.html)
    member external_secret_rotation_metadata : ::Array(AWS::SecretsManager::ExternalSecretRotationMetadataItem), "ExternalSecretRotationMetadata"

    # The Amazon Resource Name (ARN) of the role that allows Secrets Manager
    # to rotate a secret held by a third-party partner. For more
    # information, see [Security and
    # permissions](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-security.html).
    member external_secret_rotation_role_arn : ::String, "ExternalSecretRotationRoleArn"

    # Specifies whether to rotate the secret immediately or wait until the
    # next scheduled rotation window. The rotation schedule is defined in
    # RotateSecretRequest$RotationRules.
    #
    # The default for `RotateImmediately` is `true`. If you don't specify
    # this value, Secrets Manager rotates the secret immediately.
    #
    # If you set `RotateImmediately` to `false`, Secrets Manager tests the
    # rotation configuration by running the [`testSecret`
    # step](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_how.html)
    # of the Lambda rotation function. This test creates an `AWSPENDING`
    # version of the secret and then removes it.
    #
    # When changing an existing rotation schedule and setting
    # `RotateImmediately` to `false`:
    #
    # - If using `AutomaticallyAfterDays` or a `ScheduleExpression` with
    #   `rate()`, the previously scheduled rotation might still occur.
    # - To prevent unintended rotations, use a `ScheduleExpression` with
    #   `cron()` for granular control over rotation windows.
    #
    # Rotation is an asynchronous process. For more information, see [How
    # rotation
    # works](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_how.html).
    member rotate_immediately : ::Bool, "RotateImmediately"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RotateSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret.
    member arn : ::String, "ARN"

    # The name of the secret.
    member name : ::String, "Name"

    # The ID of the new version of the secret.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  # A structure that defines the rotation configuration for the secret.
  class RotationRulesType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of days between rotations of the secret. You can use this
    # value to check that your secret meets your compliance guidelines for
    # how often secrets must be rotated. If you use this field to set the
    # rotation schedule, Secrets Manager calculates the next rotation date
    # based on the previous rotation. Manually updating the secret value by
    # calling `PutSecretValue` or `UpdateSecret` is considered a valid
    # rotation.
    #
    # In `DescribeSecret` and `ListSecrets`, this value is calculated from
    # the rotation schedule after every successful rotation. In
    # `RotateSecret`, you can set the rotation schedule in `RotationRules`
    # with `AutomaticallyAfterDays` or `ScheduleExpression`, but not both.
    # To set a rotation schedule in hours, use `ScheduleExpression`.
    member automatically_after_days : ::Int64, "AutomaticallyAfterDays"

    # The length of the rotation window in hours, for example `3h` for a
    # three hour window. Secrets Manager rotates your secret at any time
    # during this window. The window must not extend into the next rotation
    # window or the next UTC day. The window starts according to the
    # `ScheduleExpression`. If you don't specify a `Duration`, for a
    # `ScheduleExpression` in hours, the window automatically closes after
    # one hour. For a `ScheduleExpression` in days, the window automatically
    # closes at the end of the UTC day. For more information, including
    # examples, see [Schedule expressions in Secrets Manager
    # rotation](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_schedule.html)
    # in the *Secrets Manager Users Guide*.
    member duration : ::String, "Duration"

    # A `cron()` or `rate()` expression that defines the schedule for
    # rotating your secret. Secrets Manager rotation schedules use UTC time
    # zone. Secrets Manager rotates your secret any time during a rotation
    # window.
    #
    # Secrets Manager `rate()` expressions represent the interval in hours
    # or days that you want to rotate your secret, for example `rate(12
    # hours)` or `rate(10 days)`. You can rotate a secret as often as every
    # four hours. If you use a `rate()` expression, the rotation window
    # starts at midnight. For a rate in hours, the default rotation window
    # closes after one hour. For a rate in days, the default rotation window
    # closes at the end of the day. You can set the `Duration` to change the
    # rotation window. The rotation window must not extend into the next UTC
    # day or into the next rotation window.
    #
    # You can use a `cron()` expression to create a rotation schedule that
    # is more detailed than a rotation interval. For more information,
    # including examples, see [Schedule expressions in Secrets Manager
    # rotation](https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_schedule.html)
    # in the *Secrets Manager Users Guide*. For a cron expression that
    # represents a schedule in hours, the default rotation window closes
    # after one hour. For a cron expression that represents a schedule in
    # days, the default rotation window closes at the end of the day. You
    # can set the `Duration` to change the rotation window. The rotation
    # window must not extend into the next UTC day or into the next rotation
    # window.
    member schedule_expression : ::String, "ScheduleExpression"

    define_shape_methods
  end

  # A structure that contains the details about a secret. It does not
  # include the encrypted `SecretString` and `SecretBinary` values. To get
  # those values, use
  # [GetSecretValue](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_GetSecretValue.html)
  # .
  class SecretListEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the secret.
    member arn : ::String, "ARN"

    # The friendly name of the secret.
    member name : ::String, "Name"

    # The exact string that identifies the third-party partner that holds
    # the external secret. For more information, see [Managed external
    # secret
    # partners](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-partners.html).
    member type_ : ::String, "Type"

    # The user-provided description of the secret.
    member description : ::String, "Description"

    # The ARN of the KMS key that Secrets Manager uses to encrypt the secret
    # value. If the secret is encrypted with the Amazon Web Services managed
    # key `aws/secretsmanager`, this field is omitted.
    member kms_key_id : ::String, "KmsKeyId"

    # Indicates whether automatic, scheduled rotation is enabled for this
    # secret.
    member rotation_enabled : ::Bool, "RotationEnabled"

    # The ARN of an Amazon Web Services Lambda function invoked by Secrets
    # Manager to rotate and expire the secret either automatically per the
    # schedule or manually by a call to
    # [`RotateSecret`](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_RotateSecret.html).
    member rotation_lambda_arn : ::String, "RotationLambdaARN"

    # A structure that defines the rotation configuration for the secret.
    member rotation_rules : AWS::SecretsManager::RotationRulesType, "RotationRules"

    # The metadata needed to successfully rotate a managed external secret.
    # A list of key value pairs in JSON format specified by the partner. For
    # more information about the required information, see [Managed external
    # secrets
    # partners](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-partners.html).
    member external_secret_rotation_metadata : ::Array(AWS::SecretsManager::ExternalSecretRotationMetadataItem), "ExternalSecretRotationMetadata"

    # The role that Secrets Manager assumes to call APIs required to perform
    # the rotation. For more information about the required information, see
    # [Managed external secrets
    # partners](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-partners.html).
    member external_secret_rotation_role_arn : ::String, "ExternalSecretRotationRoleArn"

    # The most recent date and time that the Secrets Manager rotation
    # process was successfully completed. This value is null if the secret
    # hasn't ever rotated.
    member last_rotated_date : ::Time, "LastRotatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The last date and time that this secret was modified in any way.
    member last_changed_date : ::Time, "LastChangedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the secret was last accessed in the Region. This field
    # is omitted if the secret has never been retrieved in the Region.
    member last_accessed_date : ::Time, "LastAccessedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the deletion of the secret occurred. Not present on
    # active secrets. The secret can be recovered until the number of days
    # in the recovery window has passed, as specified in the
    # `RecoveryWindowInDays` parameter of the
    # [`DeleteSecret`](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_DeleteSecret.html)
    # operation.
    member deleted_date : ::Time, "DeletedDate", converter: AWS::JSON::EpochSecondsConverter

    # The next rotation is scheduled to occur on or before this date. If the
    # secret isn't configured for rotation or rotation has been disabled,
    # Secrets Manager returns null.
    member next_rotation_date : ::Time, "NextRotationDate", converter: AWS::JSON::EpochSecondsConverter

    # The list of user-defined tags associated with the secret. To add tags
    # to a secret, use
    # [`TagResource`](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_TagResource.html).
    # To remove tags, use
    # [`UntagResource`](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_UntagResource.html).
    member tags : ::Array(AWS::SecretsManager::Tag), "Tags"

    # A list of all of the currently assigned `SecretVersionStage` staging
    # labels and the `SecretVersionId` attached to each one. Staging labels
    # are used to keep track of the different versions during the rotation
    # process.
    #
    # **Note:**
    #
    # A version that does not have any `SecretVersionStage` is considered
    # deprecated and subject to deletion. Such versions are not included in
    # this list.
    member secret_versions_to_stages : ::Hash(::String, ::Array(::String)), "SecretVersionsToStages"

    # Returns the name of the service that created the secret.
    member owning_service : ::String, "OwningService"

    # The date and time when a secret was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Region where Secrets Manager originated the secret.
    member primary_region : ::String, "PrimaryRegion"

    define_shape_methods
  end

  # A structure that contains the secret value and other details for a
  # secret.
  class SecretValueEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the secret.
    member arn : ::String, "ARN"

    # The friendly name of the secret.
    member name : ::String, "Name"

    # The unique version identifier of this version of the secret.
    member version_id : ::String, "VersionId"

    # The decrypted secret value, if the secret value was originally
    # provided as binary data in the form of a byte array. The parameter
    # represents the binary data as a
    # [base64-encoded](https://tools.ietf.org/html/rfc4648#section-4)
    # string.
    member secret_binary : ::Bytes, "SecretBinary", converter: AWS::JSON::Base64Converter

    # The decrypted secret value, if the secret value was originally
    # provided as a string or through the Secrets Manager console.
    member secret_string : ::String, "SecretString"

    # A list of all of the staging labels currently attached to this version
    # of the secret.
    member version_stages : ::Array(::String), "VersionStages"

    # The date the secret was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", secret_binary="
      io << "[REDACTED]"
      io << ", secret_string="
      io << "[REDACTED]"
      io << ", version_stages="
      @version_stages.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ">"
    end
  end

  # A structure that contains information about one version of a secret.
  class SecretVersionsListEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique version identifier of this version of the secret.
    member version_id : ::String, "VersionId"

    # An array of staging labels that are currently associated with this
    # version of the secret.
    member version_stages : ::Array(::String), "VersionStages"

    # The date that this version of the secret was last accessed. Note that
    # the resolution of this field is at the date level and does not include
    # the time.
    member last_accessed_date : ::Time, "LastAccessedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time this version of the secret was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The KMS keys used to encrypt the secret version.
    member kms_key_ids : ::Array(::String), "KmsKeyIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecretsManager::SortByType, SortByType,
    {CreatedDate, "created-date", ""},
    {LastAccessedDate, "last-accessed-date", ""},
    {LastChangedDate, "last-changed-date", ""},
    {Name, "name", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecretsManager::SortOrderType, SortOrderType,
    {Asc, "asc", ""},
    {Desc, "desc", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SecretsManager::StatusType, StatusType,
    {InSync, "InSync", ""},
    {Failed, "Failed", ""},
    {InProgress, "InProgress", ""},
    {Pending, "Pending", ""},
    {Detached, "Detached", ""},
  )

  class StopReplicationToReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the replica secret.
    #
    # For a cross-region replica, the replica ARN is the same as the
    # original primary secret ARN except that the Region is changed to the
    # replica Region. For a cross-account replica, this is the ARN or name
    # of the replica secret in your account.
    member secret_id : ::String, "SecretId", required: true

    define_shape_methods
  end

  class StopReplicationToReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the promoted secret. For a cross-region replica, this ARN
    # is the same as the original primary secret's ARN except that the
    # Region is changed. For a cross-account replica, this is the ARN of the
    # promoted secret in your account.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # A structure that contains information about a tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key identifier, or name, of the tag.
    member key : ::String, "Key"

    # The string value associated with the key of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the secret to attach tags to. You can specify
    # either the Amazon Resource Name (ARN) or the friendly name of the
    # secret.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # The tags to attach to the secret as a JSON text string argument. Each
    # element in the list consists of a `Key` and a `Value`.
    #
    # For storing multiple values, we recommend that you use a JSON text
    # string argument and specify key/value pairs. For more information, see
    # [Specifying parameter values for the Amazon Web Services
    # CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters.html)
    # in the Amazon Web Services CLI User Guide.
    member tags : ::Array(AWS::SecretsManager::Tag), "Tags", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # A list of tag key names to remove from the secret. You don't specify
    # the value. Both the key and its associated value are removed.
    #
    # This parameter requires a JSON text string argument.
    #
    # For storing multiple values, we recommend that you use a JSON text
    # string argument and specify key/value pairs. For more information, see
    # [Specifying parameter values for the Amazon Web Services
    # CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters.html)
    # in the Amazon Web Services CLI User Guide.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UpdateSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the secret.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # If you include `SecretString` or `SecretBinary`, then Secrets Manager
    # creates a new version for the secret, and this parameter specifies the
    # unique identifier for the new version.
    #
    # **Note:**
    #
    # If you use the Amazon Web Services CLI or one of the Amazon Web
    # Services SDKs to call this operation, then you can leave this
    # parameter empty. The CLI or SDK generates a random UUID for you and
    # includes it as the value for this parameter in the request.
    #
    # If you generate a raw HTTP request to the Secrets Manager service
    # endpoint, then you must generate a `ClientRequestToken` and include it
    # in the request.
    #
    # This value helps ensure idempotency. Secrets Manager uses this value
    # to prevent the accidental creation of duplicate versions if there are
    # failures and retries during a rotation. We recommend that you generate
    # a
    # [UUID-type](https://wikipedia.org/wiki/Universally_unique_identifier)
    # value to ensure uniqueness of your versions within the specified
    # secret.
    member client_request_token : ::String, "ClientRequestToken"

    # The description of the secret.
    member description : ::String, "Description"

    # The ARN, key ID, or alias of the KMS key that Secrets Manager uses to
    # encrypt new secret versions as well as any existing versions with the
    # staging labels `AWSCURRENT`, `AWSPENDING`, or `AWSPREVIOUS`. If you
    # don't have `kms:Encrypt` permission to the new key, Secrets Manager
    # does not re-encrypt existing secret versions with the new key. For
    # more information about versions and staging labels, see [Concepts:
    # Version](https://docs.aws.amazon.com/secretsmanager/latest/userguide/getting-started.html#term_version).
    #
    # A key alias is always prefixed by `alias/`, for example
    # `alias/aws/secretsmanager`. For more information, see [About
    # aliases](https://docs.aws.amazon.com/kms/latest/developerguide/alias-about.html).
    #
    # If you set this to an empty string, Secrets Manager uses the Amazon
    # Web Services managed key `aws/secretsmanager`. If this key doesn't
    # already exist in your account, then Secrets Manager creates it for you
    # automatically. All users and roles in the Amazon Web Services account
    # automatically have access to use `aws/secretsmanager`. Creating
    # `aws/secretsmanager` can result in a one-time significant delay in
    # returning the result.
    #
    # **Important:**
    #
    # You can only use the Amazon Web Services managed key
    # `aws/secretsmanager` if you call this operation using credentials from
    # the same Amazon Web Services account that owns the secret. If the
    # secret is in a different account, then you must use a customer managed
    # key and provide the ARN of that KMS key in this field. The user making
    # the call must have permissions to both the secret and the KMS key in
    # their respective accounts.
    member kms_key_id : ::String, "KmsKeyId"

    # The binary data to encrypt and store in the new version of the secret.
    # We recommend that you store your binary data in a file and then pass
    # the contents of the file as a parameter.
    #
    # Either `SecretBinary` or `SecretString` must have a value, but not
    # both.
    #
    # You can't access this parameter in the Secrets Manager console.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_binary : ::Bytes, "SecretBinary", converter: AWS::JSON::Base64Converter

    # The text data to encrypt and store in the new version of the secret.
    # We recommend you use a JSON structure of key/value pairs for your
    # secret value.
    #
    # Either `SecretBinary` or `SecretString` must have a value, but not
    # both.
    #
    # Sensitive: This field contains sensitive information, so the service
    # does not include it in CloudTrail log entries. If you create your own
    # log entries, you must also avoid logging the information in this
    # field.
    member secret_string : ::String, "SecretString"

    # The exact string that identifies the third-party partner that holds
    # the external secret. For more information, see [Managed external
    # secret
    # partners](https://docs.aws.amazon.com/secretsmanager/latest/userguide/mes-partners.html).
    member type_ : ::String, "Type"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " secret_id="
      @secret_id.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", secret_binary="
      io << "[REDACTED]"
      io << ", secret_string="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  class UpdateSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret that was updated.
    member arn : ::String, "ARN"

    # The name of the secret that was updated.
    member name : ::String, "Name"

    # If Secrets Manager created a new version of the secret during this
    # operation, then `VersionId` contains the unique identifier of the new
    # version.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  class UpdateSecretVersionStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or the name of the secret with the version and staging
    # labelsto modify.
    #
    # For an ARN, we recommend that you specify a complete ARN rather than a
    # partial ARN. See [Finding a secret from a partial
    # ARN](https://docs.aws.amazon.com/secretsmanager/latest/userguide/troubleshoot.html#ARN_secretnamehyphen).
    member secret_id : ::String, "SecretId", required: true

    # **Required.**
    # The staging label to add to this version.
    member version_stage : ::String, "VersionStage", required: true

    # The ID of the version that the staging label is to be removed from. If
    # the staging label you are trying to attach to one version is already
    # attached to a different version, then you must include this parameter
    # and specify the version that the label is to be removed from. If the
    # label is attached and you either do not specify this parameter, or the
    # version ID does not match, then the operation fails.
    member remove_from_version_id : ::String, "RemoveFromVersionId"

    # The ID of the version to add the staging label to. To remove a label
    # from a version, then do not specify this parameter.
    #
    # If the staging label is already attached to a different version of the
    # secret, then you must also specify the `RemoveFromVersionId`
    # parameter.
    member move_to_version_id : ::String, "MoveToVersionId"

    define_shape_methods
  end

  class UpdateSecretVersionStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the secret that was updated.
    member arn : ::String, "ARN"

    # The name of the secret that was updated.
    member name : ::String, "Name"

    define_shape_methods
  end

  class ValidateResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN or name of the secret with the resource-based policy you want
    # to validate.
    member secret_id : ::String, "SecretId"

    # **Required.**
    # A JSON-formatted string that contains an Amazon Web Services
    # resource-based policy. The policy in the string identifies who can
    # access or manage this secret and its versions. For example policies,
    # see [Permissions policy
    # examples](https://docs.aws.amazon.com/secretsmanager/latest/userguide/auth-and-access_examples.html).
    member resource_policy : ::String, "ResourcePolicy", required: true

    define_shape_methods
  end

  class ValidateResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if your policy passes validation, otherwise false.
    member policy_validation_passed : ::Bool, "PolicyValidationPassed", default: false

    # Validation errors if your policy didn't pass validation.
    member validation_errors : ::Array(AWS::SecretsManager::ValidationErrorsEntry), "ValidationErrors"

    define_shape_methods
  end

  # Displays errors that occurred during validation of the resource policy.
  class ValidationErrorsEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Checks the name of the policy.
    member check_name : ::String, "CheckName"

    # Displays error messages if validation encounters problems during
    # validation of the resource policy.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end
end
