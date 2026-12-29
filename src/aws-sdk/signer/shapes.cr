require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Signer
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class AddProfilePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The human-readable name of the signing profile.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    # The version of the signing profile.
    member profile_version : ::String, "profileVersion"

    # **Required.**
    # For cross-account signing. Grant a designated account permission to
    # perform one or more of the following actions. Each action is
    # associated with a specific API's operations. For more information
    # about cross-account signing, see [Using cross-account signing with
    # signing
    # profiles](http://docs.aws.amazon.com/signer/latest/developerguide/signing-profile-cross-account.html)
    # in the *AWS Signer Developer Guide*.
    #
    # You can designate the following actions to an account.
    #
    # - `signer:StartSigningJob`. This action isn't supported for container
    #   image workflows. For details, see StartSigningJob.
    # - `signer:SignPayload`. This action isn't supported for AWS Lambda
    #   workflows. For details, see SignPayload
    # - `signer:GetSigningProfile`. For details, see GetSigningProfile.
    # - `signer:RevokeSignature`. For details, see RevokeSignature.
    member action : ::String, "action", required: true

    # **Required.**
    # The AWS principal receiving cross-account permissions. This may be an
    # IAM role or another 			AWS account ID.
    member principal : ::String, "principal", required: true

    # A unique identifier for the current profile revision.
    member revision_id : ::String, "revisionId"

    # **Required.**
    # A unique identifier for the cross-account permission statement.
    member statement_id : ::String, "statementId", required: true

    define_shape_methods
  end

  class AddProfilePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the current profile revision.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The request contains invalid parameters for the ARN or tags. This
  # exception also 			occurs when you call a tagging API on a cancelled
  # signing profile.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  class CancelSigningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the signing profile to be canceled.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Signer::Category, Category,
    {AwsIot, "AWSIoT", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The resource encountered a conflicting state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class DescribeSigningJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the signing job on input.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class DescribeSigningJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the signing job on output.
    member job_id : ::String, "jobId"

    # The object that contains the name of your S3 bucket or your raw code.
    member source : AWS::Signer::Source, "source"

    # The Amazon Resource Name (ARN) of your code signing certificate.
    member signing_material : AWS::Signer::SigningMaterial, "signingMaterial"

    # The microcontroller platform to which your signed code image will be
    # 			distributed.
    member platform_id : ::String, "platformId"

    # A human-readable name for the signing platform associated with the
    # signing job.
    member platform_display_name : ::String, "platformDisplayName"

    # The name of the profile that initiated the signing operation.
    member profile_name : ::String, "profileName"

    # The version of the signing profile used to initiate the signing job.
    member profile_version : ::String, "profileVersion"

    # A list of any overrides that were applied to the signing operation.
    member overrides : AWS::Signer::SigningPlatformOverrides, "overrides"

    # Map of user-assigned key-value pairs used during signing. These values
    # contain any 			information that you specified for use in your signing
    # job.
    member signing_parameters : ::Hash(::String, ::String), "signingParameters"

    # Date and time that the signing job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Date and time that the signing job was completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # Thr expiration timestamp for the signature generated by the signing
    # job.
    member signature_expires_at : ::Time, "signatureExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The IAM principal that requested the signing job.
    member requested_by : ::String, "requestedBy"

    # Status of the signing job.
    member status : (AWS::Signer::SigningStatus | ::String), "status", converter: AWS::Signer::Converters::SigningStatus

    # String value that contains the status reason.
    member status_reason : ::String, "statusReason"

    # A revocation record if the signature generated by the signing job has
    # been revoked. 			Contains a timestamp and the ID of the IAM entity
    # that revoked the signature.
    member revocation_record : AWS::Signer::SigningJobRevocationRecord, "revocationRecord"

    # Name of the S3 bucket where the signed code image is saved by AWS
    # Signer.
    member signed_object : AWS::Signer::SignedObject, "signedObject"

    # The AWS account ID of the job owner.
    member job_owner : ::String, "jobOwner"

    # The IAM entity that initiated the signing job.
    member job_invoker : ::String, "jobInvoker"

    define_shape_methods
  end

  # Points to an `S3Destination` object that contains information about your
  # S3 			bucket.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `S3Destination` object.
    member s3 : AWS::Signer::S3Destination, "s3"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Signer::EncryptionAlgorithm, EncryptionAlgorithm,
    {Rsa, "RSA", ""},
    {Ecdsa, "ECDSA", ""},
  )

  # The encryption algorithm options that are available to a code-signing
  # job.
  class EncryptionAlgorithmOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The set of accepted encryption algorithms that are allowed in a
    # code-signing job.
    member allowed_values : ::Array((AWS::Signer::EncryptionAlgorithm | ::String)), "allowedValues", converter: ::JSON::ArrayConverter(AWS::Signer::Converters::EncryptionAlgorithm), required: true

    # **Required.**
    # The default encryption algorithm that is used by a code-signing job.
    member default_value : (AWS::Signer::EncryptionAlgorithm | ::String), "defaultValue", converter: AWS::Signer::Converters::EncryptionAlgorithm, required: true

    define_shape_methods
  end

  class GetRevocationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The timestamp of the signature that validates the profile or job.
    member signature_timestamp : ::Time, "signatureTimestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "signatureTimestamp"}

    # **Required.**
    # The ID of a signing platform.
    member platform_id : ::String, "platformId", ignore_serialize: true, required: true, http: {location: :query, wire: "platformId"}

    # **Required.**
    # The version of a signing profile.
    member profile_version_arn : ::String, "profileVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "profileVersionArn"}

    # **Required.**
    # The ARN of a signing job.
    member job_arn : ::String, "jobArn", ignore_serialize: true, required: true, http: {location: :query, wire: "jobArn"}

    # **Required.**
    # A list of composite signed hashes that identify certificates.
    #
    # A certificate identifier consists of a subject certificate TBS hash
    # (signed by the 			parent CA) combined with a parent CA TBS hash
    # (signed by the parent CA’s CA). Root 			certificates are defined as
    # their own CA.
    #
    # The following example shows how to calculate a hash for this parameter
    # using OpenSSL 			commands:
    #
    # `openssl asn1parse -in childCert.pem -strparse 4 -out childCert.tbs`
    #
    # `openssl sha384 childCertTbsHash`
    #
    # `openssl asn1parse -in parentCert.pem -strparse 4 -out parentCert.tbs`
    #
    # `openssl sha384 parentCertTbsHash xxd -p 				childCertTbsHash >
    # certificateHash.hex xxd -p parentCertTbsHash >>
    # 				certificateHash.hex`
    #
    # `cat certificateHash.hex | tr -d '\n'`
    member certificate_hashes : ::Array(::String), "certificateHashes", ignore_serialize: true, required: true, http: {location: :query, wire: "certificateHashes", list: true}

    define_shape_methods
  end

  class GetRevocationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of revoked entities (including zero or more of the signing
    # profile ARN, signing job 			ARN, and certificate hashes) supplied as
    # input to the API.
    member revoked_entities : ::Array(::String), "revokedEntities"

    define_shape_methods
  end

  class GetSigningPlatformRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the target signing platform.
    member platform_id : ::String, "platformId", ignore_serialize: true, required: true, http: {location: :label, wire: "platformId"}

    define_shape_methods
  end

  class GetSigningPlatformResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target signing platform.
    member platform_id : ::String, "platformId"

    # The display name of the target signing platform.
    member display_name : ::String, "displayName"

    # A list of partner entities that use the target signing platform.
    member partner : ::String, "partner"

    # The validation template that is used by the target signing platform.
    member target : ::String, "target"

    # The category type of the target signing platform.
    member category : (AWS::Signer::Category | ::String), "category", converter: AWS::Signer::Converters::Category

    # A list of configurations applied to the target platform at signing.
    member signing_configuration : AWS::Signer::SigningConfiguration, "signingConfiguration"

    # The format of the target platform's signing image.
    member signing_image_format : AWS::Signer::SigningImageFormat, "signingImageFormat"

    # The maximum size (in MB) of the payload that can be signed by the
    # target 			platform.
    member max_size_in_mb : ::Int32, "maxSizeInMB", default: 0

    # A flag indicating whether signatures generated for the signing
    # platform can be 			revoked.
    member revocation_supported : ::Bool, "revocationSupported", default: false

    define_shape_methods
  end

  class GetSigningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target signing profile.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    # The AWS account ID of the profile owner.
    member profile_owner : ::String, "profileOwner", ignore_serialize: true, http: {location: :query, wire: "profileOwner"}

    define_shape_methods
  end

  class GetSigningProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the target signing profile.
    member profile_name : ::String, "profileName"

    # The current version of the signing profile.
    member profile_version : ::String, "profileVersion"

    # The signing profile ARN, including the profile version.
    member profile_version_arn : ::String, "profileVersionArn"

    member revocation_record : AWS::Signer::SigningProfileRevocationRecord, "revocationRecord"

    # The ARN of the certificate that the target profile uses for signing
    # operations.
    member signing_material : AWS::Signer::SigningMaterial, "signingMaterial"

    # The ID of the platform that is used by the target signing profile.
    member platform_id : ::String, "platformId"

    # A human-readable name for the signing platform associated with the
    # signing 			profile.
    member platform_display_name : ::String, "platformDisplayName"

    member signature_validity_period : AWS::Signer::SignatureValidityPeriod, "signatureValidityPeriod"

    # A list of overrides applied by the target signing profile for signing
    # 			operations.
    member overrides : AWS::Signer::SigningPlatformOverrides, "overrides"

    # A map of key-value pairs for signing operations that is attached to
    # the target signing 			profile.
    member signing_parameters : ::Hash(::String, ::String), "signingParameters"

    # The status of the target signing profile.
    member status : (AWS::Signer::SigningProfileStatus | ::String), "status", converter: AWS::Signer::Converters::SigningProfileStatus

    # Reason for the status of the target signing profile.
    member status_reason : ::String, "statusReason"

    # The Amazon Resource Name (ARN) for the signing profile.
    member arn : ::String, "arn"

    # A list of tags associated with the signing profile.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Signer::HashAlgorithm, HashAlgorithm,
    {Sha1, "SHA1", ""},
    {Sha256, "SHA256", ""},
  )

  # The hash algorithms that are available to a code-signing job.
  class HashAlgorithmOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The set of accepted hash algorithms allowed in a code-signing job.
    member allowed_values : ::Array((AWS::Signer::HashAlgorithm | ::String)), "allowedValues", converter: ::JSON::ArrayConverter(AWS::Signer::Converters::HashAlgorithm), required: true

    # **Required.**
    # The default hash algorithm that is used in a code-signing job.
    member default_value : (AWS::Signer::HashAlgorithm | ::String), "defaultValue", converter: AWS::Signer::Converters::HashAlgorithm, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Signer::ImageFormat, ImageFormat,
    {Json, "JSON", ""},
    {JsonEmbedded, "JSONEmbedded", ""},
    {JsonDetached, "JSONDetached", ""},
  )

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # An internal error occurred.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "message"
  end

  class ListProfilePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the signing profile containing the cross-account permissions.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    # String for specifying the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProfilePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the current revision of profile permissions.
    member revision_id : ::String, "revisionId"

    # Total size of the policy associated with the Signing Profile in bytes.
    member policy_size_bytes : ::Int32, "policySizeBytes", default: 0

    # List of permissions associated with the Signing Profile.
    member permissions : ::Array(AWS::Signer::Permission), "permissions"

    # String for specifying the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSigningJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A status value with which to filter your results.
    member status : (AWS::Signer::SigningStatus | ::String), "status", converter: AWS::Signer::Converters::SigningStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The ID of microcontroller platform that you specified for the
    # distribution of your 			code image.
    member platform_id : ::String, "platformId", ignore_serialize: true, http: {location: :query, wire: "platformId"}

    # The IAM principal that requested the signing job.
    member requested_by : ::String, "requestedBy", ignore_serialize: true, http: {location: :query, wire: "requestedBy"}

    # Specifies the maximum number of items to return in the response. Use
    # this parameter 			when paginating results. If additional items exist
    # beyond the number you specify, the 				`nextToken` element is set in
    # the response. Use the 				`nextToken` value in a subsequent request to
    # retrieve additional items.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # String for specifying the next set of paginated results to return.
    # After you receive a 			response with truncated results, use this
    # parameter in a subsequent request. Set it to 			the value of
    # `nextToken` from the response that you just received.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters results to return only signing jobs with revoked signatures.
    member is_revoked : ::Bool, "isRevoked", ignore_serialize: true, http: {location: :query, wire: "isRevoked"}

    # Filters results to return only signing jobs with signatures expiring
    # before a 			specified timestamp.
    member signature_expires_before : ::Time, "signatureExpiresBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "signatureExpiresBefore"}

    # Filters results to return only signing jobs with signatures expiring
    # after a specified 			timestamp.
    member signature_expires_after : ::Time, "signatureExpiresAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "signatureExpiresAfter"}

    # Filters results to return only signing jobs initiated by a specified
    # IAM 			entity.
    member job_invoker : ::String, "jobInvoker", ignore_serialize: true, http: {location: :query, wire: "jobInvoker"}

    define_shape_methods
  end

  class ListSigningJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of your signing jobs.
    member jobs : ::Array(AWS::Signer::SigningJob), "jobs"

    # String for specifying the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSigningPlatformsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The category type of a signing platform.
    member category : ::String, "category", ignore_serialize: true, http: {location: :query, wire: "category"}

    # Any partner entities connected to a signing platform.
    member partner : ::String, "partner", ignore_serialize: true, http: {location: :query, wire: "partner"}

    # The validation template that is used by the target signing platform.
    member target : ::String, "target", ignore_serialize: true, http: {location: :query, wire: "target"}

    # The maximum number of results to be returned by this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Value for specifying the next set of paginated results to return.
    # After you receive a 			response with truncated results, use this
    # parameter in a subsequent request. Set it to 			the value of
    # `nextToken` from the response that you just received.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSigningPlatformsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all platforms that match the request parameters.
    member platforms : ::Array(AWS::Signer::SigningPlatform), "platforms"

    # Value for specifying the next set of paginated results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSigningProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Designates whether to include profiles with the status of
    # 			`CANCELED`.
    member include_canceled : ::Bool, "includeCanceled", ignore_serialize: true, http: {location: :query, wire: "includeCanceled"}

    # The maximum number of profiles to be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Value for specifying the next set of paginated results to return.
    # After you receive a 			response with truncated results, use this
    # parameter in a subsequent request. Set it to 			the value of
    # `nextToken` from the response that you just received.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters results to return only signing jobs initiated for a specified
    # signing 			platform.
    member platform_id : ::String, "platformId", ignore_serialize: true, http: {location: :query, wire: "platformId"}

    # Filters results to return only signing jobs with statuses in the
    # specified 			list.
    member statuses : ::Array((AWS::Signer::SigningProfileStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::Signer::Converters::SigningProfileStatus), ignore_serialize: true, http: {location: :query, wire: "statuses", list: true}

    define_shape_methods
  end

  class ListSigningProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of profiles that are available in the AWS account. This
    # includes profiles with 			the status of `CANCELED` if the
    # `includeCanceled` parameter is set 			to `true`.
    member profiles : ::Array(AWS::Signer::SigningProfile), "profiles"

    # Value for specifying the next set of paginated results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the signing profile.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags associated with the signing profile.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The signing profile was not found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A cross-account permission for a signing profile.
  class Permission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An AWS Signer action permitted as part of cross-account permissions.
    member action : ::String, "action"

    # The AWS principal that has been granted a cross-account permission.
    member principal : ::String, "principal"

    # A unique identifier for a cross-account permission statement.
    member statement_id : ::String, "statementId"

    # The signing profile version that a permission applies to.
    member profile_version : ::String, "profileVersion"

    define_shape_methods
  end

  class PutSigningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the signing profile to be created.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    # The AWS Certificate Manager certificate that will be used to sign code
    # with the new signing 			profile.
    member signing_material : AWS::Signer::SigningMaterial, "signingMaterial"

    # The default validity period override for any signature generated using
    # this signing 			profile. If unspecified, the default is 135 months.
    member signature_validity_period : AWS::Signer::SignatureValidityPeriod, "signatureValidityPeriod"

    # **Required.**
    # The ID of the signing platform to be created.
    member platform_id : ::String, "platformId", required: true

    # A subfield of `platform`. This specifies any different configuration
    # 			options that you want to apply to the chosen platform (such as a
    # different 				`hash-algorithm` or `signing-algorithm`).
    member overrides : AWS::Signer::SigningPlatformOverrides, "overrides"

    # Map of key-value pairs for signing. These can include any information
    # that you want to 			use during signing.
    member signing_parameters : ::Hash(::String, ::String), "signingParameters"

    # Tags to be associated with the signing profile that is being created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutSigningProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the signing profile created.
    member arn : ::String, "arn"

    # The version of the signing profile being created.
    member profile_version : ::String, "profileVersion"

    # The signing profile ARN, including the profile version.
    member profile_version_arn : ::String, "profileVersionArn"

    define_shape_methods
  end

  class RemoveProfilePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable name for the signing profile with permissions to be
    # removed.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    # **Required.**
    # An identifier for the current revision of the signing profile
    # permissions.
    member revision_id : ::String, "revisionId", ignore_serialize: true, required: true, http: {location: :query, wire: "revisionId"}

    # **Required.**
    # A unique identifier for the cross-account permissions statement.
    member statement_id : ::String, "statementId", ignore_serialize: true, required: true, http: {location: :label, wire: "statementId"}

    define_shape_methods
  end

  class RemoveProfilePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identifier for the current revision of the profile permissions.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # A specified resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RevokeSignatureRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the signing job to be revoked.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # AWS account ID of the job owner.
    member job_owner : ::String, "jobOwner"

    # **Required.**
    # The reason for revoking the signing job.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  class RevokeSigningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the signing profile to be revoked.
    member profile_name : ::String, "profileName", ignore_serialize: true, required: true, http: {location: :label, wire: "profileName"}

    # **Required.**
    # The version of the signing profile to be revoked.
    member profile_version : ::String, "profileVersion", required: true

    # **Required.**
    # The reason for revoking a signing profile.
    member reason : ::String, "reason", required: true

    # **Required.**
    # A timestamp for when revocation of a Signing Profile should become
    # effective. 			Signatures generated using the signing profile after
    # this timestamp are not 			trusted.
    member effective_time : ::Time, "effectiveTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The name and prefix of the Amazon S3 bucket where AWS Signer saves your
  # signed objects.
  class S3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the S3 bucket.
    member bucket_name : ::String, "bucketName"

    # An S3 prefix that you can use to limit responses to those that begin
    # with the specified 			prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The Amazon S3 bucket name and key where Signer saved your signed code
  # image.
  class S3SignedObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the S3 bucket.
    member bucket_name : ::String, "bucketName"

    # Key name that uniquely identifies a signed code image in your bucket.
    member key : ::String, "key"

    define_shape_methods
  end

  # Information about the Amazon S3 bucket where you saved your unsigned
  # code.
  class S3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the S3 bucket.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # Key name of the bucket object that contains your unsigned code.
    member key : ::String, "key", required: true

    # **Required.**
    # Version of your source image in your version enabled S3 bucket.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  struct ServiceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The client is making a request that exceeds service limits.
  class ServiceLimitExceededException < ServiceError
    json_error ServiceLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class SignPayloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the signing profile.
    member profile_name : ::String, "profileName", required: true

    # The AWS account ID of the profile owner.
    member profile_owner : ::String, "profileOwner"

    # **Required.**
    # Specifies the object digest (hash) to sign.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # Payload content type. The single valid type is
    # 				`application/vnd.cncf.notary.payload.v1+json`.
    member payload_format : ::String, "payloadFormat", required: true

    define_shape_methods
  end

  class SignPayloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier of the signing job.
    member job_id : ::String, "jobId"

    # The AWS account ID of the job owner.
    member job_owner : ::String, "jobOwner"

    # Information including the signing profile ARN and the signing job ID.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A cryptographic signature.
    member signature : ::Bytes, "signature", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # The validity period for a signing job.
  class SignatureValidityPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The numerical value of the time unit for signature validity.
    member value : ::Int32, "value", default: 0

    # The time unit for signature validity.
    member type_ : (AWS::Signer::ValidityType | ::String), "type", converter: AWS::Signer::Converters::ValidityType

    define_shape_methods
  end

  # Points to an `S3SignedObject` object that contains information about
  # your 			signed code image.
  class SignedObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `S3SignedObject`.
    member s3 : AWS::Signer::S3SignedObject, "s3"

    define_shape_methods
  end

  # The configuration of a signing operation.
  class SigningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The encryption algorithm options that are available for a code-signing
    # job.
    member encryption_algorithm_options : AWS::Signer::EncryptionAlgorithmOptions, "encryptionAlgorithmOptions", required: true

    # **Required.**
    # The hash algorithm options that are available for a code-signing job.
    member hash_algorithm_options : AWS::Signer::HashAlgorithmOptions, "hashAlgorithmOptions", required: true

    define_shape_methods
  end

  # A signing configuration that overrides the default encryption or hash
  # algorithm of a 			signing job.
  class SigningConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A specified override of the default encryption algorithm that is used
    # in a code-signing 			job.
    member encryption_algorithm : (AWS::Signer::EncryptionAlgorithm | ::String), "encryptionAlgorithm", converter: AWS::Signer::Converters::EncryptionAlgorithm

    # A specified override of the default hash algorithm that is used in a
    # code-signing 			job.
    member hash_algorithm : (AWS::Signer::HashAlgorithm | ::String), "hashAlgorithm", converter: AWS::Signer::Converters::HashAlgorithm

    define_shape_methods
  end

  # The image format of a AWS Signer platform or profile.
  class SigningImageFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The supported formats of a signing image.
    member supported_formats : ::Array((AWS::Signer::ImageFormat | ::String)), "supportedFormats", converter: ::JSON::ArrayConverter(AWS::Signer::Converters::ImageFormat), required: true

    # **Required.**
    # The default format of a signing image.
    member default_format : (AWS::Signer::ImageFormat | ::String), "defaultFormat", converter: AWS::Signer::Converters::ImageFormat, required: true

    define_shape_methods
  end

  # Contains information about a signing job.
  class SigningJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the signing job.
    member job_id : ::String, "jobId"

    # A `Source` that contains information about a signing job's code image
    # 			source.
    member source : AWS::Signer::Source, "source"

    # A `SignedObject` structure that contains information about a signing
    # job's 			signed code image.
    member signed_object : AWS::Signer::SignedObject, "signedObject"

    # A `SigningMaterial` object that contains the Amazon Resource Name
    # (ARN) of 			the certificate used for the signing job.
    member signing_material : AWS::Signer::SigningMaterial, "signingMaterial"

    # The date and time that the signing job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the signing job.
    member status : (AWS::Signer::SigningStatus | ::String), "status", converter: AWS::Signer::Converters::SigningStatus

    # Indicates whether the signing job is revoked.
    member is_revoked : ::Bool, "isRevoked", default: false

    # The name of the signing profile that created a signing job.
    member profile_name : ::String, "profileName"

    # The version of the signing profile that created a signing job.
    member profile_version : ::String, "profileVersion"

    # The unique identifier for a signing platform.
    member platform_id : ::String, "platformId"

    # The name of a signing platform.
    member platform_display_name : ::String, "platformDisplayName"

    # The time when the signature of a signing job expires.
    member signature_expires_at : ::Time, "signatureExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS account ID of the job owner.
    member job_owner : ::String, "jobOwner"

    # The AWS account ID of the job invoker.
    member job_invoker : ::String, "jobInvoker"

    define_shape_methods
  end

  # Revocation information for a signing job.
  class SigningJobRevocationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A caller-supplied reason for revocation.
    member reason : ::String, "reason"

    # The time of revocation.
    member revoked_at : ::Time, "revokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identity of the revoker.
    member revoked_by : ::String, "revokedBy"

    define_shape_methods
  end

  # The ACM certificate that is used to sign your code.
  class SigningMaterial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the certificates that is used to
    # sign your 			code.
    member certificate_arn : ::String, "certificateArn", required: true

    define_shape_methods
  end

  # Contains information about the signing configurations and parameters
  # that are used to 			perform a code-signing job.
  class SigningPlatform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a signing platform.
    member platform_id : ::String, "platformId"

    # The display name of a signing platform.
    member display_name : ::String, "displayName"

    # Any partner entities linked to a signing platform.
    member partner : ::String, "partner"

    # The types of targets that can be signed by a signing platform.
    member target : ::String, "target"

    # The category of a signing platform.
    member category : (AWS::Signer::Category | ::String), "category", converter: AWS::Signer::Converters::Category

    # The configuration of a signing platform. This includes the designated
    # hash algorithm and 			encryption algorithm of a signing platform.
    member signing_configuration : AWS::Signer::SigningConfiguration, "signingConfiguration"

    member signing_image_format : AWS::Signer::SigningImageFormat, "signingImageFormat"

    # The maximum size (in MB) of code that can be signed by a signing
    # platform.
    member max_size_in_mb : ::Int32, "maxSizeInMB", default: 0

    # Indicates whether revocation is supported for the platform.
    member revocation_supported : ::Bool, "revocationSupported", default: false

    define_shape_methods
  end

  # Any overrides that are applied to the signing configuration of a signing
  # platform.
  class SigningPlatformOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A signing configuration that overrides the default encryption or hash
    # algorithm of a 			signing job.
    member signing_configuration : AWS::Signer::SigningConfigurationOverrides, "signingConfiguration"

    # A signed image is a JSON object. When overriding the default signing
    # platform 			configuration, a customer can select either of two signing
    # formats, 				`JSONEmbedded` or `JSONDetached`. (A third format value,
    # 				`JSON`, is reserved for future use.) With `JSONEmbedded`, the
    # 			signing image has the payload embedded in it. With `JSONDetached`,
    # the 			payload is not be embedded in the signing image.
    member signing_image_format : (AWS::Signer::ImageFormat | ::String), "signingImageFormat", converter: AWS::Signer::Converters::ImageFormat

    define_shape_methods
  end

  # Contains information about the ACM certificates and signing
  # configuration parameters that 			can be used by a given code signing
  # user.
  class SigningProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the signing profile.
    member profile_name : ::String, "profileName"

    # The version of a signing profile.
    member profile_version : ::String, "profileVersion"

    # The ARN of a signing profile, including the profile version.
    member profile_version_arn : ::String, "profileVersionArn"

    # The ACM certificate that is available for use by a signing profile.
    member signing_material : AWS::Signer::SigningMaterial, "signingMaterial"

    # The validity period for a signing job created using this signing
    # profile.
    member signature_validity_period : AWS::Signer::SignatureValidityPeriod, "signatureValidityPeriod"

    # The ID of a platform that is available for use by a signing profile.
    member platform_id : ::String, "platformId"

    # The name of the signing platform.
    member platform_display_name : ::String, "platformDisplayName"

    # The parameters that are available for use by a Signer user.
    member signing_parameters : ::Hash(::String, ::String), "signingParameters"

    # The status of a signing profile.
    member status : (AWS::Signer::SigningProfileStatus | ::String), "status", converter: AWS::Signer::Converters::SigningProfileStatus

    # The Amazon Resource Name (ARN) for the signing profile.
    member arn : ::String, "arn"

    # A list of tags associated with the signing profile.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Revocation information for a signing profile.
  class SigningProfileRevocationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when revocation becomes effective.
    member revocation_effective_from : ::Time, "revocationEffectiveFrom", converter: AWS::JSON::EpochSecondsConverter

    # The time when the signing profile was revoked.
    member revoked_at : ::Time, "revokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identity of the revoker.
    member revoked_by : ::String, "revokedBy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Signer::SigningProfileStatus, SigningProfileStatus,
    {Active, "Active", ""},
    {Canceled, "Canceled", ""},
    {Revoked, "Revoked", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Signer::SigningStatus, SigningStatus,
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Succeeded, "Succeeded", ""},
  )

  # An `S3Source` object that contains information about the S3 bucket where
  # 			you saved your unsigned code.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `S3Source` object.
    member s3 : AWS::Signer::S3Source, "s3"

    define_shape_methods
  end

  class StartSigningJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket that contains the object to sign or a BLOB that contains
    # your raw 			code.
    member source : AWS::Signer::Source, "source", required: true

    # **Required.**
    # The S3 bucket in which to save your signed object. The destination
    # contains the name 			of your bucket and an optional prefix.
    member destination : AWS::Signer::Destination, "destination", required: true

    # **Required.**
    # The name of the signing profile.
    member profile_name : ::String, "profileName", required: true

    # **Required.**
    # String that identifies the signing request. All calls after the first
    # that use this 			token return the same response as the first call.
    member client_request_token : ::String, "clientRequestToken", required: true

    # The AWS account ID of the signing profile owner.
    member profile_owner : ::String, "profileOwner"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartSigningJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of your signing job.
    member job_id : ::String, "jobId"

    # The AWS account ID of the signing job owner.
    member job_owner : ::String, "jobOwner"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the signing profile.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # One or more tags to be associated with the signing profile.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # **Deprecated.** Instead of this error, TooManyRequestsException should
  # be used.
  #
  # The request was denied due to request throttling.
  #
  # Instead of this error, `TooManyRequestsException` should be used.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # The allowed number of job-signing requests has been exceeded.
  #
  # This error supersedes the error `ThrottlingException`.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the signing profile.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tag keys to be removed from the signing profile.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member code : ::String, "code"

    define_shape_methods
  end

  # You signing certificate could not be validated.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Signer::ValidityType, ValidityType,
    {Days, "DAYS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
  )
end
