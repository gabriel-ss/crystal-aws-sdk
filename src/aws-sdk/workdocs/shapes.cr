require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkDocs
  class AbortDocumentVersionUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The ID of the version.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ">"
    end
  end

  class ActivateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", authentication_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ActivateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user information.
    member user : AWS::WorkDocs::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the activity information.
  class Activity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The activity type.
    member type_ : (AWS::WorkDocs::ActivityType | ::String), "Type", converter: AWS::WorkDocs::Converters::ActivityType

    # The timestamp when the action was performed.
    member time_stamp : ::Time, "TimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether an activity is indirect or direct. An indirect
    # activity results from a direct activity performed on a parent
    # resource. For example, sharing a parent folder (the direct activity)
    # shares all of the subfolders and documents within the parent folder
    # (the indirect activity).
    member is_indirect_activity : ::Bool, "IsIndirectActivity", default: false

    # The ID of the organization.
    member organization_id : ::String, "OrganizationId"

    # The user who performed the action.
    member initiator : AWS::WorkDocs::UserMetadata, "Initiator"

    # The list of users or groups impacted by this action. This is an
    # optional field and is filled for the following sharing activities:
    # DOCUMENT_SHARED, DOCUMENT_SHARED, DOCUMENT_UNSHARED, FOLDER_SHARED,
    # FOLDER_UNSHARED.
    member participants : AWS::WorkDocs::Participants, "Participants"

    # The metadata of the resource involved in the user action.
    member resource_metadata : AWS::WorkDocs::ResourceMetadata, "ResourceMetadata"

    # The original parent of the resource. This is an optional field and is
    # filled for move activities.
    member original_parent : AWS::WorkDocs::ResourceMetadata, "OriginalParent"

    # Metadata of the commenting activity. This is an optional field and is
    # filled for commenting activities.
    member comment_metadata : AWS::WorkDocs::CommentMetadata, "CommentMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", time_stamp="
      @time_stamp.inspect(io)
      io << ", is_indirect_activity="
      @is_indirect_activity.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", initiator="
      io << "[REDACTED]"
      io << ", participants="
      io << "[REDACTED]"
      io << ", resource_metadata="
      io << "[REDACTED]"
      io << ", original_parent="
      io << "[REDACTED]"
      io << ", comment_metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ActivityType, ActivityType,
    {DocumentCheckedIn, "DOCUMENT_CHECKED_IN", ""},
    {DocumentCheckedOut, "DOCUMENT_CHECKED_OUT", ""},
    {DocumentRenamed, "DOCUMENT_RENAMED", ""},
    {DocumentVersionUploaded, "DOCUMENT_VERSION_UPLOADED", ""},
    {DocumentVersionDeleted, "DOCUMENT_VERSION_DELETED", ""},
    {DocumentVersionViewed, "DOCUMENT_VERSION_VIEWED", ""},
    {DocumentVersionDownloaded, "DOCUMENT_VERSION_DOWNLOADED", ""},
    {DocumentRecycled, "DOCUMENT_RECYCLED", ""},
    {DocumentRestored, "DOCUMENT_RESTORED", ""},
    {DocumentReverted, "DOCUMENT_REVERTED", ""},
    {DocumentShared, "DOCUMENT_SHARED", ""},
    {DocumentUnshared, "DOCUMENT_UNSHARED", ""},
    {DocumentSharePermissionChanged, "DOCUMENT_SHARE_PERMISSION_CHANGED", ""},
    {DocumentShareableLinkCreated, "DOCUMENT_SHAREABLE_LINK_CREATED", ""},
    {DocumentShareableLinkRemoved, "DOCUMENT_SHAREABLE_LINK_REMOVED", ""},
    {DocumentShareableLinkPermissionChanged, "DOCUMENT_SHAREABLE_LINK_PERMISSION_CHANGED", ""},
    {DocumentMoved, "DOCUMENT_MOVED", ""},
    {DocumentCommentAdded, "DOCUMENT_COMMENT_ADDED", ""},
    {DocumentCommentDeleted, "DOCUMENT_COMMENT_DELETED", ""},
    {DocumentAnnotationAdded, "DOCUMENT_ANNOTATION_ADDED", ""},
    {DocumentAnnotationDeleted, "DOCUMENT_ANNOTATION_DELETED", ""},
    {FolderCreated, "FOLDER_CREATED", ""},
    {FolderDeleted, "FOLDER_DELETED", ""},
    {FolderRenamed, "FOLDER_RENAMED", ""},
    {FolderRecycled, "FOLDER_RECYCLED", ""},
    {FolderRestored, "FOLDER_RESTORED", ""},
    {FolderShared, "FOLDER_SHARED", ""},
    {FolderUnshared, "FOLDER_UNSHARED", ""},
    {FolderSharePermissionChanged, "FOLDER_SHARE_PERMISSION_CHANGED", ""},
    {FolderShareableLinkCreated, "FOLDER_SHAREABLE_LINK_CREATED", ""},
    {FolderShareableLinkRemoved, "FOLDER_SHAREABLE_LINK_REMOVED", ""},
    {FolderShareableLinkPermissionChanged, "FOLDER_SHAREABLE_LINK_PERMISSION_CHANGED", ""},
    {FolderMoved, "FOLDER_MOVED", ""},
  )

  class AddResourcePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # **Required.**
    # The users, groups, or organization being granted permission.
    member principals : ::Array(AWS::WorkDocs::SharePrincipal), "Principals", required: true

    # The notification options.
    member notification_options : AWS::WorkDocs::NotificationOptions, "NotificationOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", principals="
      @principals.inspect(io)
      io << ", notification_options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AddResourcePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The share results.
    member share_results : ::Array(AWS::WorkDocs::ShareResult), "ShareResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " share_results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::AdditionalResponseFieldType, AdditionalResponseFieldType,
    {Weburl, "WEBURL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::BooleanEnumType, BooleanEnumType,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
  )

  # Describes a comment.
  class Comment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the comment.
    member comment_id : ::String, "CommentId", required: true

    # The ID of the parent comment.
    member parent_id : ::String, "ParentId"

    # The ID of the root comment in the thread.
    member thread_id : ::String, "ThreadId"

    # The text of the comment.
    member text : ::String, "Text"

    # The details of the user who made the comment.
    member contributor : AWS::WorkDocs::User, "Contributor"

    # The time that the comment was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of the comment.
    member status : (AWS::WorkDocs::CommentStatusType | ::String), "Status", converter: AWS::WorkDocs::Converters::CommentStatusType

    # The visibility of the comment. Options are either PRIVATE, where the
    # comment is visible only to the comment author and document owner and
    # co-owners, or PUBLIC, where the comment is visible to document owners,
    # co-owners, and contributors.
    member visibility : (AWS::WorkDocs::CommentVisibilityType | ::String), "Visibility", converter: AWS::WorkDocs::Converters::CommentVisibilityType

    # If the comment is a reply to another user's comment, this field
    # contains the user ID of the user being replied to.
    member recipient_id : ::String, "RecipientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment_id="
      @comment_id.inspect(io)
      io << ", parent_id="
      @parent_id.inspect(io)
      io << ", thread_id="
      @thread_id.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", contributor="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", visibility="
      @visibility.inspect(io)
      io << ", recipient_id="
      @recipient_id.inspect(io)
      io << ">"
    end
  end

  # Describes the metadata of a comment.
  class CommentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the comment.
    member comment_id : ::String, "CommentId"

    # The user who made the comment.
    member contributor : AWS::WorkDocs::User, "Contributor"

    # The timestamp that the comment was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of the comment.
    member comment_status : (AWS::WorkDocs::CommentStatusType | ::String), "CommentStatus", converter: AWS::WorkDocs::Converters::CommentStatusType

    # The ID of the user being replied to.
    member recipient_id : ::String, "RecipientId"

    # The ID of the user who made the comment.
    member contributor_id : ::String, "ContributorId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment_id="
      @comment_id.inspect(io)
      io << ", contributor="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", comment_status="
      @comment_status.inspect(io)
      io << ", recipient_id="
      @recipient_id.inspect(io)
      io << ", contributor_id="
      @contributor_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::CommentStatusType, CommentStatusType,
    {Draft, "DRAFT", ""},
    {Published, "PUBLISHED", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::CommentVisibilityType, CommentVisibilityType,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource hierarchy is changing.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  struct ConflictingOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another operation is in progress on the resource that conflicts with the
  # current operation.
  class ConflictingOperationException < ServiceError
    json_error ConflictingOperationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ContentCategoryType, ContentCategoryType,
    {Image, "IMAGE", ""},
    {Document, "DOCUMENT", ""},
    {Pdf, "PDF", ""},
    {Spreadsheet, "SPREADSHEET", ""},
    {Presentation, "PRESENTATION", ""},
    {Audio, "AUDIO", ""},
    {Video, "VIDEO", ""},
    {SourceCode, "SOURCE_CODE", ""},
    {Other, "OTHER", ""},
  )

  class CreateCommentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The ID of the document version.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    # The ID of the parent comment.
    member parent_id : ::String, "ParentId"

    # The ID of the root comment in the thread.
    member thread_id : ::String, "ThreadId"

    # **Required.**
    # The text of the comment.
    member text : ::String, "Text", required: true

    # The visibility of the comment. Options are either PRIVATE, where the
    # comment is visible only to the comment author and document owner and
    # co-owners, or PUBLIC, where the comment is visible to document owners,
    # co-owners, and contributors.
    member visibility : (AWS::WorkDocs::CommentVisibilityType | ::String), "Visibility", converter: AWS::WorkDocs::Converters::CommentVisibilityType

    # Set this parameter to TRUE to send an email out to the document
    # collaborators after the comment is created.
    member notify_collaborators : ::Bool, "NotifyCollaborators"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", parent_id="
      @parent_id.inspect(io)
      io << ", thread_id="
      @thread_id.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", visibility="
      @visibility.inspect(io)
      io << ", notify_collaborators="
      @notify_collaborators.inspect(io)
      io << ">"
    end
  end

  class CreateCommentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The comment that has been created.
    member comment : AWS::WorkDocs::Comment, "Comment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCustomMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # The ID of the version, if the custom metadata is being added to a
    # document version.
    member version_id : ::String, "VersionId", ignore_serialize: true, http: {location: :query, wire: "versionid"}

    # **Required.**
    # Custom metadata in the form of name-value pairs.
    member custom_metadata : ::Hash(::String, ::String), "CustomMetadata", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", custom_metadata="
      @custom_metadata.inspect(io)
      io << ">"
    end
  end

  class CreateCustomMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # The name of the new folder.
    member name : ::String, "Name"

    # **Required.**
    # The ID of the parent folder.
    member parent_folder_id : ::String, "ParentFolderId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", parent_folder_id="
      @parent_folder_id.inspect(io)
      io << ">"
    end
  end

  class CreateFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata of the folder.
    member metadata : AWS::WorkDocs::FolderMetadata, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # **Required.**
    # List of labels to add to the resource.
    member labels : ::Array(::String), "Labels", required: true

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_id="
      @resource_id.inspect(io)
      io << ", labels="
      @labels.inspect(io)
      io << ", authentication_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateNotificationSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the organization.
    member organization_id : ::String, "OrganizationId", ignore_serialize: true, required: true, http: {location: :label, wire: "OrganizationId"}

    # **Required.**
    # The endpoint to receive the notifications. If the protocol is HTTPS,
    # the endpoint is a URL that begins with `https`.
    member endpoint : ::String, "Endpoint", required: true

    # **Required.**
    # The protocol to use. The supported value is https, which delivers
    # JSON-encoded messages using HTTPS POST.
    member protocol : (AWS::WorkDocs::SubscriptionProtocolType | ::String), "Protocol", converter: AWS::WorkDocs::Converters::SubscriptionProtocolType, required: true

    # **Required.**
    # The notification type.
    member subscription_type : (AWS::WorkDocs::SubscriptionType | ::String), "SubscriptionType", converter: AWS::WorkDocs::Converters::SubscriptionType, required: true

    define_shape_methods
  end

  class CreateNotificationSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscription.
    member subscription : AWS::WorkDocs::Subscription, "Subscription"

    define_shape_methods
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the organization.
    member organization_id : ::String, "OrganizationId"

    # **Required.**
    # The login name of the user.
    member username : ::String, "Username", required: true

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    # **Required.**
    # The given name of the user.
    member given_name : ::String, "GivenName", required: true

    # **Required.**
    # The surname of the user.
    member surname : ::String, "Surname", required: true

    # **Required.**
    # The password of the user.
    member password : ::String, "Password", required: true

    # The time zone ID of the user.
    member time_zone_id : ::String, "TimeZoneId"

    # The amount of storage for the user.
    member storage_rule : AWS::WorkDocs::StorageRuleType, "StorageRule"

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", time_zone_id="
      @time_zone_id.inspect(io)
      io << ", storage_rule="
      @storage_rule.inspect(io)
      io << ", authentication_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user information.
    member user : AWS::WorkDocs::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct CustomMetadataLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The limit has been reached on the number of custom properties for the
  # specified resource.
  class CustomMetadataLimitExceededException < ServiceError
    json_error CustomMetadataLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Filters results based on timestamp range (in epochs).
  class DateRangeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Timestamp range start value (in epochs)
    member start_value : ::Time, "StartValue", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp range end value (in epochs).
    member end_value : ::Time, "EndValue", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeactivateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", authentication_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct DeactivatingLastSystemUserExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # The last user in the organization is being deactivated.
  class DeactivatingLastSystemUserException < ServiceError
    json_error DeactivatingLastSystemUserExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteCommentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The ID of the document version.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    # **Required.**
    # The ID of the comment.
    member comment_id : ::String, "CommentId", ignore_serialize: true, required: true, http: {location: :label, wire: "CommentId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", comment_id="
      @comment_id.inspect(io)
      io << ">"
    end
  end

  class DeleteCustomMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the resource, either a document or folder.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # The ID of the version, if the custom metadata is being deleted from a
    # document version.
    member version_id : ::String, "VersionId", ignore_serialize: true, http: {location: :query, wire: "versionId"}

    # List of properties to remove.
    member keys : ::Array(::String), "Keys", ignore_serialize: true, http: {location: :query, wire: "keys", list: true}

    # Flag to indicate removal of all custom metadata properties from the
    # specified resource.
    member delete_all : ::Bool, "DeleteAll", ignore_serialize: true, http: {location: :query, wire: "deleteAll"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", keys="
      @keys.inspect(io)
      io << ", delete_all="
      @delete_all.inspect(io)
      io << ">"
    end
  end

  class DeleteCustomMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ">"
    end
  end

  class DeleteDocumentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document associated with the version being deleted.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The ID of the version being deleted.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    # **Required.**
    # Deletes all versions of a document prior to the current version.
    member delete_prior_versions : ::Bool, "DeletePriorVersions", ignore_serialize: true, required: true, http: {location: :query, wire: "deletePriorVersions"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", delete_prior_versions="
      @delete_prior_versions.inspect(io)
      io << ">"
    end
  end

  class DeleteFolderContentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the folder.
    member folder_id : ::String, "FolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "FolderId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", folder_id="
      @folder_id.inspect(io)
      io << ">"
    end
  end

  class DeleteFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the folder.
    member folder_id : ::String, "FolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "FolderId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", folder_id="
      @folder_id.inspect(io)
      io << ">"
    end
  end

  class DeleteLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # List of labels to delete from the resource.
    member labels : ::Array(::String), "Labels", ignore_serialize: true, http: {location: :query, wire: "labels", list: true}

    # Flag to request removal of all labels from the specified resource.
    member delete_all : ::Bool, "DeleteAll", ignore_serialize: true, http: {location: :query, wire: "deleteAll"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_id="
      @resource_id.inspect(io)
      io << ", authentication_token="
      io << "[REDACTED]"
      io << ", labels="
      @labels.inspect(io)
      io << ", delete_all="
      @delete_all.inspect(io)
      io << ">"
    end
  end

  class DeleteLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNotificationSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the subscription.
    member subscription_id : ::String, "SubscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionId"}

    # **Required.**
    # The ID of the organization.
    member organization_id : ::String, "OrganizationId", ignore_serialize: true, required: true, http: {location: :label, wire: "OrganizationId"}

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Do not set this field when using
    # administrative API actions, as in accessing the API using Amazon Web
    # Services credentials.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", user_id="
      @user_id.inspect(io)
      io << ">"
    end
  end

  class DescribeActivitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # The timestamp that determines the starting time of the activities. The
    # response includes the activities performed after the specified
    # timestamp.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The timestamp that determines the end time of the activities. The
    # response includes the activities performed before the specified
    # timestamp.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    # The ID of the organization. This is a mandatory parameter when using
    # administrative API (SigV4) requests.
    member organization_id : ::String, "OrganizationId", ignore_serialize: true, http: {location: :query, wire: "organizationId"}

    # Specifies which activity types to include in the response. If this
    # field is left empty, all activity types are returned.
    member activity_types : ::String, "ActivityTypes", ignore_serialize: true, http: {location: :query, wire: "activityTypes"}

    # The document or folder ID for which to describe activity types.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, http: {location: :query, wire: "resourceId"}

    # The ID of the user who performed the action. The response includes
    # activities pertaining to this user. This is an optional parameter and
    # is only applicable for administrative API (SigV4) requests.
    member user_id : ::String, "UserId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # Includes indirect activities. An indirect activity results from a
    # direct activity performed on a parent resource. For example, sharing a
    # parent folder (the direct activity) shares all of the subfolders and
    # documents within the parent folder (the indirect activity).
    member include_indirect_activities : ::Bool, "IncludeIndirectActivities", ignore_serialize: true, http: {location: :query, wire: "includeIndirectActivities"}

    # The maximum number of items to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The marker for the next set of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", activity_types="
      @activity_types.inspect(io)
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", include_indirect_activities="
      @include_indirect_activities.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeActivitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of activities for the specified user and time period.
    member user_activities : ::Array(AWS::WorkDocs::Activity), "UserActivities"

    # The marker for the next set of results.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_activities="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeCommentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The ID of the document version.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    # The maximum number of items to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The marker for the next set of results. This marker was received from
    # a previous call.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeCommentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of comments for the specified document version.
    member comments : ::Array(AWS::WorkDocs::Comment), "Comments"

    # The marker for the next set of results. This marker was received from
    # a previous call.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comments="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeDocumentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of versions to return with this call.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # A comma-separated list of values. Specify "INITIALIZED" to include
    # incomplete versions.
    member include_ : ::String, "Include", ignore_serialize: true, http: {location: :query, wire: "include"}

    # Specify "SOURCE" to include initialized versions and a URL for the
    # source document.
    member fields : ::String, "Fields", ignore_serialize: true, http: {location: :query, wire: "fields"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", include_="
      @include_.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ">"
    end
  end

  class DescribeDocumentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The document versions.
    member document_versions : ::Array(AWS::WorkDocs::DocumentVersionMetadata), "DocumentVersions"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_versions="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeFolderContentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the folder.
    member folder_id : ::String, "FolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "FolderId"}

    # The sorting criteria.
    member sort : (AWS::WorkDocs::ResourceSortType | ::String), "Sort", converter: AWS::WorkDocs::Converters::ResourceSortType, ignore_serialize: true, http: {location: :query, wire: "sort"}

    # The order for the contents of the folder.
    member order : (AWS::WorkDocs::OrderType | ::String), "Order", converter: AWS::WorkDocs::Converters::OrderType, ignore_serialize: true, http: {location: :query, wire: "order"}

    # The maximum number of items to return with this call.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The marker for the next set of results. This marker was received from
    # a previous call.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The type of items.
    member type_ : (AWS::WorkDocs::FolderContentType | ::String), "Type", converter: AWS::WorkDocs::Converters::FolderContentType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The contents to include. Specify "INITIALIZED" to include initialized
    # documents.
    member include_ : ::String, "Include", ignore_serialize: true, http: {location: :query, wire: "include"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", folder_id="
      @folder_id.inspect(io)
      io << ", sort="
      @sort.inspect(io)
      io << ", order="
      @order.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", include_="
      @include_.inspect(io)
      io << ">"
    end
  end

  class DescribeFolderContentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subfolders in the specified folder.
    member folders : ::Array(AWS::WorkDocs::FolderMetadata), "Folders"

    # The documents in the specified folder.
    member documents : ::Array(AWS::WorkDocs::DocumentMetadata), "Documents"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " folders="
      io << "[REDACTED]"
      io << ", documents="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # A query to describe groups by group name.
    member search_query : ::String, "SearchQuery", ignore_serialize: true, required: true, http: {location: :query, wire: "searchQuery"}

    # The ID of the organization.
    member organization_id : ::String, "OrganizationId", ignore_serialize: true, http: {location: :query, wire: "organizationId"}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of items to return with this call.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", search_query="
      io << "[REDACTED]"
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ">"
    end
  end

  class DescribeGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of groups.
    member groups : ::Array(AWS::WorkDocs::GroupMetadata), "Groups"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeNotificationSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the organization.
    member organization_id : ::String, "OrganizationId", ignore_serialize: true, required: true, http: {location: :label, wire: "OrganizationId"}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of items to return with this call.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  class DescribeNotificationSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscriptions.
    member subscriptions : ::Array(AWS::WorkDocs::Subscription), "Subscriptions"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeResourcePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # The ID of the principal to filter permissions by.
    member principal_id : ::String, "PrincipalId", ignore_serialize: true, http: {location: :query, wire: "principalId"}

    # The maximum number of items to return with this call.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The marker for the next set of results. (You received this marker from
    # a previous call)
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", principal_id="
      @principal_id.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeResourcePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The principals.
    member principals : ::Array(AWS::WorkDocs::Principal), "Principals"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods
  end

  class DescribeRootFoldersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon WorkDocs authentication token.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, required: true, http: {location: :header, wire: "Authentication"}

    # The maximum number of items to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeRootFoldersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user's special folders.
    member folders : ::Array(AWS::WorkDocs::FolderMetadata), "Folders"

    # The marker for the next set of results.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " folders="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class DescribeUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # The ID of the organization.
    member organization_id : ::String, "OrganizationId", ignore_serialize: true, http: {location: :query, wire: "organizationId"}

    # The IDs of the users.
    member user_ids : ::String, "UserIds", ignore_serialize: true, http: {location: :query, wire: "userIds"}

    # A query to filter users by user name. Remember the following about the
    # `Userids` and `Query` parameters:
    #
    # - If you don't use either parameter, the API returns a paginated list
    #   of all users on the site.
    # - If you use both parameters, the API ignores the `Query` parameter.
    # - The `Userid` parameter only returns user names that match a
    #   corresponding user ID.
    # - The `Query` parameter runs a "prefix" search for users by the
    #   `GivenName`, `SurName`, or `UserName` fields included in a
    #   [CreateUser](https://docs.aws.amazon.com/workdocs/latest/APIReference/API_CreateUser.html)
    #   API call. For example, querying on `Ma` returns Márcia Oliveira,
    #   María García, and Mateo Jackson. If you use multiple characters,
    #   the API only returns data that matches all characters. For example,
    #   querying on `Ma J` only returns Mateo Jackson.
    member query : ::String, "Query", ignore_serialize: true, http: {location: :query, wire: "query"}

    # The state of the users. Specify "ALL" to include inactive users.
    member include_ : (AWS::WorkDocs::UserFilterType | ::String), "Include", converter: AWS::WorkDocs::Converters::UserFilterType, ignore_serialize: true, http: {location: :query, wire: "include"}

    # The order for the results.
    member order : (AWS::WorkDocs::OrderType | ::String), "Order", converter: AWS::WorkDocs::Converters::OrderType, ignore_serialize: true, http: {location: :query, wire: "order"}

    # The sorting criteria.
    member sort : (AWS::WorkDocs::UserSortType | ::String), "Sort", converter: AWS::WorkDocs::Converters::UserSortType, ignore_serialize: true, http: {location: :query, wire: "sort"}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of items to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # A comma-separated list of values. Specify "STORAGE_METADATA" to
    # include the user storage quota and utilization information.
    member fields : ::String, "Fields", ignore_serialize: true, http: {location: :query, wire: "fields"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", user_ids="
      @user_ids.inspect(io)
      io << ", query="
      io << "[REDACTED]"
      io << ", include_="
      @include_.inspect(io)
      io << ", order="
      @order.inspect(io)
      io << ", sort="
      @sort.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ">"
    end
  end

  class DescribeUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The users.
    member users : ::Array(AWS::WorkDocs::User), "Users"

    # **Deprecated.**
    #
    # The total number of users included in the results.
    member total_number_of_users : ::Int64, "TotalNumberOfUsers"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", total_number_of_users="
      @total_number_of_users.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  struct DocumentLockedForCommentsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the document is locked for comments and
  # user tries to create or delete a comment on that document.
  class DocumentLockedForCommentsException < ServiceError
    json_error DocumentLockedForCommentsExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the document.
  class DocumentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the document.
    member id : ::String, "Id"

    # The ID of the creator.
    member creator_id : ::String, "CreatorId"

    # The ID of the parent folder.
    member parent_folder_id : ::String, "ParentFolderId"

    # The time when the document was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the document was updated.
    member modified_timestamp : ::Time, "ModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The latest version of the document.
    member latest_version_metadata : AWS::WorkDocs::DocumentVersionMetadata, "LatestVersionMetadata"

    # The resource state.
    member resource_state : (AWS::WorkDocs::ResourceStateType | ::String), "ResourceState", converter: AWS::WorkDocs::Converters::ResourceStateType

    # List of labels on the document.
    member labels : ::Array(::String), "Labels"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", creator_id="
      @creator_id.inspect(io)
      io << ", parent_folder_id="
      @parent_folder_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", modified_timestamp="
      @modified_timestamp.inspect(io)
      io << ", latest_version_metadata="
      io << "[REDACTED]"
      io << ", resource_state="
      @resource_state.inspect(io)
      io << ", labels="
      @labels.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::DocumentSourceType, DocumentSourceType,
    {Original, "ORIGINAL", ""},
    {WithComments, "WITH_COMMENTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::DocumentStatusType, DocumentStatusType,
    {Initialized, "INITIALIZED", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::DocumentThumbnailType, DocumentThumbnailType,
    {Small, "SMALL", ""},
    {SmallHq, "SMALL_HQ", ""},
    {Large, "LARGE", ""},
  )

  # Describes a version of a document.
  class DocumentVersionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the version.
    member id : ::String, "Id"

    # The name of the version.
    member name : ::String, "Name"

    # The content type of the document.
    member content_type : ::String, "ContentType"

    # The size of the document, in bytes.
    member size : ::Int64, "Size"

    # The signature of the document.
    member signature : ::String, "Signature"

    # The status of the document.
    member status : (AWS::WorkDocs::DocumentStatusType | ::String), "Status", converter: AWS::WorkDocs::Converters::DocumentStatusType

    # The timestamp when the document was first uploaded.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the document was last uploaded.
    member modified_timestamp : ::Time, "ModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the content of the document was originally created.
    member content_created_timestamp : ::Time, "ContentCreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the content of the document was modified.
    member content_modified_timestamp : ::Time, "ContentModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the creator.
    member creator_id : ::String, "CreatorId"

    # The thumbnail of the document.
    member thumbnail : ::Hash((AWS::WorkDocs::DocumentThumbnailType | ::String), ::String), "Thumbnail", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WorkDocs::DocumentThumbnailType, AWS::JSON::IdentityConverter(::String))

    # The source of the document.
    member source : ::Hash((AWS::WorkDocs::DocumentSourceType | ::String), ::String), "Source", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WorkDocs::DocumentSourceType, AWS::JSON::IdentityConverter(::String))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", signature="
      @signature.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", modified_timestamp="
      @modified_timestamp.inspect(io)
      io << ", content_created_timestamp="
      @content_created_timestamp.inspect(io)
      io << ", content_modified_timestamp="
      @content_modified_timestamp.inspect(io)
      io << ", creator_id="
      @creator_id.inspect(io)
      io << ", thumbnail="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::DocumentVersionStatus, DocumentVersionStatus,
    {Active, "ACTIVE", ""},
  )

  struct DraftUploadOutOfSyncExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when a valid checkout ID is not presented on
  # document version upload calls for a document that has been checked out
  # from Web client.
  class DraftUploadOutOfSyncException < ServiceError
    json_error DraftUploadOutOfSyncExceptionPayload, message: message, message_key: "Message"
  end

  struct EntityAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource already exists.
  class EntityAlreadyExistsException < ServiceError
    json_error EntityAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct EntityNotExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The IDs of the non-existent resources.
    member entity_ids : ::Array(::String), "EntityIds"

    define_shape_methods
  end

  # The resource does not exist.
  class EntityNotExistsException < ServiceError
    json_error EntityNotExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct FailedDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Directory Service cannot reach an on-premises instance. Or a
  # dependency under the control of the organization is failing, such as a
  # connected Active Directory.
  class FailedDependencyException < ServiceError
    json_error FailedDependencyExceptionPayload, message: message, message_key: "Message"
  end

  # Filters results based on entity metadata.
  class Filters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters by the locale of the content or comment.
    member text_locales : ::Array((AWS::WorkDocs::LanguageCodeType | ::String)), "TextLocales", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::LanguageCodeType)

    # Filters by content category.
    member content_categories : ::Array((AWS::WorkDocs::ContentCategoryType | ::String)), "ContentCategories", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::ContentCategoryType)

    # Filters based on entity type.
    member resource_types : ::Array((AWS::WorkDocs::SearchResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::SearchResourceType)

    # Filter by labels using exact match.
    member labels : ::Array(::String), "Labels"

    # Filter based on UserIds or GroupIds.
    member principals : ::Array(AWS::WorkDocs::SearchPrincipalType), "Principals"

    # Filter based on resource’s path.
    member ancestor_ids : ::Array(::String), "AncestorIds"

    # Filter based on file groupings.
    member search_collection_types : ::Array((AWS::WorkDocs::SearchCollectionType | ::String)), "SearchCollectionTypes", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::SearchCollectionType)

    # Filter based on size (in bytes).
    member size_range : AWS::WorkDocs::LongRangeType, "SizeRange"

    # Filter based on resource’s creation timestamp.
    member created_range : AWS::WorkDocs::DateRangeType, "CreatedRange"

    # Filter based on resource’s modified timestamp.
    member modified_range : AWS::WorkDocs::DateRangeType, "ModifiedRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::FolderContentType, FolderContentType,
    {All, "ALL", ""},
    {Document, "DOCUMENT", ""},
    {Folder, "FOLDER", ""},
  )

  # Describes a folder.
  class FolderMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the folder.
    member id : ::String, "Id"

    # The name of the folder.
    member name : ::String, "Name"

    # The ID of the creator.
    member creator_id : ::String, "CreatorId"

    # The ID of the parent folder.
    member parent_folder_id : ::String, "ParentFolderId"

    # The time when the folder was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the folder was updated.
    member modified_timestamp : ::Time, "ModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The resource state of the folder.
    member resource_state : (AWS::WorkDocs::ResourceStateType | ::String), "ResourceState", converter: AWS::WorkDocs::Converters::ResourceStateType

    # The unique identifier created from the subfolders and documents of the
    # folder.
    member signature : ::String, "Signature"

    # List of labels on the folder.
    member labels : ::Array(::String), "Labels"

    # The size of the folder metadata.
    member size : ::Int64, "Size"

    # The size of the latest version of the folder metadata.
    member latest_version_size : ::Int64, "LatestVersionSize"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", creator_id="
      @creator_id.inspect(io)
      io << ", parent_folder_id="
      @parent_folder_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", modified_timestamp="
      @modified_timestamp.inspect(io)
      io << ", resource_state="
      @resource_state.inspect(io)
      io << ", signature="
      @signature.inspect(io)
      io << ", labels="
      @labels.inspect(io)
      io << ", size="
      @size.inspect(io)
      io << ", latest_version_size="
      @latest_version_size.inspect(io)
      io << ">"
    end
  end

  class GetCurrentUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon WorkDocs authentication token.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, required: true, http: {location: :header, wire: "Authentication"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCurrentUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata of the user.
    member user : AWS::WorkDocs::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDocumentPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # The maximum number of levels in the hierarchy to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # A comma-separated list of values. Specify `NAME` to include the names
    # of the parent folders.
    member fields : ::String, "Fields", ignore_serialize: true, http: {location: :query, wire: "fields"}

    # This value is not supported.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class GetDocumentPathResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path information.
    member path : AWS::WorkDocs::ResourcePath, "Path"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # Set this to `TRUE` to include custom metadata in the response.
    member include_custom_metadata : ::Bool, "IncludeCustomMetadata", ignore_serialize: true, http: {location: :query, wire: "includeCustomMetadata"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", include_custom_metadata="
      @include_custom_metadata.inspect(io)
      io << ">"
    end
  end

  class GetDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata details of the document.
    member metadata : AWS::WorkDocs::DocumentMetadata, "Metadata"

    # The custom metadata on the document.
    member custom_metadata : ::Hash(::String, ::String), "CustomMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ", custom_metadata="
      @custom_metadata.inspect(io)
      io << ">"
    end
  end

  class GetDocumentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The version ID of the document.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    # A comma-separated list of values. Specify "SOURCE" to include a URL
    # for the source document.
    member fields : ::String, "Fields", ignore_serialize: true, http: {location: :query, wire: "fields"}

    # Set this to TRUE to include custom metadata in the response.
    member include_custom_metadata : ::Bool, "IncludeCustomMetadata", ignore_serialize: true, http: {location: :query, wire: "includeCustomMetadata"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", include_custom_metadata="
      @include_custom_metadata.inspect(io)
      io << ">"
    end
  end

  class GetDocumentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version metadata.
    member metadata : AWS::WorkDocs::DocumentVersionMetadata, "Metadata"

    # The custom metadata on the document version.
    member custom_metadata : ::Hash(::String, ::String), "CustomMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ", custom_metadata="
      @custom_metadata.inspect(io)
      io << ">"
    end
  end

  class GetFolderPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the folder.
    member folder_id : ::String, "FolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "FolderId"}

    # The maximum number of levels in the hierarchy to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # A comma-separated list of values. Specify "NAME" to include the names
    # of the parent folders.
    member fields : ::String, "Fields", ignore_serialize: true, http: {location: :query, wire: "fields"}

    # This value is not supported.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", folder_id="
      @folder_id.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class GetFolderPathResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path information.
    member path : AWS::WorkDocs::ResourcePath, "Path"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the folder.
    member folder_id : ::String, "FolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "FolderId"}

    # Set to TRUE to include custom metadata in the response.
    member include_custom_metadata : ::Bool, "IncludeCustomMetadata", ignore_serialize: true, http: {location: :query, wire: "includeCustomMetadata"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", folder_id="
      @folder_id.inspect(io)
      io << ", include_custom_metadata="
      @include_custom_metadata.inspect(io)
      io << ">"
    end
  end

  class GetFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata of the folder.
    member metadata : AWS::WorkDocs::FolderMetadata, "Metadata"

    # The custom metadata on the folder.
    member custom_metadata : ::Hash(::String, ::String), "CustomMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ", custom_metadata="
      @custom_metadata.inspect(io)
      io << ">"
    end
  end

  class GetResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon WorkDocs authentication token. Not required when using
    # Amazon Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # The user ID for the resource collection. This is a required field for
    # accessing the API operation using IAM credentials.
    member user_id : ::String, "UserId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # The collection type.
    member collection_type : (AWS::WorkDocs::ResourceCollectionType | ::String), "CollectionType", converter: AWS::WorkDocs::Converters::ResourceCollectionType, ignore_serialize: true, http: {location: :query, wire: "collectionType"}

    # The maximum number of resources to return.
    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The marker for the next set of results. This marker was received from
    # a previous call.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", user_id="
      @user_id.inspect(io)
      io << ", collection_type="
      @collection_type.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class GetResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The folders in the specified folder.
    member folders : ::Array(AWS::WorkDocs::FolderMetadata), "Folders"

    # The documents in the specified collection.
    member documents : ::Array(AWS::WorkDocs::DocumentMetadata), "Documents"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " folders="
      io << "[REDACTED]"
      io << ", documents="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  # Describes the metadata of a user group.
  class GroupMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user group.
    member id : ::String, "Id"

    # The name of the group.
    member name : ::String, "Name"

    define_shape_methods
  end

  struct IllegalUserStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user is undergoing transfer of ownership.
  class IllegalUserStateException < ServiceError
    json_error IllegalUserStateExceptionPayload, message: message, message_key: "Message"
  end

  class InitiateDocumentVersionUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # The ID of the document.
    member id : ::String, "Id"

    # The name of the document.
    member name : ::String, "Name"

    # The timestamp when the content of the document was originally created.
    member content_created_timestamp : ::Time, "ContentCreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the content of the document was modified.
    member content_modified_timestamp : ::Time, "ContentModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The content type of the document.
    member content_type : ::String, "ContentType"

    # The size of the document, in bytes.
    member document_size_in_bytes : ::Int64, "DocumentSizeInBytes"

    # The ID of the parent folder.
    member parent_folder_id : ::String, "ParentFolderId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", content_created_timestamp="
      @content_created_timestamp.inspect(io)
      io << ", content_modified_timestamp="
      @content_modified_timestamp.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", document_size_in_bytes="
      @document_size_in_bytes.inspect(io)
      io << ", parent_folder_id="
      @parent_folder_id.inspect(io)
      io << ">"
    end
  end

  class InitiateDocumentVersionUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The document metadata.
    member metadata : AWS::WorkDocs::DocumentMetadata, "Metadata"

    # The upload metadata.
    member upload_metadata : AWS::WorkDocs::UploadMetadata, "UploadMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ", upload_metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The pagination marker or limit fields are not valid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidCommentOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation is not allowed on the specified comment object.
  class InvalidCommentOperationException < ServiceError
    json_error InvalidCommentOperationExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation is invalid.
  class InvalidOperationException < ServiceError
    json_error InvalidOperationExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPasswordExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The password is invalid.
  class InvalidPasswordException < ServiceError
    json_error InvalidPasswordExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::LanguageCodeType, LanguageCodeType,
    {Ar, "AR", ""},
    {Bg, "BG", ""},
    {Bn, "BN", ""},
    {Da, "DA", ""},
    {De, "DE", ""},
    {Cs, "CS", ""},
    {El, "EL", ""},
    {En, "EN", ""},
    {Es, "ES", ""},
    {Fa, "FA", ""},
    {Fi, "FI", ""},
    {Fr, "FR", ""},
    {Hi, "HI", ""},
    {Hu, "HU", ""},
    {Id, "ID", ""},
    {It, "IT", ""},
    {Ja, "JA", ""},
    {Ko, "KO", ""},
    {Lt, "LT", ""},
    {Lv, "LV", ""},
    {Nl, "NL", ""},
    {No, "NO", ""},
    {Pt, "PT", ""},
    {Ro, "RO", ""},
    {Ru, "RU", ""},
    {Sv, "SV", ""},
    {Sw, "SW", ""},
    {Th, "TH", ""},
    {Tr, "TR", ""},
    {Zh, "ZH", ""},
    {Default, "DEFAULT", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The maximum of 100,000 files and folders under the parent folder has
  # been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::LocaleType, LocaleType,
    {En, "en", ""},
    {Fr, "fr", ""},
    {Ko, "ko", ""},
    {De, "de", ""},
    {Es, "es", ""},
    {Ja, "ja", ""},
    {Ru, "ru", ""},
    {ZhCn, "zh_CN", ""},
    {ZhTw, "zh_TW", ""},
    {PtBr, "pt_BR", ""},
    {Default, "default", ""},
  )

  # Filter based on size (in bytes).
  class LongRangeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The size start range (in bytes).
    member start_value : ::Int64, "StartValue"

    # The size end range (in bytes).
    member end_value : ::Int64, "EndValue"

    define_shape_methods
  end

  # Set of options which defines notification preferences of given action.
  class NotificationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Boolean value to indicate an email notification should be sent to the
    # recipients.
    member send_email : ::Bool, "SendEmail", default: false

    # Text value to be included in the email body.
    member email_message : ::String, "EmailMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " send_email="
      @send_email.inspect(io)
      io << ", email_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::OrderByFieldType, OrderByFieldType,
    {Relevance, "RELEVANCE", ""},
    {Name, "NAME", ""},
    {Size, "SIZE", ""},
    {CreatedTimestamp, "CREATED_TIMESTAMP", ""},
    {ModifiedTimestamp, "MODIFIED_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::OrderType, OrderType,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Describes the users or user groups.
  class Participants
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of users.
    member users : ::Array(AWS::WorkDocs::UserMetadata), "Users"

    # The list of user groups.
    member groups : ::Array(AWS::WorkDocs::GroupMetadata), "Groups"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", groups="
      @groups.inspect(io)
      io << ">"
    end
  end

  # Describes the permissions.
  class PermissionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role of the user.
    member role : (AWS::WorkDocs::RoleType | ::String), "Role", converter: AWS::WorkDocs::Converters::RoleType

    # The type of permissions.
    member type_ : (AWS::WorkDocs::RolePermissionType | ::String), "Type", converter: AWS::WorkDocs::Converters::RolePermissionType

    define_shape_methods
  end

  # Describes a resource.
  class Principal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource.
    member id : ::String, "Id"

    # The type of resource.
    member type_ : (AWS::WorkDocs::PrincipalType | ::String), "Type", converter: AWS::WorkDocs::Converters::PrincipalType

    # The permission information for the resource.
    member roles : ::Array(AWS::WorkDocs::PermissionInfo), "Roles"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::PrincipalRoleType, PrincipalRoleType,
    {Viewer, "VIEWER", ""},
    {Contributor, "CONTRIBUTOR", ""},
    {Owner, "OWNER", ""},
    {Coowner, "COOWNER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::PrincipalType, PrincipalType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
    {Invite, "INVITE", ""},
    {Anonymous, "ANONYMOUS", ""},
    {Organization, "ORGANIZATION", ""},
  )

  struct ProhibitedStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified document version is not in the INITIALIZED state.
  class ProhibitedStateException < ServiceError
    json_error ProhibitedStateExceptionPayload, message: message, message_key: "Message"
  end

  class RemoveAllResourcePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ">"
    end
  end

  class RemoveResourcePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    # **Required.**
    # The principal ID of the resource.
    member principal_id : ::String, "PrincipalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PrincipalId"}

    # The principal type of the resource.
    member principal_type : (AWS::WorkDocs::PrincipalType | ::String), "PrincipalType", converter: AWS::WorkDocs::Converters::PrincipalType, ignore_serialize: true, http: {location: :query, wire: "type"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", principal_id="
      @principal_id.inspect(io)
      io << ", principal_type="
      @principal_type.inspect(io)
      io << ">"
    end
  end

  struct RequestedEntityTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The response is too large to return. The request must include a filter
  # to reduce the size of the response.
  class RequestedEntityTooLargeException < ServiceError
    json_error RequestedEntityTooLargeExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceAlreadyCheckedOutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is already checked out.
  class ResourceAlreadyCheckedOutException < ServiceError
    json_error ResourceAlreadyCheckedOutExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ResourceCollectionType, ResourceCollectionType,
    {SharedWithMe, "SHARED_WITH_ME", ""},
  )

  # Describes the metadata of a resource.
  class ResourceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource.
    member type_ : (AWS::WorkDocs::ResourceType | ::String), "Type", converter: AWS::WorkDocs::Converters::ResourceType

    # The name of the resource.
    member name : ::String, "Name"

    # The original name of the resource before a rename operation.
    member original_name : ::String, "OriginalName"

    # The ID of the resource.
    member id : ::String, "Id"

    # The version ID of the resource. This is an optional field and is
    # filled for action on document version.
    member version_id : ::String, "VersionId"

    # The owner of the resource.
    member owner : AWS::WorkDocs::UserMetadata, "Owner"

    # The parent ID of the resource before a rename operation.
    member parent_id : ::String, "ParentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", original_name="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", parent_id="
      @parent_id.inspect(io)
      io << ">"
    end
  end

  # Describes the path information of a resource.
  class ResourcePath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The components of the resource path.
    member components : ::Array(AWS::WorkDocs::ResourcePathComponent), "Components"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " components="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the resource path.
  class ResourcePathComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource path.
    member id : ::String, "Id"

    # The name of the resource path.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ResourceSortType, ResourceSortType,
    {Date, "DATE", ""},
    {Name, "NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ResourceStateType, ResourceStateType,
    {Active, "ACTIVE", ""},
    {Restoring, "RESTORING", ""},
    {Recycling, "RECYCLING", ""},
    {Recycled, "RECYCLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ResourceType, ResourceType,
    {Folder, "FOLDER", ""},
    {Document, "DOCUMENT", ""},
  )

  # List of Documents, Folders, Comments, and Document Versions matching the
  # query.
  class ResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of item being returned.
    member resource_type : (AWS::WorkDocs::ResponseItemType | ::String), "ResourceType", converter: AWS::WorkDocs::Converters::ResponseItemType

    # The webUrl of the item being returned.
    member web_url : ::String, "WebUrl"

    # The document that matches the query.
    member document_metadata : AWS::WorkDocs::DocumentMetadata, "DocumentMetadata"

    # The folder that matches the query.
    member folder_metadata : AWS::WorkDocs::FolderMetadata, "FolderMetadata"

    # The comment that matches the query.
    member comment_metadata : AWS::WorkDocs::CommentMetadata, "CommentMetadata"

    # The document version that matches the metadata.
    member document_version_metadata : AWS::WorkDocs::DocumentVersionMetadata, "DocumentVersionMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_type="
      @resource_type.inspect(io)
      io << ", web_url="
      io << "[REDACTED]"
      io << ", document_metadata="
      io << "[REDACTED]"
      io << ", folder_metadata="
      io << "[REDACTED]"
      io << ", comment_metadata="
      io << "[REDACTED]"
      io << ", document_version_metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ResponseItemType, ResponseItemType,
    {Document, "DOCUMENT", ""},
    {Folder, "FOLDER", ""},
    {Comment, "COMMENT", ""},
    {DocumentVersion, "DOCUMENT_VERSION", ""},
  )

  class RestoreDocumentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::RolePermissionType, RolePermissionType,
    {Direct, "DIRECT", ""},
    {Inherited, "INHERITED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::RoleType, RoleType,
    {Viewer, "VIEWER", ""},
    {Contributor, "CONTRIBUTOR", ""},
    {Owner, "OWNER", ""},
    {Coowner, "COOWNER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::SearchCollectionType, SearchCollectionType,
    {Owned, "OWNED", ""},
    {SharedWithMe, "SHARED_WITH_ME", ""},
  )

  # Filter based on UserIds or GroupIds.
  class SearchPrincipalType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UserIds or GroupIds.
    member id : ::String, "Id", required: true

    # The Role of a User or Group.
    member roles : ::Array((AWS::WorkDocs::PrincipalRoleType | ::String)), "Roles", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::PrincipalRoleType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::SearchQueryScopeType, SearchQueryScopeType,
    {Name, "NAME", ""},
    {Content, "CONTENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::SearchResourceType, SearchResourceType,
    {Folder, "FOLDER", ""},
    {Document, "DOCUMENT", ""},
    {Comment, "COMMENT", ""},
    {DocumentVersion, "DOCUMENT_VERSION", ""},
  )

  class SearchResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # WorkDocs authentication token. Not required when using Amazon Web
    # Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # The String to search for. Searches across different text fields based
    # on request parameters. Use double quotes around the query string for
    # exact phrase matches.
    member query_text : ::String, "QueryText"

    # Filter based on the text field type. A Folder has only a name and no
    # content. A Comment has only content and no name. A Document or
    # Document Version has a name and content
    member query_scopes : ::Array((AWS::WorkDocs::SearchQueryScopeType | ::String)), "QueryScopes", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::SearchQueryScopeType)

    # Filters based on the resource owner OrgId. This is a mandatory
    # parameter when using Admin SigV4 credentials.
    member organization_id : ::String, "OrganizationId"

    # A list of attributes to include in the response. Used to request
    # fields that are not normally returned in a standard response.
    member additional_response_fields : ::Array((AWS::WorkDocs::AdditionalResponseFieldType | ::String)), "AdditionalResponseFields", converter: ::JSON::ArrayConverter(AWS::WorkDocs::Converters::AdditionalResponseFieldType)

    # Filters results based on entity metadata.
    member filters : AWS::WorkDocs::Filters, "Filters"

    # Order by results in one or more categories.
    member order_by : ::Array(AWS::WorkDocs::SearchSortResult), "OrderBy"

    # Max results count per page.
    member limit : ::Int32, "Limit"

    # The marker for the next set of results.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", query_text="
      io << "[REDACTED]"
      io << ", query_scopes="
      @query_scopes.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", additional_response_fields="
      @additional_response_fields.inspect(io)
      io << ", filters="
      @filters.inspect(io)
      io << ", order_by="
      @order_by.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class SearchResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of Documents, Folders, Comments, and Document Versions matching
    # the query.
    member items : ::Array(AWS::WorkDocs::ResponseItem), "Items"

    # The marker to use when requesting the next set of results. If there
    # are no additional results, the string is empty.
    member marker : ::String, "Marker"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  # The result of the sort operation.
  class SearchSortResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Sort search results based on this field name.
    member field : (AWS::WorkDocs::OrderByFieldType | ::String), "Field", converter: AWS::WorkDocs::Converters::OrderByFieldType

    # Sort direction.
    member order : (AWS::WorkDocs::SortOrder | ::String), "Order", converter: AWS::WorkDocs::Converters::SortOrder

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the dependencies is unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the recipient type and ID, if available.
  class SharePrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the recipient.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of the recipient.
    member type_ : (AWS::WorkDocs::PrincipalType | ::String), "Type", converter: AWS::WorkDocs::Converters::PrincipalType, required: true

    # **Required.**
    # The role of the recipient.
    member role : (AWS::WorkDocs::RoleType | ::String), "Role", converter: AWS::WorkDocs::Converters::RoleType, required: true

    define_shape_methods
  end

  # Describes the share results of a resource.
  class ShareResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the principal.
    member principal_id : ::String, "PrincipalId"

    # The ID of the invited user.
    member invitee_principal_id : ::String, "InviteePrincipalId"

    # The role.
    member role : (AWS::WorkDocs::RoleType | ::String), "Role", converter: AWS::WorkDocs::Converters::RoleType

    # The status.
    member status : (AWS::WorkDocs::ShareStatusType | ::String), "Status", converter: AWS::WorkDocs::Converters::ShareStatusType

    # The ID of the resource that was shared.
    member share_id : ::String, "ShareId"

    # The status message.
    member status_message : ::String, "StatusMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id="
      @principal_id.inspect(io)
      io << ", invitee_principal_id="
      @invitee_principal_id.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", share_id="
      @share_id.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::ShareStatusType, ShareStatusType,
    {Success, "SUCCESS", ""},
    {Failure, "FAILURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  struct StorageLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The storage limit has been exceeded.
  class StorageLimitExceededException < ServiceError
    json_error StorageLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct StorageLimitWillExceedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The storage limit will be exceeded.
  class StorageLimitWillExceedException < ServiceError
    json_error StorageLimitWillExceedExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the storage for a user.
  class StorageRuleType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of storage allocated, in bytes.
    member storage_allocated_in_bytes : ::Int64, "StorageAllocatedInBytes"

    # The type of storage.
    member storage_type : (AWS::WorkDocs::StorageType | ::String), "StorageType", converter: AWS::WorkDocs::Converters::StorageType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::StorageType, StorageType,
    {Unlimited, "UNLIMITED", ""},
    {Quota, "QUOTA", ""},
  )

  # Describes a subscription.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the subscription.
    member subscription_id : ::String, "SubscriptionId"

    # The endpoint of the subscription.
    member end_point : ::String, "EndPoint"

    # The protocol of the subscription.
    member protocol : (AWS::WorkDocs::SubscriptionProtocolType | ::String), "Protocol", converter: AWS::WorkDocs::Converters::SubscriptionProtocolType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::SubscriptionProtocolType, SubscriptionProtocolType,
    {Https, "HTTPS", ""},
    {Sqs, "SQS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::SubscriptionType, SubscriptionType,
    {All, "ALL", ""},
  )

  struct TooManyLabelsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The limit has been reached on the number of labels for the specified
  # resource.
  class TooManyLabelsException < ServiceError
    json_error TooManyLabelsExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManySubscriptionsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've reached the limit on the number of subscriptions for the WorkDocs
  # instance.
  class TooManySubscriptionsException < ServiceError
    json_error TooManySubscriptionsExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # The operation is not permitted.
  class UnauthorizedOperationException < ServiceError
    json_error UnauthorizedOperationExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedResourceAccessExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The caller does not have access to perform the action on the resource.
  class UnauthorizedResourceAccessException < ServiceError
    json_error UnauthorizedResourceAccessExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # The name of the document.
    member name : ::String, "Name"

    # The ID of the parent folder.
    member parent_folder_id : ::String, "ParentFolderId"

    # The resource state of the document. Only ACTIVE and RECYCLED are
    # supported.
    member resource_state : (AWS::WorkDocs::ResourceStateType | ::String), "ResourceState", converter: AWS::WorkDocs::Converters::ResourceStateType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", parent_folder_id="
      @parent_folder_id.inspect(io)
      io << ", resource_state="
      @resource_state.inspect(io)
      io << ">"
    end
  end

  class UpdateDocumentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the document.
    member document_id : ::String, "DocumentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DocumentId"}

    # **Required.**
    # The version ID of the document.
    member version_id : ::String, "VersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionId"}

    # The status of the version.
    member version_status : (AWS::WorkDocs::DocumentVersionStatus | ::String), "VersionStatus", converter: AWS::WorkDocs::Converters::DocumentVersionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ", version_status="
      @version_status.inspect(io)
      io << ">"
    end
  end

  class UpdateFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the folder.
    member folder_id : ::String, "FolderId", ignore_serialize: true, required: true, http: {location: :label, wire: "FolderId"}

    # The name of the folder.
    member name : ::String, "Name"

    # The ID of the parent folder.
    member parent_folder_id : ::String, "ParentFolderId"

    # The resource state of the folder. Only ACTIVE and RECYCLED are
    # accepted values from the API.
    member resource_state : (AWS::WorkDocs::ResourceStateType | ::String), "ResourceState", converter: AWS::WorkDocs::Converters::ResourceStateType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", folder_id="
      @folder_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", parent_folder_id="
      @parent_folder_id.inspect(io)
      io << ", resource_state="
      @resource_state.inspect(io)
      io << ">"
    end
  end

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon WorkDocs authentication token. Not required when using Amazon
    # Web Services administrator credentials to access the API.
    member authentication_token : ::String, "AuthenticationToken", ignore_serialize: true, http: {location: :header, wire: "Authentication"}

    # **Required.**
    # The ID of the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # The given name of the user.
    member given_name : ::String, "GivenName"

    # The surname of the user.
    member surname : ::String, "Surname"

    # The type of the user.
    member type_ : (AWS::WorkDocs::UserType | ::String), "Type", converter: AWS::WorkDocs::Converters::UserType

    # The amount of storage for the user.
    member storage_rule : AWS::WorkDocs::StorageRuleType, "StorageRule"

    # The time zone ID of the user.
    member time_zone_id : ::String, "TimeZoneId"

    # The locale of the user.
    member locale : (AWS::WorkDocs::LocaleType | ::String), "Locale", converter: AWS::WorkDocs::Converters::LocaleType

    # Boolean value to determine whether the user is granted Power user
    # privileges.
    member grant_poweruser_privileges : (AWS::WorkDocs::BooleanEnumType | ::String), "GrantPoweruserPrivileges", converter: AWS::WorkDocs::Converters::BooleanEnumType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_token="
      io << "[REDACTED]"
      io << ", user_id="
      @user_id.inspect(io)
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", storage_rule="
      @storage_rule.inspect(io)
      io << ", time_zone_id="
      @time_zone_id.inspect(io)
      io << ", locale="
      @locale.inspect(io)
      io << ", grant_poweruser_privileges="
      @grant_poweruser_privileges.inspect(io)
      io << ">"
    end
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user information.
    member user : AWS::WorkDocs::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the upload.
  class UploadMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the upload.
    member upload_url : ::String, "UploadUrl"

    # The signed headers.
    member signed_headers : ::Hash(::String, ::String), "SignedHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " upload_url="
      io << "[REDACTED]"
      io << ", signed_headers="
      @signed_headers.inspect(io)
      io << ">"
    end
  end

  # Describes a user.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user.
    member id : ::String, "Id"

    # The login name of the user.
    member username : ::String, "Username"

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    # The given name of the user.
    member given_name : ::String, "GivenName"

    # The surname of the user.
    member surname : ::String, "Surname"

    # The ID of the organization.
    member organization_id : ::String, "OrganizationId"

    # The ID of the root folder.
    member root_folder_id : ::String, "RootFolderId"

    # The ID of the recycle bin folder.
    member recycle_bin_folder_id : ::String, "RecycleBinFolderId"

    # The status of the user.
    member status : (AWS::WorkDocs::UserStatusType | ::String), "Status", converter: AWS::WorkDocs::Converters::UserStatusType

    # The type of user.
    member type_ : (AWS::WorkDocs::UserType | ::String), "Type", converter: AWS::WorkDocs::Converters::UserType

    # The time when the user was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the user was modified.
    member modified_timestamp : ::Time, "ModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time zone ID of the user.
    member time_zone_id : ::String, "TimeZoneId"

    # The locale of the user.
    member locale : (AWS::WorkDocs::LocaleType | ::String), "Locale", converter: AWS::WorkDocs::Converters::LocaleType

    # The storage for the user.
    member storage : AWS::WorkDocs::UserStorageMetadata, "Storage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", root_folder_id="
      @root_folder_id.inspect(io)
      io << ", recycle_bin_folder_id="
      @recycle_bin_folder_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", modified_timestamp="
      @modified_timestamp.inspect(io)
      io << ", time_zone_id="
      @time_zone_id.inspect(io)
      io << ", locale="
      @locale.inspect(io)
      io << ", storage="
      @storage.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::UserFilterType, UserFilterType,
    {All, "ALL", ""},
    {ActivePending, "ACTIVE_PENDING", ""},
  )

  # Describes the metadata of the user.
  class UserMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user.
    member id : ::String, "Id"

    # The name of the user.
    member username : ::String, "Username"

    # The given name of the user before a rename operation.
    member given_name : ::String, "GivenName"

    # The surname of the user.
    member surname : ::String, "Surname"

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::UserSortType, UserSortType,
    {UserName, "USER_NAME", ""},
    {FullName, "FULL_NAME", ""},
    {StorageLimit, "STORAGE_LIMIT", ""},
    {UserStatus, "USER_STATUS", ""},
    {StorageUsed, "STORAGE_USED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::UserStatusType, UserStatusType,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Pending, "PENDING", ""},
  )

  # Describes the storage for a user.
  class UserStorageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of storage used, in bytes.
    member storage_utilized_in_bytes : ::Int64, "StorageUtilizedInBytes"

    # The storage for a user.
    member storage_rule : AWS::WorkDocs::StorageRuleType, "StorageRule"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkDocs::UserType, UserType,
    {User, "USER", ""},
    {Admin, "ADMIN", ""},
    {Poweruser, "POWERUSER", ""},
    {Minimaluser, "MINIMALUSER", ""},
    {Workspacesuser, "WORKSPACESUSER", ""},
  )
end
