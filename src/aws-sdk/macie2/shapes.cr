require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Macie2
  class AcceptInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services account ID for the account that sent the
    # invitation.
    member administrator_account_id : ::String, "administratorAccountId"

    # **Required.**
    # The unique identifier for the invitation to accept.
    member invitation_id : ::String, "invitationId", required: true

    # (Deprecated) The Amazon Web Services account ID for the account that
    # sent the invitation. This property has been replaced by the
    # administratorAccountId property and is retained only for backward
    # compatibility.
    member master_account : ::String, "masterAccount"

    define_shape_methods
  end

  class AcceptInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides information about the permissions settings of the bucket-level
  # access control list (ACL) for an S3 bucket.
  class AccessControlList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the ACL grants the general public with read access
    # permissions for the bucket.
    member allows_public_read_access : ::Bool, "allowsPublicReadAccess"

    # Specifies whether the ACL grants the general public with write access
    # permissions for the bucket.
    member allows_public_write_access : ::Bool, "allowsPublicWriteAccess"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred due to insufficient
  # access to a specified resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the details of an account to associate with an Amazon Macie
  # administrator account.
  class AccountDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID for the account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The email address for the account.
    member email : ::String, "email", required: true

    define_shape_methods
  end

  # Provides information about the account-level permissions settings that
  # apply to an S3 bucket.
  class AccountLevelPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The block public access settings for the Amazon Web Services account
    # that owns the bucket.
    member block_public_access : AWS::Macie2::BlockPublicAccess, "blockPublicAccess"

    define_shape_methods
  end

  # Provides information about the delegated Amazon Macie administrator
  # account for an organization in Organizations.
  class AdminAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account.
    member account_id : ::String, "accountId"

    # The current status of the account as the delegated Amazon Macie
    # administrator account for the organization.
    member status : (AWS::Macie2::AdminStatus | ::String), "status", converter: AWS::Macie2::Converters::AdminStatus

    define_shape_methods
  end

  # The current status of an account as the delegated Amazon Macie
  # administrator account for an organization in Organizations. Possible
  # values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AdminStatus, AdminStatus,
    {Enabled, "ENABLED", ""},
    {DisablingInProgress, "DISABLING_IN_PROGRESS", ""},
  )

  # Specifies the criteria for an allow list. The criteria must specify a
  # regular expression (regex) or an S3 object (s3WordsList). It can't
  # specify both.
  class AllowListCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The regular expression (*regex*) that defines the text pattern to
    # ignore. The expression can contain as many as 512 characters.
    member regex : ::String, "regex"

    # The location and name of the S3 object that lists specific text to
    # ignore.
    member s3_words_list : AWS::Macie2::S3WordsList, "s3WordsList"

    define_shape_methods
  end

  # Provides information about the current status of an allow list, which
  # indicates whether Amazon Macie can access and use the list's criteria.
  class AllowListStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the allow list. If the list's criteria specify a
    # regular expression (regex), this value is typically OK. Amazon Macie
    # can compile the expression.
    #
    # If the list's criteria specify an S3 object, possible values are:
    #
    # - OK - Macie can retrieve and parse the contents of the object.
    # - S3_OBJECT_ACCESS_DENIED - Macie isn't allowed to access the object
    #   or the object is encrypted with a customer managed KMS key that
    #   Macie isn't allowed to use. Check the bucket policy and other
    #   permissions settings for the bucket and the object. If the object is
    #   encrypted, also ensure that it's encrypted with a key that Macie is
    #   allowed to use.
    # - S3_OBJECT_EMPTY - Macie can retrieve the object but the object
    #   doesn't contain any content. Ensure that the object contains the
    #   correct entries. Also ensure that the list's criteria specify the
    #   correct bucket and object names.
    # - S3_OBJECT_NOT_FOUND - The object doesn't exist in Amazon S3. Ensure
    #   that the list's criteria specify the correct bucket and object
    #   names.
    # - S3_OBJECT_OVERSIZE - Macie can retrieve the object. However, the
    #   object contains too many entries or its storage size exceeds the
    #   quota for an allow list. Try breaking the list into multiple files
    #   and ensure that each file doesn't exceed any quotas. Then configure
    #   list settings in Macie for each file.
    # - S3_THROTTLED - Amazon S3 throttled the request to retrieve the
    #   object. Wait a few minutes and then try again.
    # - S3_USER_ACCESS_DENIED - Amazon S3 denied the request to retrieve the
    #   object. If the specified object exists, you're not allowed to access
    #   it or it's encrypted with an KMS key that you're not allowed to use.
    #   Work with your Amazon Web Services administrator to ensure that the
    #   list's criteria specify the correct bucket and object names, and you
    #   have read access to the bucket and the object. If the object is
    #   encrypted, also ensure that it's encrypted with a key that you're
    #   allowed to use.
    # - UNKNOWN_ERROR - A transient or internal error occurred when Macie
    #   attempted to retrieve or parse the object. Wait a few minutes and
    #   then try again. A list can also have this status if it's encrypted
    #   with a key that Amazon S3 and Macie can't access or use.
    member code : (AWS::Macie2::AllowListStatusCode | ::String), "code", converter: AWS::Macie2::Converters::AllowListStatusCode, required: true

    # A brief description of the status of the allow list. Amazon Macie uses
    # this value to provide additional information about an error that
    # occurred when Macie tried to access and use the list's criteria.
    member description : ::String, "description"

    define_shape_methods
  end

  # Indicates the current status of an allow list. Depending on the type of
  # criteria that the list specifies, possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AllowListStatusCode, AllowListStatusCode,
    {Ok, "OK", ""},
    {S3ObjectNotFound, "S3_OBJECT_NOT_FOUND", ""},
    {S3UserAccessDenied, "S3_USER_ACCESS_DENIED", ""},
    {S3ObjectAccessDenied, "S3_OBJECT_ACCESS_DENIED", ""},
    {S3Throttled, "S3_THROTTLED", ""},
    {S3ObjectOversize, "S3_OBJECT_OVERSIZE", ""},
    {S3ObjectEmpty, "S3_OBJECT_EMPTY", ""},
    {UnknownError, "UNKNOWN_ERROR", ""},
  )

  # Provides a subset of information about an allow list.
  class AllowListSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the allow list.
    member arn : ::String, "arn"

    # The date and time, in UTC and extended ISO 8601 format, when the allow
    # list was created in Amazon Macie.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The custom description of the allow list.
    member description : ::String, "description"

    # The unique identifier for the allow list.
    member id : ::String, "id"

    # The custom name of the allow list.
    member name : ::String, "name"

    # The date and time, in UTC and extended ISO 8601 format, when the allow
    # list's settings were most recently changed in Amazon Macie.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Macie2::AllowsUnencryptedObjectUploads, AllowsUnencryptedObjectUploads,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Provides information about an API operation that an entity invoked for
  # an affected resource.
  class ApiCallDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the operation that was invoked most recently and produced
    # the finding.
    member api : ::String, "api"

    # The URL of the Amazon Web Services service that provides the
    # operation, for example: s3.amazonaws.com.
    member api_service_name : ::String, "apiServiceName"

    # The first date and time, in UTC and extended ISO 8601 format, when any
    # operation was invoked and produced the finding.
    member first_seen : ::Time, "firstSeen", converter: AWS::JSON::DateTimeStringConverter

    # The most recent date and time, in UTC and extended ISO 8601 format,
    # when the specified operation (api) was invoked and produced the
    # finding.
    member last_seen : ::Time, "lastSeen", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Provides information about an identity that performed an action on an
  # affected resource by using temporary security credentials. The
  # credentials were obtained using the AssumeRole operation of the Security
  # Token Service (STS) API.
  class AssumedRole
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services access key ID that identifies the credentials.
    member access_key_id : ::String, "accessKeyId"

    # The unique identifier for the Amazon Web Services account that owns
    # the entity that was used to get the credentials.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the entity that was used to get the
    # credentials.
    member arn : ::String, "arn"

    # The unique identifier for the entity that was used to get the
    # credentials.
    member principal_id : ::String, "principalId"

    # The details of the session that was created for the credentials,
    # including the entity that issued the session.
    member session_context : AWS::Macie2::SessionContext, "sessionContext"

    define_shape_methods
  end

  # Specifies whether to automatically enable automated sensitive data
  # discovery for accounts that are part of an organization in Amazon Macie.
  # Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AutoEnableMode, AutoEnableMode,
    {All, "ALL", ""},
    {New, "NEW", ""},
    {None, "NONE", ""},
  )

  # Provides information about the status of automated sensitive data
  # discovery for an Amazon Macie account.
  class AutomatedDiscoveryAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account.
    member account_id : ::String, "accountId"

    # The current status of automated sensitive data discovery for the
    # account. Possible values are: ENABLED, perform automated sensitive
    # data discovery activities for the account; and, DISABLED, don't
    # perform automated sensitive data discovery activities for the account.
    member status : (AWS::Macie2::AutomatedDiscoveryAccountStatus | ::String), "status", converter: AWS::Macie2::Converters::AutomatedDiscoveryAccountStatus

    define_shape_methods
  end

  # The status of automated sensitive data discovery for an Amazon Macie
  # account. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AutomatedDiscoveryAccountStatus, AutomatedDiscoveryAccountStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Changes the status of automated sensitive data discovery for an Amazon
  # Macie account.
  class AutomatedDiscoveryAccountUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services account ID for the account.
    member account_id : ::String, "accountId"

    # The new status of automated sensitive data discovery for the account.
    # Valid values are: ENABLED, perform automated sensitive data discovery
    # activities for the account; and, DISABLED, don't perform automated
    # sensitive data discovery activities for the account.
    member status : (AWS::Macie2::AutomatedDiscoveryAccountStatus | ::String), "status", converter: AWS::Macie2::Converters::AutomatedDiscoveryAccountStatus

    define_shape_methods
  end

  # Provides information about a request that failed to change the status of
  # automated sensitive data discovery for an Amazon Macie account.
  class AutomatedDiscoveryAccountUpdateError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account that the request
    # applied to.
    member account_id : ::String, "accountId"

    # The error code for the error that caused the request to fail for the
    # account (accountId). Possible values are: ACCOUNT_NOT_FOUND, the
    # account doesn't exist or you're not the Amazon Macie administrator for
    # the account; and, ACCOUNT_PAUSED, Macie isn't enabled for the account
    # in the current Amazon Web Services Region.
    member error_code : (AWS::Macie2::AutomatedDiscoveryAccountUpdateErrorCode | ::String), "errorCode", converter: AWS::Macie2::Converters::AutomatedDiscoveryAccountUpdateErrorCode

    define_shape_methods
  end

  # The error code that indicates why a request failed to change the status
  # of automated sensitive data discovery for an Amazon Macie account.
  # Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AutomatedDiscoveryAccountUpdateErrorCode, AutomatedDiscoveryAccountUpdateErrorCode,
    {AccountPaused, "ACCOUNT_PAUSED", ""},
    {AccountNotFound, "ACCOUNT_NOT_FOUND", ""},
  )

  # Specifies whether automated sensitive data discovery is currently
  # configured to analyze objects in an S3 bucket. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AutomatedDiscoveryMonitoringStatus, AutomatedDiscoveryMonitoringStatus,
    {Monitored, "MONITORED", ""},
    {NotMonitored, "NOT_MONITORED", ""},
  )

  # The status of the automated sensitive data discovery configuration for
  # an organization in Amazon Macie or a standalone Macie account. Valid
  # values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AutomatedDiscoveryStatus, AutomatedDiscoveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies whether occurrences of sensitive data can be retrieved for a
  # finding. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::AvailabilityCode, AvailabilityCode,
    {Available, "AVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # Provides information about an Amazon Web Services account and entity
  # that performed an action on an affected resource. The action was
  # performed using the credentials for an Amazon Web Services account other
  # than your own account.
  class AwsAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account.
    member account_id : ::String, "accountId"

    # The unique identifier for the entity that performed the action.
    member principal_id : ::String, "principalId"

    define_shape_methods
  end

  # Provides information about an Amazon Web Service that performed an
  # action on an affected resource.
  class AwsService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Service that performed the action.
    member invoked_by : ::String, "invokedBy"

    define_shape_methods
  end

  # Provides information about a custom data identifier.
  class BatchGetCustomDataIdentifierSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom data identifier.
    member arn : ::String, "arn"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # custom data identifier was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Specifies whether the custom data identifier was deleted. If you
    # delete a custom data identifier, Amazon Macie doesn't delete it
    # permanently. Instead, it soft deletes the identifier.
    member deleted : ::Bool, "deleted"

    # The custom description of the custom data identifier.
    member description : ::String, "description"

    # The unique identifier for the custom data identifier.
    member id : ::String, "id"

    # The custom name of the custom data identifier.
    member name : ::String, "name"

    define_shape_methods
  end

  class BatchGetCustomDataIdentifiersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of custom data identifier IDs, one for each custom data
    # identifier to retrieve information about.
    member ids : ::Array(::String), "ids"

    define_shape_methods
  end

  class BatchGetCustomDataIdentifiersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each custom data identifier that matches
    # the criteria specified in the request.
    member custom_data_identifiers : ::Array(AWS::Macie2::BatchGetCustomDataIdentifierSummary), "customDataIdentifiers"

    # An array of custom data identifier IDs, one for each custom data
    # identifier that was specified in the request but doesn't correlate to
    # an existing custom data identifier.
    member not_found_identifier_ids : ::Array(::String), "notFoundIdentifierIds"

    define_shape_methods
  end

  class BatchUpdateAutomatedDiscoveryAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of objects, one for each account to change the status of
    # automated sensitive data discovery for. Each object specifies the
    # Amazon Web Services account ID for an account and a new status for
    # that account.
    member accounts : ::Array(AWS::Macie2::AutomatedDiscoveryAccountUpdate), "accounts"

    define_shape_methods
  end

  class BatchUpdateAutomatedDiscoveryAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each account whose status wasn't changed.
    # Each object identifies the account and explains why the status of
    # automated sensitive data discovery wasn't changed for the account.
    # This value is null if the request succeeded for all specified
    # accounts.
    member errors : ::Array(AWS::Macie2::AutomatedDiscoveryAccountUpdateError), "errors"

    define_shape_methods
  end

  # Provides information about the block public access settings for an S3
  # bucket. These settings can apply to a bucket at the account or bucket
  # level. For detailed information about each setting, see [Blocking public
  # access to your Amazon S3
  # storage](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html)
  # in the *Amazon Simple Storage Service User Guide*.
  class BlockPublicAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether Amazon S3 blocks public access control lists (ACLs)
    # for the bucket and objects in the bucket.
    member block_public_acls : ::Bool, "blockPublicAcls"

    # Specifies whether Amazon S3 blocks public bucket policies for the
    # bucket.
    member block_public_policy : ::Bool, "blockPublicPolicy"

    # Specifies whether Amazon S3 ignores public ACLs for the bucket and
    # objects in the bucket.
    member ignore_public_acls : ::Bool, "ignorePublicAcls"

    # Specifies whether Amazon S3 restricts public bucket policies for the
    # bucket.
    member restrict_public_buckets : ::Bool, "restrictPublicBuckets"

    define_shape_methods
  end

  # Provides information about the number of S3 buckets that are publicly
  # accessible due to a combination of permissions settings for each bucket.
  class BucketCountByEffectivePermission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of buckets that allow the general public to have read
    # or write access to the bucket.
    member publicly_accessible : ::Int64, "publiclyAccessible"

    # The total number of buckets that allow the general public to have read
    # access to the bucket.
    member publicly_readable : ::Int64, "publiclyReadable"

    # The total number of buckets that allow the general public to have
    # write access to the bucket.
    member publicly_writable : ::Int64, "publiclyWritable"

    # The total number of buckets that Amazon Macie wasn't able to evaluate
    # permissions settings for. For example, the buckets' policies or a
    # quota prevented Macie from retrieving the requisite data. Macie can't
    # determine whether the buckets are publicly accessible.
    member unknown : ::Int64, "unknown"

    define_shape_methods
  end

  # Provides information about the number of S3 buckets whose settings do or
  # don't specify default server-side encryption behavior for objects that
  # are added to the buckets. For detailed information about these settings,
  # see [Setting default server-side encryption behavior for Amazon S3
  # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucket-encryption.html)
  # in the *Amazon Simple Storage Service User Guide*.
  class BucketCountByEncryptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of buckets whose default encryption settings are
    # configured to encrypt new objects with an KMS key, either an Amazon
    # Web Services managed key or a customer managed key. By default, these
    # buckets encrypt new objects automatically using DSSE-KMS or SSE-KMS
    # encryption.
    member kms_managed : ::Int64, "kmsManaged"

    # The total number of buckets whose default encryption settings are
    # configured to encrypt new objects with an Amazon S3 managed key. By
    # default, these buckets encrypt new objects automatically using SSE-S3
    # encryption.
    member s3_managed : ::Int64, "s3Managed"

    # The total number of buckets that don't specify default server-side
    # encryption behavior for new objects. Default encryption settings
    # aren't configured for these buckets.
    member unencrypted : ::Int64, "unencrypted"

    # The total number of buckets that Amazon Macie doesn't have current
    # encryption metadata for. For example, the buckets' permissions
    # settings or a quota prevented Macie from retrieving the default
    # encryption settings for the buckets.
    member unknown : ::Int64, "unknown"

    define_shape_methods
  end

  # Provides information about the number of S3 buckets that are or aren't
  # shared with other Amazon Web Services accounts, Amazon CloudFront origin
  # access identities (OAIs), or CloudFront origin access controls (OACs).
  # In this data, an *Amazon Macie organization* is defined as a set of
  # Macie accounts that are centrally managed as a group of related accounts
  # through Organizations or by Macie invitation.
  class BucketCountBySharedAccessType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of buckets that are shared with one or more of the
    # following or any combination of the following: an Amazon CloudFront
    # OAI, a CloudFront OAC, or an Amazon Web Services account that isn't in
    # the same Amazon Macie organization.
    member external : ::Int64, "external"

    # The total number of buckets that are shared with one or more Amazon
    # Web Services accounts in the same Amazon Macie organization. These
    # buckets aren't shared with Amazon CloudFront OAIs or OACs.
    member internal : ::Int64, "internal"

    # The total number of buckets that aren't shared with other Amazon Web
    # Services accounts, Amazon CloudFront OAIs, or CloudFront OACs.
    member not_shared : ::Int64, "notShared"

    # The total number of buckets that Amazon Macie wasn't able to evaluate
    # shared access settings for. For example, the buckets' permissions
    # settings or a quota prevented Macie from retrieving the requisite
    # data. Macie can't determine whether the buckets are shared with other
    # Amazon Web Services accounts, Amazon CloudFront OAIs, or CloudFront
    # OACs.
    member unknown : ::Int64, "unknown"

    define_shape_methods
  end

  # Provides information about the number of S3 buckets whose bucket
  # policies do or don't require server-side encryption of objects when
  # objects are added to the buckets.
  class BucketCountPolicyAllowsUnencryptedObjectUploads
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of buckets that don't have a bucket policy or have a
    # bucket policy that doesn't require server-side encryption of new
    # objects. If a bucket policy exists, the policy doesn't require
    # PutObject requests to include a valid server-side encryption header:
    # the x-amz-server-side-encryption header with a value of AES256 or
    # aws:kms, or the x-amz-server-side-encryption-customer-algorithm header
    # with a value of AES256.
    member allows_unencrypted_object_uploads : ::Int64, "allowsUnencryptedObjectUploads"

    # The total number of buckets whose bucket policies require server-side
    # encryption of new objects. PutObject requests for these buckets must
    # include a valid server-side encryption header: the
    # x-amz-server-side-encryption header with a value of AES256 or aws:kms,
    # or the x-amz-server-side-encryption-customer-algorithm header with a
    # value of AES256.
    member denies_unencrypted_object_uploads : ::Int64, "deniesUnencryptedObjectUploads"

    # The total number of buckets that Amazon Macie wasn't able to evaluate
    # server-side encryption requirements for. For example, the buckets'
    # permissions settings or a quota prevented Macie from retrieving the
    # requisite data. Macie can't determine whether bucket policies for the
    # buckets require server-side encryption of new objects.
    member unknown : ::Int64, "unknown"

    define_shape_methods
  end

  # Specifies the operator to use in a property-based condition that filters
  # the results of a query for information about S3 buckets.
  class BucketCriteriaAdditionalProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value for the property matches (equals) the specified value. If
    # you specify multiple values, Amazon Macie uses OR logic to join the
    # values.
    member eq : ::Array(::String), "eq"

    # The value for the property is greater than the specified value.
    member gt : ::Int64, "gt"

    # The value for the property is greater than or equal to the specified
    # value.
    member gte : ::Int64, "gte"

    # The value for the property is less than the specified value.
    member lt : ::Int64, "lt"

    # The value for the property is less than or equal to the specified
    # value.
    member lte : ::Int64, "lte"

    # The value for the property doesn't match (doesn't equal) the specified
    # value. If you specify multiple values, Amazon Macie uses OR logic to
    # join the values.
    member neq : ::Array(::String), "neq"

    # The name of the bucket begins with the specified value.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Provides information about the bucket-level permissions settings for an
  # S3 bucket.
  class BucketLevelPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The permissions settings of the access control list (ACL) for the
    # bucket. This value is null if an ACL hasn't been defined for the
    # bucket.
    member access_control_list : AWS::Macie2::AccessControlList, "accessControlList"

    # The block public access settings for the bucket.
    member block_public_access : AWS::Macie2::BlockPublicAccess, "blockPublicAccess"

    # The permissions settings of the bucket policy for the bucket. This
    # value is null if a bucket policy hasn't been defined for the bucket.
    member bucket_policy : AWS::Macie2::BucketPolicy, "bucketPolicy"

    define_shape_methods
  end

  # Provides statistical data and other information about an S3 bucket that
  # Amazon Macie monitors and analyzes for your account. By default, object
  # count and storage size values include data for object parts that are the
  # result of incomplete multipart uploads. For more information, see [How
  # Macie monitors Amazon S3 data
  # security](https://docs.aws.amazon.com/macie/latest/user/monitoring-s3-how-it-works.html)
  # in the *Amazon Macie User Guide*.
  #
  # If an error or issue prevents Macie from retrieving and processing
  # metadata from Amazon S3 for the bucket or the bucket's objects, the
  # value for the versioning property is false and the value for most other
  # properties is null or UNKNOWN. Key exceptions are accountId, bucketArn,
  # bucketCreatedAt, bucketName, lastUpdated, and region. To identify the
  # cause, refer to the errorCode and errorMessage values.
  class BucketMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account that owns
    # the bucket.
    member account_id : ::String, "accountId"

    # Specifies whether the bucket policy for the bucket requires
    # server-side encryption of objects when objects are added to the
    # bucket. Possible values are:
    #
    # - FALSE - The bucket policy requires server-side encryption of new
    #   objects. PutObject requests must include a valid server-side
    #   encryption header.
    # - TRUE - The bucket doesn't have a bucket policy or it has a bucket
    #   policy that doesn't require server-side encryption of new objects.
    #   If a bucket policy exists, it doesn't require PutObject requests to
    #   include a valid server-side encryption header.
    # - UNKNOWN - Amazon Macie can't determine whether the bucket policy
    #   requires server-side encryption of new objects.
    #
    # Valid server-side encryption headers are: x-amz-server-side-encryption
    # with a value of AES256 or aws:kms, and
    # x-amz-server-side-encryption-customer-algorithm with a value of
    # AES256.
    member allows_unencrypted_object_uploads : (AWS::Macie2::AllowsUnencryptedObjectUploads | ::String), "allowsUnencryptedObjectUploads", converter: AWS::Macie2::Converters::AllowsUnencryptedObjectUploads

    # Specifies whether automated sensitive data discovery is currently
    # configured to analyze objects in the bucket. Possible values are:
    # MONITORED, the bucket is included in analyses; and, NOT_MONITORED, the
    # bucket is excluded from analyses. If automated sensitive data
    # discovery is disabled for your account, this value is NOT_MONITORED.
    member automated_discovery_monitoring_status : (AWS::Macie2::AutomatedDiscoveryMonitoringStatus | ::String), "automatedDiscoveryMonitoringStatus", converter: AWS::Macie2::Converters::AutomatedDiscoveryMonitoringStatus

    # The Amazon Resource Name (ARN) of the bucket.
    member bucket_arn : ::String, "bucketArn"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # bucket was created. This value can also indicate when changes such as
    # edits to the bucket's policy were most recently made to the bucket.
    member bucket_created_at : ::Time, "bucketCreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The name of the bucket.
    member bucket_name : ::String, "bucketName"

    # The total number of objects that Amazon Macie can analyze in the
    # bucket. These objects use a supported storage class and have a file
    # name extension for a supported file or storage format.
    member classifiable_object_count : ::Int64, "classifiableObjectCount"

    # The total storage size, in bytes, of the objects that Amazon Macie can
    # analyze in the bucket. These objects use a supported storage class and
    # have a file name extension for a supported file or storage format.
    #
    # If versioning is enabled for the bucket, Macie calculates this value
    # based on the size of the latest version of each applicable object in
    # the bucket. This value doesn't reflect the storage size of all
    # versions of each applicable object in the bucket.
    member classifiable_size_in_bytes : ::Int64, "classifiableSizeInBytes"

    # The code for an error or issue that prevented Amazon Macie from
    # retrieving and processing information about the bucket and the
    # bucket's objects. Possible values are:
    #
    # - ACCESS_DENIED - Macie doesn't have permission to retrieve the
    #   information. For example, the bucket has a restrictive bucket policy
    #   and Amazon S3 denied the request.
    # - BUCKET_COUNT_EXCEEDS_QUOTA - Retrieving and processing the
    #   information would exceed the quota for the number of buckets that
    #   Macie monitors for an account (10,000).
    #
    # If this value is null, Macie was able to retrieve and process the
    # information.
    member error_code : (AWS::Macie2::BucketMetadataErrorCode | ::String), "errorCode", converter: AWS::Macie2::Converters::BucketMetadataErrorCode

    # A brief description of the error or issue (errorCode) that prevented
    # Amazon Macie from retrieving and processing information about the
    # bucket and the bucket's objects. This value is null if Macie was able
    # to retrieve and process the information.
    member error_message : ::String, "errorMessage"

    # Specifies whether any one-time or recurring classification jobs are
    # configured to analyze objects in the bucket, and, if so, the details
    # of the job that ran most recently.
    member job_details : AWS::Macie2::JobDetails, "jobDetails"

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie most recently analyzed objects in the bucket while performing
    # automated sensitive data discovery. This value is null if this
    # analysis hasn't occurred.
    member last_automated_discovery_time : ::Time, "lastAutomatedDiscoveryTime", converter: AWS::JSON::DateTimeStringConverter

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie most recently retrieved bucket or object metadata from Amazon S3
    # for the bucket.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::DateTimeStringConverter

    # The total number of objects in the bucket.
    member object_count : ::Int64, "objectCount"

    # The total number of objects in the bucket, grouped by server-side
    # encryption type. This includes a grouping that reports the total
    # number of objects that aren't encrypted or use client-side encryption.
    member object_count_by_encryption_type : AWS::Macie2::ObjectCountByEncryptionType, "objectCountByEncryptionType"

    # Specifies whether the bucket is publicly accessible due to the
    # combination of permissions settings that apply to the bucket, and
    # provides information about those settings.
    member public_access : AWS::Macie2::BucketPublicAccess, "publicAccess"

    # The Amazon Web Services Region that hosts the bucket.
    member region : ::String, "region"

    # Specifies whether the bucket is configured to replicate one or more
    # objects to buckets for other Amazon Web Services accounts and, if so,
    # which accounts.
    member replication_details : AWS::Macie2::ReplicationDetails, "replicationDetails"

    # The sensitivity score for the bucket, ranging from -1 (classification
    # error) to 100 (sensitive).
    #
    # If automated sensitive data discovery has never been enabled for your
    # account or it's been disabled for your organization or standalone
    # account for more than 30 days, possible values are: 1, the bucket is
    # empty; or, 50, the bucket stores objects but it's been excluded from
    # recent analyses.
    member sensitivity_score : ::Int32, "sensitivityScore"

    # The default server-side encryption settings for the bucket.
    member server_side_encryption : AWS::Macie2::BucketServerSideEncryption, "serverSideEncryption"

    # Specifies whether the bucket is shared with another Amazon Web
    # Services account, an Amazon CloudFront origin access identity (OAI),
    # or a CloudFront origin access control (OAC). Possible values are:
    #
    # - EXTERNAL - The bucket is shared with one or more of the following or
    #   any combination of the following: a CloudFront OAI, a CloudFront
    #   OAC, or an Amazon Web Services account that isn't part of your
    #   Amazon Macie organization.
    # - INTERNAL - The bucket is shared with one or more Amazon Web Services
    #   accounts that are part of your Amazon Macie organization. It isn't
    #   shared with a CloudFront OAI or OAC.
    # - NOT_SHARED - The bucket isn't shared with another Amazon Web
    #   Services account, a CloudFront OAI, or a CloudFront OAC.
    # - UNKNOWN - Amazon Macie wasn't able to evaluate the shared access
    #   settings for the bucket.
    #
    # An *Amazon Macie organization* is a set of Macie accounts that are
    # centrally managed as a group of related accounts through Organizations
    # or by Macie invitation.
    member shared_access : (AWS::Macie2::SharedAccess | ::String), "sharedAccess", converter: AWS::Macie2::Converters::SharedAccess

    # The total storage size, in bytes, of the bucket.
    #
    # If versioning is enabled for the bucket, Amazon Macie calculates this
    # value based on the size of the latest version of each object in the
    # bucket. This value doesn't reflect the storage size of all versions of
    # each object in the bucket.
    member size_in_bytes : ::Int64, "sizeInBytes"

    # The total storage size, in bytes, of the objects that are compressed
    # (.gz, .gzip, .zip) files in the bucket.
    #
    # If versioning is enabled for the bucket, Amazon Macie calculates this
    # value based on the size of the latest version of each applicable
    # object in the bucket. This value doesn't reflect the storage size of
    # all versions of each applicable object in the bucket.
    member size_in_bytes_compressed : ::Int64, "sizeInBytesCompressed"

    # An array that specifies the tags (keys and values) that are associated
    # with the bucket.
    member tags : ::Array(AWS::Macie2::KeyValuePair), "tags"

    # The total number of objects that Amazon Macie can't analyze in the
    # bucket. These objects don't use a supported storage class or don't
    # have a file name extension for a supported file or storage format.
    member unclassifiable_object_count : AWS::Macie2::ObjectLevelStatistics, "unclassifiableObjectCount"

    # The total storage size, in bytes, of the objects that Amazon Macie
    # can't analyze in the bucket. These objects don't use a supported
    # storage class or don't have a file name extension for a supported file
    # or storage format.
    member unclassifiable_object_size_in_bytes : AWS::Macie2::ObjectLevelStatistics, "unclassifiableObjectSizeInBytes"

    # Specifies whether versioning is enabled for the bucket.
    member versioning : ::Bool, "versioning"

    define_shape_methods
  end

  # The code for an error or issue that prevented Amazon Macie from
  # retrieving and processing information about an S3 bucket and the
  # bucket's objects.
  ::AWS::Core.define_aws_enum(::AWS::Macie2::BucketMetadataErrorCode, BucketMetadataErrorCode,
    {AccessDenied, "ACCESS_DENIED", ""},
    {BucketCountExceedsQuota, "BUCKET_COUNT_EXCEEDS_QUOTA", ""},
  )

  # Provides information about the account-level and bucket-level
  # permissions settings for an S3 bucket.
  class BucketPermissionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account-level permissions settings that apply to the bucket.
    member account_level_permissions : AWS::Macie2::AccountLevelPermissions, "accountLevelPermissions"

    # The bucket-level permissions settings for the bucket.
    member bucket_level_permissions : AWS::Macie2::BucketLevelPermissions, "bucketLevelPermissions"

    define_shape_methods
  end

  # Provides information about the permissions settings of the bucket policy
  # for an S3 bucket.
  class BucketPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the bucket policy allows the general public to have
    # read access to the bucket.
    member allows_public_read_access : ::Bool, "allowsPublicReadAccess"

    # Specifies whether the bucket policy allows the general public to have
    # write access to the bucket.
    member allows_public_write_access : ::Bool, "allowsPublicWriteAccess"

    define_shape_methods
  end

  # Provides information about the permissions settings that determine
  # whether an S3 bucket is publicly accessible.
  class BucketPublicAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the bucket is publicly accessible due to the
    # combination of permissions settings that apply to the bucket. Possible
    # values are:
    #
    # - NOT_PUBLIC - The bucket isn't publicly accessible.
    # - PUBLIC - The bucket is publicly accessible.
    # - UNKNOWN - Amazon Macie can't determine whether the bucket is
    #   publicly accessible.
    member effective_permission : (AWS::Macie2::EffectivePermission | ::String), "effectivePermission", converter: AWS::Macie2::Converters::EffectivePermission

    # The account-level and bucket-level permissions settings for the
    # bucket.
    member permission_configuration : AWS::Macie2::BucketPermissionConfiguration, "permissionConfiguration"

    define_shape_methods
  end

  # Provides information about the default server-side encryption settings
  # for an S3 bucket. For detailed information about these settings, see
  # [Setting default server-side encryption behavior for Amazon S3
  # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucket-encryption.html)
  # in the *Amazon Simple Storage Service User Guide*.
  class BucketServerSideEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) or unique identifier (key ID) for the
    # KMS key that's used by default to encrypt objects that are added to
    # the bucket. This value is null if the bucket is configured to use an
    # Amazon S3 managed key to encrypt new objects.
    member kms_master_key_id : ::String, "kmsMasterKeyId"

    # The server-side encryption algorithm that's used by default to encrypt
    # objects that are added to the bucket. Possible values are:
    #
    # - AES256 - New objects use SSE-S3 encryption. They're encrypted with
    #   an Amazon S3 managed key.
    # - aws:kms - New objects use SSE-KMS encryption. They're encrypted with
    #   an KMS key (kmsMasterKeyId), either an Amazon Web Services managed
    #   key or a customer managed key.
    # - aws:kms:dsse - New objects use DSSE-KMS encryption. They're
    #   encrypted with an KMS key (kmsMasterKeyId), either an Amazon Web
    #   Services managed key or a customer managed key.
    # - NONE - The bucket's default encryption settings don't specify
    #   server-side encryption behavior for new objects.
    member type_ : (AWS::Macie2::Type | ::String), "type", converter: AWS::Macie2::Converters::Type

    define_shape_methods
  end

  # Specifies criteria for sorting the results of a query for information
  # about S3 buckets.
  class BucketSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the bucket property to sort the results by. This value can
    # be one of the following properties that Amazon Macie defines as bucket
    # metadata: accountId, bucketName, classifiableObjectCount,
    # classifiableSizeInBytes, objectCount, sensitivityScore, or
    # sizeInBytes.
    member attribute_name : ::String, "attributeName"

    # The sort order to apply to the results, based on the value specified
    # by the attributeName property. Valid values are: ASC, sort the results
    # in ascending order; and, DESC, sort the results in descending order.
    member order_by : (AWS::Macie2::OrderBy | ::String), "orderBy", converter: AWS::Macie2::Converters::OrderBy

    define_shape_methods
  end

  # Provides aggregated statistical data for sensitive data discovery
  # metrics that apply to S3 buckets, grouped by bucket sensitivity score
  # (sensitivityScore). If automated sensitive data discovery is currently
  # disabled for your account, the value for most of these metrics is 0.
  class BucketStatisticsBySensitivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The aggregated statistical data for all buckets that have a
    # sensitivity score of -1.
    member classification_error : AWS::Macie2::SensitivityAggregations, "classificationError"

    # The aggregated statistical data for all buckets that have a
    # sensitivity score of 50.
    member not_classified : AWS::Macie2::SensitivityAggregations, "notClassified"

    # The aggregated statistical data for all buckets that have a
    # sensitivity score of 1-49.
    member not_sensitive : AWS::Macie2::SensitivityAggregations, "notSensitive"

    # The aggregated statistical data for all buckets that have a
    # sensitivity score of 51-100.
    member sensitive : AWS::Macie2::SensitivityAggregations, "sensitive"

    define_shape_methods
  end

  # Specifies the location of an occurrence of sensitive data in a Microsoft
  # Excel workbook, CSV file, or TSV file.
  class Cell
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The location of the cell, as an absolute cell reference, that contains
    # the sensitive data, for example Sheet2!C5 for cell C5 on Sheet2 in a
    # Microsoft Excel workbook. This value is null for CSV and TSV files.
    member cell_reference : ::String, "cellReference"

    # The column number of the column that contains the sensitive data. For
    # a Microsoft Excel workbook, this value correlates to the alphabetical
    # character(s) for a column identifier, for example: 1 for column A, 2
    # for column B, and so on.
    member column : ::Int64, "column"

    # The name of the column that contains the sensitive data, if available.
    member column_name : ::String, "columnName"

    # The row number of the row that contains the sensitive data.
    member row : ::Int64, "row"

    define_shape_methods
  end

  # Provides information about a sensitive data finding and the details of
  # the finding.
  class ClassificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path to the folder or file in Amazon S3 that contains the
    # corresponding sensitive data discovery result for the finding. If a
    # finding applies to a large archive or compressed file, this value is
    # the path to a folder. Otherwise, this value is the path to a file.
    member detailed_results_location : ::String, "detailedResultsLocation"

    # The Amazon Resource Name (ARN) of the classification job that produced
    # the finding. This value is null if the origin of the finding
    # (originType) is AUTOMATED_SENSITIVE_DATA_DISCOVERY.
    member job_arn : ::String, "jobArn"

    # The unique identifier for the classification job that produced the
    # finding. This value is null if the origin of the finding (originType)
    # is AUTOMATED_SENSITIVE_DATA_DISCOVERY.
    member job_id : ::String, "jobId"

    # Specifies how Amazon Macie found the sensitive data that produced the
    # finding. Possible values are: SENSITIVE_DATA_DISCOVERY_JOB, for a
    # classification job; and, AUTOMATED_SENSITIVE_DATA_DISCOVERY, for
    # automated sensitive data discovery.
    member origin_type : (AWS::Macie2::OriginType | ::String), "originType", converter: AWS::Macie2::Converters::OriginType

    # The status and other details of the finding.
    member result : AWS::Macie2::ClassificationResult, "result"

    define_shape_methods
  end

  # Specifies where to store data classification results, and the encryption
  # settings to use when storing results in that location. The location must
  # be an S3 general purpose bucket.
  class ClassificationExportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 bucket to store data classification results in, and the
    # encryption settings to use when storing results in that bucket.
    member s3_destination : AWS::Macie2::S3Destination, "s3Destination"

    define_shape_methods
  end

  # Provides the details of a sensitive data finding, including the types,
  # number of occurrences, and locations of the sensitive data that was
  # detected.
  class ClassificationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether Amazon Macie detected additional occurrences of
    # sensitive data in the S3 object. A finding includes location data for
    # a maximum of 15 occurrences of sensitive data.
    #
    # This value can help you determine whether to investigate additional
    # occurrences of sensitive data in an object. You can do this by
    # referring to the corresponding sensitive data discovery result for the
    # finding (classificationDetails.detailedResultsLocation).
    member additional_occurrences : ::Bool, "additionalOccurrences"

    # The custom data identifiers that detected the sensitive data and the
    # number of occurrences of the data that they detected.
    member custom_data_identifiers : AWS::Macie2::CustomDataIdentifiers, "customDataIdentifiers"

    # The type of content, as a MIME type, that the finding applies to. For
    # example, application/gzip, for a GNU Gzip compressed archive file, or
    # application/pdf, for an Adobe Portable Document Format file.
    member mime_type : ::String, "mimeType"

    # The category, types, and number of occurrences of the sensitive data
    # that produced the finding.
    member sensitive_data : ::Array(AWS::Macie2::SensitiveDataItem), "sensitiveData"

    # The total size, in bytes, of the data that the finding applies to.
    member size_classified : ::Int64, "sizeClassified"

    # The status of the finding.
    member status : AWS::Macie2::ClassificationResultStatus, "status"

    define_shape_methods
  end

  # Provides information about the status of a sensitive data finding.
  class ClassificationResultStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the finding. Possible values are:
    #
    # - COMPLETE - Amazon Macie successfully completed its analysis of the
    #   S3 object that the finding applies to.
    # - PARTIAL - Macie analyzed only a subset of the data in the S3 object
    #   that the finding applies to. For example, the object is an archive
    #   file that contains files in an unsupported format.
    # - SKIPPED - Macie wasn't able to analyze the S3 object that the
    #   finding applies to. For example, the object is a file that uses an
    #   unsupported format.
    member code : ::String, "code"

    # A brief description of the status of the finding. This value is null
    # if the status (code) of the finding is COMPLETE.
    #
    # Amazon Macie uses this value to notify you of any errors, warnings, or
    # considerations that might impact your analysis of the finding and the
    # affected S3 object. Possible values are:
    #
    # - ARCHIVE_CONTAINS_UNPROCESSED_FILES - The object is an archive file
    #   and Macie extracted and analyzed only some or none of the files in
    #   the archive. To determine which files Macie analyzed, if any, refer
    #   to the corresponding sensitive data discovery result for the finding
    #   (classificationDetails.detailedResultsLocation).
    # - ARCHIVE_EXCEEDS_SIZE_LIMIT - The object is an archive file whose
    #   total storage size exceeds the size quota for this type of archive.
    # - ARCHIVE_NESTING_LEVEL_OVER_LIMIT - The object is an archive file
    #   whose nested depth exceeds the quota for the maximum number of
    #   nested levels that Macie analyzes for this type of archive.
    # - ARCHIVE_TOTAL_BYTES_EXTRACTED_OVER_LIMIT - The object is an archive
    #   file that exceeds the quota for the maximum amount of data that
    #   Macie extracts and analyzes for this type of archive.
    # - ARCHIVE_TOTAL_DOCUMENTS_PROCESSED_OVER_LIMIT - The object is an
    #   archive file that contains more than the maximum number of files
    #   that Macie extracts and analyzes for this type of archive.
    # - FILE_EXCEEDS_SIZE_LIMIT - The storage size of the object exceeds the
    #   size quota for this type of file.
    # - INVALID_ENCRYPTION - The object is encrypted using server-side
    #   encryption but Macie isn't allowed to use the key. Macie can't
    #   decrypt and analyze the object.
    # - INVALID_KMS_KEY - The object is encrypted with an KMS key that was
    #   disabled or is being deleted. Macie can't decrypt and analyze the
    #   object.
    # - INVALID_OBJECT_STATE - The object doesn't use a supported Amazon S3
    #   storage class.
    # - JSON_NESTING_LEVEL_OVER_LIMIT - The object contains JSON data and
    #   the nested depth of the data exceeds the quota for the number of
    #   nested levels that Macie analyzes for this type of file.
    # - MALFORMED_FILE - The object is a malformed or corrupted file. An
    #   error occurred when Macie attempted to detect the file's type or
    #   extract data from the file.
    # - MALFORMED_OR_FILE_SIZE_EXCEEDS_LIMIT - The object is a Microsoft
    #   Office file that is malformed or exceeds the size quota for this
    #   type of file. If the file is malformed, an error occurred when Macie
    #   attempted to extract data from the file.
    # - NO_SUCH_BUCKET_AVAILABLE - The object was in a bucket that was
    #   deleted shortly before or when Macie attempted to analyze the
    #   object.
    # - OBJECT_VERSION_MISMATCH - The object was changed while Macie was
    #   analyzing it.
    # - OOXML_UNCOMPRESSED_RATIO_EXCEEDS_LIMIT - The object is an Office
    #   Open XML file whose compression ratio exceeds the compression quota
    #   for this type of file.
    # - OOXML_UNCOMPRESSED_SIZE_EXCEEDS_LIMIT - The object is an Office Open
    #   XML file that exceeds the size quota for this type of file.
    # - PERMISSION_DENIED - Macie isn't allowed to access the object. The
    #   object's permissions settings prevent Macie from analyzing the
    #   object.
    # - SOURCE_OBJECT_NO_LONGER_AVAILABLE - The object was deleted shortly
    #   before or when Macie attempted to analyze it.
    # - TIME_CUT_OFF_REACHED - Macie started analyzing the object but
    #   additional analysis would exceed the time quota for analyzing an
    #   object.
    # - UNABLE_TO_PARSE_FILE - The object is a file that contains structured
    #   data and an error occurred when Macie attempted to parse the data.
    # - UNSUPPORTED_FILE_TYPE_EXCEPTION - The object is a file that uses an
    #   unsupported file or storage format.
    #
    # For information about quotas, supported storage classes, and supported
    # file and storage formats, see
    # [Quotas](https://docs.aws.amazon.com/macie/latest/user/macie-quotas.html)
    # and [Supported storage classes and
    # formats](https://docs.aws.amazon.com/macie/latest/user/discovery-supported-storage.html)
    # in the *Amazon Macie User Guide*.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Provides information about the classification scope for an Amazon Macie
  # account. Macie uses the scope's settings when it performs automated
  # sensitive data discovery for the account.
  class ClassificationScopeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the classification scope.
    member id : ::String, "id"

    # The name of the classification scope:
    # automated-sensitive-data-discovery.
    member name : ::String, "name"

    define_shape_methods
  end

  # Specifies how to apply changes to the S3 bucket exclusion list defined
  # by the classification scope for an Amazon Macie account. Valid values
  # are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::ClassificationScopeUpdateOperation, ClassificationScopeUpdateOperation,
    {Add, "ADD", ""},
    {Replace, "REPLACE", ""},
    {Remove, "REMOVE", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred due to a versioning
  # conflict for a specified resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAllowListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The criteria that specify the text or text pattern to ignore. The
    # criteria can be the location and name of an S3 object that lists
    # specific text to ignore (s3WordsList), or a regular expression (regex)
    # that defines a text pattern to ignore.
    member criteria : AWS::Macie2::AllowListCriteria, "criteria", required: true

    # A custom description of the allow list. The description can contain as
    # many as 512 characters.
    member description : ::String, "description"

    # **Required.**
    # A custom name for the allow list. The name can contain as many as 128
    # characters.
    member name : ::String, "name", required: true

    # A map of key-value pairs that specifies the tags to associate with the
    # allow list.
    #
    # An allow list can have a maximum of 50 tags. Each tag consists of a
    # tag key and an associated tag value. The maximum length of a tag key
    # is 128 characters. The maximum length of a tag value is 256
    # characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAllowListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the allow list.
    member arn : ::String, "arn"

    # The unique identifier for the allow list.
    member id : ::String, "id"

    define_shape_methods
  end

  class CreateClassificationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of unique identifiers, one for each allow list for the job to
    # use when it analyzes data.
    member allow_list_ids : ::Array(::String), "allowListIds"

    # **Required.**
    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken", required: true

    # An array of unique identifiers, one for each custom data identifier
    # for the job to use when it analyzes data. To use only managed data
    # identifiers, don't specify a value for this property and specify a
    # value other than NONE for the managedDataIdentifierSelector property.
    member custom_data_identifier_ids : ::Array(::String), "customDataIdentifierIds"

    # A custom description of the job. The description can contain as many
    # as 200 characters.
    member description : ::String, "description"

    # For a recurring job, specifies whether to analyze all existing,
    # eligible objects immediately after the job is created (true). To
    # analyze only those objects that are created or changed after you
    # create the job and before the job's first scheduled run, set this
    # value to false.
    #
    # If you configure the job to run only once, don't specify a value for
    # this property.
    member initial_run : ::Bool, "initialRun"

    # **Required.**
    # The schedule for running the job. Valid values are:
    #
    # - ONE_TIME - Run the job only once. If you specify this value, don't
    #   specify a value for the scheduleFrequency property.
    # - SCHEDULED - Run the job on a daily, weekly, or monthly basis. If you
    #   specify this value, use the scheduleFrequency property to specify
    #   the recurrence pattern for the job.
    member job_type : (AWS::Macie2::JobType | ::String), "jobType", converter: AWS::Macie2::Converters::JobType, required: true

    # An array of unique identifiers, one for each managed data identifier
    # for the job to include (use) or exclude (not use) when it analyzes
    # data. Inclusion or exclusion depends on the managed data identifier
    # selection type that you specify for the job
    # (managedDataIdentifierSelector).
    #
    # To retrieve a list of valid values for this property, use the
    # ListManagedDataIdentifiers operation.
    member managed_data_identifier_ids : ::Array(::String), "managedDataIdentifierIds"

    # The selection type to apply when determining which managed data
    # identifiers the job uses to analyze data. Valid values are:
    #
    # - ALL - Use all managed data identifiers. If you specify this value,
    #   don't specify any values for the managedDataIdentifierIds property.
    # - EXCLUDE - Use all managed data identifiers except the ones specified
    #   by the managedDataIdentifierIds property.
    # - INCLUDE - Use only the managed data identifiers specified by the
    #   managedDataIdentifierIds property.
    # - NONE - Don't use any managed data identifiers. If you specify this
    #   value, specify at least one value for the customDataIdentifierIds
    #   property and don't specify any values for the
    #   managedDataIdentifierIds property.
    # - RECOMMENDED (default) - Use the recommended set of managed data
    #   identifiers. If you specify this value, don't specify any values for
    #   the managedDataIdentifierIds property.
    #
    # If you don't specify a value for this property, the job uses the
    # recommended set of managed data identifiers.
    #
    # If the job is a recurring job and you specify ALL or EXCLUDE, each job
    # run automatically uses new managed data identifiers that are released.
    # If you don't specify a value for this property or you specify
    # RECOMMENDED for a recurring job, each job run automatically uses all
    # the managed data identifiers that are in the recommended set when the
    # run starts.
    #
    # To learn about individual managed data identifiers or determine which
    # ones are in the recommended set, see [Using managed data
    # identifiers](https://docs.aws.amazon.com/macie/latest/user/managed-data-identifiers.html)
    # or [Recommended managed data
    # identifiers](https://docs.aws.amazon.com/macie/latest/user/discovery-jobs-mdis-recommended.html)
    # in the *Amazon Macie User Guide*.
    member managed_data_identifier_selector : (AWS::Macie2::ManagedDataIdentifierSelector | ::String), "managedDataIdentifierSelector", converter: AWS::Macie2::Converters::ManagedDataIdentifierSelector

    # **Required.**
    # A custom name for the job. The name can contain as many as 500
    # characters.
    member name : ::String, "name", required: true

    # **Required.**
    # The S3 buckets that contain the objects to analyze, and the scope of
    # that analysis.
    member s3_job_definition : AWS::Macie2::S3JobDefinition, "s3JobDefinition", required: true

    # The sampling depth, as a percentage, for the job to apply when
    # processing objects. This value determines the percentage of eligible
    # objects that the job analyzes. If this value is less than 100, Amazon
    # Macie selects the objects to analyze at random, up to the specified
    # percentage, and analyzes all the data in those objects.
    member sampling_percentage : ::Int32, "samplingPercentage"

    # The recurrence pattern for running the job. To run the job only once,
    # don't specify a value for this property and set the value for the
    # jobType property to ONE_TIME.
    member schedule_frequency : AWS::Macie2::JobScheduleFrequency, "scheduleFrequency"

    # A map of key-value pairs that specifies the tags to associate with the
    # job.
    #
    # A job can have a maximum of 50 tags. Each tag consists of a tag key
    # and an associated tag value. The maximum length of a tag key is 128
    # characters. The maximum length of a tag value is 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateClassificationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the job.
    member job_arn : ::String, "jobArn"

    # The unique identifier for the job.
    member job_id : ::String, "jobId"

    define_shape_methods
  end

  class CreateCustomDataIdentifierRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # A custom description of the custom data identifier. The description
    # can contain as many as 512 characters.
    #
    # We strongly recommend that you avoid including any sensitive data in
    # the description of a custom data identifier. Other users of your
    # account might be able to see this description, depending on the
    # actions that they're allowed to perform in Amazon Macie.
    member description : ::String, "description"

    # An array that lists specific character sequences (*ignore words*) to
    # exclude from the results. If the text matched by the regular
    # expression contains any string in this array, Amazon Macie ignores it.
    # The array can contain as many as 10 ignore words. Each ignore word can
    # contain 4-90 UTF-8 characters. Ignore words are case sensitive.
    member ignore_words : ::Array(::String), "ignoreWords"

    # An array that lists specific character sequences (*keywords*), one of
    # which must precede and be within proximity (maximumMatchDistance) of
    # the regular expression to match. The array can contain as many as 50
    # keywords. Each keyword can contain 3-90 UTF-8 characters. Keywords
    # aren't case sensitive.
    member keywords : ::Array(::String), "keywords"

    # The maximum number of characters that can exist between the end of at
    # least one complete character sequence specified by the keywords array
    # and the end of the text that matches the regex pattern. If a complete
    # keyword precedes all the text that matches the pattern and the keyword
    # is within the specified distance, Amazon Macie includes the result.
    # The distance can be 1-300 characters. The default value is 50.
    member maximum_match_distance : ::Int32, "maximumMatchDistance"

    # **Required.**
    # A custom name for the custom data identifier. The name can contain as
    # many as 128 characters.
    #
    # We strongly recommend that you avoid including any sensitive data in
    # the name of a custom data identifier. Other users of your account
    # might be able to see this name, depending on the actions that they're
    # allowed to perform in Amazon Macie.
    member name : ::String, "name", required: true

    # **Required.**
    # The regular expression (*regex*) that defines the pattern to match.
    # The expression can contain as many as 512 characters.
    member regex : ::String, "regex", required: true

    # The severity to assign to findings that the custom data identifier
    # produces, based on the number of occurrences of text that match the
    # custom data identifier's detection criteria. You can specify as many
    # as three SeverityLevel objects in this array, one for each severity:
    # LOW, MEDIUM, or HIGH. If you specify more than one, the occurrences
    # thresholds must be in ascending order by severity, moving from LOW to
    # HIGH. For example, 1 for LOW, 50 for MEDIUM, and 100 for HIGH. If an
    # S3 object contains fewer occurrences than the lowest specified
    # threshold, Amazon Macie doesn't create a finding.
    #
    # If you don't specify any values for this array, Macie creates findings
    # for S3 objects that contain at least one occurrence of text that
    # matches the detection criteria, and Macie assigns the MEDIUM severity
    # to those findings.
    member severity_levels : ::Array(AWS::Macie2::SeverityLevel), "severityLevels"

    # A map of key-value pairs that specifies the tags to associate with the
    # custom data identifier.
    #
    # A custom data identifier can have a maximum of 50 tags. Each tag
    # consists of a tag key and an associated tag value. The maximum length
    # of a tag key is 128 characters. The maximum length of a tag value is
    # 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomDataIdentifierResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the custom data identifier that was created.
    member custom_data_identifier_id : ::String, "customDataIdentifierId"

    define_shape_methods
  end

  class CreateFindingsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to perform on findings that match the filter criteria
    # (findingCriteria). Valid values are: ARCHIVE, suppress (automatically
    # archive) the findings; and, NOOP, don't perform any action on the
    # findings.
    member action : (AWS::Macie2::FindingsFilterAction | ::String), "action", converter: AWS::Macie2::Converters::FindingsFilterAction, required: true

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # A custom description of the filter. The description can contain as
    # many as 512 characters.
    #
    # We strongly recommend that you avoid including any sensitive data in
    # the description of a filter. Other users of your account might be able
    # to see this description, depending on the actions that they're allowed
    # to perform in Amazon Macie.
    member description : ::String, "description"

    # **Required.**
    # The criteria to use to filter findings.
    member finding_criteria : AWS::Macie2::FindingCriteria, "findingCriteria", required: true

    # **Required.**
    # A custom name for the filter. The name must contain at least 3
    # characters and can contain as many as 64 characters.
    #
    # We strongly recommend that you avoid including any sensitive data in
    # the name of a filter. Other users of your account might be able to see
    # this name, depending on the actions that they're allowed to perform in
    # Amazon Macie.
    member name : ::String, "name", required: true

    # The position of the filter in the list of saved filters on the Amazon
    # Macie console. This value also determines the order in which the
    # filter is applied to findings, relative to other filters that are also
    # applied to the findings.
    member position : ::Int32, "position"

    # A map of key-value pairs that specifies the tags to associate with the
    # filter.
    #
    # A findings filter can have a maximum of 50 tags. Each tag consists of
    # a tag key and an associated tag value. The maximum length of a tag key
    # is 128 characters. The maximum length of a tag value is 256
    # characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFindingsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the filter that was created.
    member arn : ::String, "arn"

    # The unique identifier for the filter that was created.
    member id : ::String, "id"

    define_shape_methods
  end

  class CreateInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array that lists Amazon Web Services account IDs, one for each
    # account to send the invitation to.
    member account_ids : ::Array(::String), "accountIds", required: true

    # Specifies whether to send the invitation as an email message. If this
    # value is false, Amazon Macie sends the invitation (as an email
    # message) to the email address that you specified for the recipient's
    # account when you associated the account with your account. The default
    # value is false.
    member disable_email_notification : ::Bool, "disableEmailNotification"

    # Custom text to include in the email message that contains the
    # invitation. The text can contain as many as 80 alphanumeric
    # characters.
    member message : ::String, "message"

    define_shape_methods
  end

  class CreateInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each account whose invitation hasn't been
    # processed. Each object identifies the account and explains why the
    # invitation hasn't been processed for the account.
    member unprocessed_accounts : ::Array(AWS::Macie2::UnprocessedAccount), "unprocessedAccounts"

    define_shape_methods
  end

  class CreateMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details of the account to associate with the administrator
    # account.
    member account : AWS::Macie2::AccountDetail, "account", required: true

    # A map of key-value pairs that specifies the tags to associate with the
    # account in Amazon Macie.
    #
    # An account can have a maximum of 50 tags. Each tag consists of a tag
    # key and an associated tag value. The maximum length of a tag key is
    # 128 characters. The maximum length of a tag value is 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the account that was associated with
    # the administrator account.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateSampleFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of finding types, one for each type of sample finding to
    # create. To create a sample of every type of finding that Amazon Macie
    # supports, don't include this array in your request.
    member finding_types : ::Array((AWS::Macie2::FindingType | ::String)), "findingTypes", converter: ::JSON::ArrayConverter(AWS::Macie2::Converters::FindingType)

    define_shape_methods
  end

  class CreateSampleFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies one or more property- and tag-based conditions that define
  # criteria for including or excluding S3 buckets from a classification
  # job.
  class CriteriaBlockForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of conditions, one for each condition that determines which
    # buckets to include or exclude from the job. If you specify more than
    # one condition, Amazon Macie uses AND logic to join the conditions.
    member and : ::Array(AWS::Macie2::CriteriaForJob), "and"

    define_shape_methods
  end

  # Specifies a property- or tag-based condition that defines criteria for
  # including or excluding S3 buckets from a classification job.
  class CriteriaForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A property-based condition that defines a property, operator, and one
    # or more values for including or excluding buckets from the job.
    member simple_criterion : AWS::Macie2::SimpleCriterionForJob, "simpleCriterion"

    # A tag-based condition that defines an operator and tag keys, tag
    # values, or tag key and value pairs for including or excluding buckets
    # from the job.
    member tag_criterion : AWS::Macie2::TagCriterionForJob, "tagCriterion"

    define_shape_methods
  end

  # Specifies the operator to use in a property-based condition that filters
  # the results of a query for findings. For detailed information and
  # examples of each operator, see [Fundamentals of filtering
  # findings](https://docs.aws.amazon.com/macie/latest/user/findings-filter-basics.html)
  # in the *Amazon Macie User Guide*.
  class CriterionAdditionalProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value for the property matches (equals) the specified value. If
    # you specify multiple values, Macie uses OR logic to join the values.
    member eq : ::Array(::String), "eq"

    # The value for the property exclusively matches (equals an exact match
    # for) all the specified values. If you specify multiple values, Amazon
    # Macie uses AND logic to join the values.
    #
    # You can use this operator with the following properties:
    # customDataIdentifiers.detections.arn,
    # customDataIdentifiers.detections.name,
    # resourcesAffected.s3Bucket.tags.key,
    # resourcesAffected.s3Bucket.tags.value,
    # resourcesAffected.s3Object.tags.key,
    # resourcesAffected.s3Object.tags.value, sensitiveData.category, and
    # sensitiveData.detections.type.
    member eq_exact_match : ::Array(::String), "eqExactMatch"

    # The value for the property is greater than the specified value.
    member gt : ::Int64, "gt"

    # The value for the property is greater than or equal to the specified
    # value.
    member gte : ::Int64, "gte"

    # The value for the property is less than the specified value.
    member lt : ::Int64, "lt"

    # The value for the property is less than or equal to the specified
    # value.
    member lte : ::Int64, "lte"

    # The value for the property doesn't match (doesn't equal) the specified
    # value. If you specify multiple values, Macie uses OR logic to join the
    # values.
    member neq : ::Array(::String), "neq"

    define_shape_methods
  end

  # The type of currency that the data for an Amazon Macie usage metric is
  # reported in. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::Currency, Currency,
    {Usd, "USD", ""},
  )

  # Provides information about a custom data identifier.
  class CustomDataIdentifierSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom data identifier.
    member arn : ::String, "arn"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # custom data identifier was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The custom description of the custom data identifier.
    member description : ::String, "description"

    # The unique identifier for the custom data identifier.
    member id : ::String, "id"

    # The custom name of the custom data identifier.
    member name : ::String, "name"

    define_shape_methods
  end

  # Provides information about custom data identifiers that produced a
  # sensitive data finding, and the number of occurrences of the data that
  # they detected for the finding.
  class CustomDataIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom data identifiers that detected the data, and the number of
    # occurrences of the data that each identifier detected.
    member detections : ::Array(AWS::Macie2::CustomDetection), "detections"

    # The total number of occurrences of the data that was detected by the
    # custom data identifiers and produced the finding.
    member total_count : ::Int64, "totalCount"

    define_shape_methods
  end

  # Provides information about a custom data identifier that produced a
  # sensitive data finding, and the sensitive data that it detected for the
  # finding.
  class CustomDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the custom data identifier.
    member arn : ::String, "arn"

    # The total number of occurrences of the sensitive data that the custom
    # data identifier detected.
    member count : ::Int64, "count"

    # The name of the custom data identifier.
    member name : ::String, "name"

    # The location of 1-15 occurrences of the sensitive data that the custom
    # data identifier detected. A finding includes location data for a
    # maximum of 15 occurrences of sensitive data.
    member occurrences : AWS::Macie2::Occurrences, "occurrences"

    define_shape_methods
  end

  # Specifies that a classification job runs once a day, every day. This is
  # an empty object.
  class DailySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The severity of a finding, ranging from LOW, for least severe, to HIGH,
  # for most severe. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::DataIdentifierSeverity, DataIdentifierSeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # The type of data identifier that detected a specific type of sensitive
  # data in an S3 bucket. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::DataIdentifierType, DataIdentifierType,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Macie2::DayOfWeek, DayOfWeek,
    {Sunday, "SUNDAY", ""},
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
  )

  class DeclineInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array that lists Amazon Web Services account IDs, one for each
    # account that sent an invitation to decline.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class DeclineInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each account whose invitation hasn't been
    # declined. Each object identifies the account and explains why the
    # request hasn't been processed for that account.
    member unprocessed_accounts : ::Array(AWS::Macie2::UnprocessedAccount), "unprocessedAccounts"

    define_shape_methods
  end

  # Provides information about a type of sensitive data that was detected by
  # a managed data identifier and produced a sensitive data finding.
  class DefaultDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of occurrences of the type of sensitive data that was
    # detected.
    member count : ::Int64, "count"

    # The location of 1-15 occurrences of the sensitive data that was
    # detected. A finding includes location data for a maximum of 15
    # occurrences of sensitive data.
    member occurrences : AWS::Macie2::Occurrences, "occurrences"

    # The type of sensitive data that was detected. For example,
    # AWS_CREDENTIALS, PHONE_NUMBER, or ADDRESS.
    member type_ : ::String, "type"

    define_shape_methods
  end

  class DeleteAllowListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # Specifies whether to force deletion of the allow list, even if active
    # classification jobs are configured to use the list.
    #
    # When you try to delete an allow list, Amazon Macie checks for
    # classification jobs that use the list and have a status other than
    # COMPLETE or CANCELLED. By default, Macie rejects your request if any
    # jobs meet these criteria. To skip these checks and delete the list,
    # set this value to true. To delete the list only if no active jobs are
    # configured to use it, set this value to false.
    member ignore_job_checks : ::String, "ignoreJobChecks", ignore_serialize: true, http: {location: :query, wire: "ignoreJobChecks"}

    define_shape_methods
  end

  class DeleteAllowListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCustomDataIdentifierRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteCustomDataIdentifierResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFindingsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteFindingsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array that lists Amazon Web Services account IDs, one for each
    # account that sent an invitation to delete.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class DeleteInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each account whose invitation hasn't been
    # deleted. Each object identifies the account and explains why the
    # request hasn't been processed for that account.
    member unprocessed_accounts : ::Array(AWS::Macie2::UnprocessedAccount), "unprocessedAccounts"

    define_shape_methods
  end

  class DeleteMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeBucketsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria to use to filter the query results.
    member criteria : ::Hash(::String, AWS::Macie2::BucketCriteriaAdditionalProperties), "criteria"

    # The maximum number of items to include in each page of the response.
    # The default value is 50.
    member max_results : ::Int32, "maxResults"

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    # The criteria to use to sort the query results.
    member sort_criteria : AWS::Macie2::BucketSortCriteria, "sortCriteria"

    define_shape_methods
  end

  class DescribeBucketsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each bucket that matches the filter
    # criteria specified in the request.
    member buckets : ::Array(AWS::Macie2::BucketMetadata), "buckets"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeClassificationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the classification job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class DescribeClassificationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of unique identifiers, one for each allow list that the job
    # is configured to use when it analyzes data.
    member allow_list_ids : ::Array(::String), "allowListIds"

    # The token that was provided to ensure the idempotency of the request
    # to create the job.
    member client_token : ::String, "clientToken"

    # The date and time, in UTC and extended ISO 8601 format, when the job
    # was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # An array of unique identifiers, one for each custom data identifier
    # that the job is configured to use when it analyzes data. This value is
    # null if the job is configured to use only managed data identifiers to
    # analyze data.
    member custom_data_identifier_ids : ::Array(::String), "customDataIdentifierIds"

    # The custom description of the job.
    member description : ::String, "description"

    # For a recurring job, specifies whether you configured the job to
    # analyze all existing, eligible objects immediately after the job was
    # created (true). If you configured the job to analyze only those
    # objects that were created or changed after the job was created and
    # before the job's first scheduled run, this value is false. This value
    # is also false for a one-time job.
    member initial_run : ::Bool, "initialRun"

    # The Amazon Resource Name (ARN) of the job.
    member job_arn : ::String, "jobArn"

    # The unique identifier for the job.
    member job_id : ::String, "jobId"

    # The current status of the job. Possible values are:
    #
    # - CANCELLED - You cancelled the job or, if it's a one-time job, you
    #   paused the job and didn't resume it within 30 days.
    # - COMPLETE - For a one-time job, Amazon Macie finished processing the
    #   data specified for the job. This value doesn't apply to recurring
    #   jobs.
    # - IDLE - For a recurring job, the previous scheduled run is complete
    #   and the next scheduled run is pending. This value doesn't apply to
    #   one-time jobs.
    # - PAUSED - Macie started running the job but additional processing
    #   would exceed the monthly sensitive data discovery quota for your
    #   account or one or more member accounts that the job analyzes data
    #   for.
    # - RUNNING - For a one-time job, the job is in progress. For a
    #   recurring job, a scheduled run is in progress.
    # - USER_PAUSED - You paused the job. If you paused the job while it had
    #   a status of RUNNING and you don't resume it within 30 days of
    #   pausing it, the job or job run will expire and be cancelled,
    #   depending on the job's type. To check the expiration date, refer to
    #   the UserPausedDetails.jobExpiresAt property.
    member job_status : (AWS::Macie2::JobStatus | ::String), "jobStatus", converter: AWS::Macie2::Converters::JobStatus

    # The schedule for running the job. Possible values are:
    #
    # - ONE_TIME - The job runs only once.
    # - SCHEDULED - The job runs on a daily, weekly, or monthly basis. The
    #   scheduleFrequency property indicates the recurrence pattern for the
    #   job.
    member job_type : (AWS::Macie2::JobType | ::String), "jobType", converter: AWS::Macie2::Converters::JobType

    # Specifies whether any account- or bucket-level access errors occurred
    # when the job ran. For a recurring job, this value indicates the error
    # status of the job's most recent run.
    member last_run_error_status : AWS::Macie2::LastRunErrorStatus, "lastRunErrorStatus"

    # The date and time, in UTC and extended ISO 8601 format, when the job
    # started. If the job is a recurring job, this value indicates when the
    # most recent run started or, if the job hasn't run yet, when the job
    # was created.
    member last_run_time : ::Time, "lastRunTime", converter: AWS::JSON::DateTimeStringConverter

    # An array of unique identifiers, one for each managed data identifier
    # that the job is explicitly configured to include (use) or exclude (not
    # use) when it analyzes data. Inclusion or exclusion depends on the
    # managed data identifier selection type specified for the job
    # (managedDataIdentifierSelector).
    #
    # This value is null if the job's managed data identifier selection type
    # is ALL, NONE, or RECOMMENDED.
    member managed_data_identifier_ids : ::Array(::String), "managedDataIdentifierIds"

    # The selection type that determines which managed data identifiers the
    # job uses when it analyzes data. Possible values are:
    #
    # - ALL - Use all managed data identifiers.
    # - EXCLUDE - Use all managed data identifiers except the ones specified
    #   by the managedDataIdentifierIds property.
    # - INCLUDE - Use only the managed data identifiers specified by the
    #   managedDataIdentifierIds property.
    # - NONE - Don't use any managed data identifiers. Use only custom data
    #   identifiers (customDataIdentifierIds).
    # - RECOMMENDED (default) - Use the recommended set of managed data
    #   identifiers.
    #
    # If this value is null, the job uses the recommended set of managed
    # data identifiers.
    #
    # If the job is a recurring job and this value is ALL or EXCLUDE, each
    # job run automatically uses new managed data identifiers that are
    # released. If this value is null or RECOMMENDED for a recurring job,
    # each job run uses all the managed data identifiers that are in the
    # recommended set when the run starts.
    #
    # To learn about individual managed data identifiers or determine which
    # ones are in the recommended set, see [Using managed data
    # identifiers](https://docs.aws.amazon.com/macie/latest/user/managed-data-identifiers.html)
    # or [Recommended managed data
    # identifiers](https://docs.aws.amazon.com/macie/latest/user/discovery-jobs-mdis-recommended.html)
    # in the *Amazon Macie User Guide*.
    member managed_data_identifier_selector : (AWS::Macie2::ManagedDataIdentifierSelector | ::String), "managedDataIdentifierSelector", converter: AWS::Macie2::Converters::ManagedDataIdentifierSelector

    # The custom name of the job.
    member name : ::String, "name"

    # The S3 buckets that contain the objects to analyze, and the scope of
    # that analysis.
    member s3_job_definition : AWS::Macie2::S3JobDefinition, "s3JobDefinition"

    # The sampling depth, as a percentage, that determines the percentage of
    # eligible objects that the job analyzes.
    member sampling_percentage : ::Int32, "samplingPercentage"

    # The recurrence pattern for running the job. This value is null if the
    # job is configured to run only once.
    member schedule_frequency : AWS::Macie2::JobScheduleFrequency, "scheduleFrequency"

    # The number of times that the job has run and processing statistics for
    # the job's current run.
    member statistics : AWS::Macie2::Statistics, "statistics"

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the job.
    member tags : ::Hash(::String, ::String), "tags"

    # If the current status of the job is USER_PAUSED, specifies when the
    # job was paused and when the job or job run will expire and be
    # cancelled if it isn't resumed. This value is present only if the value
    # for jobStatus is USER_PAUSED.
    member user_paused_details : AWS::Macie2::UserPausedDetails, "userPausedDetails"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DescribeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether Amazon Macie is enabled automatically for accounts
    # that are added to the organization.
    member auto_enable : ::Bool, "autoEnable"

    # Specifies whether the maximum number of Amazon Macie member accounts
    # are part of the organization.
    member max_account_limit_reached : ::Bool, "maxAccountLimitReached"

    define_shape_methods
  end

  # Specifies 1-10 occurrences of a specific type of sensitive data reported
  # by a finding.
  class DetectedDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An occurrence of the specified type of sensitive data. Each occurrence
    # contains 1-128 characters.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Provides information about a type of sensitive data that Amazon Macie
  # found in an S3 bucket while performing automated sensitive data
  # discovery for an account. The information also specifies the custom or
  # managed data identifier that detected the data. This information is
  # available only if automated sensitive data discovery has been enabled
  # for the account.
  class Detection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the sensitive data was detected by a custom data identifier, the
    # Amazon Resource Name (ARN) of the custom data identifier that detected
    # the data. Otherwise, this value is null.
    member arn : ::String, "arn"

    # The total number of occurrences of the sensitive data.
    member count : ::Int64, "count"

    # The unique identifier for the custom data identifier or managed data
    # identifier that detected the sensitive data. For additional details
    # about a specified managed data identifier, see [Using managed data
    # identifiers](https://docs.aws.amazon.com/macie/latest/user/managed-data-identifiers.html)
    # in the *Amazon Macie User Guide*.
    member id : ::String, "id"

    # The name of the custom data identifier or managed data identifier that
    # detected the sensitive data. For a managed data identifier, this value
    # is the same as the unique identifier (id).
    member name : ::String, "name"

    # Specifies whether occurrences of this type of sensitive data are
    # excluded (true) or included (false) in the bucket's sensitivity score,
    # if the score is calculated by Amazon Macie.
    member suppressed : ::Bool, "suppressed"

    # The type of data identifier that detected the sensitive data. Possible
    # values are: CUSTOM, for a custom data identifier; and, MANAGED, for a
    # managed data identifier.
    member type_ : (AWS::Macie2::DataIdentifierType | ::String), "type", converter: AWS::Macie2::Converters::DataIdentifierType

    define_shape_methods
  end

  class DisableMacieRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DisableMacieResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisableOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the delegated Amazon Macie
    # administrator account.
    member admin_account_id : ::String, "adminAccountId", ignore_serialize: true, required: true, http: {location: :query, wire: "adminAccountId"}

    define_shape_methods
  end

  class DisableOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateFromAdministratorAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DisassociateFromAdministratorAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateFromMasterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DisassociateFromMasterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DisassociateMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides information about the domain name of the device that an entity
  # used to perform an action on an affected resource.
  class DomainDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain.
    member domain_name : ::String, "domainName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Macie2::EffectivePermission, EffectivePermission,
    {Public, "PUBLIC", ""},
    {NotPublic, "NOT_PUBLIC", ""},
    {Unknown, "UNKNOWN", ""},
  )

  class EnableMacieRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # Specifies how often to publish updates to policy findings for the
    # account. This includes publishing updates to Security Hub and Amazon
    # EventBridge (formerly Amazon CloudWatch Events).
    member finding_publishing_frequency : (AWS::Macie2::FindingPublishingFrequency | ::String), "findingPublishingFrequency", converter: AWS::Macie2::Converters::FindingPublishingFrequency

    # Specifies the new status for the account. To enable Amazon Macie and
    # start all Macie activities for the account, set this value to ENABLED.
    member status : (AWS::Macie2::MacieStatus | ::String), "status", converter: AWS::Macie2::Converters::MacieStatus

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class EnableMacieResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class EnableOrganizationAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID for the account to designate as the
    # delegated Amazon Macie administrator account for the organization.
    member admin_account_id : ::String, "adminAccountId", required: true

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class EnableOrganizationAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The server-side encryption algorithm that was used to encrypt an S3
  # object or is used by default to encrypt objects that are added to an S3
  # bucket. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::EncryptionType, EncryptionType,
    {None, "NONE", ""},
    {Aes256, "AES256", ""},
    {AwsKms, "aws:kms", ""},
    {Unknown, "UNKNOWN", ""},
    {AwsKmsDsse, "aws:kms:dsse", ""},
  )

  # The source of an issue or delay. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::ErrorCode, ErrorCode,
    {ClientError, "ClientError", ""},
    {InternalError, "InternalError", ""},
  )

  # Provides information about an identity that performed an action on an
  # affected resource by using temporary security credentials. The
  # credentials were obtained using the GetFederationToken operation of the
  # Security Token Service (STS) API.
  class FederatedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services access key ID that identifies the credentials.
    member access_key_id : ::String, "accessKeyId"

    # The unique identifier for the Amazon Web Services account that owns
    # the entity that was used to get the credentials.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the entity that was used to get the
    # credentials.
    member arn : ::String, "arn"

    # The unique identifier for the entity that was used to get the
    # credentials.
    member principal_id : ::String, "principalId"

    # The details of the session that was created for the credentials,
    # including the entity that issued the session.
    member session_context : AWS::Macie2::SessionContext, "sessionContext"

    define_shape_methods
  end

  # Provides the details of a finding.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account that the
    # finding applies to. This is typically the account that owns the
    # affected resource.
    member account_id : ::String, "accountId"

    # Specifies whether the finding is archived (suppressed).
    member archived : ::Bool, "archived"

    # The category of the finding. Possible values are: CLASSIFICATION, for
    # a sensitive data finding; and, POLICY, for a policy finding.
    member category : (AWS::Macie2::FindingCategory | ::String), "category", converter: AWS::Macie2::Converters::FindingCategory

    # The details of a sensitive data finding. This value is null for a
    # policy finding.
    member classification_details : AWS::Macie2::ClassificationDetails, "classificationDetails"

    # The total number of occurrences of the finding. For sensitive data
    # findings, this value is always 1. All sensitive data findings are
    # considered unique.
    member count : ::Int64, "count"

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie created the finding.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The description of the finding.
    member description : ::String, "description"

    # The unique identifier for the finding. This is a random string that
    # Amazon Macie generates and assigns to a finding when it creates the
    # finding.
    member id : ::String, "id"

    # The Amazon Web Services partition that Amazon Macie created the
    # finding in.
    member partition : ::String, "partition"

    # The details of a policy finding. This value is null for a sensitive
    # data finding.
    member policy_details : AWS::Macie2::PolicyDetails, "policyDetails"

    # The Amazon Web Services Region that Amazon Macie created the finding
    # in.
    member region : ::String, "region"

    # The resources that the finding applies to.
    member resources_affected : AWS::Macie2::ResourcesAffected, "resourcesAffected"

    # Specifies whether the finding is a sample finding. A *sample finding*
    # is a finding that uses example data to demonstrate what a finding
    # might contain.
    member sample : ::Bool, "sample"

    # The version of the schema that was used to define the data structures
    # in the finding.
    member schema_version : ::String, "schemaVersion"

    # The severity level and score for the finding.
    member severity : AWS::Macie2::Severity, "severity"

    # The brief description of the finding.
    member title : ::String, "title"

    # The type of the finding.
    member type_ : (AWS::Macie2::FindingType | ::String), "type", converter: AWS::Macie2::Converters::FindingType

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie last updated the finding. For sensitive data findings, this
    # value is the same as the value for the createdAt property. All
    # sensitive data findings are considered new.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Provides information about an action that occurred for a resource and
  # produced a policy finding.
  class FindingAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of action that occurred for the affected resource. This value
    # is typically AWS_API_CALL, which indicates that an entity invoked an
    # API operation for the resource.
    member action_type : (AWS::Macie2::FindingActionType | ::String), "actionType", converter: AWS::Macie2::Converters::FindingActionType

    # The invocation details of the API operation that an entity invoked for
    # the affected resource, if the value for the actionType property is
    # AWS_API_CALL.
    member api_call_details : AWS::Macie2::ApiCallDetails, "apiCallDetails"

    define_shape_methods
  end

  # The type of action that occurred for the resource and produced the
  # policy finding:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::FindingActionType, FindingActionType,
    {AwsApiCall, "AWS_API_CALL", ""},
  )

  # Provides information about an entity that performed an action that
  # produced a policy finding for a resource.
  class FindingActor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name of the device that the entity used to perform the
    # action on the affected resource.
    member domain_details : AWS::Macie2::DomainDetails, "domainDetails"

    # The IP address and related details about the device that the entity
    # used to perform the action on the affected resource. The details can
    # include information such as the owner and geographic location of the
    # IP address.
    member ip_address_details : AWS::Macie2::IpAddressDetails, "ipAddressDetails"

    # The type and other characteristics of the entity that performed the
    # action on the affected resource. This value is null if the action was
    # performed by an anonymous (unauthenticated) entity.
    member user_identity : AWS::Macie2::UserIdentity, "userIdentity"

    define_shape_methods
  end

  # The category of the finding. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::FindingCategory, FindingCategory,
    {Classification, "CLASSIFICATION", ""},
    {Policy, "POLICY", ""},
  )

  # Specifies, as a map, one or more property-based conditions that filter
  # the results of a query for findings.
  class FindingCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A condition that specifies the property, operator, and one or more
    # values to use to filter the results.
    member criterion : ::Hash(::String, AWS::Macie2::CriterionAdditionalProperties), "criterion"

    define_shape_methods
  end

  # The frequency with which Amazon Macie publishes updates to policy
  # findings for an account. This includes publishing updates to Security
  # Hub and Amazon EventBridge (formerly Amazon CloudWatch Events). For more
  # information, see [Monitoring and processing
  # findings](https://docs.aws.amazon.com/macie/latest/user/findings-monitor.html)
  # in the *Amazon Macie User Guide*. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::FindingPublishingFrequency, FindingPublishingFrequency,
    {FifteenMinutes, "FIFTEEN_MINUTES", ""},
    {OneHour, "ONE_HOUR", ""},
    {SixHours, "SIX_HOURS", ""},
  )

  # The grouping to sort the results by. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::FindingStatisticsSortAttributeName, FindingStatisticsSortAttributeName,
    {GroupKey, "groupKey", ""},
    {Count, "count", ""},
  )

  # Specifies criteria for sorting the results of a query that retrieves
  # aggregated statistical data about findings.
  class FindingStatisticsSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The grouping to sort the results by. Valid values are: count, sort the
    # results by the number of findings in each group of results; and,
    # groupKey, sort the results by the name of each group of results.
    member attribute_name : (AWS::Macie2::FindingStatisticsSortAttributeName | ::String), "attributeName", converter: AWS::Macie2::Converters::FindingStatisticsSortAttributeName

    # The sort order to apply to the results, based on the value for the
    # property specified by the attributeName property. Valid values are:
    # ASC, sort the results in ascending order; and, DESC, sort the results
    # in descending order.
    member order_by : (AWS::Macie2::OrderBy | ::String), "orderBy", converter: AWS::Macie2::Converters::OrderBy

    define_shape_methods
  end

  # The type of finding. For details about each type, see [Types of
  # findings](https://docs.aws.amazon.com/macie/latest/user/findings-types.html)
  # in the *Amazon Macie User Guide*. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::FindingType, FindingType,
    {SensitiveDataS3ObjectMultiple, "SensitiveData:S3Object/Multiple", ""},
    {SensitiveDataS3ObjectFinancial, "SensitiveData:S3Object/Financial", ""},
    {SensitiveDataS3ObjectPersonal, "SensitiveData:S3Object/Personal", ""},
    {SensitiveDataS3ObjectCredentials, "SensitiveData:S3Object/Credentials", ""},
    {SensitiveDataS3ObjectCustomIdentifier, "SensitiveData:S3Object/CustomIdentifier", ""},
    {PolicyIamUserS3BucketPublic, "Policy:IAMUser/S3BucketPublic", ""},
    {PolicyIamUserS3BucketSharedExternally, "Policy:IAMUser/S3BucketSharedExternally", ""},
    {PolicyIamUserS3BucketReplicatedExternally, "Policy:IAMUser/S3BucketReplicatedExternally", ""},
    {PolicyIamUserS3BucketEncryptionDisabled, "Policy:IAMUser/S3BucketEncryptionDisabled", ""},
    {PolicyIamUserS3BlockPublicAccessDisabled, "Policy:IAMUser/S3BlockPublicAccessDisabled", ""},
    {PolicyIamUserS3BucketSharedWithCloudFront, "Policy:IAMUser/S3BucketSharedWithCloudFront", ""},
  )

  # The action to perform on findings that match the filter criteria. To
  # suppress (automatically archive) findings that match the criteria, set
  # this value to ARCHIVE. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::FindingsFilterAction, FindingsFilterAction,
    {Archive, "ARCHIVE", ""},
    {Noop, "NOOP", ""},
  )

  # Provides information about a findings filter.
  class FindingsFilterListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action that's performed on findings that match the filter
    # criteria. Possible values are: ARCHIVE, suppress (automatically
    # archive) the findings; and, NOOP, don't perform any action on the
    # findings.
    member action : (AWS::Macie2::FindingsFilterAction | ::String), "action", converter: AWS::Macie2::Converters::FindingsFilterAction

    # The Amazon Resource Name (ARN) of the filter.
    member arn : ::String, "arn"

    # The unique identifier for the filter.
    member id : ::String, "id"

    # The custom name of the filter.
    member name : ::String, "name"

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the filter.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetAdministratorAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAdministratorAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the administrator account. If
    # the accounts are associated by an Amazon Macie membership invitation,
    # this object also provides details about the invitation that was sent
    # to establish the relationship between the accounts.
    member administrator : AWS::Macie2::Invitation, "administrator"

    define_shape_methods
  end

  class GetAllowListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetAllowListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the allow list.
    member arn : ::String, "arn"

    # The date and time, in UTC and extended ISO 8601 format, when the allow
    # list was created in Amazon Macie.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The criteria that specify the text or text pattern to ignore. The
    # criteria can be the location and name of an S3 object that lists
    # specific text to ignore (s3WordsList), or a regular expression (regex)
    # that defines a text pattern to ignore.
    member criteria : AWS::Macie2::AllowListCriteria, "criteria"

    # The custom description of the allow list.
    member description : ::String, "description"

    # The unique identifier for the allow list.
    member id : ::String, "id"

    # The custom name of the allow list.
    member name : ::String, "name"

    # The current status of the allow list, which indicates whether Amazon
    # Macie can access and use the list's criteria.
    member status : AWS::Macie2::AllowListStatus, "status"

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the allow list.
    member tags : ::Hash(::String, ::String), "tags"

    # The date and time, in UTC and extended ISO 8601 format, when the allow
    # list's settings were most recently changed in Amazon Macie.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetAutomatedDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAutomatedDiscoveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether automated sensitive data discovery is enabled
    # automatically for accounts in the organization. Possible values are:
    # ALL, enable it for all existing accounts and new member accounts; NEW,
    # enable it only for new member accounts; and, NONE, don't enable it for
    # any accounts.
    member auto_enable_organization_members : (AWS::Macie2::AutoEnableMode | ::String), "autoEnableOrganizationMembers", converter: AWS::Macie2::Converters::AutoEnableMode

    # The unique identifier for the classification scope that's used when
    # performing automated sensitive data discovery. The classification
    # scope specifies S3 buckets to exclude from analyses.
    member classification_scope_id : ::String, "classificationScopeId"

    # The date and time, in UTC and extended ISO 8601 format, when automated
    # sensitive data discovery was most recently disabled. This value is
    # null if automated sensitive data discovery is currently enabled.
    member disabled_at : ::Time, "disabledAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time, in UTC and extended ISO 8601 format, when automated
    # sensitive data discovery was initially enabled. This value is null if
    # automated sensitive data discovery has never been enabled.
    member first_enabled_at : ::Time, "firstEnabledAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time, in UTC and extended ISO 8601 format, when the
    # configuration settings or status of automated sensitive data discovery
    # was most recently changed.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the sensitivity inspection template that's
    # used when performing automated sensitive data discovery. The template
    # specifies which allow lists, custom data identifiers, and managed data
    # identifiers to use when analyzing data.
    member sensitivity_inspection_template_id : ::String, "sensitivityInspectionTemplateId"

    # The current status of automated sensitive data discovery for the
    # organization or account. Possible values are: ENABLED, use the
    # specified settings to perform automated sensitive data discovery
    # activities; and, DISABLED, don't perform automated sensitive data
    # discovery activities.
    member status : (AWS::Macie2::AutomatedDiscoveryStatus | ::String), "status", converter: AWS::Macie2::Converters::AutomatedDiscoveryStatus

    define_shape_methods
  end

  class GetBucketStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the Amazon Web Services account.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  class GetBucketStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of buckets.
    member bucket_count : ::Int64, "bucketCount"

    # The total number of buckets that are publicly accessible due to a
    # combination of permissions settings for each bucket.
    member bucket_count_by_effective_permission : AWS::Macie2::BucketCountByEffectivePermission, "bucketCountByEffectivePermission"

    # The total number of buckets whose settings do or don't specify default
    # server-side encryption behavior for objects that are added to the
    # buckets.
    member bucket_count_by_encryption_type : AWS::Macie2::BucketCountByEncryptionType, "bucketCountByEncryptionType"

    # The total number of buckets whose bucket policies do or don't require
    # server-side encryption of objects when objects are added to the
    # buckets.
    member bucket_count_by_object_encryption_requirement : AWS::Macie2::BucketCountPolicyAllowsUnencryptedObjectUploads, "bucketCountByObjectEncryptionRequirement"

    # The total number of buckets that are or aren't shared with other
    # Amazon Web Services accounts, Amazon CloudFront origin access
    # identities (OAIs), or CloudFront origin access controls (OACs).
    member bucket_count_by_shared_access_type : AWS::Macie2::BucketCountBySharedAccessType, "bucketCountBySharedAccessType"

    # The aggregated sensitive data discovery statistics for the buckets. If
    # automated sensitive data discovery is currently disabled for your
    # account, the value for most statistics is 0.
    member bucket_statistics_by_sensitivity : AWS::Macie2::BucketStatisticsBySensitivity, "bucketStatisticsBySensitivity"

    # The total number of objects that Amazon Macie can analyze in the
    # buckets. These objects use a supported storage class and have a file
    # name extension for a supported file or storage format.
    member classifiable_object_count : ::Int64, "classifiableObjectCount"

    # The total storage size, in bytes, of all the objects that Amazon Macie
    # can analyze in the buckets. These objects use a supported storage
    # class and have a file name extension for a supported file or storage
    # format.
    #
    # If versioning is enabled for any of the buckets, this value is based
    # on the size of the latest version of each applicable object in the
    # buckets. This value doesn't reflect the storage size of all versions
    # of all applicable objects in the buckets.
    member classifiable_size_in_bytes : ::Int64, "classifiableSizeInBytes"

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie most recently retrieved bucket or object metadata from Amazon S3
    # for the buckets.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::DateTimeStringConverter

    # The total number of objects in the buckets.
    member object_count : ::Int64, "objectCount"

    # The total storage size, in bytes, of the buckets.
    #
    # If versioning is enabled for any of the buckets, this value is based
    # on the size of the latest version of each object in the buckets. This
    # value doesn't reflect the storage size of all versions of the objects
    # in the buckets.
    member size_in_bytes : ::Int64, "sizeInBytes"

    # The total storage size, in bytes, of the objects that are compressed
    # (.gz, .gzip, .zip) files in the buckets.
    #
    # If versioning is enabled for any of the buckets, this value is based
    # on the size of the latest version of each applicable object in the
    # buckets. This value doesn't reflect the storage size of all versions
    # of the applicable objects in the buckets.
    member size_in_bytes_compressed : ::Int64, "sizeInBytesCompressed"

    # The total number of objects that Amazon Macie can't analyze in the
    # buckets. These objects don't use a supported storage class or don't
    # have a file name extension for a supported file or storage format.
    member unclassifiable_object_count : AWS::Macie2::ObjectLevelStatistics, "unclassifiableObjectCount"

    # The total storage size, in bytes, of the objects that Amazon Macie
    # can't analyze in the buckets. These objects don't use a supported
    # storage class or don't have a file name extension for a supported file
    # or storage format.
    member unclassifiable_object_size_in_bytes : AWS::Macie2::ObjectLevelStatistics, "unclassifiableObjectSizeInBytes"

    define_shape_methods
  end

  class GetClassificationExportConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetClassificationExportConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The location where data classification results are stored, and the
    # encryption settings that are used when storing results in that
    # location.
    member configuration : AWS::Macie2::ClassificationExportConfiguration, "configuration"

    define_shape_methods
  end

  class GetClassificationScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetClassificationScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the classification scope.
    member id : ::String, "id"

    # The name of the classification scope:
    # automated-sensitive-data-discovery.
    member name : ::String, "name"

    # The S3 buckets that are excluded from automated sensitive data
    # discovery.
    member s3 : AWS::Macie2::S3ClassificationScope, "s3"

    define_shape_methods
  end

  class GetCustomDataIdentifierRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetCustomDataIdentifierResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the custom data identifier.
    member arn : ::String, "arn"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # custom data identifier was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Specifies whether the custom data identifier was deleted. If you
    # delete a custom data identifier, Amazon Macie doesn't delete it
    # permanently. Instead, it soft deletes the identifier.
    member deleted : ::Bool, "deleted"

    # The custom description of the custom data identifier.
    member description : ::String, "description"

    # The unique identifier for the custom data identifier.
    member id : ::String, "id"

    # An array that lists specific character sequences (*ignore words*) to
    # exclude from the results. If the text matched by the regular
    # expression contains any string in this array, Amazon Macie ignores it.
    # Ignore words are case sensitive.
    member ignore_words : ::Array(::String), "ignoreWords"

    # An array that lists specific character sequences (*keywords*), one of
    # which must precede and be within proximity (maximumMatchDistance) of
    # the regular expression to match. Keywords aren't case sensitive.
    member keywords : ::Array(::String), "keywords"

    # The maximum number of characters that can exist between the end of at
    # least one complete character sequence specified by the keywords array
    # and the end of the text that matches the regex pattern. If a complete
    # keyword precedes all the text that matches the pattern and the keyword
    # is within the specified distance, Amazon Macie includes the result.
    # Otherwise, Macie excludes the result.
    member maximum_match_distance : ::Int32, "maximumMatchDistance"

    # The custom name of the custom data identifier.
    member name : ::String, "name"

    # The regular expression (*regex*) that defines the pattern to match.
    member regex : ::String, "regex"

    # Specifies the severity that's assigned to findings that the custom
    # data identifier produces, based on the number of occurrences of text
    # that match the custom data identifier's detection criteria. By
    # default, Amazon Macie creates findings for S3 objects that contain at
    # least one occurrence of text that matches the detection criteria, and
    # Macie assigns the MEDIUM severity to those findings.
    member severity_levels : ::Array(AWS::Macie2::SeverityLevel), "severityLevels"

    # A map of key-value pairs that identifies the tags (keys and values)
    # that are associated with the custom data identifier.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetFindingStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria to use to filter the query results.
    member finding_criteria : AWS::Macie2::FindingCriteria, "findingCriteria"

    # **Required.**
    # The finding property to use to group the query results. Valid values
    # are:
    #
    # - classificationDetails.jobId - The unique identifier for the
    #   classification job that produced the finding.
    # - resourcesAffected.s3Bucket.name - The name of the S3 bucket that the
    #   finding applies to.
    # - severity.description - The severity level of the finding, such as
    #   High or Medium.
    # - type - The type of finding, such as Policy:IAMUser/S3BucketPublic
    #   and SensitiveData:S3Object/Personal.
    member group_by : (AWS::Macie2::GroupBy | ::String), "groupBy", converter: AWS::Macie2::Converters::GroupBy, required: true

    # The maximum number of items to include in each page of the response.
    member size : ::Int32, "size"

    # The criteria to use to sort the query results.
    member sort_criteria : AWS::Macie2::FindingStatisticsSortCriteria, "sortCriteria"

    define_shape_methods
  end

  class GetFindingStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each group of findings that matches the
    # filter criteria specified in the request.
    member counts_by_group : ::Array(AWS::Macie2::GroupCount), "countsByGroup"

    define_shape_methods
  end

  class GetFindingsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetFindingsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action that's performed on findings that match the filter criteria
    # (findingCriteria). Possible values are: ARCHIVE, suppress
    # (automatically archive) the findings; and, NOOP, don't perform any
    # action on the findings.
    member action : (AWS::Macie2::FindingsFilterAction | ::String), "action", converter: AWS::Macie2::Converters::FindingsFilterAction

    # The Amazon Resource Name (ARN) of the filter.
    member arn : ::String, "arn"

    # The custom description of the filter.
    member description : ::String, "description"

    # The criteria that's used to filter findings.
    member finding_criteria : AWS::Macie2::FindingCriteria, "findingCriteria"

    # The unique identifier for the filter.
    member id : ::String, "id"

    # The custom name of the filter.
    member name : ::String, "name"

    # The position of the filter in the list of saved filters on the Amazon
    # Macie console. This value also determines the order in which the
    # filter is applied to findings, relative to other filters that are also
    # applied to the findings.
    member position : ::Int32, "position"

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the filter.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetFindingsPublicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetFindingsPublicationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration settings that determine which findings are published
    # to Security Hub.
    member security_hub_configuration : AWS::Macie2::SecurityHubConfiguration, "securityHubConfiguration"

    define_shape_methods
  end

  class GetFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of strings that lists the unique identifiers for the findings
    # to retrieve. You can specify as many as 50 unique identifiers in this
    # array.
    member finding_ids : ::Array(::String), "findingIds", required: true

    # The criteria for sorting the results of the request.
    member sort_criteria : AWS::Macie2::SortCriteria, "sortCriteria"

    define_shape_methods
  end

  class GetFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each finding that matches the criteria
    # specified in the request.
    member findings : ::Array(AWS::Macie2::Finding), "findings"

    define_shape_methods
  end

  class GetInvitationsCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetInvitationsCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of invitations that were received by the account, not
    # including the currently accepted invitation.
    member invitations_count : ::Int64, "invitationsCount"

    define_shape_methods
  end

  class GetMacieSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetMacieSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time, in UTC and extended ISO 8601 format, when the
    # Amazon Macie account was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The frequency with which Amazon Macie publishes updates to policy
    # findings for the account. This includes publishing updates to Security
    # Hub and Amazon EventBridge (formerly Amazon CloudWatch Events).
    member finding_publishing_frequency : (AWS::Macie2::FindingPublishingFrequency | ::String), "findingPublishingFrequency", converter: AWS::Macie2::Converters::FindingPublishingFrequency

    # The Amazon Resource Name (ARN) of the service-linked role that allows
    # Amazon Macie to monitor and analyze data in Amazon Web Services
    # resources for the account.
    member service_role : ::String, "serviceRole"

    # The current status of the Amazon Macie account. Possible values are:
    # PAUSED, the account is enabled but all Macie activities are suspended
    # (paused) for the account; and, ENABLED, the account is enabled and all
    # Macie activities are enabled for the account.
    member status : (AWS::Macie2::MacieStatus | ::String), "status", converter: AWS::Macie2::Converters::MacieStatus

    # The date and time, in UTC and extended ISO 8601 format, of the most
    # recent change to the status or configuration settings for the Amazon
    # Macie account.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetMasterAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetMasterAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Deprecated) The Amazon Web Services account ID for the administrator
    # account. If the accounts are associated by a Macie membership
    # invitation, this object also provides details about the invitation
    # that was sent to establish the relationship between the accounts.
    member master : AWS::Macie2::Invitation, "master"

    define_shape_methods
  end

  class GetMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account.
    member account_id : ::String, "accountId"

    # The Amazon Web Services account ID for the administrator account.
    member administrator_account_id : ::String, "administratorAccountId"

    # The Amazon Resource Name (ARN) of the account.
    member arn : ::String, "arn"

    # The email address for the account. This value is null if the account
    # is associated with the administrator account through Organizations.
    member email : ::String, "email"

    # The date and time, in UTC and extended ISO 8601 format, when an Amazon
    # Macie membership invitation was last sent to the account. This value
    # is null if a Macie membership invitation hasn't been sent to the
    # account.
    member invited_at : ::Time, "invitedAt", converter: AWS::JSON::DateTimeStringConverter

    # (Deprecated) The Amazon Web Services account ID for the administrator
    # account. This property has been replaced by the administratorAccountId
    # property and is retained only for backward compatibility.
    member master_account_id : ::String, "masterAccountId"

    # The current status of the relationship between the account and the
    # administrator account.
    member relationship_status : (AWS::Macie2::RelationshipStatus | ::String), "relationshipStatus", converter: AWS::Macie2::Converters::RelationshipStatus

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the account in Amazon Macie.
    member tags : ::Hash(::String, ::String), "tags"

    # The date and time, in UTC and extended ISO 8601 format, of the most
    # recent change to the status of the relationship between the account
    # and the administrator account.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetResourceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that the request
    # applies to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class GetResourceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie most recently recalculated sensitive data discovery statistics
    # and details for the bucket. If the bucket's sensitivity score is
    # calculated automatically, this includes the score.
    member profile_updated_at : ::Time, "profileUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The current sensitivity score for the bucket, ranging from -1
    # (classification error) to 100 (sensitive). By default, this score is
    # calculated automatically based on the amount of data that Amazon Macie
    # has analyzed in the bucket and the amount of sensitive data that Macie
    # has found in the bucket.
    member sensitivity_score : ::Int32, "sensitivityScore"

    # Specifies whether the bucket's current sensitivity score was set
    # manually. If this value is true, the score was manually changed to
    # 100. If this value is false, the score was calculated automatically by
    # Amazon Macie.
    member sensitivity_score_overridden : ::Bool, "sensitivityScoreOverridden"

    # The sensitive data discovery statistics for the bucket. The statistics
    # capture the results of automated sensitive data discovery activities
    # that Amazon Macie has performed for the bucket.
    member statistics : AWS::Macie2::ResourceStatistics, "statistics"

    define_shape_methods
  end

  class GetRevealConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetRevealConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The KMS key that's used to encrypt the sensitive data, and the status
    # of the configuration for the Amazon Macie account.
    member configuration : AWS::Macie2::RevealConfiguration, "configuration"

    # The access method and settings that are used to retrieve the sensitive
    # data.
    member retrieval_configuration : AWS::Macie2::RetrievalConfiguration, "retrievalConfiguration"

    define_shape_methods
  end

  class GetSensitiveDataOccurrencesAvailabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the finding.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :label, wire: "findingId"}

    define_shape_methods
  end

  class GetSensitiveDataOccurrencesAvailabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether occurrences of sensitive data can be retrieved for
    # the finding. Possible values are: AVAILABLE, the sensitive data can be
    # retrieved; and, UNAVAILABLE, the sensitive data can't be retrieved. If
    # this value is UNAVAILABLE, the reasons array indicates why the data
    # can't be retrieved.
    member code : (AWS::Macie2::AvailabilityCode | ::String), "code", converter: AWS::Macie2::Converters::AvailabilityCode

    # Specifies why occurrences of sensitive data can't be retrieved for the
    # finding. Possible values are:
    #
    # - ACCOUNT_NOT_IN_ORGANIZATION - The affected account isn't currently
    #   part of your organization. Or the account is part of your
    #   organization but Macie isn't currently enabled for the account.
    #   You're not allowed to access the affected S3 object by using Macie.
    # - INVALID_CLASSIFICATION_RESULT - There isn't a corresponding
    #   sensitive data discovery result for the finding. Or the
    #   corresponding sensitive data discovery result isn't available in the
    #   current Amazon Web Services Region, is malformed or corrupted, or
    #   uses an unsupported storage format. Macie can't verify the location
    #   of the sensitive data to retrieve.
    # - INVALID_RESULT_SIGNATURE - The corresponding sensitive data
    #   discovery result is stored in an S3 object that wasn't signed by
    #   Macie. Macie can't verify the integrity and authenticity of the
    #   sensitive data discovery result. Therefore, Macie can't verify the
    #   location of the sensitive data to retrieve.
    # - MEMBER_ROLE_TOO_PERMISSIVE - The trust or permissions policy for the
    #   IAM role in the affected member account doesn't meet Macie
    #   requirements for restricting access to the role. Or the role's trust
    #   policy doesn't specify the correct external ID for your
    #   organization. Macie can't assume the role to retrieve the sensitive
    #   data.
    # - MISSING_GET_MEMBER_PERMISSION - You're not allowed to retrieve
    #   information about the association between your account and the
    #   affected account. Macie can't determine whether you’re allowed to
    #   access the affected S3 object as the delegated Macie administrator
    #   for the affected account.
    # - OBJECT_EXCEEDS_SIZE_QUOTA - The storage size of the affected S3
    #   object exceeds the size quota for retrieving occurrences of
    #   sensitive data from this type of file.
    # - OBJECT_UNAVAILABLE - The affected S3 object isn't available. The
    #   object was renamed, moved, deleted, or changed after Macie created
    #   the finding. Or the object is encrypted with an KMS key that isn’t
    #   available. For example, the key is disabled, is scheduled for
    #   deletion, or was deleted.
    # - RESULT_NOT_SIGNED - The corresponding sensitive data discovery
    #   result is stored in an S3 object that hasn't been signed. Macie
    #   can't verify the integrity and authenticity of the sensitive data
    #   discovery result. Therefore, Macie can't verify the location of the
    #   sensitive data to retrieve.
    # - ROLE_TOO_PERMISSIVE - Your account is configured to retrieve
    #   occurrences of sensitive data by using an IAM role whose trust or
    #   permissions policy doesn't meet Macie requirements for restricting
    #   access to the role. Macie can’t assume the role to retrieve the
    #   sensitive data.
    # - UNSUPPORTED_FINDING_TYPE - The specified finding isn't a sensitive
    #   data finding.
    # - UNSUPPORTED_OBJECT_TYPE - The affected S3 object uses a file or
    #   storage format that Macie doesn't support for retrieving occurrences
    #   of sensitive data.
    #
    # This value is null if sensitive data can be retrieved for the finding.
    member reasons : ::Array((AWS::Macie2::UnavailabilityReasonCode | ::String)), "reasons", converter: ::JSON::ArrayConverter(AWS::Macie2::Converters::UnavailabilityReasonCode)

    define_shape_methods
  end

  class GetSensitiveDataOccurrencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the finding.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :label, wire: "findingId"}

    define_shape_methods
  end

  class GetSensitiveDataOccurrencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If an error occurred when Amazon Macie attempted to retrieve
    # occurrences of sensitive data reported by the finding, a description
    # of the error that occurred. This value is null if the status (status)
    # of the request is PROCESSING or SUCCESS.
    member error : ::String, "error"

    # A map that specifies 1-100 types of sensitive data reported by the
    # finding and, for each type, 1-10 occurrences of sensitive data.
    member sensitive_data_occurrences : ::Hash(::String, ::Array(AWS::Macie2::DetectedDataDetails)), "sensitiveDataOccurrences"

    # The status of the request to retrieve occurrences of sensitive data
    # reported by the finding. Possible values are:
    #
    # - ERROR - An error occurred when Amazon Macie attempted to locate,
    #   retrieve, or encrypt the sensitive data. The error value indicates
    #   the nature of the error that occurred.
    # - PROCESSING - Macie is processing the request.
    # - SUCCESS - Macie successfully located, retrieved, and encrypted the
    #   sensitive data.
    member status : (AWS::Macie2::RevealRequestStatus | ::String), "status", converter: AWS::Macie2::Converters::RevealRequestStatus

    define_shape_methods
  end

  class GetSensitivityInspectionTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetSensitivityInspectionTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom description of the template.
    member description : ::String, "description"

    # The managed data identifiers that are explicitly excluded (not used)
    # when performing automated sensitive data discovery.
    member excludes : AWS::Macie2::SensitivityInspectionTemplateExcludes, "excludes"

    # The allow lists, custom data identifiers, and managed data identifiers
    # that are explicitly included (used) when performing automated
    # sensitive data discovery.
    member includes : AWS::Macie2::SensitivityInspectionTemplateIncludes, "includes"

    # The name of the template: automated-sensitive-data-discovery.
    member name : ::String, "name"

    # The unique identifier for the template.
    member sensitivity_inspection_template_id : ::String, "sensitivityInspectionTemplateId"

    define_shape_methods
  end

  class GetUsageStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of objects, one for each condition to use to filter the query
    # results. If you specify more than one condition, Amazon Macie uses an
    # AND operator to join the conditions.
    member filter_by : ::Array(AWS::Macie2::UsageStatisticsFilter), "filterBy"

    # The maximum number of items to include in each page of the response.
    member max_results : ::Int32, "maxResults"

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    # The criteria to use to sort the query results.
    member sort_by : AWS::Macie2::UsageStatisticsSortBy, "sortBy"

    # The inclusive time period to query usage data for. Valid values are:
    # MONTH_TO_DATE, for the current calendar month to date; and,
    # PAST_30_DAYS, for the preceding 30 days. If you don't specify a value,
    # Amazon Macie provides usage data for the preceding 30 days.
    member time_range : (AWS::Macie2::TimeRange | ::String), "timeRange", converter: AWS::Macie2::Converters::TimeRange

    define_shape_methods
  end

  class GetUsageStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    # An array of objects that contains the results of the query. Each
    # object contains the data for an account that matches the filter
    # criteria specified in the request.
    member records : ::Array(AWS::Macie2::UsageRecord), "records"

    # The inclusive time period that the usage data applies to. Possible
    # values are: MONTH_TO_DATE, for the current calendar month to date;
    # and, PAST_30_DAYS, for the preceding 30 days.
    member time_range : (AWS::Macie2::TimeRange | ::String), "timeRange", converter: AWS::Macie2::Converters::TimeRange

    define_shape_methods
  end

  class GetUsageTotalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The inclusive time period to retrieve the data for. Valid values are:
    # MONTH_TO_DATE, for the current calendar month to date; and,
    # PAST_30_DAYS, for the preceding 30 days. If you don't specify a value
    # for this parameter, Amazon Macie provides aggregated usage data for
    # the preceding 30 days.
    member time_range : ::String, "timeRange", ignore_serialize: true, http: {location: :query, wire: "timeRange"}

    define_shape_methods
  end

  class GetUsageTotalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inclusive time period that the usage data applies to. Possible
    # values are: MONTH_TO_DATE, for the current calendar month to date;
    # and, PAST_30_DAYS, for the preceding 30 days.
    member time_range : (AWS::Macie2::TimeRange | ::String), "timeRange", converter: AWS::Macie2::Converters::TimeRange

    # An array of objects that contains the results of the query. Each
    # object contains the data for a specific usage metric.
    member usage_totals : ::Array(AWS::Macie2::UsageTotal), "usageTotals"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Macie2::GroupBy, GroupBy,
    {ResourcesAffectedS3BucketName, "resourcesAffected.s3Bucket.name", ""},
    {Type, "type", ""},
    {ClassificationDetailsJobId, "classificationDetails.jobId", ""},
    {SeverityDescription, "severity.description", ""},
  )

  # Provides a group of results for a query that retrieved aggregated
  # statistical data about findings.
  class GroupCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of findings in the group of query results.
    member count : ::Int64, "count"

    # The name of the property that defines the group in the query results,
    # as specified by the groupBy property in the query request.
    member group_key : ::String, "groupKey"

    define_shape_methods
  end

  # Provides information about an Identity and Access Management (IAM) user
  # who performed an action on an affected resource.
  class IamUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account that's
    # associated with the IAM user who performed the action.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the principal that performed the
    # action. The last section of the ARN contains the name of the user who
    # performed the action.
    member arn : ::String, "arn"

    # The unique identifier for the IAM user who performed the action.
    member principal_id : ::String, "principalId"

    # The username of the IAM user who performed the action.
    member user_name : ::String, "userName"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred due to an unknown
  # internal server error, exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about an Amazon Macie membership invitation.
  class Invitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account that sent the
    # invitation.
    member account_id : ::String, "accountId"

    # The unique identifier for the invitation.
    member invitation_id : ::String, "invitationId"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # invitation was sent.
    member invited_at : ::Time, "invitedAt", converter: AWS::JSON::DateTimeStringConverter

    # The status of the relationship between the account that sent the
    # invitation and the account that received the invitation.
    member relationship_status : (AWS::Macie2::RelationshipStatus | ::String), "relationshipStatus", converter: AWS::Macie2::Converters::RelationshipStatus

    define_shape_methods
  end

  # Provides information about the IP address of the device that an entity
  # used to perform an action on an affected resource.
  class IpAddressDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Internet Protocol version 4 (IPv4) address of the device.
    member ip_address_v4 : ::String, "ipAddressV4"

    # The city that the IP address originated from.
    member ip_city : AWS::Macie2::IpCity, "ipCity"

    # The country that the IP address originated from.
    member ip_country : AWS::Macie2::IpCountry, "ipCountry"

    # The geographic coordinates of the location that the IP address
    # originated from.
    member ip_geo_location : AWS::Macie2::IpGeoLocation, "ipGeoLocation"

    # The registered owner of the IP address.
    member ip_owner : AWS::Macie2::IpOwner, "ipOwner"

    define_shape_methods
  end

  # Provides information about the city that an IP address originated from.
  class IpCity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the city.
    member name : ::String, "name"

    define_shape_methods
  end

  # Provides information about the country that an IP address originated
  # from.
  class IpCountry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # that the IP address originated from. For example, US for the United
    # States.
    member code : ::String, "code"

    # The name of the country that the IP address originated from.
    member name : ::String, "name"

    define_shape_methods
  end

  # Provides geographic coordinates that indicate where a specified IP
  # address originated from.
  class IpGeoLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The latitude coordinate of the location, rounded to four decimal
    # places.
    member lat : ::Float64, "lat", converter: AWS::JSON::Float64Converter

    # The longitude coordinate of the location, rounded to four decimal
    # places.
    member lon : ::Float64, "lon", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides information about the registered owner of an IP address.
  class IpOwner
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The autonomous system number (ASN) for the autonomous system that
    # included the IP address.
    member asn : ::String, "asn"

    # The organization identifier that's associated with the autonomous
    # system number (ASN) for the autonomous system that included the IP
    # address.
    member asn_org : ::String, "asnOrg"

    # The name of the internet service provider (ISP) that owned the IP
    # address.
    member isp : ::String, "isp"

    # The name of the organization that owned the IP address.
    member org : ::String, "org"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Macie2::IsDefinedInJob, IsDefinedInJob,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Macie2::IsMonitoredByJob, IsMonitoredByJob,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The operator to use in a condition. Depending on the type of condition,
  # possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::JobComparator, JobComparator,
    {Eq, "EQ", ""},
    {Gt, "GT", ""},
    {Gte, "GTE", ""},
    {Lt, "LT", ""},
    {Lte, "LTE", ""},
    {Ne, "NE", ""},
    {Contains, "CONTAINS", ""},
    {StartsWith, "STARTS_WITH", ""},
  )

  # Specifies whether any one-time or recurring classification jobs are
  # configured to analyze objects in an S3 bucket, and, if so, the details
  # of the job that ran most recently.
  class JobDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether any one-time or recurring jobs are configured to
    # analyze objects in the bucket. Possible values are:
    #
    # - TRUE - The bucket is explicitly included in the bucket definition
    #   (S3BucketDefinitionForJob) for one or more jobs and at least one of
    #   those jobs has a status other than CANCELLED. Or the bucket matched
    #   the bucket criteria (S3BucketCriteriaForJob) for at least one job
    #   that previously ran.
    # - FALSE - The bucket isn't explicitly included in the bucket
    #   definition (S3BucketDefinitionForJob) for any jobs, all the jobs
    #   that explicitly include the bucket in their bucket definitions have
    #   a status of CANCELLED, or the bucket didn't match the bucket
    #   criteria (S3BucketCriteriaForJob) for any jobs that previously ran.
    # - UNKNOWN - An exception occurred when Amazon Macie attempted to
    #   retrieve job data for the bucket.
    member is_defined_in_job : (AWS::Macie2::IsDefinedInJob | ::String), "isDefinedInJob", converter: AWS::Macie2::Converters::IsDefinedInJob

    # Specifies whether any recurring jobs are configured to analyze objects
    # in the bucket. Possible values are:
    #
    # - TRUE - The bucket is explicitly included in the bucket definition
    #   (S3BucketDefinitionForJob) for one or more recurring jobs or the
    #   bucket matches the bucket criteria (S3BucketCriteriaForJob) for one
    #   or more recurring jobs. At least one of those jobs has a status
    #   other than CANCELLED.
    # - FALSE - The bucket isn't explicitly included in the bucket
    #   definition (S3BucketDefinitionForJob) for any recurring jobs, the
    #   bucket doesn't match the bucket criteria (S3BucketCriteriaForJob)
    #   for any recurring jobs, or all the recurring jobs that are
    #   configured to analyze data in the bucket have a status of CANCELLED.
    # - UNKNOWN - An exception occurred when Amazon Macie attempted to
    #   retrieve job data for the bucket.
    member is_monitored_by_job : (AWS::Macie2::IsMonitoredByJob | ::String), "isMonitoredByJob", converter: AWS::Macie2::Converters::IsMonitoredByJob

    # The unique identifier for the job that ran most recently and is
    # configured to analyze objects in the bucket, either the latest run of
    # a recurring job or the only run of a one-time job.
    #
    # This value is typically null if the value for the isDefinedInJob
    # property is FALSE or UNKNOWN.
    member last_job_id : ::String, "lastJobId"

    # The date and time, in UTC and extended ISO 8601 format, when the job
    # (lastJobId) started. If the job is a recurring job, this value
    # indicates when the most recent run started.
    #
    # This value is typically null if the value for the isDefinedInJob
    # property is FALSE or UNKNOWN.
    member last_job_run_time : ::Time, "lastJobRunTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Specifies the recurrence pattern for running a classification job.
  class JobScheduleFrequency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies a daily recurrence pattern for running the job.
    member daily_schedule : AWS::Macie2::DailySchedule, "dailySchedule"

    # Specifies a monthly recurrence pattern for running the job.
    member monthly_schedule : AWS::Macie2::MonthlySchedule, "monthlySchedule"

    # Specifies a weekly recurrence pattern for running the job.
    member weekly_schedule : AWS::Macie2::WeeklySchedule, "weeklySchedule"

    define_shape_methods
  end

  # Specifies a property- or tag-based condition that defines criteria for
  # including or excluding S3 objects from a classification job. A
  # JobScopeTerm object can contain only one simpleScopeTerm object or one
  # tagScopeTerm object.
  class JobScopeTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A property-based condition that defines a property, operator, and one
    # or more values for including or excluding objects from the job.
    member simple_scope_term : AWS::Macie2::SimpleScopeTerm, "simpleScopeTerm"

    # A tag-based condition that defines the operator and tag keys or tag
    # key and value pairs for including or excluding objects from the job.
    member tag_scope_term : AWS::Macie2::TagScopeTerm, "tagScopeTerm"

    define_shape_methods
  end

  # Specifies one or more property- and tag-based conditions that define
  # criteria for including or excluding S3 objects from a classification
  # job.
  class JobScopingBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of conditions, one for each property- or tag-based condition
    # that determines which objects to include or exclude from the job. If
    # you specify more than one condition, Amazon Macie uses AND logic to
    # join the conditions.
    member and : ::Array(AWS::Macie2::JobScopeTerm), "and"

    define_shape_methods
  end

  # The status of a classification job. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::JobStatus, JobStatus,
    {Running, "RUNNING", ""},
    {Paused, "PAUSED", ""},
    {Cancelled, "CANCELLED", ""},
    {Complete, "COMPLETE", ""},
    {Idle, "IDLE", ""},
    {UserPaused, "USER_PAUSED", ""},
  )

  # Provides information about a classification job, including the current
  # status of the job.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The property- and tag-based conditions that determine which S3 buckets
    # are included or excluded from the job's analysis. Each time the job
    # runs, the job uses these criteria to determine which buckets to
    # analyze. A job's definition can contain a bucketCriteria object or a
    # bucketDefinitions array, not both.
    member bucket_criteria : AWS::Macie2::S3BucketCriteriaForJob, "bucketCriteria"

    # An array of objects, one for each Amazon Web Services account that
    # owns specific S3 buckets for the job to analyze. Each object specifies
    # the account ID for an account and one or more buckets to analyze for
    # that account. A job's definition can contain a bucketDefinitions array
    # or a bucketCriteria object, not both.
    member bucket_definitions : ::Array(AWS::Macie2::S3BucketDefinitionForJob), "bucketDefinitions"

    # The date and time, in UTC and extended ISO 8601 format, when the job
    # was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the job.
    member job_id : ::String, "jobId"

    # The current status of the job. Possible values are:
    #
    # - CANCELLED - You cancelled the job or, if it's a one-time job, you
    #   paused the job and didn't resume it within 30 days.
    # - COMPLETE - For a one-time job, Amazon Macie finished processing the
    #   data specified for the job. This value doesn't apply to recurring
    #   jobs.
    # - IDLE - For a recurring job, the previous scheduled run is complete
    #   and the next scheduled run is pending. This value doesn't apply to
    #   one-time jobs.
    # - PAUSED - Macie started running the job but additional processing
    #   would exceed the monthly sensitive data discovery quota for your
    #   account or one or more member accounts that the job analyzes data
    #   for.
    # - RUNNING - For a one-time job, the job is in progress. For a
    #   recurring job, a scheduled run is in progress.
    # - USER_PAUSED - You paused the job. If you paused the job while it had
    #   a status of RUNNING and you don't resume it within 30 days of
    #   pausing it, the job or job run will expire and be cancelled,
    #   depending on the job's type. To check the expiration date, refer to
    #   the UserPausedDetails.jobExpiresAt property.
    member job_status : (AWS::Macie2::JobStatus | ::String), "jobStatus", converter: AWS::Macie2::Converters::JobStatus

    # The schedule for running the job. Possible values are:
    #
    # - ONE_TIME - The job runs only once.
    # - SCHEDULED - The job runs on a daily, weekly, or monthly basis.
    member job_type : (AWS::Macie2::JobType | ::String), "jobType", converter: AWS::Macie2::Converters::JobType

    # Specifies whether any account- or bucket-level access errors occurred
    # when the job ran. For a recurring job, this value indicates the error
    # status of the job's most recent run.
    member last_run_error_status : AWS::Macie2::LastRunErrorStatus, "lastRunErrorStatus"

    # The custom name of the job.
    member name : ::String, "name"

    # If the current status of the job is USER_PAUSED, specifies when the
    # job was paused and when the job or job run will expire and be
    # cancelled if it isn't resumed. This value is present only if the value
    # for jobStatus is USER_PAUSED.
    member user_paused_details : AWS::Macie2::UserPausedDetails, "userPausedDetails"

    define_shape_methods
  end

  # The schedule for running a classification job. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::JobType, JobType,
    {OneTime, "ONE_TIME", ""},
    {Scheduled, "SCHEDULED", ""},
  )

  # Provides information about the tags that are associated with an S3
  # bucket or object. Each tag consists of a required tag key and an
  # associated tag value.
  class KeyValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One part of a key-value pair that comprises a tag. A tag key is a
    # general label that acts as a category for more specific tag values.
    member key : ::String, "key"

    # One part of a key-value pair that comprises a tag. A tag value acts as
    # a descriptor for a tag key. A tag value can be an empty string.
    member value : ::String, "value"

    define_shape_methods
  end

  # Specifies whether any account- or bucket-level access errors occurred
  # when a classification job ran. For information about using logging data
  # to investigate these errors, see [Monitoring sensitive data discovery
  # jobs](https://docs.aws.amazon.com/macie/latest/user/discovery-jobs-monitor-cw-logs.html)
  # in the *Amazon Macie User Guide*.
  class LastRunErrorStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether any account- or bucket-level access errors occurred
    # when the job ran. For a recurring job, this value indicates the error
    # status of the job's most recent run. Possible values are:
    #
    # - ERROR - One or more errors occurred. Amazon Macie didn't process all
    #   the data specified for the job.
    # - NONE - No errors occurred. Macie processed all the data specified
    #   for the job.
    member code : (AWS::Macie2::LastRunErrorStatusCode | ::String), "code", converter: AWS::Macie2::Converters::LastRunErrorStatusCode

    define_shape_methods
  end

  # Specifies whether any account- or bucket-level access errors occurred
  # during the run of a one-time classification job or the most recent run
  # of a recurring classification job. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::LastRunErrorStatusCode, LastRunErrorStatusCode,
    {None, "NONE", ""},
    {Error, "ERROR", ""},
  )

  class ListAllowListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAllowListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each allow list.
    member allow_lists : ::Array(AWS::Macie2::AllowListSummary), "allowLists"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomatedDiscoveryAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services account ID for each account, for as many as 50
    # accounts. To retrieve the status for multiple accounts, append the
    # accountIds parameter and argument for each account, separated by an
    # ampersand (&). To retrieve the status for all the accounts in an
    # organization, omit this parameter.
    member account_ids : ::Array(::String), "accountIds", ignore_serialize: true, http: {location: :query, wire: "accountIds", list: true}

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAutomatedDiscoveryAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each account specified in the request.
    # Each object specifies the Amazon Web Services account ID for an
    # account and the current status of automated sensitive data discovery
    # for that account.
    member items : ::Array(AWS::Macie2::AutomatedDiscoveryAccount), "items"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClassificationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria to use to filter the results.
    member filter_criteria : AWS::Macie2::ListJobsFilterCriteria, "filterCriteria"

    # The maximum number of items to include in each page of the response.
    member max_results : ::Int32, "maxResults"

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    # The criteria to use to sort the results.
    member sort_criteria : AWS::Macie2::ListJobsSortCriteria, "sortCriteria"

    define_shape_methods
  end

  class ListClassificationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each job that matches the filter criteria
    # specified in the request.
    member items : ::Array(AWS::Macie2::JobSummary), "items"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClassificationScopesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the classification scope to retrieve the unique identifier
    # for.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClassificationScopesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that specifies the unique identifier and name of the
    # classification scope for the account.
    member classification_scopes : ::Array(AWS::Macie2::ClassificationScopeSummary), "classificationScopes"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomDataIdentifiersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of the response.
    member max_results : ::Int32, "maxResults"

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomDataIdentifiersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each custom data identifier.
    member items : ::Array(AWS::Macie2::CustomDataIdentifierSummary), "items"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingsFiltersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFindingsFiltersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each filter that's associated with the
    # account.
    member findings_filter_list_items : ::Array(AWS::Macie2::FindingsFilterListItem), "findingsFilterListItems"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria to use to filter the results.
    member finding_criteria : AWS::Macie2::FindingCriteria, "findingCriteria"

    # The maximum number of items to include in each page of the response.
    member max_results : ::Int32, "maxResults"

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    # The criteria to use to sort the results.
    member sort_criteria : AWS::Macie2::SortCriteria, "sortCriteria"

    define_shape_methods
  end

  class ListFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of strings, where each string is the unique identifier for a
    # finding that matches the filter criteria specified in the request.
    member finding_ids : ::Array(::String), "findingIds"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each invitation that was received by the
    # account.
    member invitations : ::Array(AWS::Macie2::Invitation), "invitations"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies criteria for filtering the results of a request for
  # information about classification jobs.
  class ListJobsFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of objects, one for each condition that determines which jobs
    # to exclude from the results.
    member excludes : ::Array(AWS::Macie2::ListJobsFilterTerm), "excludes"

    # An array of objects, one for each condition that determines which jobs
    # to include in the results.
    member includes : ::Array(AWS::Macie2::ListJobsFilterTerm), "includes"

    define_shape_methods
  end

  # The property to use to filter the results. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::ListJobsFilterKey, ListJobsFilterKey,
    {JobType, "jobType", ""},
    {JobStatus, "jobStatus", ""},
    {CreatedAt, "createdAt", ""},
    {Name, "name", ""},
  )

  # Specifies a condition that filters the results of a request for
  # information about classification jobs. Each condition consists of a
  # property, an operator, and one or more values.
  class ListJobsFilterTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use to filter the results.
    member comparator : (AWS::Macie2::JobComparator | ::String), "comparator", converter: AWS::Macie2::Converters::JobComparator

    # The property to use to filter the results.
    member key : (AWS::Macie2::ListJobsFilterKey | ::String), "key", converter: AWS::Macie2::Converters::ListJobsFilterKey

    # An array that lists one or more values to use to filter the results.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # The property to sort the results by. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::ListJobsSortAttributeName, ListJobsSortAttributeName,
    {CreatedAt, "createdAt", ""},
    {JobStatus, "jobStatus", ""},
    {Name, "name", ""},
    {JobType, "jobType", ""},
  )

  # Specifies criteria for sorting the results of a request for information
  # about classification jobs.
  class ListJobsSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property to sort the results by.
    member attribute_name : (AWS::Macie2::ListJobsSortAttributeName | ::String), "attributeName", converter: AWS::Macie2::Converters::ListJobsSortAttributeName

    # The sort order to apply to the results, based on the value for the
    # property specified by the attributeName property. Valid values are:
    # ASC, sort the results in ascending order; and, DESC, sort the results
    # in descending order.
    member order_by : (AWS::Macie2::OrderBy | ::String), "orderBy", converter: AWS::Macie2::Converters::OrderBy

    define_shape_methods
  end

  class ListManagedDataIdentifiersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedDataIdentifiersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each managed data identifier.
    member items : ::Array(AWS::Macie2::ManagedDataIdentifierSummary), "items"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies which accounts to include in the response, based on the
    # status of an account's relationship with the administrator account. By
    # default, the response includes only current member accounts. To
    # include all accounts, set this value to false.
    member only_associated : ::String, "onlyAssociated", ignore_serialize: true, http: {location: :query, wire: "onlyAssociated"}

    define_shape_methods
  end

  class ListMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each account that's associated with the
    # administrator account and matches the criteria specified in the
    # request.
    member members : ::Array(AWS::Macie2::Member), "members"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationAdminAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOrganizationAdminAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each delegated Amazon Macie administrator
    # account for the organization. Only one of these accounts can have a
    # status of ENABLED.
    member admin_accounts : ::Array(AWS::Macie2::AdminAccount), "adminAccounts"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceProfileArtifactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that the request
    # applies to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListResourceProfileArtifactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each of 1-100 S3 objects that Amazon
    # Macie selected for analysis.
    #
    # If Macie has analyzed more than 100 objects in the bucket, Macie
    # populates the array based on the value for the
    # ResourceProfileArtifact.sensitive field for an object: true
    # (sensitive), followed by false (not sensitive). Macie then populates
    # any remaining items in the array with information about objects where
    # the value for the ResourceProfileArtifact.classificationResultStatus
    # field is SKIPPED.
    member artifacts : ::Array(AWS::Macie2::ResourceProfileArtifact), "artifacts"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceProfileDetectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that the request
    # applies to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListResourceProfileDetectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each type of sensitive data that Amazon
    # Macie found in the bucket. Each object reports the number of
    # occurrences of the specified type and provides information about the
    # custom data identifier or managed data identifier that detected the
    # data.
    member detections : ::Array(AWS::Macie2::Detection), "detections"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSensitivityInspectionTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSensitivityInspectionTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    # An array that specifies the unique identifier and name of the
    # sensitivity inspection template for the account.
    member sensitivity_inspection_templates : ::Array(AWS::Macie2::SensitivityInspectionTemplatesEntry), "sensitivityInspectionTemplates"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The status of an Amazon Macie account. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::MacieStatus, MacieStatus,
    {Paused, "PAUSED", ""},
    {Enabled, "ENABLED", ""},
  )

  # The selection type that determines which managed data identifiers a
  # classification job uses to analyze data. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::ManagedDataIdentifierSelector, ManagedDataIdentifierSelector,
    {All, "ALL", ""},
    {Exclude, "EXCLUDE", ""},
    {Include, "INCLUDE", ""},
    {None, "NONE", ""},
    {Recommended, "RECOMMENDED", ""},
  )

  # Provides information about a managed data identifier. For additional
  # information, see [Using managed data
  # identifiers](https://docs.aws.amazon.com/macie/latest/user/managed-data-identifiers.html)
  # in the *Amazon Macie User Guide*.
  class ManagedDataIdentifierSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of sensitive data that the managed data identifier
    # detects: CREDENTIALS, for credentials data such as private keys or
    # Amazon Web Services secret access keys; FINANCIAL_INFORMATION, for
    # financial data such as credit card numbers; or, PERSONAL_INFORMATION,
    # for personal health information, such as health insurance
    # identification numbers, or personally identifiable information, such
    # as passport numbers.
    member category : (AWS::Macie2::SensitiveDataItemCategory | ::String), "category", converter: AWS::Macie2::Converters::SensitiveDataItemCategory

    # The unique identifier for the managed data identifier. This is a
    # string that describes the type of sensitive data that the managed data
    # identifier detects. For example: OPENSSH_PRIVATE_KEY for OpenSSH
    # private keys, CREDIT_CARD_NUMBER for credit card numbers, or
    # USA_PASSPORT_NUMBER for US passport numbers.
    member id : ::String, "id"

    define_shape_methods
  end

  # Provides statistical data and other information about an S3 bucket that
  # Amazon Macie monitors and analyzes for your account. By default, object
  # count and storage size values include data for object parts that are the
  # result of incomplete multipart uploads. For more information, see [How
  # Macie monitors Amazon S3 data
  # security](https://docs.aws.amazon.com/macie/latest/user/monitoring-s3-how-it-works.html)
  # in the *Amazon Macie User Guide*.
  #
  # If an error or issue prevents Macie from retrieving and processing
  # information about the bucket or the bucket's objects, the value for many
  # of these properties is null. Key exceptions are accountId and
  # bucketName. To identify the cause, refer to the errorCode and
  # errorMessage values.
  class MatchingBucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account that owns
    # the bucket.
    member account_id : ::String, "accountId"

    # Specifies whether automated sensitive data discovery is currently
    # configured to analyze objects in the bucket. Possible values are:
    # MONITORED, the bucket is included in analyses; and, NOT_MONITORED, the
    # bucket is excluded from analyses. If automated sensitive data
    # discovery is disabled for your account, this value is NOT_MONITORED.
    member automated_discovery_monitoring_status : (AWS::Macie2::AutomatedDiscoveryMonitoringStatus | ::String), "automatedDiscoveryMonitoringStatus", converter: AWS::Macie2::Converters::AutomatedDiscoveryMonitoringStatus

    # The name of the bucket.
    member bucket_name : ::String, "bucketName"

    # The total number of objects that Amazon Macie can analyze in the
    # bucket. These objects use a supported storage class and have a file
    # name extension for a supported file or storage format.
    member classifiable_object_count : ::Int64, "classifiableObjectCount"

    # The total storage size, in bytes, of the objects that Amazon Macie can
    # analyze in the bucket. These objects use a supported storage class and
    # have a file name extension for a supported file or storage format.
    #
    # If versioning is enabled for the bucket, Macie calculates this value
    # based on the size of the latest version of each applicable object in
    # the bucket. This value doesn't reflect the storage size of all
    # versions of each applicable object in the bucket.
    member classifiable_size_in_bytes : ::Int64, "classifiableSizeInBytes"

    # The code for an error or issue that prevented Amazon Macie from
    # retrieving and processing information about the bucket and the
    # bucket's objects. Possible values are:
    #
    # - ACCESS_DENIED - Macie doesn't have permission to retrieve the
    #   information. For example, the bucket has a restrictive bucket policy
    #   and Amazon S3 denied the request.
    # - BUCKET_COUNT_EXCEEDS_QUOTA - Retrieving and processing the
    #   information would exceed the quota for the number of buckets that
    #   Macie monitors for an account (10,000).
    #
    # If this value is null, Macie was able to retrieve and process the
    # information.
    member error_code : (AWS::Macie2::BucketMetadataErrorCode | ::String), "errorCode", converter: AWS::Macie2::Converters::BucketMetadataErrorCode

    # A brief description of the error or issue (errorCode) that prevented
    # Amazon Macie from retrieving and processing information about the
    # bucket and the bucket's objects. This value is null if Macie was able
    # to retrieve and process the information.
    member error_message : ::String, "errorMessage"

    # Specifies whether any one-time or recurring classification jobs are
    # configured to analyze objects in the bucket, and, if so, the details
    # of the job that ran most recently.
    member job_details : AWS::Macie2::JobDetails, "jobDetails"

    # The date and time, in UTC and extended ISO 8601 format, when Amazon
    # Macie most recently analyzed objects in the bucket while performing
    # automated sensitive data discovery. This value is null if this
    # analysis hasn't occurred.
    member last_automated_discovery_time : ::Time, "lastAutomatedDiscoveryTime", converter: AWS::JSON::DateTimeStringConverter

    # The total number of objects in the bucket.
    member object_count : ::Int64, "objectCount"

    # The total number of objects in the bucket, grouped by server-side
    # encryption type. This includes a grouping that reports the total
    # number of objects that aren't encrypted or use client-side encryption.
    member object_count_by_encryption_type : AWS::Macie2::ObjectCountByEncryptionType, "objectCountByEncryptionType"

    # The sensitivity score for the bucket, ranging from -1 (classification
    # error) to 100 (sensitive).
    #
    # If automated sensitive data discovery has never been enabled for your
    # account or it's been disabled for your organization or standalone
    # account for more than 30 days, possible values are: 1, the bucket is
    # empty; or, 50, the bucket stores objects but it's been excluded from
    # recent analyses.
    member sensitivity_score : ::Int32, "sensitivityScore"

    # The total storage size, in bytes, of the bucket.
    #
    # If versioning is enabled for the bucket, Amazon Macie calculates this
    # value based on the size of the latest version of each object in the
    # bucket. This value doesn't reflect the storage size of all versions of
    # each object in the bucket.
    member size_in_bytes : ::Int64, "sizeInBytes"

    # The total storage size, in bytes, of the objects that are compressed
    # (.gz, .gzip, .zip) files in the bucket.
    #
    # If versioning is enabled for the bucket, Amazon Macie calculates this
    # value based on the size of the latest version of each applicable
    # object in the bucket. This value doesn't reflect the storage size of
    # all versions of each applicable object in the bucket.
    member size_in_bytes_compressed : ::Int64, "sizeInBytesCompressed"

    # The total number of objects that Amazon Macie can't analyze in the
    # bucket. These objects don't use a supported storage class or don't
    # have a file name extension for a supported file or storage format.
    member unclassifiable_object_count : AWS::Macie2::ObjectLevelStatistics, "unclassifiableObjectCount"

    # The total storage size, in bytes, of the objects that Amazon Macie
    # can't analyze in the bucket. These objects don't use a supported
    # storage class or don't have a file name extension for a supported file
    # or storage format.
    member unclassifiable_object_size_in_bytes : AWS::Macie2::ObjectLevelStatistics, "unclassifiableObjectSizeInBytes"

    define_shape_methods
  end

  # Provides statistical data and other information about an Amazon Web
  # Services resource that Amazon Macie monitors and analyzes for your
  # account.
  class MatchingResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of an S3 bucket that Amazon Macie monitors and analyzes
    # for your account.
    member matching_bucket : AWS::Macie2::MatchingBucket, "matchingBucket"

    define_shape_methods
  end

  # Provides information about an account that's associated with an Amazon
  # Macie administrator account.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account.
    member account_id : ::String, "accountId"

    # The Amazon Web Services account ID for the administrator account.
    member administrator_account_id : ::String, "administratorAccountId"

    # The Amazon Resource Name (ARN) of the account.
    member arn : ::String, "arn"

    # The email address for the account. This value is null if the account
    # is associated with the administrator account through Organizations.
    member email : ::String, "email"

    # The date and time, in UTC and extended ISO 8601 format, when an Amazon
    # Macie membership invitation was last sent to the account. This value
    # is null if a Macie membership invitation hasn't been sent to the
    # account.
    member invited_at : ::Time, "invitedAt", converter: AWS::JSON::DateTimeStringConverter

    # (Deprecated) The Amazon Web Services account ID for the administrator
    # account. This property has been replaced by the administratorAccountId
    # property and is retained only for backward compatibility.
    member master_account_id : ::String, "masterAccountId"

    # The current status of the relationship between the account and the
    # administrator account.
    member relationship_status : (AWS::Macie2::RelationshipStatus | ::String), "relationshipStatus", converter: AWS::Macie2::Converters::RelationshipStatus

    # A map of key-value pairs that specifies which tags (keys and values)
    # are associated with the account in Amazon Macie.
    member tags : ::Hash(::String, ::String), "tags"

    # The date and time, in UTC and extended ISO 8601 format, of the most
    # recent change to the status of the relationship between the account
    # and the administrator account.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Specifies a monthly recurrence pattern for running a classification job.
  class MonthlySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The numeric day of the month when Amazon Macie runs the job. This
    # value can be an integer from 1 through 31.
    #
    # If this value exceeds the number of days in a certain month, Macie
    # doesn't run the job that month. Macie runs the job only during months
    # that have the specified day. For example, if this value is 31 and a
    # month has only 30 days, Macie doesn't run the job that month. To run
    # the job every month, specify a value that's less than 29.
    member day_of_month : ::Int32, "dayOfMonth"

    define_shape_methods
  end

  # Provides information about the number of objects that are in an S3
  # bucket and use certain types of server-side encryption, use client-side
  # encryption, or aren't encrypted.
  class ObjectCountByEncryptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of objects that are encrypted with customer-provided
    # keys. The objects use server-side encryption with customer-provided
    # keys (SSE-C).
    member customer_managed : ::Int64, "customerManaged"

    # The total number of objects that are encrypted with KMS keys, either
    # Amazon Web Services managed keys or customer managed keys. The objects
    # use dual-layer server-side encryption or server-side encryption with
    # KMS keys (DSSE-KMS or SSE-KMS).
    member kms_managed : ::Int64, "kmsManaged"

    # The total number of objects that are encrypted with Amazon S3 managed
    # keys. The objects use server-side encryption with Amazon S3 managed
    # keys (SSE-S3).
    member s3_managed : ::Int64, "s3Managed"

    # The total number of objects that use client-side encryption or aren't
    # encrypted.
    member unencrypted : ::Int64, "unencrypted"

    # The total number of objects that Amazon Macie doesn't have current
    # encryption metadata for. Macie can't provide current data about the
    # encryption settings for these objects.
    member unknown : ::Int64, "unknown"

    define_shape_methods
  end

  # Provides information about the total storage size (in bytes) or number
  # of objects that Amazon Macie can't analyze in one or more S3 buckets. In
  # a BucketMetadata or MatchingBucket object, this data is for a specific
  # bucket. In a GetBucketStatisticsResponse object, this data is aggregated
  # for all the buckets in the query results. If versioning is enabled for a
  # bucket, storage size values are based on the size of the latest version
  # of each applicable object in the bucket.
  class ObjectLevelStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total storage size (in bytes) or number of objects that Amazon
    # Macie can't analyze because the objects don't have a file name
    # extension for a supported file or storage format.
    member file_type : ::Int64, "fileType"

    # The total storage size (in bytes) or number of objects that Amazon
    # Macie can't analyze because the objects use an unsupported storage
    # class.
    member storage_class : ::Int64, "storageClass"

    # The total storage size (in bytes) or number of objects that Amazon
    # Macie can't analyze because the objects use an unsupported storage
    # class or don't have a file name extension for a supported file or
    # storage format.
    member total : ::Int64, "total"

    define_shape_methods
  end

  # Specifies the location of 1-15 occurrences of sensitive data that was
  # detected by a managed data identifier or a custom data identifier and
  # produced a sensitive data finding.
  class Occurrences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each occurrence of sensitive data in a
    # Microsoft Excel workbook, CSV file, or TSV file. This value is null
    # for all other types of files.
    #
    # Each Cell object specifies a cell or field that contains the sensitive
    # data.
    member cells : ::Array(AWS::Macie2::Cell), "cells"

    # An array of objects, one for each occurrence of sensitive data in an
    # email message or a non-binary text file such as an HTML, TXT, or XML
    # file. Each Range object specifies a line or inclusive range of lines
    # that contains the sensitive data, and the position of the data on the
    # specified line or lines.
    #
    # This value is often null for file types that are supported by Cell,
    # Page, or Record objects. Exceptions are the location of sensitive data
    # in: unstructured sections of an otherwise structured file, such as a
    # comment in a file; a malformed file that Amazon Macie analyzes as
    # plain text; and, a CSV or TSV file that has any column names that
    # contain sensitive data.
    member line_ranges : ::Array(AWS::Macie2::Range), "lineRanges"

    # Reserved for future use.
    member offset_ranges : ::Array(AWS::Macie2::Range), "offsetRanges"

    # An array of objects, one for each occurrence of sensitive data in an
    # Adobe Portable Document Format file. This value is null for all other
    # types of files.
    #
    # Each Page object specifies a page that contains the sensitive data.
    member pages : ::Array(AWS::Macie2::Page), "pages"

    # An array of objects, one for each occurrence of sensitive data in an
    # Apache Avro object container, Apache Parquet file, JSON file, or JSON
    # Lines file. This value is null for all other types of files.
    #
    # For an Avro object container or Parquet file, each Record object
    # specifies a record index and the path to a field in a record that
    # contains the sensitive data. For a JSON or JSON Lines file, each
    # Record object specifies the path to a field or array that contains the
    # sensitive data. For a JSON Lines file, it also specifies the index of
    # the line that contains the data.
    member records : ::Array(AWS::Macie2::Record), "records"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Macie2::OrderBy, OrderBy,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # Specifies how Amazon Macie found the sensitive data that produced a
  # finding. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::OriginType, OriginType,
    {SensitiveDataDiscoveryJob, "SENSITIVE_DATA_DISCOVERY_JOB", ""},
    {AutomatedSensitiveDataDiscovery, "AUTOMATED_SENSITIVE_DATA_DISCOVERY", ""},
  )

  # Specifies the location of an occurrence of sensitive data in an Adobe
  # Portable Document Format file.
  class Page
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Reserved for future use.
    member line_range : AWS::Macie2::Range, "lineRange"

    # Reserved for future use.
    member offset_range : AWS::Macie2::Range, "offsetRange"

    # The page number of the page that contains the sensitive data.
    member page_number : ::Int64, "pageNumber"

    define_shape_methods
  end

  # Provides the details of a policy finding.
  class PolicyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action that produced the finding.
    member action : AWS::Macie2::FindingAction, "action"

    # The entity that performed the action that produced the finding.
    member actor : AWS::Macie2::FindingActor, "actor"

    define_shape_methods
  end

  class PutClassificationExportConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location to store data classification results in, and the
    # encryption settings to use when storing results in that location.
    member configuration : AWS::Macie2::ClassificationExportConfiguration, "configuration", required: true

    define_shape_methods
  end

  class PutClassificationExportConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The location where the data classification results are stored, and the
    # encryption settings that are used when storing results in that
    # location.
    member configuration : AWS::Macie2::ClassificationExportConfiguration, "configuration"

    define_shape_methods
  end

  class PutFindingsPublicationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The configuration settings that determine which findings to publish to
    # Security Hub.
    member security_hub_configuration : AWS::Macie2::SecurityHubConfiguration, "securityHubConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutFindingsPublicationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the location of an occurrence of sensitive data in an email
  # message or a non-binary text file such as an HTML, TXT, or XML file.
  class Range
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of lines from the beginning of the file to the end of the
    # sensitive data.
    member end_ : ::Int64, "end"

    # The number of lines from the beginning of the file to the beginning of
    # the sensitive data.
    member start : ::Int64, "start"

    # The number of characters, with spaces and starting from 1, from the
    # beginning of the first line that contains the sensitive data (start)
    # to the beginning of the sensitive data.
    member start_column : ::Int64, "startColumn"

    define_shape_methods
  end

  # Specifies the location of an occurrence of sensitive data in an Apache
  # Avro object container, Apache Parquet file, JSON file, or JSON Lines
  # file.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path, as a JSONPath expression, to the sensitive data. For an Avro
    # object container or Parquet file, this is the path to the field in the
    # record (recordIndex) that contains the data. For a JSON or JSON Lines
    # file, this is the path to the field or array that contains the data.
    # If the data is a value in an array, the path also indicates which
    # value contains the data.
    #
    # If Amazon Macie detects sensitive data in the name of any element in
    # the path, Macie omits this field. If the name of an element exceeds
    # 240 characters, Macie truncates the name by removing characters from
    # the beginning of the name. If the resulting full path exceeds 250
    # characters, Macie also truncates the path, starting with the first
    # element in the path, until the path contains 250 or fewer characters.
    member json_path : ::String, "jsonPath"

    # For an Avro object container or Parquet file, the record index,
    # starting from 0, for the record that contains the sensitive data. For
    # a JSON Lines file, the line index, starting from 0, for the line that
    # contains the sensitive data. This value is always 0 for JSON files.
    member record_index : ::Int64, "recordIndex"

    define_shape_methods
  end

  # The current status of the relationship between an account and an
  # associated Amazon Macie administrator account. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::RelationshipStatus, RelationshipStatus,
    {Enabled, "Enabled", ""},
    {Paused, "Paused", ""},
    {Invited, "Invited", ""},
    {Created, "Created", ""},
    {Removed, "Removed", ""},
    {Resigned, "Resigned", ""},
    {EmailVerificationInProgress, "EmailVerificationInProgress", ""},
    {EmailVerificationFailed, "EmailVerificationFailed", ""},
    {RegionDisabled, "RegionDisabled", ""},
    {AccountSuspended, "AccountSuspended", ""},
  )

  # Provides information about settings that define whether one or more
  # objects in an S3 bucket are replicated to S3 buckets for other Amazon
  # Web Services accounts and, if so, which accounts.
  class ReplicationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the bucket is configured to replicate one or more
    # objects to any destination.
    member replicated : ::Bool, "replicated"

    # Specifies whether the bucket is configured to replicate one or more
    # objects to a bucket for an Amazon Web Services account that isn't part
    # of your Amazon Macie organization. An *Amazon Macie organization* is a
    # set of Macie accounts that are centrally managed as a group of related
    # accounts through Organizations or by Macie invitation.
    member replicated_externally : ::Bool, "replicatedExternally"

    # An array of Amazon Web Services account IDs, one for each Amazon Web
    # Services account that owns a bucket that the bucket is configured to
    # replicate one or more objects to.
    member replication_accounts : ::Array(::String), "replicationAccounts"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred because a specified
  # resource wasn't found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about an S3 object that Amazon Macie selected for
  # analysis while performing automated sensitive data discovery for an
  # account, and the status and results of the analysis. This information is
  # available only if automated sensitive data discovery has been enabled
  # for the account.
  class ResourceProfileArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the object.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the analysis. Possible values are:
    #
    # - COMPLETE - Amazon Macie successfully completed its analysis of the
    #   object.
    # - PARTIAL - Macie analyzed only a subset of data in the object. For
    #   example, the object is an archive file that contains files in an
    #   unsupported format.
    # - SKIPPED - Macie wasn't able to analyze the object. For example, the
    #   object is a malformed file.
    member classification_result_status : ::String, "classificationResultStatus", required: true

    # Specifies whether Amazon Macie found sensitive data in the object.
    member sensitive : ::Bool, "sensitive"

    define_shape_methods
  end

  # Provides statistical data for sensitive data discovery metrics that
  # apply to an S3 bucket that Amazon Macie monitors and analyzes for an
  # account, if automated sensitive data discovery has been enabled for the
  # account. The data captures the results of automated sensitive data
  # discovery activities that Macie has performed for the bucket.
  class ResourceStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total amount of data, in bytes, that Amazon Macie has analyzed in
    # the bucket.
    member total_bytes_classified : ::Int64, "totalBytesClassified"

    # The total number of occurrences of sensitive data that Amazon Macie
    # has found in the bucket's objects. This includes occurrences that are
    # currently suppressed by the sensitivity scoring settings for the
    # bucket (totalDetectionsSuppressed).
    member total_detections : ::Int64, "totalDetections"

    # The total number of occurrences of sensitive data that are currently
    # suppressed by the sensitivity scoring settings for the bucket. These
    # represent occurrences of sensitive data that Amazon Macie found in the
    # bucket's objects, but the occurrences were manually suppressed. By
    # default, suppressed occurrences are excluded from the bucket's
    # sensitivity score.
    member total_detections_suppressed : ::Int64, "totalDetectionsSuppressed"

    # The total number of objects that Amazon Macie has analyzed in the
    # bucket.
    member total_items_classified : ::Int64, "totalItemsClassified"

    # The total number of the bucket's objects that Amazon Macie has found
    # sensitive data in.
    member total_items_sensitive : ::Int64, "totalItemsSensitive"

    # The total number of objects that Amazon Macie wasn't able to analyze
    # in the bucket due to an object-level issue or error. For example, an
    # object is a malformed file. This value includes objects that Macie
    # wasn't able to analyze for reasons reported by other statistics in the
    # ResourceStatistics object.
    member total_items_skipped : ::Int64, "totalItemsSkipped"

    # The total number of objects that Amazon Macie wasn't able to analyze
    # in the bucket because the objects are encrypted with a key that Macie
    # can't access. The objects use server-side encryption with
    # customer-provided keys (SSE-C).
    member total_items_skipped_invalid_encryption : ::Int64, "totalItemsSkippedInvalidEncryption"

    # The total number of objects that Amazon Macie wasn't able to analyze
    # in the bucket because the objects are encrypted with KMS keys that
    # were disabled, are scheduled for deletion, or were deleted.
    member total_items_skipped_invalid_kms : ::Int64, "totalItemsSkippedInvalidKms"

    # The total number of objects that Amazon Macie wasn't able to analyze
    # in the bucket due to the permissions settings for the objects or the
    # permissions settings for the keys that were used to encrypt the
    # objects.
    member total_items_skipped_permission_denied : ::Int64, "totalItemsSkippedPermissionDenied"

    define_shape_methods
  end

  # Provides information about the resources that a finding applies to.
  class ResourcesAffected
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the S3 bucket that the finding applies to.
    member s3_bucket : AWS::Macie2::S3Bucket, "s3Bucket"

    # The details of the S3 object that the finding applies to.
    member s3_object : AWS::Macie2::S3Object, "s3Object"

    define_shape_methods
  end

  # Provides information about the access method and settings that are used
  # to retrieve occurrences of sensitive data reported by findings.
  class RetrievalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The external ID to specify in the trust policy for the IAM role to
    # assume when retrieving sensitive data from affected S3 objects
    # (roleName). This value is null if the value for retrievalMode is
    # CALLER_CREDENTIALS.
    #
    # This ID is a unique alphanumeric string that Amazon Macie generates
    # automatically after you configure it to assume an IAM role. For a
    # Macie administrator to retrieve sensitive data from an affected S3
    # object for a member account, the trust policy for the role in the
    # member account must include an sts:ExternalId condition that requires
    # this ID.
    member external_id : ::String, "externalId"

    # **Required.**
    # The access method that's used to retrieve sensitive data from affected
    # S3 objects. Valid values are: ASSUME_ROLE, assume an IAM role that is
    # in the affected Amazon Web Services account and delegates access to
    # Amazon Macie (roleName); and, CALLER_CREDENTIALS, use the credentials
    # of the IAM user who requests the sensitive data.
    member retrieval_mode : (AWS::Macie2::RetrievalMode | ::String), "retrievalMode", converter: AWS::Macie2::Converters::RetrievalMode, required: true

    # The name of the IAM role that is in the affected Amazon Web Services
    # account and Amazon Macie is allowed to assume when retrieving
    # sensitive data from affected S3 objects for the account. This value is
    # null if the value for retrievalMode is CALLER_CREDENTIALS.
    member role_name : ::String, "roleName"

    define_shape_methods
  end

  # The access method to use when retrieving occurrences of sensitive data
  # reported by findings. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::RetrievalMode, RetrievalMode,
    {CallerCredentials, "CALLER_CREDENTIALS", ""},
    {AssumeRole, "ASSUME_ROLE", ""},
  )

  # Specifies the status of the Amazon Macie configuration for retrieving
  # occurrences of sensitive data reported by findings, and the Key
  # Management Service (KMS) key to use to encrypt sensitive data that's
  # retrieved. When you enable the configuration for the first time, your
  # request must specify an KMS key. Otherwise, an error occurs.
  class RevealConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN), ID, or alias of the KMS key to use to
    # encrypt sensitive data that's retrieved. The key must be an existing,
    # customer managed, symmetric encryption key that's enabled in the same
    # Amazon Web Services Region as the Amazon Macie account.
    #
    # If this value specifies an alias, it must include the following
    # prefix: alias/. If this value specifies a key that's owned by another
    # Amazon Web Services account, it must specify the ARN of the key or the
    # ARN of the key's alias.
    member kms_key_id : ::String, "kmsKeyId"

    # **Required.**
    # The status of the configuration for the Amazon Macie account. In a
    # response, possible values are: ENABLED, the configuration is currently
    # enabled for the account; and, DISABLED, the configuration is currently
    # disabled for the account. In a request, valid values are: ENABLED,
    # enable the configuration for the account; and, DISABLED, disable the
    # configuration for the account.
    #
    # **Important:**
    #
    # If you disable the configuration, you also permanently delete current
    # settings that specify how to access affected S3 objects. If your
    # current access method is ASSUME_ROLE, Macie also deletes the external
    # ID and role name currently specified for the configuration. These
    # settings can't be recovered after they're deleted.
    member status : (AWS::Macie2::RevealStatus | ::String), "status", converter: AWS::Macie2::Converters::RevealStatus, required: true

    define_shape_methods
  end

  # The status of a request to retrieve occurrences of sensitive data
  # reported by a finding. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::RevealRequestStatus, RevealRequestStatus,
    {Success, "SUCCESS", ""},
    {Processing, "PROCESSING", ""},
    {Error, "ERROR", ""},
  )

  # The status of the configuration for retrieving occurrences of sensitive
  # data reported by findings. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::RevealStatus, RevealStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Provides information about the S3 bucket that a finding applies to. If a
  # quota prevented Amazon Macie from retrieving and processing all the
  # bucket's information prior to generating the finding, the following
  # values are UNKNOWN or null: allowsUnencryptedObjectUploads,
  # defaultServerSideEncryption, publicAccess, and tags.
  class S3Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the bucket policy for the bucket requires
    # server-side encryption of objects when objects are added to the
    # bucket. Possible values are:
    #
    # - FALSE - The bucket policy requires server-side encryption of new
    #   objects. PutObject requests must include a valid server-side
    #   encryption header.
    # - TRUE - The bucket doesn't have a bucket policy or it has a bucket
    #   policy that doesn't require server-side encryption of new objects.
    #   If a bucket policy exists, it doesn't require PutObject requests to
    #   include a valid server-side encryption header.
    # - UNKNOWN - Amazon Macie can't determine whether the bucket policy
    #   requires server-side encryption of new objects.
    #
    # Valid server-side encryption headers are: x-amz-server-side-encryption
    # with a value of AES256 or aws:kms, and
    # x-amz-server-side-encryption-customer-algorithm with a value of
    # AES256.
    member allows_unencrypted_object_uploads : (AWS::Macie2::AllowsUnencryptedObjectUploads | ::String), "allowsUnencryptedObjectUploads", converter: AWS::Macie2::Converters::AllowsUnencryptedObjectUploads

    # The Amazon Resource Name (ARN) of the bucket.
    member arn : ::String, "arn"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # bucket was created. This value can also indicate when changes such as
    # edits to the bucket's policy were most recently made to the bucket,
    # relative to when the finding was created or last updated.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The default server-side encryption settings for the bucket.
    member default_server_side_encryption : AWS::Macie2::ServerSideEncryption, "defaultServerSideEncryption"

    # The name of the bucket.
    member name : ::String, "name"

    # The display name and canonical user ID for the Amazon Web Services
    # account that owns the bucket.
    member owner : AWS::Macie2::S3BucketOwner, "owner"

    # The permissions settings that determine whether the bucket is publicly
    # accessible.
    member public_access : AWS::Macie2::BucketPublicAccess, "publicAccess"

    # The tags that are associated with the bucket.
    member tags : ::Array(AWS::Macie2::KeyValuePair), "tags"

    define_shape_methods
  end

  # Specifies property- and tag-based conditions that define criteria for
  # including or excluding S3 buckets from a classification job. Exclude
  # conditions take precedence over include conditions.
  class S3BucketCriteriaForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property- and tag-based conditions that determine which buckets to
    # exclude from the job.
    member excludes : AWS::Macie2::CriteriaBlockForJob, "excludes"

    # The property- and tag-based conditions that determine which buckets to
    # include in the job.
    member includes : AWS::Macie2::CriteriaBlockForJob, "includes"

    define_shape_methods
  end

  # Specifies an Amazon Web Services account that owns S3 buckets for a
  # classification job to analyze, and one or more specific buckets to
  # analyze for that account.
  class S3BucketDefinitionForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Web Services account that owns
    # the buckets.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # An array that lists the names of the buckets.
    member buckets : ::Array(::String), "buckets", required: true

    define_shape_methods
  end

  # Provides information about the Amazon Web Services account that owns an
  # S3 bucket.
  class S3BucketOwner
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name of the account that owns the bucket.
    member display_name : ::String, "displayName"

    # The canonical user ID for the account that owns the bucket.
    member id : ::String, "id"

    define_shape_methods
  end

  # Specifies the S3 buckets that are excluded from automated sensitive data
  # discovery for an Amazon Macie account.
  class S3ClassificationScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 buckets that are excluded.
    member excludes : AWS::Macie2::S3ClassificationScopeExclusion, "excludes", required: true

    define_shape_methods
  end

  # Specifies the names of the S3 buckets that are excluded from automated
  # sensitive data discovery.
  class S3ClassificationScopeExclusion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of strings, one for each S3 bucket that is excluded. Each
    # string is the full name of an excluded bucket.
    member bucket_names : ::Array(::String), "bucketNames", required: true

    define_shape_methods
  end

  # Specifies S3 buckets to add or remove from the exclusion list defined by
  # the classification scope for an Amazon Macie account.
  class S3ClassificationScopeExclusionUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Depending on the value specified for the update operation
    # (ClassificationScopeUpdateOperation), an array of strings that: lists
    # the names of buckets to add or remove from the list, or specifies a
    # new set of bucket names that overwrites all existing names in the
    # list. Each string must be the full name of an existing S3 bucket.
    # Values are case sensitive.
    member bucket_names : ::Array(::String), "bucketNames", required: true

    # **Required.**
    # Specifies how to apply the changes to the exclusion list. Valid values
    # are:
    #
    # - ADD - Append the specified bucket names to the current list.
    # - REMOVE - Remove the specified bucket names from the current list.
    # - REPLACE - Overwrite the current list with the specified list of
    #   bucket names. If you specify this value, Amazon Macie removes all
    #   existing names from the list and adds all the specified names to the
    #   list.
    member operation : (AWS::Macie2::ClassificationScopeUpdateOperation | ::String), "operation", converter: AWS::Macie2::Converters::ClassificationScopeUpdateOperation, required: true

    define_shape_methods
  end

  # Specifies changes to the list of S3 buckets that are excluded from
  # automated sensitive data discovery for an Amazon Macie account.
  class S3ClassificationScopeUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The names of the S3 buckets to add or remove from the list.
    member excludes : AWS::Macie2::S3ClassificationScopeExclusionUpdate, "excludes", required: true

    define_shape_methods
  end

  # Specifies an S3 bucket to store data classification results in, and the
  # encryption settings to use when storing results in that bucket. The
  # bucket must be an existing general purpose bucket. It can be a bucket in
  # your own account or a bucket that another account owns. If another
  # account owns the bucket, you must specify both the unique identifier for
  # the account and the name of the bucket.
  class S3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bucket. This must be the name of an existing general
    # purpose bucket.
    member bucket_name : ::String, "bucketName", required: true

    # The unique identifier (ID) for the Amazon Web Services account that
    # owns the bucket. This must be the ID for the account that owns the
    # specified bucket.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    # The path prefix to use in the path to the location in the bucket. This
    # prefix specifies where to store classification results in the bucket.
    member key_prefix : ::String, "keyPrefix"

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer managed KMS key to use
    # for encryption of the results. This must be the ARN of an existing,
    # symmetric encryption KMS key that's enabled in the same Amazon Web
    # Services Region as the bucket.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    define_shape_methods
  end

  # Specifies which S3 buckets contain the objects that a classification job
  # analyzes, and the scope of that analysis. The bucket specification can
  # be static (bucketDefinitions) or dynamic (bucketCriteria). If it's
  # static, the job analyzes objects in the same predefined set of buckets
  # each time the job runs. If it's dynamic, the job analyzes objects in any
  # buckets that match the specified criteria each time the job starts to
  # run.
  class S3JobDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property- and tag-based conditions that determine which S3 buckets
    # to include or exclude from the analysis. Each time the job runs, the
    # job uses these criteria to determine which buckets contain objects to
    # analyze. A job's definition can contain a bucketCriteria object or a
    # bucketDefinitions array, not both.
    member bucket_criteria : AWS::Macie2::S3BucketCriteriaForJob, "bucketCriteria"

    # An array of objects, one for each Amazon Web Services account that
    # owns specific S3 buckets to analyze. Each object specifies the account
    # ID for an account and one or more buckets to analyze for that account.
    # A job's definition can contain a bucketDefinitions array or a
    # bucketCriteria object, not both.
    member bucket_definitions : ::Array(AWS::Macie2::S3BucketDefinitionForJob), "bucketDefinitions"

    # The property- and tag-based conditions that determine which S3 objects
    # to include or exclude from the analysis. Each time the job runs, the
    # job uses these criteria to determine which objects to analyze.
    member scoping : AWS::Macie2::Scoping, "scoping"

    define_shape_methods
  end

  # Provides information about the S3 object that a finding applies to.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bucket that contains the object.
    member bucket_arn : ::String, "bucketArn"

    # The entity tag (ETag) that identifies the affected version of the
    # object. If the object was overwritten or changed after Amazon Macie
    # produced the finding, this value might be different from the current
    # ETag for the object.
    member e_tag : ::String, "eTag"

    # The file name extension of the object. If the object doesn't have a
    # file name extension, this value is "".
    member extension : ::String, "extension"

    # The full name (*key*) of the object, including the object's prefix if
    # applicable.
    member key : ::String, "key"

    # The date and time, in UTC and extended ISO 8601 format, when the
    # object was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The full path to the affected object, including the name of the
    # affected bucket and the object's name (key).
    member path : ::String, "path"

    # Specifies whether the object is publicly accessible due to the
    # combination of permissions settings that apply to the object.
    member public_access : ::Bool, "publicAccess"

    # The type of server-side encryption that was used to encrypt the
    # object.
    member server_side_encryption : AWS::Macie2::ServerSideEncryption, "serverSideEncryption"

    # The total storage size, in bytes, of the object.
    member size : ::Int64, "size"

    # The storage class of the object.
    member storage_class : (AWS::Macie2::StorageClass | ::String), "storageClass", converter: AWS::Macie2::Converters::StorageClass

    # The tags that are associated with the object.
    member tags : ::Array(AWS::Macie2::KeyValuePair), "tags"

    # The identifier for the affected version of the object.
    member version_id : ::String, "versionId"

    define_shape_methods
  end

  # Provides information about an S3 object that lists specific text to
  # ignore.
  class S3WordsList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full name of the S3 bucket that contains the object.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The full name (key) of the object.
    member object_key : ::String, "objectKey", required: true

    define_shape_methods
  end

  # The property to use in a condition that determines whether an S3 object
  # is included or excluded from a classification job. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::ScopeFilterKey, ScopeFilterKey,
    {ObjectExtension, "OBJECT_EXTENSION", ""},
    {ObjectLastModifiedDate, "OBJECT_LAST_MODIFIED_DATE", ""},
    {ObjectSize, "OBJECT_SIZE", ""},
    {ObjectKey, "OBJECT_KEY", ""},
  )

  # Specifies one or more property- and tag-based conditions that define
  # criteria for including or excluding S3 objects from a classification
  # job. Exclude conditions take precedence over include conditions.
  class Scoping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property- and tag-based conditions that determine which objects to
    # exclude from the analysis.
    member excludes : AWS::Macie2::JobScopingBlock, "excludes"

    # The property- and tag-based conditions that determine which objects to
    # include in the analysis.
    member includes : AWS::Macie2::JobScopingBlock, "includes"

    define_shape_methods
  end

  # Specifies property- and tag-based conditions that define filter criteria
  # for including or excluding S3 buckets from the query results. Exclude
  # conditions take precedence over include conditions.
  class SearchResourcesBucketCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property- and tag-based conditions that determine which buckets to
    # exclude from the results.
    member excludes : AWS::Macie2::SearchResourcesCriteriaBlock, "excludes"

    # The property- and tag-based conditions that determine which buckets to
    # include in the results.
    member includes : AWS::Macie2::SearchResourcesCriteriaBlock, "includes"

    define_shape_methods
  end

  # The operator to use in a condition that filters the results of a query.
  # Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::SearchResourcesComparator, SearchResourcesComparator,
    {Eq, "EQ", ""},
    {Ne, "NE", ""},
  )

  # Specifies a property- or tag-based filter condition for including or
  # excluding Amazon Web Services resources from the query results.
  class SearchResourcesCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A property-based condition that defines a property, operator, and one
    # or more values for including or excluding resources from the results.
    member simple_criterion : AWS::Macie2::SearchResourcesSimpleCriterion, "simpleCriterion"

    # A tag-based condition that defines an operator and tag keys, tag
    # values, or tag key and value pairs for including or excluding
    # resources from the results.
    member tag_criterion : AWS::Macie2::SearchResourcesTagCriterion, "tagCriterion"

    define_shape_methods
  end

  # Specifies property- and tag-based conditions that define filter criteria
  # for including or excluding Amazon Web Services resources from the query
  # results.
  class SearchResourcesCriteriaBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of objects, one for each property- or tag-based condition
    # that includes or excludes resources from the query results. If you
    # specify more than one condition, Amazon Macie uses AND logic to join
    # the conditions.
    member and : ::Array(AWS::Macie2::SearchResourcesCriteria), "and"

    define_shape_methods
  end

  class SearchResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter conditions that determine which S3 buckets to include or
    # exclude from the query results.
    member bucket_criteria : AWS::Macie2::SearchResourcesBucketCriteria, "bucketCriteria"

    # The maximum number of items to include in each page of the response.
    # The default value is 50.
    member max_results : ::Int32, "maxResults"

    # The nextToken string that specifies which page of results to return in
    # a paginated response.
    member next_token : ::String, "nextToken"

    # The criteria to use to sort the results.
    member sort_criteria : AWS::Macie2::SearchResourcesSortCriteria, "sortCriteria"

    define_shape_methods
  end

  class SearchResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each resource that matches the filter
    # criteria specified in the request.
    member matching_resources : ::Array(AWS::Macie2::MatchingResource), "matchingResources"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies a property-based filter condition that determines which Amazon
  # Web Services resources are included or excluded from the query results.
  class SearchResourcesSimpleCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. Valid values are EQ (equals) and
    # NE (not equals).
    member comparator : (AWS::Macie2::SearchResourcesComparator | ::String), "comparator", converter: AWS::Macie2::Converters::SearchResourcesComparator

    # The property to use in the condition.
    member key : (AWS::Macie2::SearchResourcesSimpleCriterionKey | ::String), "key", converter: AWS::Macie2::Converters::SearchResourcesSimpleCriterionKey

    # An array that lists one or more values to use in the condition. If you
    # specify multiple values, Amazon Macie uses OR logic to join the
    # values. Valid values for each supported property (key) are:
    #
    # - ACCOUNT_ID - A string that represents the unique identifier for the
    #   Amazon Web Services account that owns the resource.
    # - AUTOMATED_DISCOVERY_MONITORING_STATUS - A string that represents an
    #   enumerated value that Macie defines for the
    #   [BucketMetadata.automatedDiscoveryMonitoringStatus](https://docs.aws.amazon.com/macie/latest/APIReference/datasources-s3.html#datasources-s3-prop-bucketmetadata-automateddiscoverymonitoringstatus)
    #   property of an S3 bucket.
    # - S3_BUCKET_EFFECTIVE_PERMISSION - A string that represents an
    #   enumerated value that Macie defines for the
    #   [BucketPublicAccess.effectivePermission](https://docs.aws.amazon.com/macie/latest/APIReference/datasources-s3.html#datasources-s3-prop-bucketpublicaccess-effectivepermission)
    #   property of an S3 bucket.
    # - S3_BUCKET_NAME - A string that represents the name of an S3 bucket.
    # - S3_BUCKET_SHARED_ACCESS - A string that represents an enumerated
    #   value that Macie defines for the
    #   [BucketMetadata.sharedAccess](https://docs.aws.amazon.com/macie/latest/APIReference/datasources-s3.html#datasources-s3-prop-bucketmetadata-sharedaccess)
    #   property of an S3 bucket.
    #
    # Values are case sensitive. Also, Macie doesn't support use of partial
    # values or wildcard characters in values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # The property to use in a condition that filters the query results. Valid
  # values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::SearchResourcesSimpleCriterionKey, SearchResourcesSimpleCriterionKey,
    {AccountId, "ACCOUNT_ID", ""},
    {S3BucketName, "S3_BUCKET_NAME", ""},
    {S3BucketEffectivePermission, "S3_BUCKET_EFFECTIVE_PERMISSION", ""},
    {S3BucketSharedAccess, "S3_BUCKET_SHARED_ACCESS", ""},
    {AutomatedDiscoveryMonitoringStatus, "AUTOMATED_DISCOVERY_MONITORING_STATUS", ""},
  )

  # The property to sort the query results by. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::SearchResourcesSortAttributeName, SearchResourcesSortAttributeName,
    {AccountId, "ACCOUNT_ID", ""},
    {ResourceName, "RESOURCE_NAME", ""},
    {S3ClassifiableObjectCount, "S3_CLASSIFIABLE_OBJECT_COUNT", ""},
    {S3ClassifiableSizeInBytes, "S3_CLASSIFIABLE_SIZE_IN_BYTES", ""},
  )

  # Specifies criteria for sorting the results of a query for information
  # about Amazon Web Services resources that Amazon Macie monitors and
  # analyzes.
  class SearchResourcesSortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property to sort the results by.
    member attribute_name : (AWS::Macie2::SearchResourcesSortAttributeName | ::String), "attributeName", converter: AWS::Macie2::Converters::SearchResourcesSortAttributeName

    # The sort order to apply to the results, based on the value for the
    # property specified by the attributeName property. Valid values are:
    # ASC, sort the results in ascending order; and, DESC, sort the results
    # in descending order.
    member order_by : (AWS::Macie2::OrderBy | ::String), "orderBy", converter: AWS::Macie2::Converters::OrderBy

    define_shape_methods
  end

  # Specifies a tag-based filter condition that determines which Amazon Web
  # Services resources are included or excluded from the query results.
  class SearchResourcesTagCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. Valid values are EQ (equals) and
    # NE (not equals).
    member comparator : (AWS::Macie2::SearchResourcesComparator | ::String), "comparator", converter: AWS::Macie2::Converters::SearchResourcesComparator

    # The tag keys, tag values, or tag key and value pairs to use in the
    # condition.
    member tag_values : ::Array(AWS::Macie2::SearchResourcesTagCriterionPair), "tagValues"

    define_shape_methods
  end

  # Specifies a tag key, a tag value, or a tag key and value (as a pair) to
  # use in a tag-based filter condition for a query. Tag keys and values are
  # case sensitive. Also, Amazon Macie doesn't support use of partial values
  # or wildcard characters in tag-based filter conditions.
  class SearchResourcesTagCriterionPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value for the tag key to use in the condition.
    member key : ::String, "key"

    # The tag value to use in the condition.
    member value : ::String, "value"

    define_shape_methods
  end

  # Specifies configuration settings that determine which findings are
  # published to Security Hub automatically. For information about how Macie
  # publishes findings to Security Hub, see [Evaluating findings with
  # Security
  # Hub](https://docs.aws.amazon.com/macie/latest/user/securityhub-integration.html)
  # in the *Amazon Macie User Guide*.
  class SecurityHubConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to publish sensitive data findings to Security Hub.
    # If you set this value to true, Amazon Macie automatically publishes
    # all sensitive data findings that weren't suppressed by a findings
    # filter. The default value is false.
    member publish_classification_findings : ::Bool, "publishClassificationFindings", required: true

    # **Required.**
    # Specifies whether to publish policy findings to Security Hub. If you
    # set this value to true, Amazon Macie automatically publishes all new
    # and updated policy findings that weren't suppressed by a findings
    # filter. The default value is true.
    member publish_policy_findings : ::Bool, "publishPolicyFindings", required: true

    define_shape_methods
  end

  # Provides information about the category, types, and occurrences of
  # sensitive data that produced a sensitive data finding.
  class SensitiveDataItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of sensitive data that was detected. For example:
    # CREDENTIALS, for credentials data such as private keys or Amazon Web
    # Services secret access keys; FINANCIAL_INFORMATION, for financial data
    # such as credit card numbers; or, PERSONAL_INFORMATION, for personal
    # health information, such as health insurance identification numbers,
    # or personally identifiable information, such as passport numbers.
    member category : (AWS::Macie2::SensitiveDataItemCategory | ::String), "category", converter: AWS::Macie2::Converters::SensitiveDataItemCategory

    # An array of objects, one for each type of sensitive data that was
    # detected. Each object reports the number of occurrences of a specific
    # type of sensitive data that was detected, and the location of up to 15
    # of those occurrences.
    member detections : ::Array(AWS::Macie2::DefaultDetection), "detections"

    # The total number of occurrences of the sensitive data that was
    # detected.
    member total_count : ::Int64, "totalCount"

    define_shape_methods
  end

  # For a finding, the category of sensitive data that was detected and
  # produced the finding. For a managed data identifier, the category of
  # sensitive data that the managed data identifier detects. Possible values
  # are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::SensitiveDataItemCategory, SensitiveDataItemCategory,
    {FinancialInformation, "FINANCIAL_INFORMATION", ""},
    {PersonalInformation, "PERSONAL_INFORMATION", ""},
    {Credentials, "CREDENTIALS", ""},
    {CustomIdentifier, "CUSTOM_IDENTIFIER", ""},
  )

  # Provides aggregated statistical data for sensitive data discovery
  # metrics that apply to S3 buckets. Each field contains aggregated data
  # for all the buckets that have a sensitivity score (sensitivityScore) of
  # a specified value or within a specified range
  # (BucketStatisticsBySensitivity). If automated sensitive data discovery
  # is currently disabled for your account, the value for most fields is 0.
  class SensitivityAggregations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total storage size, in bytes, of all the objects that Amazon Macie
    # can analyze in the buckets. These objects use a supported storage
    # class and have a file name extension for a supported file or storage
    # format.
    #
    # If versioning is enabled for any of the buckets, this value is based
    # on the size of the latest version of each applicable object in the
    # buckets. This value doesn't reflect the storage size of all versions
    # of all applicable objects in the buckets.
    member classifiable_size_in_bytes : ::Int64, "classifiableSizeInBytes"

    # The total number of buckets that are publicly accessible due to a
    # combination of permissions settings for each bucket.
    member publicly_accessible_count : ::Int64, "publiclyAccessibleCount"

    # The total number of buckets.
    member total_count : ::Int64, "totalCount"

    # The total storage size, in bytes, of the buckets.
    #
    # If versioning is enabled for any of the buckets, this value is based
    # on the size of the latest version of each object in the buckets. This
    # value doesn't reflect the storage size of all versions of the objects
    # in the buckets.
    member total_size_in_bytes : ::Int64, "totalSizeInBytes"

    define_shape_methods
  end

  # Specifies managed data identifiers to exclude (not use) when performing
  # automated sensitive data discovery. For information about the managed
  # data identifiers that Amazon Macie currently provides, see [Using
  # managed data
  # identifiers](https://docs.aws.amazon.com/macie/latest/user/managed-data-identifiers.html)
  # in the *Amazon Macie User Guide*.
  class SensitivityInspectionTemplateExcludes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of unique identifiers, one for each managed data identifier
    # to exclude. To retrieve a list of valid values, use the
    # ListManagedDataIdentifiers operation.
    member managed_data_identifier_ids : ::Array(::String), "managedDataIdentifierIds"

    define_shape_methods
  end

  # Specifies the allow lists, custom data identifiers, and managed data
  # identifiers to include (use) when performing automated sensitive data
  # discovery. The configuration must specify at least one custom data
  # identifier or managed data identifier. For information about the managed
  # data identifiers that Amazon Macie currently provides, see [Using
  # managed data
  # identifiers](https://docs.aws.amazon.com/macie/latest/user/managed-data-identifiers.html)
  # in the *Amazon Macie User Guide*.
  class SensitivityInspectionTemplateIncludes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of unique identifiers, one for each allow list to include.
    member allow_list_ids : ::Array(::String), "allowListIds"

    # An array of unique identifiers, one for each custom data identifier to
    # include.
    member custom_data_identifier_ids : ::Array(::String), "customDataIdentifierIds"

    # An array of unique identifiers, one for each managed data identifier
    # to include.
    #
    # Amazon Macie uses these managed data identifiers in addition to
    # managed data identifiers that are subsequently released and
    # recommended for automated sensitive data discovery. To retrieve a list
    # of valid values for the managed data identifiers that are currently
    # available, use the ListManagedDataIdentifiers operation.
    member managed_data_identifier_ids : ::Array(::String), "managedDataIdentifierIds"

    define_shape_methods
  end

  # Provides information about the sensitivity inspection template for an
  # Amazon Macie account.
  class SensitivityInspectionTemplatesEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the sensitivity inspection template.
    member id : ::String, "id"

    # The name of the sensitivity inspection template:
    # automated-sensitive-data-discovery.
    member name : ::String, "name"

    define_shape_methods
  end

  # Provides information about the default server-side encryption settings
  # for an S3 bucket or the encryption settings for an S3 object.
  class ServerSideEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The server-side encryption algorithm that's used when storing data in
    # the bucket or object. If default encryption settings aren't configured
    # for the bucket or the object isn't encrypted using server-side
    # encryption, this value is NONE.
    member encryption_type : (AWS::Macie2::EncryptionType | ::String), "encryptionType", converter: AWS::Macie2::Converters::EncryptionType

    # The Amazon Resource Name (ARN) or unique identifier (key ID) for the
    # KMS key that's used to encrypt data in the bucket or the object. This
    # value is null if an KMS key isn't used to encrypt the data.
    member kms_master_key_id : ::String, "kmsMasterKeyId"

    define_shape_methods
  end

  # Specifies a current quota for an Amazon Macie account.
  class ServiceLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the account has met the quota that corresponds to
    # the metric specified by the UsageByAccount.type field in the response.
    member is_service_limited : ::Bool, "isServiceLimited"

    # The unit of measurement for the value specified by the value field.
    member unit : (AWS::Macie2::Unit | ::String), "unit", converter: AWS::Macie2::Converters::Unit

    # The value for the metric specified by the UsageByAccount.type field in
    # the response.
    member value : ::Int64, "value"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred due to one or more
  # service quotas for an account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about a session that was created for an entity that
  # performed an action by using temporary security credentials.
  class SessionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time when the credentials were issued, and whether the
    # credentials were authenticated with a multi-factor authentication
    # (MFA) device.
    member attributes : AWS::Macie2::SessionContextAttributes, "attributes"

    # The source and type of credentials that were issued to the entity.
    member session_issuer : AWS::Macie2::SessionIssuer, "sessionIssuer"

    define_shape_methods
  end

  # Provides information about the context in which temporary security
  # credentials were issued to an entity.
  class SessionContextAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time, in UTC and ISO 8601 format, when the credentials
    # were issued.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::DateTimeStringConverter

    # Specifies whether the credentials were authenticated with a
    # multi-factor authentication (MFA) device.
    member mfa_authenticated : ::Bool, "mfaAuthenticated"

    define_shape_methods
  end

  # Provides information about the source and type of temporary security
  # credentials that were issued to an entity.
  class SessionIssuer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account that owns
    # the entity that was used to get the credentials.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the source account, Identity and
    # Access Management (IAM) user, or role that was used to get the
    # credentials.
    member arn : ::String, "arn"

    # The unique identifier for the entity that was used to get the
    # credentials.
    member principal_id : ::String, "principalId"

    # The source of the temporary security credentials, such as Root,
    # IAMUser, or Role.
    member type_ : ::String, "type"

    # The name or alias of the user or role that issued the session. This
    # value is null if the credentials were obtained from a root account
    # that doesn't have an alias.
    member user_name : ::String, "userName"

    define_shape_methods
  end

  # Provides the numerical and qualitative representations of a finding's
  # severity.
  class Severity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The qualitative representation of the finding's severity, ranging from
    # Low (least severe) to High (most severe).
    member description : (AWS::Macie2::SeverityDescription | ::String), "description", converter: AWS::Macie2::Converters::SeverityDescription

    # The numerical representation of the finding's severity, ranging from 1
    # (least severe) to 3 (most severe).
    member score : ::Int64, "score"

    define_shape_methods
  end

  # The qualitative representation of the finding's severity. Possible
  # values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::SeverityDescription, SeverityDescription,
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  # Specifies a severity level for findings that a custom data identifier
  # produces. A severity level determines which severity is assigned to the
  # findings, based on the number of occurrences of text that match the
  # custom data identifier's detection criteria.
  class SeverityLevel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum number of occurrences of text that must match the custom
    # data identifier's detection criteria in order to produce a finding
    # with the specified severity (severity).
    member occurrences_threshold : ::Int64, "occurrencesThreshold", required: true

    # **Required.**
    # The severity to assign to a finding: if the number of occurrences is
    # greater than or equal to the specified threshold
    # (occurrencesThreshold); and, if applicable, the number of occurrences
    # is less than the threshold for the next consecutive severity level for
    # the custom data identifier, moving from LOW to HIGH.
    member severity : (AWS::Macie2::DataIdentifierSeverity | ::String), "severity", converter: AWS::Macie2::Converters::DataIdentifierSeverity, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Macie2::SharedAccess, SharedAccess,
    {External, "EXTERNAL", ""},
    {Internal, "INTERNAL", ""},
    {NotShared, "NOT_SHARED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Specifies a property-based condition that determines whether an S3
  # bucket is included or excluded from a classification job.
  class SimpleCriterionForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. Valid values are EQ (equals) and
    # NE (not equals).
    member comparator : (AWS::Macie2::JobComparator | ::String), "comparator", converter: AWS::Macie2::Converters::JobComparator

    # The property to use in the condition.
    member key : (AWS::Macie2::SimpleCriterionKeyForJob | ::String), "key", converter: AWS::Macie2::Converters::SimpleCriterionKeyForJob

    # An array that lists one or more values to use in the condition. If you
    # specify multiple values, Amazon Macie uses OR logic to join the
    # values. Valid values for each supported property (key) are:
    #
    # - ACCOUNT_ID - A string that represents the unique identifier for the
    #   Amazon Web Services account that owns the bucket.
    # - S3_BUCKET_EFFECTIVE_PERMISSION - A string that represents an
    #   enumerated value that Macie defines for the
    #   [BucketPublicAccess.effectivePermission](https://docs.aws.amazon.com/macie/latest/APIReference/datasources-s3.html#datasources-s3-prop-bucketpublicaccess-effectivepermission)
    #   property of a bucket.
    # - S3_BUCKET_NAME - A string that represents the name of a bucket.
    # - S3_BUCKET_SHARED_ACCESS - A string that represents an enumerated
    #   value that Macie defines for the
    #   [BucketMetadata.sharedAccess](https://docs.aws.amazon.com/macie/latest/APIReference/datasources-s3.html#datasources-s3-prop-bucketmetadata-sharedaccess)
    #   property of a bucket.
    #
    # Values are case sensitive. Also, Macie doesn't support use of partial
    # values or wildcard characters in these values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # The property to use in a condition that determines whether an S3 bucket
  # is included or excluded from a classification job. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::SimpleCriterionKeyForJob, SimpleCriterionKeyForJob,
    {AccountId, "ACCOUNT_ID", ""},
    {S3BucketName, "S3_BUCKET_NAME", ""},
    {S3BucketEffectivePermission, "S3_BUCKET_EFFECTIVE_PERMISSION", ""},
    {S3BucketSharedAccess, "S3_BUCKET_SHARED_ACCESS", ""},
  )

  # Specifies a property-based condition that determines whether an S3
  # object is included or excluded from a classification job.
  class SimpleScopeTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. Valid values for each supported
    # property (key) are:
    #
    # - OBJECT_EXTENSION - EQ (equals) or NE (not equals)
    # - OBJECT_KEY - STARTS_WITH
    # - OBJECT_LAST_MODIFIED_DATE - EQ (equals), GT (greater than), GTE
    #   (greater than or equals), LT (less than), LTE (less than or equals),
    #   or NE (not equals)
    # - OBJECT_SIZE - EQ (equals), GT (greater than), GTE (greater than or
    #   equals), LT (less than), LTE (less than or equals), or NE (not
    #   equals)
    member comparator : (AWS::Macie2::JobComparator | ::String), "comparator", converter: AWS::Macie2::Converters::JobComparator

    # The object property to use in the condition.
    member key : (AWS::Macie2::ScopeFilterKey | ::String), "key", converter: AWS::Macie2::Converters::ScopeFilterKey

    # An array that lists the values to use in the condition. If the value
    # for the key property is OBJECT_EXTENSION or OBJECT_KEY, this array can
    # specify multiple values and Amazon Macie uses OR logic to join the
    # values. Otherwise, this array can specify only one value.
    #
    # Valid values for each supported property (key) are:
    #
    # - OBJECT_EXTENSION - A string that represents the file name extension
    #   of an object. For example: docx or pdf
    # - OBJECT_KEY - A string that represents the key prefix (folder name or
    #   path) of an object. For example: logs or awslogs/eventlogs. This
    #   value applies a condition to objects whose keys (names) begin with
    #   the specified value.
    # - OBJECT_LAST_MODIFIED_DATE - The date and time (in UTC and extended
    #   ISO 8601 format) when an object was created or last changed,
    #   whichever is latest. For example: 2023-09-24T14:31:13Z
    # - OBJECT_SIZE - An integer that represents the storage size (in bytes)
    #   of an object.
    #
    # Macie doesn't support use of wildcard characters in these values.
    # Also, string values are case sensitive.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Specifies criteria for sorting the results of a request for findings.
  class SortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the property to sort the results by. Valid values are:
    # count, createdAt, policyDetails.action.apiCallDetails.firstSeen,
    # policyDetails.action.apiCallDetails.lastSeen, resourcesAffected,
    # severity.score, type, and updatedAt.
    member attribute_name : ::String, "attributeName"

    # The sort order to apply to the results, based on the value for the
    # property specified by the attributeName property. Valid values are:
    # ASC, sort the results in ascending order; and, DESC, sort the results
    # in descending order.
    member order_by : (AWS::Macie2::OrderBy | ::String), "orderBy", converter: AWS::Macie2::Converters::OrderBy

    define_shape_methods
  end

  # Provides processing statistics for a classification job.
  class Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate number of objects that the job has yet to process
    # during its current run.
    member approximate_number_of_objects_to_process : ::Float64, "approximateNumberOfObjectsToProcess", converter: AWS::JSON::Float64Converter

    # The number of times that the job has run.
    member number_of_runs : ::Float64, "numberOfRuns", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The storage class of the S3 object. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::StorageClass, StorageClass,
    {Standard, "STANDARD", ""},
    {ReducedRedundancy, "REDUCED_REDUNDANCY", ""},
    {StandardIa, "STANDARD_IA", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
    {DeepArchive, "DEEP_ARCHIVE", ""},
    {OnezoneIa, "ONEZONE_IA", ""},
    {Glacier, "GLACIER", ""},
    {GlacierIr, "GLACIER_IR", ""},
    {Outposts, "OUTPOSTS", ""},
  )

  # Specifies a custom data identifier or managed data identifier that
  # detected a type of sensitive data to exclude from an S3 bucket's
  # sensitivity score.
  class SuppressDataIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the custom data identifier or managed data
    # identifier that detected the type of sensitive data to exclude from
    # the score.
    member id : ::String, "id"

    # The type of data identifier that detected the sensitive data. Possible
    # values are: CUSTOM, for a custom data identifier; and, MANAGED, for a
    # managed data identifier.
    member type_ : (AWS::Macie2::DataIdentifierType | ::String), "type", converter: AWS::Macie2::Converters::DataIdentifierType

    define_shape_methods
  end

  # Specifies a tag-based condition that determines whether an S3 bucket is
  # included or excluded from a classification job.
  class TagCriterionForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. Valid values are EQ (equals) and
    # NE (not equals).
    member comparator : (AWS::Macie2::JobComparator | ::String), "comparator", converter: AWS::Macie2::Converters::JobComparator

    # The tag keys, tag values, or tag key and value pairs to use in the
    # condition.
    member tag_values : ::Array(AWS::Macie2::TagCriterionPairForJob), "tagValues"

    define_shape_methods
  end

  # Specifies a tag key, a tag value, or a tag key and value (as a pair) to
  # use in a tag-based condition that determines whether an S3 bucket is
  # included or excluded from a classification job. Tag keys and values are
  # case sensitive. Also, Amazon Macie doesn't support use of partial values
  # or wildcard characters in tag-based conditions.
  class TagCriterionPairForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value for the tag key to use in the condition.
    member key : ::String, "key"

    # The tag value to use in the condition.
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A map of key-value pairs that specifies the tags to associate with the
    # resource.
    #
    # A resource can have a maximum of 50 tags. Each tag consists of a tag
    # key and an associated tag value. The maximum length of a tag key is
    # 128 characters. The maximum length of a tag value is 256 characters.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies a tag-based condition that determines whether an S3 object is
  # included or excluded from a classification job.
  class TagScopeTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. Valid values are EQ (equals) or
    # NE (not equals).
    member comparator : (AWS::Macie2::JobComparator | ::String), "comparator", converter: AWS::Macie2::Converters::JobComparator

    # The object property to use in the condition. The only valid value is
    # TAG.
    member key : ::String, "key"

    # The tag keys or tag key and value pairs to use in the condition. To
    # specify only tag keys in a condition, specify the keys in this array
    # and set the value for each associated tag value to an empty string.
    member tag_values : ::Array(AWS::Macie2::TagValuePair), "tagValues"

    # The type of object to apply the condition to.
    member target : (AWS::Macie2::TagTarget | ::String), "target", converter: AWS::Macie2::Converters::TagTarget

    define_shape_methods
  end

  # The type of object to apply a tag-based condition to. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::TagTarget, TagTarget,
    {S3Object, "S3_OBJECT", ""},
  )

  # Specifies a tag key or tag key and value pair to use in a tag-based
  # condition that determines whether an S3 object is included or excluded
  # from a classification job. Tag keys and values are case sensitive. Also,
  # Amazon Macie doesn't support use of partial values or wildcard
  # characters in tag-based conditions.
  class TagValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value for the tag key to use in the condition.
    member key : ::String, "key"

    # The tag value, associated with the specified tag key (key), to use in
    # the condition. To specify only a tag key for a condition, specify the
    # tag key for the key property and set this value to an empty string.
    member value : ::String, "value"

    define_shape_methods
  end

  class TestCustomDataIdentifierRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array that lists specific character sequences (*ignore words*) to
    # exclude from the results. If the text matched by the regular
    # expression contains any string in this array, Amazon Macie ignores it.
    # The array can contain as many as 10 ignore words. Each ignore word can
    # contain 4-90 UTF-8 characters. Ignore words are case sensitive.
    member ignore_words : ::Array(::String), "ignoreWords"

    # An array that lists specific character sequences (*keywords*), one of
    # which must precede and be within proximity (maximumMatchDistance) of
    # the regular expression to match. The array can contain as many as 50
    # keywords. Each keyword can contain 3-90 UTF-8 characters. Keywords
    # aren't case sensitive.
    member keywords : ::Array(::String), "keywords"

    # The maximum number of characters that can exist between the end of at
    # least one complete character sequence specified by the keywords array
    # and the end of the text that matches the regex pattern. If a complete
    # keyword precedes all the text that matches the pattern and the keyword
    # is within the specified distance, Amazon Macie includes the result.
    # The distance can be 1-300 characters. The default value is 50.
    member maximum_match_distance : ::Int32, "maximumMatchDistance"

    # **Required.**
    # The regular expression (*regex*) that defines the pattern to match.
    # The expression can contain as many as 512 characters.
    member regex : ::String, "regex", required: true

    # **Required.**
    # The sample text to inspect by using the custom data identifier. The
    # text can contain as many as 1,000 characters.
    member sample_text : ::String, "sampleText", required: true

    define_shape_methods
  end

  class TestCustomDataIdentifierResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of occurrences of sample text that matched the criteria
    # specified by the custom data identifier.
    member match_count : ::Int32, "matchCount"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred because too many
  # requests were sent during a certain amount of time.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # An inclusive time period that Amazon Macie usage data applies to.
  # Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::TimeRange, TimeRange,
    {MonthToDate, "MONTH_TO_DATE", ""},
    {Past30Days, "PAST_30_DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Macie2::Type, Type,
    {None, "NONE", ""},
    {Aes256, "AES256", ""},
    {AwsKms, "aws:kms", ""},
    {AwsKmsDsse, "aws:kms:dsse", ""},
  )

  # Specifies why occurrences of sensitive data can't be retrieved for a
  # finding. Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::UnavailabilityReasonCode, UnavailabilityReasonCode,
    {ObjectExceedsSizeQuota, "OBJECT_EXCEEDS_SIZE_QUOTA", ""},
    {UnsupportedObjectType, "UNSUPPORTED_OBJECT_TYPE", ""},
    {UnsupportedFindingType, "UNSUPPORTED_FINDING_TYPE", ""},
    {InvalidClassificationResult, "INVALID_CLASSIFICATION_RESULT", ""},
    {ObjectUnavailable, "OBJECT_UNAVAILABLE", ""},
    {AccountNotInOrganization, "ACCOUNT_NOT_IN_ORGANIZATION", ""},
    {MissingGetMemberPermission, "MISSING_GET_MEMBER_PERMISSION", ""},
    {RoleTooPermissive, "ROLE_TOO_PERMISSIVE", ""},
    {MemberRoleTooPermissive, "MEMBER_ROLE_TOO_PERMISSIVE", ""},
    {InvalidResultSignature, "INVALID_RESULT_SIGNATURE", ""},
    {ResultNotSigned, "RESULT_NOT_SIGNED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Macie2::Unit, Unit,
    {Terabytes, "TERABYTES", ""},
  )

  struct UnprocessableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of error that occurred and prevented Amazon Macie from
    # retrieving occurrences of sensitive data reported by the finding.
    # Possible values are:
    #
    # - ACCOUNT_NOT_IN_ORGANIZATION - The affected account isn't currently
    #   part of your organization. Or the account is part of your
    #   organization but Macie isn't currently enabled for the account.
    #   You're not allowed to access the affected S3 object by using Macie.
    # - INVALID_CLASSIFICATION_RESULT - There isn't a corresponding
    #   sensitive data discovery result for the finding. Or the
    #   corresponding sensitive data discovery result isn't available in the
    #   current Amazon Web Services Region, is malformed or corrupted, or
    #   uses an unsupported storage format. Macie can't verify the location
    #   of the sensitive data to retrieve.
    # - INVALID_RESULT_SIGNATURE - The corresponding sensitive data
    #   discovery result is stored in an S3 object that wasn't signed by
    #   Macie. Macie can't verify the integrity and authenticity of the
    #   sensitive data discovery result. Therefore, Macie can't verify the
    #   location of the sensitive data to retrieve.
    # - MEMBER_ROLE_TOO_PERMISSIVE - The trust or permissions policy for the
    #   IAM role in the affected member account doesn't meet Macie
    #   requirements for restricting access to the role. Or the role's trust
    #   policy doesn't specify the correct external ID for your
    #   organization. Macie can't assume the role to retrieve the sensitive
    #   data.
    # - MISSING_GET_MEMBER_PERMISSION - You're not allowed to retrieve
    #   information about the association between your account and the
    #   affected account. Macie can't determine whether you’re allowed to
    #   access the affected S3 object as the delegated Macie administrator
    #   for the affected account.
    # - OBJECT_EXCEEDS_SIZE_QUOTA - The storage size of the affected S3
    #   object exceeds the size quota for retrieving occurrences of
    #   sensitive data from this type of file.
    # - OBJECT_UNAVAILABLE - The affected S3 object isn't available. The
    #   object was renamed, moved, deleted, or changed after Macie created
    #   the finding. Or the object is encrypted with an KMS key that isn’t
    #   available. For example, the key is disabled, is scheduled for
    #   deletion, or was deleted.
    # - RESULT_NOT_SIGNED - The corresponding sensitive data discovery
    #   result is stored in an S3 object that hasn't been signed. Macie
    #   can't verify the integrity and authenticity of the sensitive data
    #   discovery result. Therefore, Macie can't verify the location of the
    #   sensitive data to retrieve.
    # - ROLE_TOO_PERMISSIVE - Your account is configured to retrieve
    #   occurrences of sensitive data by using an IAM role whose trust or
    #   permissions policy doesn't meet Macie requirements for restricting
    #   access to the role. Macie can’t assume the role to retrieve the
    #   sensitive data.
    # - UNSUPPORTED_FINDING_TYPE - The specified finding isn't a sensitive
    #   data finding.
    # - UNSUPPORTED_OBJECT_TYPE - The affected S3 object uses a file or
    #   storage format that Macie doesn't support for retrieving occurrences
    #   of sensitive data.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred due to an
  # unprocessable entity.
  class UnprocessableEntityException < ServiceError
    json_error UnprocessableEntityExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about an account-related request that hasn't been
  # processed.
  class UnprocessedAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID for the account that the request
    # applies to.
    member account_id : ::String, "accountId"

    # The source of the issue or delay in processing the request.
    member error_code : (AWS::Macie2::ErrorCode | ::String), "errorCode", converter: AWS::Macie2::Converters::ErrorCode

    # The reason why the request hasn't been processed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # One or more tags (keys) to remove from the resource. In an HTTP
    # request to remove multiple tags, append the tagKeys parameter and
    # argument for each tag to remove, separated by an ampersand (&).
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAllowListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The criteria that specify the text or text pattern to ignore. The
    # criteria can be the location and name of an S3 object that lists
    # specific text to ignore (s3WordsList), or a regular expression that
    # defines a text pattern to ignore (regex).
    #
    # You can change a list's underlying criteria, such as the name of the
    # S3 object or the regular expression to use. However, you can't change
    # the type from s3WordsList to regex or the other way around.
    member criteria : AWS::Macie2::AllowListCriteria, "criteria", required: true

    # A custom description of the allow list. The description can contain as
    # many as 512 characters.
    member description : ::String, "description"

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # A custom name for the allow list. The name can contain as many as 128
    # characters.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class UpdateAllowListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the allow list.
    member arn : ::String, "arn"

    # The unique identifier for the allow list.
    member id : ::String, "id"

    define_shape_methods
  end

  class UpdateAutomatedDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to automatically enable automated sensitive data
    # discovery for accounts in the organization. Valid values are: ALL
    # (default), enable it for all existing accounts and new member
    # accounts; NEW, enable it only for new member accounts; and, NONE,
    # don't enable it for any accounts.
    #
    # If you specify NEW or NONE, automated sensitive data discovery
    # continues to be enabled for any existing accounts that it's currently
    # enabled for. To enable or disable it for individual member accounts,
    # specify NEW or NONE, and then enable or disable it for each account by
    # using the BatchUpdateAutomatedDiscoveryAccounts operation.
    member auto_enable_organization_members : (AWS::Macie2::AutoEnableMode | ::String), "autoEnableOrganizationMembers", converter: AWS::Macie2::Converters::AutoEnableMode

    # **Required.**
    # The new status of automated sensitive data discovery for the
    # organization or account. Valid values are: ENABLED, start or resume
    # all automated sensitive data discovery activities; and, DISABLED, stop
    # performing all automated sensitive data discovery activities.
    #
    # If you specify DISABLED for an administrator account, you also disable
    # automated sensitive data discovery for all member accounts in the
    # organization.
    member status : (AWS::Macie2::AutomatedDiscoveryStatus | ::String), "status", converter: AWS::Macie2::Converters::AutomatedDiscoveryStatus, required: true

    define_shape_methods
  end

  class UpdateAutomatedDiscoveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateClassificationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the classification job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The new status for the job. Valid values are:
    #
    # - CANCELLED - Stops the job permanently and cancels it. This value is
    #   valid only if the job's current status is IDLE, PAUSED, RUNNING, or
    #   USER_PAUSED. If you specify this value and the job's current status
    #   is RUNNING, Amazon Macie immediately begins to stop all processing
    #   tasks for the job. You can't resume or restart a job after you
    #   cancel it.
    # - RUNNING - Resumes the job. This value is valid only if the job's
    #   current status is USER_PAUSED. If you paused the job while it was
    #   actively running and you specify this value less than 30 days after
    #   you paused the job, Macie immediately resumes processing from the
    #   point where you paused the job. Otherwise, Macie resumes the job
    #   according to the schedule and other settings for the job.
    # - USER_PAUSED - Pauses the job temporarily. This value is valid only
    #   if the job's current status is IDLE, PAUSED, or RUNNING. If you
    #   specify this value and the job's current status is RUNNING, Macie
    #   immediately begins to pause all processing tasks for the job. If you
    #   pause a one-time job and you don't resume it within 30 days, the job
    #   expires and Macie cancels the job. If you pause a recurring job when
    #   its status is RUNNING and you don't resume it within 30 days, the
    #   job run expires and Macie cancels the run. To check the expiration
    #   date, refer to the UserPausedDetails.jobExpiresAt property.
    member job_status : (AWS::Macie2::JobStatus | ::String), "jobStatus", converter: AWS::Macie2::Converters::JobStatus, required: true

    define_shape_methods
  end

  class UpdateClassificationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateClassificationScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The S3 buckets to add or remove from the exclusion list defined by the
    # classification scope.
    member s3 : AWS::Macie2::S3ClassificationScopeUpdate, "s3"

    define_shape_methods
  end

  class UpdateClassificationScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFindingsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to perform on findings that match the filter criteria
    # (findingCriteria). Valid values are: ARCHIVE, suppress (automatically
    # archive) the findings; and, NOOP, don't perform any action on the
    # findings.
    member action : (AWS::Macie2::FindingsFilterAction | ::String), "action", converter: AWS::Macie2::Converters::FindingsFilterAction

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # A custom description of the filter. The description can contain as
    # many as 512 characters.
    #
    # We strongly recommend that you avoid including any sensitive data in
    # the description of a filter. Other users of your account might be able
    # to see this description, depending on the actions that they're allowed
    # to perform in Amazon Macie.
    member description : ::String, "description"

    # The criteria to use to filter findings.
    member finding_criteria : AWS::Macie2::FindingCriteria, "findingCriteria"

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A custom name for the filter. The name must contain at least 3
    # characters and can contain as many as 64 characters.
    #
    # We strongly recommend that you avoid including any sensitive data in
    # the name of a filter. Other users of your account might be able to see
    # this name, depending on the actions that they're allowed to perform in
    # Amazon Macie.
    member name : ::String, "name"

    # The position of the filter in the list of saved filters on the Amazon
    # Macie console. This value also determines the order in which the
    # filter is applied to findings, relative to other filters that are also
    # applied to the findings.
    member position : ::Int32, "position"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateFindingsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the filter that was updated.
    member arn : ::String, "arn"

    # The unique identifier for the filter that was updated.
    member id : ::String, "id"

    define_shape_methods
  end

  class UpdateMacieSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies how often to publish updates to policy findings for the
    # account. This includes publishing updates to Security Hub and Amazon
    # EventBridge (formerly Amazon CloudWatch Events).
    member finding_publishing_frequency : (AWS::Macie2::FindingPublishingFrequency | ::String), "findingPublishingFrequency", converter: AWS::Macie2::Converters::FindingPublishingFrequency

    # Specifies a new status for the account. Valid values are: ENABLED,
    # resume all Amazon Macie activities for the account; and, PAUSED,
    # suspend all Macie activities for the account.
    member status : (AWS::Macie2::MacieStatus | ::String), "status", converter: AWS::Macie2::Converters::MacieStatus

    define_shape_methods
  end

  class UpdateMacieSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMemberSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # Specifies the new status for the account. Valid values are: ENABLED,
    # resume all Amazon Macie activities for the account; and, PAUSED,
    # suspend all Macie activities for the account.
    member status : (AWS::Macie2::MacieStatus | ::String), "status", converter: AWS::Macie2::Converters::MacieStatus, required: true

    define_shape_methods
  end

  class UpdateMemberSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to enable Amazon Macie automatically for accounts
    # that are added to the organization in Organizations.
    member auto_enable : ::Bool, "autoEnable", required: true

    define_shape_methods
  end

  class UpdateOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceProfileDetectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that the request
    # applies to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # An array of objects, one for each custom data identifier or managed
    # data identifier that detected a type of sensitive data to exclude from
    # the bucket's score. To include all sensitive data types in the score,
    # don't specify any values for this array.
    member suppress_data_identifiers : ::Array(AWS::Macie2::SuppressDataIdentifier), "suppressDataIdentifiers"

    define_shape_methods
  end

  class UpdateResourceProfileDetectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that the request
    # applies to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # The new sensitivity score for the bucket. Valid values are: 100,
    # assign the maximum score and apply the *Sensitive* label to the
    # bucket; and, null (empty), assign a score that Amazon Macie calculates
    # automatically after you submit the request.
    member sensitivity_score_override : ::Int32, "sensitivityScoreOverride"

    define_shape_methods
  end

  class UpdateResourceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the access method and settings to use when retrieving
  # occurrences of sensitive data reported by findings. If your request
  # specifies an Identity and Access Management (IAM) role to assume, Amazon
  # Macie verifies that the role exists and the attached policies are
  # configured correctly. If there's an issue, Macie returns an error. For
  # information about addressing the issue, see [Configuration options for
  # retrieving sensitive data
  # samples](https://docs.aws.amazon.com/macie/latest/user/findings-retrieve-sd-options.html)
  # in the *Amazon Macie User Guide*.
  class UpdateRetrievalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The access method to use when retrieving sensitive data from affected
    # S3 objects. Valid values are: ASSUME_ROLE, assume an IAM role that is
    # in the affected Amazon Web Services account and delegates access to
    # Amazon Macie; and, CALLER_CREDENTIALS, use the credentials of the IAM
    # user who requests the sensitive data. If you specify ASSUME_ROLE, also
    # specify the name of an existing IAM role for Macie to assume
    # (roleName).
    #
    # **Important:**
    #
    # If you change this value from ASSUME_ROLE to CALLER_CREDENTIALS for an
    # existing configuration, Macie permanently deletes the external ID and
    # role name currently specified for the configuration. These settings
    # can't be recovered after they're deleted.
    member retrieval_mode : (AWS::Macie2::RetrievalMode | ::String), "retrievalMode", converter: AWS::Macie2::Converters::RetrievalMode, required: true

    # The name of the IAM role that is in the affected Amazon Web Services
    # account and Amazon Macie is allowed to assume when retrieving
    # sensitive data from affected S3 objects for the account. The trust and
    # permissions policies for the role must meet all requirements for Macie
    # to assume the role.
    member role_name : ::String, "roleName"

    define_shape_methods
  end

  class UpdateRevealConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The KMS key to use to encrypt the sensitive data, and the status of
    # the configuration for the Amazon Macie account.
    member configuration : AWS::Macie2::RevealConfiguration, "configuration", required: true

    # The access method and settings to use when retrieving the sensitive
    # data.
    member retrieval_configuration : AWS::Macie2::UpdateRetrievalConfiguration, "retrievalConfiguration"

    define_shape_methods
  end

  class UpdateRevealConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The KMS key to use to encrypt the sensitive data, and the status of
    # the configuration for the Amazon Macie account.
    member configuration : AWS::Macie2::RevealConfiguration, "configuration"

    # The access method and settings to use when retrieving the sensitive
    # data.
    member retrieval_configuration : AWS::Macie2::RetrievalConfiguration, "retrievalConfiguration"

    define_shape_methods
  end

  class UpdateSensitivityInspectionTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A custom description of the template. The description can contain as
    # many as 200 characters.
    member description : ::String, "description"

    # The managed data identifiers to explicitly exclude (not use) when
    # performing automated sensitive data discovery.
    #
    # To exclude an allow list or custom data identifier that's currently
    # included by the template, update the values for the
    # SensitivityInspectionTemplateIncludes.allowListIds and
    # SensitivityInspectionTemplateIncludes.customDataIdentifierIds
    # properties, respectively.
    member excludes : AWS::Macie2::SensitivityInspectionTemplateExcludes, "excludes"

    # **Required.**
    # The unique identifier for the Amazon Macie resource that the request
    # applies to.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The allow lists, custom data identifiers, and managed data identifiers
    # to explicitly include (use) when performing automated sensitive data
    # discovery.
    member includes : AWS::Macie2::SensitivityInspectionTemplateIncludes, "includes"

    define_shape_methods
  end

  class UpdateSensitivityInspectionTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides data for a specific usage metric and the corresponding quota
  # for an Amazon Macie account.
  class UsageByAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of currency that the value for the metric (estimatedCost) is
    # reported in.
    member currency : (AWS::Macie2::Currency | ::String), "currency", converter: AWS::Macie2::Converters::Currency

    # The estimated value for the metric.
    member estimated_cost : ::String, "estimatedCost"

    # The current value for the quota that corresponds to the metric
    # specified by the type field.
    member service_limit : AWS::Macie2::ServiceLimit, "serviceLimit"

    # The name of the metric. Possible values are:
    # AUTOMATED_OBJECT_MONITORING, to monitor S3 objects for automated
    # sensitive data discovery; AUTOMATED_SENSITIVE_DATA_DISCOVERY, to
    # analyze S3 objects for automated sensitive data discovery;
    # DATA_INVENTORY_EVALUATION, to monitor S3 buckets; and,
    # SENSITIVE_DATA_DISCOVERY, to run classification jobs.
    member type_ : (AWS::Macie2::UsageType | ::String), "type", converter: AWS::Macie2::Converters::UsageType

    define_shape_methods
  end

  # Provides quota and aggregated usage data for an Amazon Macie account.
  class UsageRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account that the
    # data applies to.
    member account_id : ::String, "accountId"

    # The date and time, in UTC and extended ISO 8601 format, when the free
    # trial of automated sensitive data discovery started for the account.
    # This value is null if automated sensitive data discovery hasn't been
    # enabled for the account.
    member automated_discovery_free_trial_start_date : ::Time, "automatedDiscoveryFreeTrialStartDate", converter: AWS::JSON::DateTimeStringConverter

    # The date and time, in UTC and extended ISO 8601 format, when the
    # Amazon Macie free trial started for the account.
    member free_trial_start_date : ::Time, "freeTrialStartDate", converter: AWS::JSON::DateTimeStringConverter

    # An array of objects that contains usage data and quotas for the
    # account. Each object contains the data for a specific usage metric and
    # the corresponding quota.
    member usage : ::Array(AWS::Macie2::UsageByAccount), "usage"

    define_shape_methods
  end

  # Specifies a condition for filtering the results of a query for quota and
  # usage data for one or more Amazon Macie accounts.
  class UsageStatisticsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator to use in the condition. If the value for the key
    # property is accountId, this value must be CONTAINS. If the value for
    # the key property is any other supported field, this value can be EQ,
    # GT, GTE, LT, LTE, or NE.
    member comparator : (AWS::Macie2::UsageStatisticsFilterComparator | ::String), "comparator", converter: AWS::Macie2::Converters::UsageStatisticsFilterComparator

    # The field to use in the condition.
    member key : (AWS::Macie2::UsageStatisticsFilterKey | ::String), "key", converter: AWS::Macie2::Converters::UsageStatisticsFilterKey

    # An array that lists values to use in the condition, based on the value
    # for the field specified by the key property. If the value for the key
    # property is accountId, this array can specify multiple values.
    # Otherwise, this array can specify only one value.
    #
    # Valid values for each supported field are:
    #
    # - accountId - The unique identifier for an Amazon Web Services
    #   account.
    # - freeTrialStartDate - The date and time, in UTC and extended ISO 8601
    #   format, when the Amazon Macie free trial started for an account.
    # - serviceLimit - A Boolean (true or false) value that indicates
    #   whether an account has reached its monthly quota.
    # - total - A string that represents the current estimated cost for an
    #   account.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # The operator to use in a condition that filters the results of a query
  # for Amazon Macie account quotas and usage data. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::UsageStatisticsFilterComparator, UsageStatisticsFilterComparator,
    {Gt, "GT", ""},
    {Gte, "GTE", ""},
    {Lt, "LT", ""},
    {Lte, "LTE", ""},
    {Eq, "EQ", ""},
    {Ne, "NE", ""},
    {Contains, "CONTAINS", ""},
  )

  # The field to use in a condition that filters the results of a query for
  # Amazon Macie account quotas and usage data. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::UsageStatisticsFilterKey, UsageStatisticsFilterKey,
    {AccountId, "accountId", ""},
    {ServiceLimit, "serviceLimit", ""},
    {FreeTrialStartDate, "freeTrialStartDate", ""},
    {Total, "total", ""},
  )

  # Specifies criteria for sorting the results of a query for Amazon Macie
  # account quotas and usage data.
  class UsageStatisticsSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The field to sort the results by.
    member key : (AWS::Macie2::UsageStatisticsSortKey | ::String), "key", converter: AWS::Macie2::Converters::UsageStatisticsSortKey

    # The sort order to apply to the results, based on the value for the
    # field specified by the key property. Valid values are: ASC, sort the
    # results in ascending order; and, DESC, sort the results in descending
    # order.
    member order_by : (AWS::Macie2::OrderBy | ::String), "orderBy", converter: AWS::Macie2::Converters::OrderBy

    define_shape_methods
  end

  # The field to use to sort the results of a query for Amazon Macie account
  # quotas and usage data. Valid values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::UsageStatisticsSortKey, UsageStatisticsSortKey,
    {AccountId, "accountId", ""},
    {Total, "total", ""},
    {ServiceLimitValue, "serviceLimitValue", ""},
    {FreeTrialStartDate, "freeTrialStartDate", ""},
  )

  # Provides aggregated data for an Amazon Macie usage metric. The value for
  # the metric reports estimated usage data for an account for the preceding
  # 30 days or the current calendar month to date, depending on the time
  # period (timeRange) specified in the request.
  class UsageTotal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of currency that the value for the metric (estimatedCost) is
    # reported in.
    member currency : (AWS::Macie2::Currency | ::String), "currency", converter: AWS::Macie2::Converters::Currency

    # The estimated value for the metric.
    member estimated_cost : ::String, "estimatedCost"

    # The name of the metric. Possible values are:
    # AUTOMATED_OBJECT_MONITORING, to monitor S3 objects for automated
    # sensitive data discovery; AUTOMATED_SENSITIVE_DATA_DISCOVERY, to
    # analyze S3 objects for automated sensitive data discovery;
    # DATA_INVENTORY_EVALUATION, to monitor S3 buckets; and,
    # SENSITIVE_DATA_DISCOVERY, to run classification jobs.
    member type_ : (AWS::Macie2::UsageType | ::String), "type", converter: AWS::Macie2::Converters::UsageType

    define_shape_methods
  end

  # The name of an Amazon Macie usage metric for an account. Possible values
  # are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::UsageType, UsageType,
    {DataInventoryEvaluation, "DATA_INVENTORY_EVALUATION", ""},
    {SensitiveDataDiscovery, "SENSITIVE_DATA_DISCOVERY", ""},
    {AutomatedSensitiveDataDiscovery, "AUTOMATED_SENSITIVE_DATA_DISCOVERY", ""},
    {AutomatedObjectMonitoring, "AUTOMATED_OBJECT_MONITORING", ""},
  )

  # Provides information about the type and other characteristics of an
  # entity that performed an action on an affected resource.
  class UserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action was performed with temporary security credentials that
    # were obtained using the AssumeRole operation of the Security Token
    # Service (STS) API, the identifiers, session context, and other details
    # about the identity.
    member assumed_role : AWS::Macie2::AssumedRole, "assumedRole"

    # If the action was performed using the credentials for another Amazon
    # Web Services account, the details of that account.
    member aws_account : AWS::Macie2::AwsAccount, "awsAccount"

    # If the action was performed by an Amazon Web Services account that
    # belongs to an Amazon Web Services service, the name of the service.
    member aws_service : AWS::Macie2::AwsService, "awsService"

    # If the action was performed with temporary security credentials that
    # were obtained using the GetFederationToken operation of the Security
    # Token Service (STS) API, the identifiers, session context, and other
    # details about the identity.
    member federated_user : AWS::Macie2::FederatedUser, "federatedUser"

    # If the action was performed using the credentials for an Identity and
    # Access Management (IAM) user, the name and other details about the
    # user.
    member iam_user : AWS::Macie2::IamUser, "iamUser"

    # If the action was performed using the credentials for your Amazon Web
    # Services account, the details of your account.
    member root : AWS::Macie2::UserIdentityRoot, "root"

    # The type of entity that performed the action.
    member type_ : (AWS::Macie2::UserIdentityType | ::String), "type", converter: AWS::Macie2::Converters::UserIdentityType

    define_shape_methods
  end

  # Provides information about an Amazon Web Services account and entity
  # that performed an action on an affected resource. The action was
  # performed using the credentials for your Amazon Web Services account.
  class UserIdentityRoot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the Amazon Web Services account.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the principal that performed the
    # action. The last section of the ARN contains the name of the user or
    # role that performed the action.
    member arn : ::String, "arn"

    # The unique identifier for the entity that performed the action.
    member principal_id : ::String, "principalId"

    define_shape_methods
  end

  # The type of entity that performed the action on the affected resource.
  # Possible values are:
  ::AWS::Core.define_aws_enum(::AWS::Macie2::UserIdentityType, UserIdentityType,
    {AssumedRole, "AssumedRole", ""},
    {IamUser, "IAMUser", ""},
    {FederatedUser, "FederatedUser", ""},
    {Root, "Root", ""},
    {AwsAccount, "AWSAccount", ""},
    {AwsService, "AWSService", ""},
  )

  # Provides information about when a classification job was paused. For a
  # one-time job, this object also specifies when the job will expire and be
  # cancelled if it isn't resumed. For a recurring job, this object also
  # specifies when the paused job run will expire and be cancelled if it
  # isn't resumed. This object is present only if a job's current status
  # (jobStatus) is USER_PAUSED. The information in this object applies only
  # to a job that was paused while it had a status of RUNNING.
  class UserPausedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time, in UTC and extended ISO 8601 format, when the job
    # or job run will expire and be cancelled if you don't resume it first.
    member job_expires_at : ::Time, "jobExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the Health event that Amazon Macie
    # sent to notify you of the job or job run's pending expiration and
    # cancellation. This value is null if a job has been paused for less
    # than 23 days.
    member job_imminent_expiration_health_event_arn : ::String, "jobImminentExpirationHealthEventArn"

    # The date and time, in UTC and extended ISO 8601 format, when you
    # paused the job.
    member job_paused_at : ::Time, "jobPausedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The explanation of the error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # Provides information about an error that occurred due to a syntax error
  # in a request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Specifies a weekly recurrence pattern for running a classification job.
  class WeeklySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The day of the week when Amazon Macie runs the job.
    member day_of_week : (AWS::Macie2::DayOfWeek | ::String), "dayOfWeek", converter: AWS::Macie2::Converters::DayOfWeek

    define_shape_methods
  end
end
