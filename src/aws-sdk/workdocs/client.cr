require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WorkDocs
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("workdocs", config, sdk_id: "WorkDocs")
    end

    # Aborts the upload of the specified document version that was
    # previously initiated by InitiateDocumentVersionUpload. The client
    # should make this call only when it no longer intends to upload the
    # document version, or fails to do so.
    rest_operation abort_document_version_upload, "AbortDocumentVersionUpload", ::AWS::WorkDocs::AbortDocumentVersionUploadRequest, nil, "DELETE", "/api/v1/documents/{DocumentId}/versions/{VersionId}", return_type: Nil, path_shape: "AbortDocumentVersionUploadRequest",
      errors: [ConcurrentModificationException, EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Activates the specified user. Only active users can access Amazon
    # WorkDocs.
    rest_operation activate_user, "ActivateUser", ::AWS::WorkDocs::ActivateUserRequest, ::AWS::WorkDocs::ActivateUserResponse, "POST", "/api/v1/users/{UserId}/activation", path_shape: "ActivateUserRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Creates a set of permissions for the specified folder or document. The
    # resource permissions are overwritten if the principals already have
    # different permissions.
    rest_operation add_resource_permissions, "AddResourcePermissions", ::AWS::WorkDocs::AddResourcePermissionsRequest, ::AWS::WorkDocs::AddResourcePermissionsResponse, "POST", "/api/v1/resources/{ResourceId}/permissions", path_shape: "AddResourcePermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Adds a new comment to the specified document version.
    rest_operation create_comment, "CreateComment", ::AWS::WorkDocs::CreateCommentRequest, ::AWS::WorkDocs::CreateCommentResponse, "POST", "/api/v1/documents/{DocumentId}/versions/{VersionId}/comment", path_shape: "CreateCommentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DocumentLockedForCommentsException, EntityNotExistsException, FailedDependencyException, InvalidCommentOperationException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Adds one or more custom properties to the specified resource (a
    # folder, document, or version).
    rest_operation create_custom_metadata, "CreateCustomMetadata", ::AWS::WorkDocs::CreateCustomMetadataRequest, ::AWS::WorkDocs::CreateCustomMetadataResponse, "PUT", "/api/v1/resources/{ResourceId}/customMetadata", path_shape: "CreateCustomMetadataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CustomMetadataLimitExceededException, EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Creates a folder with the specified name and parent folder.
    rest_operation create_folder, "CreateFolder", ::AWS::WorkDocs::CreateFolderRequest, ::AWS::WorkDocs::CreateFolderResponse, "POST", "/api/v1/folders",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityAlreadyExistsException, EntityNotExistsException, FailedDependencyException, LimitExceededException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Adds the specified list of labels to the given resource (a document or
    # folder)
    rest_operation create_labels, "CreateLabels", ::AWS::WorkDocs::CreateLabelsRequest, ::AWS::WorkDocs::CreateLabelsResponse, "PUT", "/api/v1/resources/{ResourceId}/labels", path_shape: "CreateLabelsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, TooManyLabelsException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Configure Amazon WorkDocs to use Amazon SNS notifications. The
    # endpoint receives a confirmation message, and must confirm the
    # subscription.
    #
    # For more information, see [Setting up notifications for an IAM user or
    # role](https://docs.aws.amazon.com/workdocs/latest/developerguide/manage-notifications.html)
    # in the *Amazon WorkDocs Developer Guide*.
    rest_operation create_notification_subscription, "CreateNotificationSubscription", ::AWS::WorkDocs::CreateNotificationSubscriptionRequest, ::AWS::WorkDocs::CreateNotificationSubscriptionResponse, "POST", "/api/v1/organizations/{OrganizationId}/subscriptions", path_shape: "CreateNotificationSubscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidArgumentException, ServiceUnavailableException, TooManySubscriptionsException, UnauthorizedResourceAccessException]

    # Creates a user in a Simple AD or Microsoft AD directory. The status of
    # a newly created user is "ACTIVE". New users can access Amazon
    # WorkDocs.
    rest_operation create_user, "CreateUser", ::AWS::WorkDocs::CreateUserRequest, ::AWS::WorkDocs::CreateUserResponse, "POST", "/api/v1/users",
      body: input.to_json, content_type: "application/json",
      errors: [EntityAlreadyExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Deactivates the specified user, which revokes the user's access to
    # Amazon WorkDocs.
    rest_operation deactivate_user, "DeactivateUser", ::AWS::WorkDocs::DeactivateUserRequest, nil, "DELETE", "/api/v1/users/{UserId}/activation", return_type: Nil, path_shape: "DeactivateUserRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Deletes the specified comment from the document version.
    rest_operation delete_comment, "DeleteComment", ::AWS::WorkDocs::DeleteCommentRequest, nil, "DELETE", "/api/v1/documents/{DocumentId}/versions/{VersionId}/comment/{CommentId}", return_type: Nil, path_shape: "DeleteCommentRequest",
      errors: [DocumentLockedForCommentsException, EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Deletes custom metadata from the specified resource.
    rest_operation delete_custom_metadata, "DeleteCustomMetadata", ::AWS::WorkDocs::DeleteCustomMetadataRequest, ::AWS::WorkDocs::DeleteCustomMetadataResponse, "DELETE", "/api/v1/resources/{ResourceId}/customMetadata", path_shape: "DeleteCustomMetadataRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Permanently deletes the specified document and its associated
    # metadata.
    rest_operation delete_document, "DeleteDocument", ::AWS::WorkDocs::DeleteDocumentRequest, nil, "DELETE", "/api/v1/documents/{DocumentId}", return_type: Nil, path_shape: "DeleteDocumentRequest",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityNotExistsException, FailedDependencyException, LimitExceededException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Deletes a specific version of a document.
    rest_operation delete_document_version, "DeleteDocumentVersion", ::AWS::WorkDocs::DeleteDocumentVersionRequest, nil, "DELETE", "/api/v1/documentVersions/{DocumentId}/versions/{VersionId}", return_type: Nil, path_shape: "DeleteDocumentVersionRequest",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityNotExistsException, FailedDependencyException, InvalidOperationException, ProhibitedStateException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Permanently deletes the specified folder and its contents.
    rest_operation delete_folder, "DeleteFolder", ::AWS::WorkDocs::DeleteFolderRequest, nil, "DELETE", "/api/v1/folders/{FolderId}", return_type: Nil, path_shape: "DeleteFolderRequest",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityNotExistsException, FailedDependencyException, LimitExceededException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Deletes the contents of the specified folder.
    rest_operation delete_folder_contents, "DeleteFolderContents", ::AWS::WorkDocs::DeleteFolderContentsRequest, nil, "DELETE", "/api/v1/folders/{FolderId}/contents", return_type: Nil, path_shape: "DeleteFolderContentsRequest",
      errors: [ConflictingOperationException, EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Deletes the specified list of labels from a resource.
    rest_operation delete_labels, "DeleteLabels", ::AWS::WorkDocs::DeleteLabelsRequest, ::AWS::WorkDocs::DeleteLabelsResponse, "DELETE", "/api/v1/resources/{ResourceId}/labels", path_shape: "DeleteLabelsRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Deletes the specified subscription from the specified organization.
    rest_operation delete_notification_subscription, "DeleteNotificationSubscription", ::AWS::WorkDocs::DeleteNotificationSubscriptionRequest, nil, "DELETE", "/api/v1/organizations/{OrganizationId}/subscriptions/{SubscriptionId}", return_type: Nil, path_shape: "DeleteNotificationSubscriptionRequest",
      errors: [EntityNotExistsException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedResourceAccessException]

    # Deletes the specified user from a Simple AD or Microsoft AD directory.
    #
    # **Important:**
    #
    # Deleting a user immediately and permanently deletes all content in
    # that user's folder structure. Site retention policies do NOT apply to
    # this type of deletion.
    rest_operation delete_user, "DeleteUser", ::AWS::WorkDocs::DeleteUserRequest, nil, "DELETE", "/api/v1/users/{UserId}", return_type: Nil, path_shape: "DeleteUserRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Describes the user activities in a specified time period.
    rest_operation describe_activities, "DescribeActivities", ::AWS::WorkDocs::DescribeActivitiesRequest, ::AWS::WorkDocs::DescribeActivitiesResponse, "GET", "/api/v1/activities",
      errors: [FailedDependencyException, InvalidArgumentException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # List all the comments for the specified document version.
    rest_operation describe_comments, "DescribeComments", ::AWS::WorkDocs::DescribeCommentsRequest, ::AWS::WorkDocs::DescribeCommentsResponse, "GET", "/api/v1/documents/{DocumentId}/versions/{VersionId}/comments", path_shape: "DescribeCommentsRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves the document versions for the specified document.
    #
    # By default, only active versions are returned.
    rest_operation describe_document_versions, "DescribeDocumentVersions", ::AWS::WorkDocs::DescribeDocumentVersionsRequest, ::AWS::WorkDocs::DescribeDocumentVersionsResponse, "GET", "/api/v1/documents/{DocumentId}/versions", path_shape: "DescribeDocumentVersionsRequest",
      errors: [EntityNotExistsException, FailedDependencyException, InvalidArgumentException, InvalidPasswordException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Describes the contents of the specified folder, including its
    # documents and subfolders.
    #
    # By default, Amazon WorkDocs returns the first 100 active document and
    # folder metadata items. If there are more results, the response
    # includes a marker that you can use to request the next set of results.
    # You can also request initialized documents.
    rest_operation describe_folder_contents, "DescribeFolderContents", ::AWS::WorkDocs::DescribeFolderContentsRequest, ::AWS::WorkDocs::DescribeFolderContentsResponse, "GET", "/api/v1/folders/{FolderId}/contents", path_shape: "DescribeFolderContentsRequest",
      errors: [EntityNotExistsException, FailedDependencyException, InvalidArgumentException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Describes the groups specified by the query. Groups are defined by the
    # underlying Active Directory.
    rest_operation describe_groups, "DescribeGroups", ::AWS::WorkDocs::DescribeGroupsRequest, ::AWS::WorkDocs::DescribeGroupsResponse, "GET", "/api/v1/groups",
      errors: [FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Lists the specified notification subscriptions.
    rest_operation describe_notification_subscriptions, "DescribeNotificationSubscriptions", ::AWS::WorkDocs::DescribeNotificationSubscriptionsRequest, ::AWS::WorkDocs::DescribeNotificationSubscriptionsResponse, "GET", "/api/v1/organizations/{OrganizationId}/subscriptions", path_shape: "DescribeNotificationSubscriptionsRequest",
      errors: [EntityNotExistsException, ServiceUnavailableException, UnauthorizedResourceAccessException]

    # Describes the permissions of a specified resource.
    rest_operation describe_resource_permissions, "DescribeResourcePermissions", ::AWS::WorkDocs::DescribeResourcePermissionsRequest, ::AWS::WorkDocs::DescribeResourcePermissionsResponse, "GET", "/api/v1/resources/{ResourceId}/permissions", path_shape: "DescribeResourcePermissionsRequest",
      errors: [FailedDependencyException, InvalidArgumentException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Describes the current user's special folders; the `RootFolder` and the
    # `RecycleBin`. `RootFolder` is the root of user's files and folders and
    # `RecycleBin` is the root of recycled items. This is not a valid action
    # for SigV4 (administrative API) clients.
    #
    # This action requires an authentication token. To get an authentication
    # token, register an application with Amazon WorkDocs. For more
    # information, see [Authentication and Access Control for User
    # Applications](https://docs.aws.amazon.com/workdocs/latest/developerguide/wd-auth-user.html)
    # in the *Amazon WorkDocs Developer Guide*.
    rest_operation describe_root_folders, "DescribeRootFolders", ::AWS::WorkDocs::DescribeRootFoldersRequest, ::AWS::WorkDocs::DescribeRootFoldersResponse, "GET", "/api/v1/me/root",
      errors: [FailedDependencyException, InvalidArgumentException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Describes the specified users. You can describe all users or filter
    # the results (for example, by status or organization).
    #
    # By default, Amazon WorkDocs returns the first 24 active or pending
    # users. If there are more results, the response includes a marker that
    # you can use to request the next set of results.
    rest_operation describe_users, "DescribeUsers", ::AWS::WorkDocs::DescribeUsersRequest, ::AWS::WorkDocs::DescribeUsersResponse, "GET", "/api/v1/users",
      errors: [EntityNotExistsException, FailedDependencyException, InvalidArgumentException, RequestedEntityTooLargeException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves details of the current user for whom the authentication
    # token was generated. This is not a valid action for SigV4
    # (administrative API) clients.
    #
    # This action requires an authentication token. To get an authentication
    # token, register an application with Amazon WorkDocs. For more
    # information, see [Authentication and Access Control for User
    # Applications](https://docs.aws.amazon.com/workdocs/latest/developerguide/wd-auth-user.html)
    # in the *Amazon WorkDocs Developer Guide*.
    rest_operation get_current_user, "GetCurrentUser", ::AWS::WorkDocs::GetCurrentUserRequest, ::AWS::WorkDocs::GetCurrentUserResponse, "GET", "/api/v1/me",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves details of a document.
    rest_operation get_document, "GetDocument", ::AWS::WorkDocs::GetDocumentRequest, ::AWS::WorkDocs::GetDocumentResponse, "GET", "/api/v1/documents/{DocumentId}", path_shape: "GetDocumentRequest",
      errors: [EntityNotExistsException, FailedDependencyException, InvalidArgumentException, InvalidPasswordException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves the path information (the hierarchy from the root folder)
    # for the requested document.
    #
    # By default, Amazon WorkDocs returns a maximum of 100 levels upwards
    # from the requested document and only includes the IDs of the parent
    # folders in the path. You can limit the maximum number of levels. You
    # can also request the names of the parent folders.
    rest_operation get_document_path, "GetDocumentPath", ::AWS::WorkDocs::GetDocumentPathRequest, ::AWS::WorkDocs::GetDocumentPathResponse, "GET", "/api/v1/documents/{DocumentId}/path", path_shape: "GetDocumentPathRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves version metadata for the specified document.
    rest_operation get_document_version, "GetDocumentVersion", ::AWS::WorkDocs::GetDocumentVersionRequest, ::AWS::WorkDocs::GetDocumentVersionResponse, "GET", "/api/v1/documents/{DocumentId}/versions/{VersionId}", path_shape: "GetDocumentVersionRequest",
      errors: [EntityNotExistsException, FailedDependencyException, InvalidPasswordException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves the metadata of the specified folder.
    rest_operation get_folder, "GetFolder", ::AWS::WorkDocs::GetFolderRequest, ::AWS::WorkDocs::GetFolderResponse, "GET", "/api/v1/folders/{FolderId}", path_shape: "GetFolderRequest",
      errors: [EntityNotExistsException, FailedDependencyException, InvalidArgumentException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves the path information (the hierarchy from the root folder)
    # for the specified folder.
    #
    # By default, Amazon WorkDocs returns a maximum of 100 levels upwards
    # from the requested folder and only includes the IDs of the parent
    # folders in the path. You can limit the maximum number of levels. You
    # can also request the parent folder names.
    rest_operation get_folder_path, "GetFolderPath", ::AWS::WorkDocs::GetFolderPathRequest, ::AWS::WorkDocs::GetFolderPathResponse, "GET", "/api/v1/folders/{FolderId}/path", path_shape: "GetFolderPathRequest",
      errors: [EntityNotExistsException, FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Retrieves a collection of resources, including folders and documents.
    # The only `CollectionType` supported is `SHARED_WITH_ME`.
    rest_operation get_resources, "GetResources", ::AWS::WorkDocs::GetResourcesRequest, ::AWS::WorkDocs::GetResourcesResponse, "GET", "/api/v1/resources",
      errors: [FailedDependencyException, InvalidArgumentException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Creates a new document object and version object.
    #
    # The client specifies the parent folder ID and name of the document to
    # upload. The ID is optionally specified when creating a new version of
    # an existing document. This is the first step to upload a document.
    # Next, upload the document to the URL returned from the call, and then
    # call UpdateDocumentVersion.
    #
    # To cancel the document upload, call AbortDocumentVersionUpload.
    rest_operation initiate_document_version_upload, "InitiateDocumentVersionUpload", ::AWS::WorkDocs::InitiateDocumentVersionUploadRequest, ::AWS::WorkDocs::InitiateDocumentVersionUploadResponse, "POST", "/api/v1/documents",
      body: input.to_json, content_type: "application/json",
      errors: [DraftUploadOutOfSyncException, EntityAlreadyExistsException, EntityNotExistsException, FailedDependencyException, InvalidArgumentException, InvalidPasswordException, LimitExceededException, ProhibitedStateException, ResourceAlreadyCheckedOutException, ServiceUnavailableException, StorageLimitExceededException, StorageLimitWillExceedException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Removes all the permissions from the specified resource.
    rest_operation remove_all_resource_permissions, "RemoveAllResourcePermissions", ::AWS::WorkDocs::RemoveAllResourcePermissionsRequest, nil, "DELETE", "/api/v1/resources/{ResourceId}/permissions", return_type: Nil, path_shape: "RemoveAllResourcePermissionsRequest",
      errors: [FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Removes the permission for the specified principal from the specified
    # resource.
    rest_operation remove_resource_permission, "RemoveResourcePermission", ::AWS::WorkDocs::RemoveResourcePermissionRequest, nil, "DELETE", "/api/v1/resources/{ResourceId}/permissions/{PrincipalId}", return_type: Nil, path_shape: "RemoveResourcePermissionRequest",
      errors: [FailedDependencyException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Recovers a deleted version of an Amazon WorkDocs document.
    rest_operation restore_document_versions, "RestoreDocumentVersions", ::AWS::WorkDocs::RestoreDocumentVersionsRequest, nil, "POST", "/api/v1/documentVersions/restore/{DocumentId}", return_type: Nil, path_shape: "RestoreDocumentVersionsRequest",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityNotExistsException, FailedDependencyException, InvalidOperationException, ProhibitedStateException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Searches metadata and the content of folders, documents, document
    # versions, and comments.
    rest_operation search_resources, "SearchResources", ::AWS::WorkDocs::SearchResourcesRequest, ::AWS::WorkDocs::SearchResourcesResponse, "POST", "/api/v1/search",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidArgumentException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    # Updates the specified attributes of a document. The user must have
    # access to both the document and its parent folder, if applicable.
    rest_operation update_document, "UpdateDocument", ::AWS::WorkDocs::UpdateDocumentRequest, nil, "PATCH", "/api/v1/documents/{DocumentId}", return_type: Nil, path_shape: "UpdateDocumentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityAlreadyExistsException, EntityNotExistsException, FailedDependencyException, LimitExceededException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Changes the status of the document version to ACTIVE.
    #
    # Amazon WorkDocs also sets its document container to ACTIVE. This is
    # the last step in a document upload, after the client uploads the
    # document to an S3-presigned URL returned by
    # InitiateDocumentVersionUpload.
    rest_operation update_document_version, "UpdateDocumentVersion", ::AWS::WorkDocs::UpdateDocumentVersionRequest, nil, "PATCH", "/api/v1/documents/{DocumentId}/versions/{VersionId}", return_type: Nil, path_shape: "UpdateDocumentVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotExistsException, FailedDependencyException, InvalidOperationException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Updates the specified attributes of the specified folder. The user
    # must have access to both the folder and its parent folder, if
    # applicable.
    rest_operation update_folder, "UpdateFolder", ::AWS::WorkDocs::UpdateFolderRequest, nil, "PATCH", "/api/v1/folders/{FolderId}", return_type: Nil, path_shape: "UpdateFolderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, ConflictingOperationException, EntityAlreadyExistsException, EntityNotExistsException, FailedDependencyException, LimitExceededException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException]

    # Updates the specified attributes of the specified user, and grants or
    # revokes administrative privileges to the Amazon WorkDocs site.
    rest_operation update_user, "UpdateUser", ::AWS::WorkDocs::UpdateUserRequest, ::AWS::WorkDocs::UpdateUserResponse, "PATCH", "/api/v1/users/{UserId}", path_shape: "UpdateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [DeactivatingLastSystemUserException, EntityNotExistsException, FailedDependencyException, IllegalUserStateException, InvalidArgumentException, ProhibitedStateException, ServiceUnavailableException, UnauthorizedOperationException, UnauthorizedResourceAccessException],
      traits: {response_contains_sensitive: true}

    def describe_activities_pages(input : DescribeActivitiesRequest) : ::Iterator(DescribeActivitiesResponse)
      Paginators::DescribeActivities.new(self, input)
    end

    define_kwargs_overload(:describe_activities_pages, DescribeActivitiesRequest, ::Iterator(DescribeActivitiesResponse))

    def describe_activities_each_item(input : DescribeActivitiesRequest) : ::Iterator(Activity)
      describe_activities_pages(input).flat_map do |page|
        page.user_activities || ::Array(Activity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_activities_each_item, DescribeActivitiesRequest, ::Iterator(Activity))

    def describe_comments_pages(input : DescribeCommentsRequest) : ::Iterator(DescribeCommentsResponse)
      Paginators::DescribeComments.new(self, input)
    end

    define_kwargs_overload(:describe_comments_pages, DescribeCommentsRequest, ::Iterator(DescribeCommentsResponse))

    def describe_comments_each_item(input : DescribeCommentsRequest) : ::Iterator(Comment)
      describe_comments_pages(input).flat_map do |page|
        page.comments || ::Array(Comment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_comments_each_item, DescribeCommentsRequest, ::Iterator(Comment))

    def describe_document_versions_pages(input : DescribeDocumentVersionsRequest) : ::Iterator(DescribeDocumentVersionsResponse)
      Paginators::DescribeDocumentVersions.new(self, input)
    end

    define_kwargs_overload(:describe_document_versions_pages, DescribeDocumentVersionsRequest, ::Iterator(DescribeDocumentVersionsResponse))

    def describe_document_versions_each_item(input : DescribeDocumentVersionsRequest) : ::Iterator(DocumentVersionMetadata)
      describe_document_versions_pages(input).flat_map do |page|
        page.document_versions || ::Array(DocumentVersionMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_document_versions_each_item, DescribeDocumentVersionsRequest, ::Iterator(DocumentVersionMetadata))

    def describe_folder_contents_pages(input : DescribeFolderContentsRequest) : ::Iterator(DescribeFolderContentsResponse)
      Paginators::DescribeFolderContents.new(self, input)
    end

    define_kwargs_overload(:describe_folder_contents_pages, DescribeFolderContentsRequest, ::Iterator(DescribeFolderContentsResponse))

    def describe_groups_pages(input : DescribeGroupsRequest) : ::Iterator(DescribeGroupsResponse)
      Paginators::DescribeGroups.new(self, input)
    end

    define_kwargs_overload(:describe_groups_pages, DescribeGroupsRequest, ::Iterator(DescribeGroupsResponse))

    def describe_groups_each_item(input : DescribeGroupsRequest) : ::Iterator(GroupMetadata)
      describe_groups_pages(input).flat_map do |page|
        page.groups || ::Array(GroupMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_groups_each_item, DescribeGroupsRequest, ::Iterator(GroupMetadata))

    def describe_notification_subscriptions_pages(input : DescribeNotificationSubscriptionsRequest) : ::Iterator(DescribeNotificationSubscriptionsResponse)
      Paginators::DescribeNotificationSubscriptions.new(self, input)
    end

    define_kwargs_overload(:describe_notification_subscriptions_pages, DescribeNotificationSubscriptionsRequest, ::Iterator(DescribeNotificationSubscriptionsResponse))

    def describe_notification_subscriptions_each_item(input : DescribeNotificationSubscriptionsRequest) : ::Iterator(Subscription)
      describe_notification_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_notification_subscriptions_each_item, DescribeNotificationSubscriptionsRequest, ::Iterator(Subscription))

    def describe_resource_permissions_pages(input : DescribeResourcePermissionsRequest) : ::Iterator(DescribeResourcePermissionsResponse)
      Paginators::DescribeResourcePermissions.new(self, input)
    end

    define_kwargs_overload(:describe_resource_permissions_pages, DescribeResourcePermissionsRequest, ::Iterator(DescribeResourcePermissionsResponse))

    def describe_resource_permissions_each_item(input : DescribeResourcePermissionsRequest) : ::Iterator(Principal)
      describe_resource_permissions_pages(input).flat_map do |page|
        page.principals || ::Array(Principal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_resource_permissions_each_item, DescribeResourcePermissionsRequest, ::Iterator(Principal))

    def describe_root_folders_pages(input : DescribeRootFoldersRequest) : ::Iterator(DescribeRootFoldersResponse)
      Paginators::DescribeRootFolders.new(self, input)
    end

    define_kwargs_overload(:describe_root_folders_pages, DescribeRootFoldersRequest, ::Iterator(DescribeRootFoldersResponse))

    def describe_root_folders_each_item(input : DescribeRootFoldersRequest) : ::Iterator(FolderMetadata)
      describe_root_folders_pages(input).flat_map do |page|
        page.folders || ::Array(FolderMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_root_folders_each_item, DescribeRootFoldersRequest, ::Iterator(FolderMetadata))

    def describe_users_pages(input : DescribeUsersRequest) : ::Iterator(DescribeUsersResponse)
      Paginators::DescribeUsers.new(self, input)
    end

    define_kwargs_overload(:describe_users_pages, DescribeUsersRequest, ::Iterator(DescribeUsersResponse))

    def describe_users_each_item(input : DescribeUsersRequest) : ::Iterator(User)
      describe_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_users_each_item, DescribeUsersRequest, ::Iterator(User))

    def search_resources_pages(input : SearchResourcesRequest) : ::Iterator(SearchResourcesResponse)
      Paginators::SearchResources.new(self, input)
    end

    define_kwargs_overload(:search_resources_pages, SearchResourcesRequest, ::Iterator(SearchResourcesResponse))

    def search_resources_each_item(input : SearchResourcesRequest) : ::Iterator(ResponseItem)
      search_resources_pages(input).flat_map do |page|
        page.items || ::Array(ResponseItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_resources_each_item, SearchResourcesRequest, ::Iterator(ResponseItem))
    OPERATIONS = {
      {name: :abort_document_version_upload, input: AbortDocumentVersionUploadRequest, output: Nil, kind: :request},
      {name: :activate_user, input: ActivateUserRequest, output: ActivateUserResponse, kind: :request},
      {name: :add_resource_permissions, input: AddResourcePermissionsRequest, output: AddResourcePermissionsResponse, kind: :request},
      {name: :create_comment, input: CreateCommentRequest, output: CreateCommentResponse, kind: :request},
      {name: :create_custom_metadata, input: CreateCustomMetadataRequest, output: CreateCustomMetadataResponse, kind: :request},
      {name: :create_folder, input: CreateFolderRequest, output: CreateFolderResponse, kind: :request},
      {name: :create_labels, input: CreateLabelsRequest, output: CreateLabelsResponse, kind: :request},
      {name: :create_notification_subscription, input: CreateNotificationSubscriptionRequest, output: CreateNotificationSubscriptionResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :deactivate_user, input: DeactivateUserRequest, output: Nil, kind: :request},
      {name: :delete_comment, input: DeleteCommentRequest, output: Nil, kind: :request},
      {name: :delete_custom_metadata, input: DeleteCustomMetadataRequest, output: DeleteCustomMetadataResponse, kind: :request},
      {name: :delete_document, input: DeleteDocumentRequest, output: Nil, kind: :request},
      {name: :delete_document_version, input: DeleteDocumentVersionRequest, output: Nil, kind: :request},
      {name: :delete_folder, input: DeleteFolderRequest, output: Nil, kind: :request},
      {name: :delete_folder_contents, input: DeleteFolderContentsRequest, output: Nil, kind: :request},
      {name: :delete_labels, input: DeleteLabelsRequest, output: DeleteLabelsResponse, kind: :request},
      {name: :delete_notification_subscription, input: DeleteNotificationSubscriptionRequest, output: Nil, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: Nil, kind: :request},
      {name: :describe_activities, input: DescribeActivitiesRequest, output: DescribeActivitiesResponse, kind: :request},
      {name: :describe_comments, input: DescribeCommentsRequest, output: DescribeCommentsResponse, kind: :request},
      {name: :describe_document_versions, input: DescribeDocumentVersionsRequest, output: DescribeDocumentVersionsResponse, kind: :request},
      {name: :describe_folder_contents, input: DescribeFolderContentsRequest, output: DescribeFolderContentsResponse, kind: :request},
      {name: :describe_groups, input: DescribeGroupsRequest, output: DescribeGroupsResponse, kind: :request},
      {name: :describe_notification_subscriptions, input: DescribeNotificationSubscriptionsRequest, output: DescribeNotificationSubscriptionsResponse, kind: :request},
      {name: :describe_resource_permissions, input: DescribeResourcePermissionsRequest, output: DescribeResourcePermissionsResponse, kind: :request},
      {name: :describe_root_folders, input: DescribeRootFoldersRequest, output: DescribeRootFoldersResponse, kind: :request},
      {name: :describe_users, input: DescribeUsersRequest, output: DescribeUsersResponse, kind: :request},
      {name: :get_current_user, input: GetCurrentUserRequest, output: GetCurrentUserResponse, kind: :request},
      {name: :get_document, input: GetDocumentRequest, output: GetDocumentResponse, kind: :request},
      {name: :get_document_path, input: GetDocumentPathRequest, output: GetDocumentPathResponse, kind: :request},
      {name: :get_document_version, input: GetDocumentVersionRequest, output: GetDocumentVersionResponse, kind: :request},
      {name: :get_folder, input: GetFolderRequest, output: GetFolderResponse, kind: :request},
      {name: :get_folder_path, input: GetFolderPathRequest, output: GetFolderPathResponse, kind: :request},
      {name: :get_resources, input: GetResourcesRequest, output: GetResourcesResponse, kind: :request},
      {name: :initiate_document_version_upload, input: InitiateDocumentVersionUploadRequest, output: InitiateDocumentVersionUploadResponse, kind: :request},
      {name: :remove_all_resource_permissions, input: RemoveAllResourcePermissionsRequest, output: Nil, kind: :request},
      {name: :remove_resource_permission, input: RemoveResourcePermissionRequest, output: Nil, kind: :request},
      {name: :restore_document_versions, input: RestoreDocumentVersionsRequest, output: Nil, kind: :request},
      {name: :search_resources, input: SearchResourcesRequest, output: SearchResourcesResponse, kind: :request},
      {name: :update_document, input: UpdateDocumentRequest, output: Nil, kind: :request},
      {name: :update_document_version, input: UpdateDocumentVersionRequest, output: Nil, kind: :request},
      {name: :update_folder, input: UpdateFolderRequest, output: Nil, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
    }
  end
end
