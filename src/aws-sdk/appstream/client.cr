require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::AppStream
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("PhotonAdminProxyService", "appstream2", config, signing_name: "appstream", sdk_id: "AppStream")
    end

    # Associates the specified app block builder with the specified app
    # block.
    cbor_operation associate_app_block_builder_app_block, "AssociateAppBlockBuilderAppBlock", ::AWS::AppStream::AssociateAppBlockBuilderAppBlockRequest, ::AWS::AppStream::AssociateAppBlockBuilderAppBlockResponse,
      errors: [ConcurrentModificationException, InvalidParameterCombinationException, LimitExceededException, OperationNotPermittedException, ResourceNotFoundException]

    # Associates the specified application with the specified fleet. This is
    # only supported for Elastic fleets.
    cbor_operation associate_application_fleet, "AssociateApplicationFleet", ::AWS::AppStream::AssociateApplicationFleetRequest, ::AWS::AppStream::AssociateApplicationFleetResponse,
      errors: [ConcurrentModificationException, InvalidParameterCombinationException, LimitExceededException, OperationNotPermittedException, ResourceNotFoundException]

    # Associates an application to entitle.
    cbor_operation associate_application_to_entitlement, "AssociateApplicationToEntitlement", ::AWS::AppStream::AssociateApplicationToEntitlementRequest, ::AWS::AppStream::AssociateApplicationToEntitlementResponse,
      errors: [EntitlementNotFoundException, LimitExceededException, OperationNotPermittedException, ResourceNotFoundException]

    # Associates the specified fleet with the specified stack.
    cbor_operation associate_fleet, "AssociateFleet", ::AWS::AppStream::AssociateFleetRequest, ::AWS::AppStream::AssociateFleetResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, LimitExceededException, OperationNotPermittedException, ResourceNotFoundException]

    # Associates license included application(s) with an existing image
    # builder instance.
    cbor_operation associate_software_to_image_builder, "AssociateSoftwareToImageBuilder", ::AWS::AppStream::AssociateSoftwareToImageBuilderRequest, ::AWS::AppStream::AssociateSoftwareToImageBuilderResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidParameterCombinationException, OperationNotPermittedException, ResourceNotFoundException]

    # Associates the specified users with the specified stacks. Users in a
    # user pool cannot be assigned to stacks with fleets that are joined to
    # an Active Directory domain.
    cbor_operation batch_associate_user_stack, "BatchAssociateUserStack", ::AWS::AppStream::BatchAssociateUserStackRequest, ::AWS::AppStream::BatchAssociateUserStackResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException],
      traits: {response_contains_sensitive: true}

    # Disassociates the specified users from the specified stacks.
    cbor_operation batch_disassociate_user_stack, "BatchDisassociateUserStack", ::AWS::AppStream::BatchDisassociateUserStackRequest, ::AWS::AppStream::BatchDisassociateUserStackResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException],
      traits: {response_contains_sensitive: true}

    # Copies the image within the same region or to a new region within the
    # same AWS account. Note that any tags you added to the image will not
    # be copied.
    cbor_operation copy_image, "CopyImage", ::AWS::AppStream::CopyImageRequest, ::AWS::AppStream::CopyImageResponse,
      errors: [IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceAlreadyExistsException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates an app block.
    #
    # App blocks are a WorkSpaces Applications resource that stores the
    # details about the virtual hard disk in an S3 bucket. It also stores
    # the setup script with details about how to mount the virtual hard
    # disk. The virtual hard disk includes the application binaries and
    # other files necessary to launch your applications. Multiple
    # applications can be assigned to a single app block.
    #
    # This is only supported for Elastic fleets.
    cbor_operation create_app_block, "CreateAppBlock", ::AWS::AppStream::CreateAppBlockRequest, ::AWS::AppStream::CreateAppBlockResponse,
      errors: [ConcurrentModificationException, LimitExceededException, OperationNotPermittedException, ResourceAlreadyExistsException]

    # Creates an app block builder.
    cbor_operation create_app_block_builder, "CreateAppBlockBuilder", ::AWS::AppStream::CreateAppBlockBuilderRequest, ::AWS::AppStream::CreateAppBlockBuilderResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceAlreadyExistsException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates a URL to start a create app block builder streaming session.
    cbor_operation create_app_block_builder_streaming_url, "CreateAppBlockBuilderStreamingURL", ::AWS::AppStream::CreateAppBlockBuilderStreamingURLRequest, ::AWS::AppStream::CreateAppBlockBuilderStreamingURLResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates an application.
    #
    # Applications are a WorkSpaces Applications resource that stores the
    # details about how to launch applications on Elastic fleet streaming
    # instances. An application consists of the launch details, icon, and
    # display name. Applications are associated with an app block that
    # contains the application binaries and other files. The applications
    # assigned to an Elastic fleet are the applications users can launch.
    #
    # This is only supported for Elastic fleets.
    cbor_operation create_application, "CreateApplication", ::AWS::AppStream::CreateApplicationRequest, ::AWS::AppStream::CreateApplicationResponse,
      errors: [ConcurrentModificationException, LimitExceededException, OperationNotPermittedException, ResourceAlreadyExistsException, ResourceNotFoundException]

    # Creates a Directory Config object in WorkSpaces Applications. This
    # object includes the configuration information required to join fleets
    # and image builders to Microsoft Active Directory domains.
    cbor_operation create_directory_config, "CreateDirectoryConfig", ::AWS::AppStream::CreateDirectoryConfigRequest, ::AWS::AppStream::CreateDirectoryConfigResponse,
      errors: [InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, ResourceAlreadyExistsException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates a new entitlement. Entitlements control access to specific
    # applications within a stack, based on user attributes. Entitlements
    # apply to SAML 2.0 federated user identities. WorkSpaces Applications
    # user pool and streaming URL users are entitled to all applications in
    # a stack. Entitlements don't apply to the desktop stream view
    # application, or to applications managed by a dynamic app provider
    # using the Dynamic Application Framework.
    cbor_operation create_entitlement, "CreateEntitlement", ::AWS::AppStream::CreateEntitlementRequest, ::AWS::AppStream::CreateEntitlementResponse,
      errors: [EntitlementAlreadyExistsException, LimitExceededException, OperationNotPermittedException, ResourceNotFoundException]

    # Creates a task to export a WorkSpaces Applications image to an EC2
    # AMI. This allows you to use your customized WorkSpaces Applications
    # images with other AWS services or for backup purposes.
    cbor_operation create_export_image_task, "CreateExportImageTask", ::AWS::AppStream::CreateExportImageTaskRequest, ::AWS::AppStream::CreateExportImageTaskResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates a fleet. A fleet consists of streaming instances that your
    # users access for their applications and desktops.
    cbor_operation create_fleet, "CreateFleet", ::AWS::AppStream::CreateFleetRequest, ::AWS::AppStream::CreateFleetResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceAlreadyExistsException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates an image builder. An image builder is a virtual machine that
    # is used to create an image.
    #
    # The initial state of the builder is `PENDING`. When it is ready, the
    # state is `RUNNING`.
    cbor_operation create_image_builder, "CreateImageBuilder", ::AWS::AppStream::CreateImageBuilderRequest, ::AWS::AppStream::CreateImageBuilderResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceAlreadyExistsException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates a URL to start an image builder streaming session.
    cbor_operation create_image_builder_streaming_url, "CreateImageBuilderStreamingURL", ::AWS::AppStream::CreateImageBuilderStreamingURLRequest, ::AWS::AppStream::CreateImageBuilderStreamingURLResponse,
      errors: [OperationNotPermittedException, ResourceNotAvailableException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates a custom WorkSpaces Applications image by importing an EC2
    # AMI. This allows you to use your own customized AMI to create
    # WorkSpaces Applications images that support additional instance types
    # beyond the standard stream.* instances.
    cbor_operation create_imported_image, "CreateImportedImage", ::AWS::AppStream::CreateImportedImageRequest, ::AWS::AppStream::CreateImportedImageResponse,
      errors: [DryRunOperationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceAlreadyExistsException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates a stack to start streaming applications to users. A stack
    # consists of an associated fleet, user access policies, and storage
    # configurations.
    cbor_operation create_stack, "CreateStack", ::AWS::AppStream::CreateStackRequest, ::AWS::AppStream::CreateStackResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, ResourceAlreadyExistsException, ResourceNotFoundException]

    # Creates a temporary URL to start an WorkSpaces Applications streaming
    # session for the specified user. A streaming URL enables application
    # streaming to be tested without user setup.
    cbor_operation create_streaming_url, "CreateStreamingURL", ::AWS::AppStream::CreateStreamingURLRequest, ::AWS::AppStream::CreateStreamingURLResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException, ResourceNotAvailableException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates custom branding that customizes the appearance of the
    # streaming application catalog page.
    cbor_operation create_theme_for_stack, "CreateThemeForStack", ::AWS::AppStream::CreateThemeForStackRequest, ::AWS::AppStream::CreateThemeForStackResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, LimitExceededException, OperationNotPermittedException, ResourceAlreadyExistsException, ResourceNotFoundException]

    # Creates a new image with the latest Windows operating system updates,
    # driver updates, and WorkSpaces Applications agent software.
    #
    # For more information, see the "Update an Image by Using Managed
    # WorkSpaces Applications Image Updates" section in [Administer Your
    # WorkSpaces Applications
    # Images](https://docs.aws.amazon.com/appstream2/latest/developerguide/administer-images.html),
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    cbor_operation create_updated_image, "CreateUpdatedImage", ::AWS::AppStream::CreateUpdatedImageRequest, ::AWS::AppStream::CreateUpdatedImageResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceAlreadyExistsException, ResourceNotAvailableException, ResourceNotFoundException]

    # Creates a usage report subscription. Usage reports are generated
    # daily.
    cbor_operation create_usage_report_subscription, "CreateUsageReportSubscription", ::AWS::AppStream::CreateUsageReportSubscriptionRequest, ::AWS::AppStream::CreateUsageReportSubscriptionResponse,
      errors: [InvalidAccountStatusException, InvalidRoleException, LimitExceededException]

    # Creates a new user in the user pool.
    cbor_operation create_user, "CreateUser", ::AWS::AppStream::CreateUserRequest, ::AWS::AppStream::CreateUserResponse,
      errors: [InvalidAccountStatusException, InvalidParameterCombinationException, LimitExceededException, OperationNotPermittedException, ResourceAlreadyExistsException]

    # Deletes an app block.
    cbor_operation delete_app_block, "DeleteAppBlock", ::AWS::AppStream::DeleteAppBlockRequest, ::AWS::AppStream::DeleteAppBlockResponse,
      errors: [ConcurrentModificationException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an app block builder.
    #
    # An app block builder can only be deleted when it has no association
    # with an app block.
    cbor_operation delete_app_block_builder, "DeleteAppBlockBuilder", ::AWS::AppStream::DeleteAppBlockBuilderRequest, ::AWS::AppStream::DeleteAppBlockBuilderResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an application.
    cbor_operation delete_application, "DeleteApplication", ::AWS::AppStream::DeleteApplicationRequest, ::AWS::AppStream::DeleteApplicationResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException]

    # Deletes the specified Directory Config object from WorkSpaces
    # Applications. This object includes the information required to join
    # streaming instances to an Active Directory domain.
    cbor_operation delete_directory_config, "DeleteDirectoryConfig", ::AWS::AppStream::DeleteDirectoryConfigRequest, ::AWS::AppStream::DeleteDirectoryConfigResponse,
      errors: [ResourceInUseException, ResourceNotFoundException]

    # Deletes the specified entitlement.
    cbor_operation delete_entitlement, "DeleteEntitlement", ::AWS::AppStream::DeleteEntitlementRequest, ::AWS::AppStream::DeleteEntitlementResponse,
      errors: [ConcurrentModificationException, EntitlementNotFoundException, OperationNotPermittedException, ResourceNotFoundException]

    # Deletes the specified fleet.
    cbor_operation delete_fleet, "DeleteFleet", ::AWS::AppStream::DeleteFleetRequest, ::AWS::AppStream::DeleteFleetResponse,
      errors: [ConcurrentModificationException, ResourceInUseException, ResourceNotFoundException]

    # Deletes the specified image. You cannot delete an image when it is in
    # use. After you delete an image, you cannot provision new capacity
    # using the image.
    cbor_operation delete_image, "DeleteImage", ::AWS::AppStream::DeleteImageRequest, ::AWS::AppStream::DeleteImageResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException]

    # Deletes the specified image builder and releases the capacity.
    cbor_operation delete_image_builder, "DeleteImageBuilder", ::AWS::AppStream::DeleteImageBuilderRequest, ::AWS::AppStream::DeleteImageBuilderResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Deletes permissions for the specified private image. After you delete
    # permissions for an image, AWS accounts to which you previously granted
    # these permissions can no longer use the image.
    cbor_operation delete_image_permissions, "DeleteImagePermissions", ::AWS::AppStream::DeleteImagePermissionsRequest, ::AWS::AppStream::DeleteImagePermissionsResponse,
      errors: [ResourceNotAvailableException, ResourceNotFoundException]

    # Deletes the specified stack. After the stack is deleted, the
    # application streaming environment provided by the stack is no longer
    # available to users. Also, any reservations made for application
    # streaming sessions for the stack are released.
    cbor_operation delete_stack, "DeleteStack", ::AWS::AppStream::DeleteStackRequest, ::AWS::AppStream::DeleteStackResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException]

    # Deletes custom branding that customizes the appearance of the
    # streaming application catalog page.
    cbor_operation delete_theme_for_stack, "DeleteThemeForStack", ::AWS::AppStream::DeleteThemeForStackRequest, ::AWS::AppStream::DeleteThemeForStackResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Disables usage report generation.
    cbor_operation delete_usage_report_subscription, "DeleteUsageReportSubscription", ::AWS::AppStream::DeleteUsageReportSubscriptionRequest, ::AWS::AppStream::DeleteUsageReportSubscriptionResponse,
      errors: [InvalidAccountStatusException, ResourceNotFoundException]

    # Deletes a user from the user pool.
    cbor_operation delete_user, "DeleteUser", ::AWS::AppStream::DeleteUserRequest, ::AWS::AppStream::DeleteUserResponse,
      errors: [ResourceNotFoundException]

    # Retrieves a list that describes one or more app block builder
    # associations.
    cbor_operation describe_app_block_builder_app_block_associations, "DescribeAppBlockBuilderAppBlockAssociations", ::AWS::AppStream::DescribeAppBlockBuilderAppBlockAssociationsRequest, ::AWS::AppStream::DescribeAppBlockBuilderAppBlockAssociationsResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException]

    # Retrieves a list that describes one or more app block builders.
    cbor_operation describe_app_block_builders, "DescribeAppBlockBuilders", ::AWS::AppStream::DescribeAppBlockBuildersRequest, ::AWS::AppStream::DescribeAppBlockBuildersResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves a list that describes one or more app blocks.
    cbor_operation describe_app_blocks, "DescribeAppBlocks", ::AWS::AppStream::DescribeAppBlocksRequest, ::AWS::AppStream::DescribeAppBlocksResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves a list that describes one or more application fleet
    # associations. Either ApplicationArn or FleetName must be specified.
    cbor_operation describe_application_fleet_associations, "DescribeApplicationFleetAssociations", ::AWS::AppStream::DescribeApplicationFleetAssociationsRequest, ::AWS::AppStream::DescribeApplicationFleetAssociationsResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException]

    # Retrieves a list that describes one or more applications.
    cbor_operation describe_applications, "DescribeApplications", ::AWS::AppStream::DescribeApplicationsRequest, ::AWS::AppStream::DescribeApplicationsResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves license included application usage information.
    cbor_operation describe_app_license_usage, "DescribeAppLicenseUsage", ::AWS::AppStream::DescribeAppLicenseUsageRequest, ::AWS::AppStream::DescribeAppLicenseUsageResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves a list that describes one or more specified Directory Config
    # objects for WorkSpaces Applications, if the names for these objects
    # are provided. Otherwise, all Directory Config objects in the account
    # are described. These objects include the configuration information
    # required to join fleets and image builders to Microsoft Active
    # Directory domains.
    #
    # Although the response syntax in this topic includes the account
    # password, this password is not returned in the actual response.
    cbor_operation describe_directory_configs, "DescribeDirectoryConfigs", ::AWS::AppStream::DescribeDirectoryConfigsRequest, ::AWS::AppStream::DescribeDirectoryConfigsResponse,
      errors: [ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list that describes one of more entitlements.
    cbor_operation describe_entitlements, "DescribeEntitlements", ::AWS::AppStream::DescribeEntitlementsRequest, ::AWS::AppStream::DescribeEntitlementsResponse,
      errors: [EntitlementNotFoundException, OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves a list that describes one or more specified fleets, if the
    # fleet names are provided. Otherwise, all fleets in the account are
    # described.
    cbor_operation describe_fleets, "DescribeFleets", ::AWS::AppStream::DescribeFleetsRequest, ::AWS::AppStream::DescribeFleetsResponse,
      errors: [ResourceNotFoundException]

    # Retrieves a list that describes one or more specified image builders,
    # if the image builder names are provided. Otherwise, all image builders
    # in the account are described.
    #
    # The description of each image builder includes its agent access
    # configuration, if agent access is enabled.
    cbor_operation describe_image_builders, "DescribeImageBuilders", ::AWS::AppStream::DescribeImageBuildersRequest, ::AWS::AppStream::DescribeImageBuildersResponse,
      errors: [ResourceNotFoundException]

    # Retrieves a list that describes the permissions for shared AWS account
    # IDs on a private image that you own.
    cbor_operation describe_image_permissions, "DescribeImagePermissions", ::AWS::AppStream::DescribeImagePermissionsRequest, ::AWS::AppStream::DescribeImagePermissionsResponse,
      errors: [ResourceNotFoundException]

    # Retrieves a list that describes one or more specified images, if the
    # image names or image ARNs are provided. Otherwise, all images in the
    # account are described.
    cbor_operation describe_images, "DescribeImages", ::AWS::AppStream::DescribeImagesRequest, ::AWS::AppStream::DescribeImagesResponse,
      errors: [InvalidParameterCombinationException, ResourceNotFoundException]

    # Retrieves a list that describes the streaming sessions for a specified
    # stack and fleet. If a UserId is provided for the stack and fleet, only
    # streaming sessions for that user are described. If an authentication
    # type is not provided, the default is to authenticate users using a
    # streaming URL.
    cbor_operation describe_sessions, "DescribeSessions", ::AWS::AppStream::DescribeSessionsRequest, ::AWS::AppStream::DescribeSessionsResponse,
      errors: [InvalidParameterCombinationException]

    # Retrieves license included application associations for a specified
    # resource.
    cbor_operation describe_software_associations, "DescribeSoftwareAssociations", ::AWS::AppStream::DescribeSoftwareAssociationsRequest, ::AWS::AppStream::DescribeSoftwareAssociationsResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves a list that describes one or more specified stacks, if the
    # stack names are provided. Otherwise, all stacks in the account are
    # described.
    cbor_operation describe_stacks, "DescribeStacks", ::AWS::AppStream::DescribeStacksRequest, ::AWS::AppStream::DescribeStacksResponse,
      errors: [ResourceNotFoundException]

    # Retrieves a list that describes the theme for a specified stack. A
    # theme is custom branding that customizes the appearance of the
    # streaming application catalog page.
    cbor_operation describe_theme_for_stack, "DescribeThemeForStack", ::AWS::AppStream::DescribeThemeForStackRequest, ::AWS::AppStream::DescribeThemeForStackResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves a list that describes one or more usage report
    # subscriptions.
    cbor_operation describe_usage_report_subscriptions, "DescribeUsageReportSubscriptions", ::AWS::AppStream::DescribeUsageReportSubscriptionsRequest, ::AWS::AppStream::DescribeUsageReportSubscriptionsResponse,
      errors: [InvalidAccountStatusException, ResourceNotFoundException]

    # Retrieves a list that describes one or more specified users in the
    # user pool.
    cbor_operation describe_users, "DescribeUsers", ::AWS::AppStream::DescribeUsersRequest, ::AWS::AppStream::DescribeUsersResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list that describes the UserStackAssociation objects. You
    # must specify either or both of the following:
    #
    # - The stack name
    # - The user name (email address of the user associated with the stack)
    #   and the authentication type for the user
    cbor_operation describe_user_stack_associations, "DescribeUserStackAssociations", ::AWS::AppStream::DescribeUserStackAssociationsRequest, ::AWS::AppStream::DescribeUserStackAssociationsResponse,
      errors: [InvalidParameterCombinationException, OperationNotPermittedException],
      traits: {response_contains_sensitive: true}

    # Disables the specified user in the user pool. Users can't sign in to
    # WorkSpaces Applications until they are re-enabled. This action does
    # not delete the user.
    cbor_operation disable_user, "DisableUser", ::AWS::AppStream::DisableUserRequest, ::AWS::AppStream::DisableUserResponse,
      errors: [ResourceNotFoundException]

    # Disassociates a specified app block builder from a specified app
    # block.
    cbor_operation disassociate_app_block_builder_app_block, "DisassociateAppBlockBuilderAppBlock", ::AWS::AppStream::DisassociateAppBlockBuilderAppBlockRequest, ::AWS::AppStream::DisassociateAppBlockBuilderAppBlockResponse,
      errors: [ConcurrentModificationException, InvalidParameterCombinationException, OperationNotPermittedException, ResourceNotFoundException]

    # Disassociates the specified application from the fleet.
    cbor_operation disassociate_application_fleet, "DisassociateApplicationFleet", ::AWS::AppStream::DisassociateApplicationFleetRequest, ::AWS::AppStream::DisassociateApplicationFleetResponse,
      errors: [ConcurrentModificationException, InvalidParameterCombinationException, OperationNotPermittedException]

    # Deletes the specified application from the specified entitlement.
    cbor_operation disassociate_application_from_entitlement, "DisassociateApplicationFromEntitlement", ::AWS::AppStream::DisassociateApplicationFromEntitlementRequest, ::AWS::AppStream::DisassociateApplicationFromEntitlementResponse,
      errors: [EntitlementNotFoundException, OperationNotPermittedException, ResourceNotFoundException]

    # Disassociates the specified fleet from the specified stack.
    cbor_operation disassociate_fleet, "DisassociateFleet", ::AWS::AppStream::DisassociateFleetRequest, ::AWS::AppStream::DisassociateFleetResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException]

    # Removes license included application(s) association(s) from an image
    # builder instance.
    cbor_operation disassociate_software_from_image_builder, "DisassociateSoftwareFromImageBuilder", ::AWS::AppStream::DisassociateSoftwareFromImageBuilderRequest, ::AWS::AppStream::DisassociateSoftwareFromImageBuilderResponse,
      errors: [ConcurrentModificationException, InvalidParameterCombinationException, OperationNotPermittedException, ResourceNotFoundException]

    # Drains the instance hosting the specified streaming session. The
    # instance stops accepting new sessions while existing sessions continue
    # uninterrupted. Once all sessions end, the instance is reclaimed and
    # replaced. This only applies to multi-session fleets.
    cbor_operation drain_session_instance, "DrainSessionInstance", ::AWS::AppStream::DrainSessionInstanceRequest, ::AWS::AppStream::DrainSessionInstanceResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Enables a user in the user pool. After being enabled, users can sign
    # in to WorkSpaces Applications and open applications from the stacks to
    # which they are assigned.
    cbor_operation enable_user, "EnableUser", ::AWS::AppStream::EnableUserRequest, ::AWS::AppStream::EnableUserResponse,
      errors: [InvalidAccountStatusException, ResourceNotFoundException]

    # Immediately stops the specified streaming session.
    cbor_operation expire_session, "ExpireSession", ::AWS::AppStream::ExpireSessionRequest, ::AWS::AppStream::ExpireSessionResponse

    # Retrieves information about an export image task, including its
    # current state, progress, and any error details.
    cbor_operation get_export_image_task, "GetExportImageTask", ::AWS::AppStream::GetExportImageTaskRequest, ::AWS::AppStream::GetExportImageTaskResponse,
      errors: [OperationNotPermittedException, ResourceNotFoundException]

    # Retrieves the name of the fleet that is associated with the specified
    # stack.
    cbor_operation list_associated_fleets, "ListAssociatedFleets", ::AWS::AppStream::ListAssociatedFleetsRequest, ::AWS::AppStream::ListAssociatedFleetsResponse

    # Retrieves the name of the stack with which the specified fleet is
    # associated.
    cbor_operation list_associated_stacks, "ListAssociatedStacks", ::AWS::AppStream::ListAssociatedStacksRequest, ::AWS::AppStream::ListAssociatedStacksResponse

    # Retrieves a list of entitled applications.
    cbor_operation list_entitled_applications, "ListEntitledApplications", ::AWS::AppStream::ListEntitledApplicationsRequest, ::AWS::AppStream::ListEntitledApplicationsResponse,
      errors: [EntitlementNotFoundException, OperationNotPermittedException, ResourceNotFoundException]

    # Lists export image tasks, with optional filtering and pagination. Use
    # this operation to monitor the status of multiple export operations.
    cbor_operation list_export_image_tasks, "ListExportImageTasks", ::AWS::AppStream::ListExportImageTasksRequest, ::AWS::AppStream::ListExportImageTasksResponse,
      errors: [OperationNotPermittedException]

    # Retrieves a list of all tags for the specified WorkSpaces Applications
    # resource. You can tag WorkSpaces Applications image builders, images,
    # fleets, and stacks.
    #
    # For more information about tags, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppStream::ListTagsForResourceRequest, ::AWS::AppStream::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Starts an app block builder.
    #
    # An app block builder can only be started when it's associated with an
    # app block.
    #
    # Starting an app block builder starts a new instance, which is
    # equivalent to an elastic fleet instance with application builder
    # assistance functionality.
    cbor_operation start_app_block_builder, "StartAppBlockBuilder", ::AWS::AppStream::StartAppBlockBuilderRequest, ::AWS::AppStream::StartAppBlockBuilderResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceNotAvailableException, ResourceNotFoundException]

    # Starts the specified fleet.
    cbor_operation start_fleet, "StartFleet", ::AWS::AppStream::StartFleetRequest, ::AWS::AppStream::StartFleetResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceNotAvailableException, ResourceNotFoundException]

    # Starts the specified image builder.
    cbor_operation start_image_builder, "StartImageBuilder", ::AWS::AppStream::StartImageBuilderRequest, ::AWS::AppStream::StartImageBuilderResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceNotAvailableException, ResourceNotFoundException]

    # Initiates license included applications deployment to an image builder
    # instance.
    cbor_operation start_software_deployment_to_image_builder, "StartSoftwareDeploymentToImageBuilder", ::AWS::AppStream::StartSoftwareDeploymentToImageBuilderRequest, ::AWS::AppStream::StartSoftwareDeploymentToImageBuilderResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Stops an app block builder.
    #
    # Stopping an app block builder terminates the instance, and the
    # instance state is not persisted.
    cbor_operation stop_app_block_builder, "StopAppBlockBuilder", ::AWS::AppStream::StopAppBlockBuilderRequest, ::AWS::AppStream::StopAppBlockBuilderResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Stops the specified fleet.
    cbor_operation stop_fleet, "StopFleet", ::AWS::AppStream::StopFleetRequest, ::AWS::AppStream::StopFleetResponse,
      errors: [ConcurrentModificationException, ResourceNotFoundException]

    # Stops the specified image builder.
    cbor_operation stop_image_builder, "StopImageBuilder", ::AWS::AppStream::StopImageBuilderRequest, ::AWS::AppStream::StopImageBuilderResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Adds or overwrites one or more tags for the specified WorkSpaces
    # Applications resource. You can tag WorkSpaces Applications image
    # builders, images, fleets, and stacks.
    #
    # Each tag consists of a key and an optional value. If a resource
    # already has a tag with the same key, this operation updates its value.
    #
    # To list the current tags for your resources, use ListTagsForResource.
    # To disassociate tags from your resources, use UntagResource.
    #
    # For more information about tags, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    cbor_operation tag_resource, "TagResource", ::AWS::AppStream::TagResourceRequest, ::AWS::AppStream::TagResourceResponse,
      errors: [InvalidAccountStatusException, LimitExceededException, ResourceNotFoundException]

    # Disassociates one or more specified tags from the specified WorkSpaces
    # Applications resource.
    #
    # To list the current tags for your resources, use ListTagsForResource.
    #
    # For more information about tags, see [Tagging Your
    # Resources](https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html)
    # in the *Amazon WorkSpaces Applications Administration Guide*.
    cbor_operation untag_resource, "UntagResource", ::AWS::AppStream::UntagResourceRequest, ::AWS::AppStream::UntagResourceResponse,
      errors: [ResourceNotFoundException]

    # Updates an app block builder.
    #
    # If the app block builder is in the `STARTING` or `STOPPING` state, you
    # can't update it. If the app block builder is in the `RUNNING` state,
    # you can only update the DisplayName and Description. If the app block
    # builder is in the `STOPPED` state, you can update any attribute except
    # the Name.
    cbor_operation update_app_block_builder, "UpdateAppBlockBuilder", ::AWS::AppStream::UpdateAppBlockBuilderRequest, ::AWS::AppStream::UpdateAppBlockBuilderResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceInUseException, ResourceNotAvailableException, ResourceNotFoundException]

    # Updates the specified application.
    cbor_operation update_application, "UpdateApplication", ::AWS::AppStream::UpdateApplicationRequest, ::AWS::AppStream::UpdateApplicationResponse,
      errors: [ConcurrentModificationException, OperationNotPermittedException, ResourceNotFoundException]

    # Updates the specified Directory Config object in WorkSpaces
    # Applications. This object includes the configuration information
    # required to join fleets and image builders to Microsoft Active
    # Directory domains.
    cbor_operation update_directory_config, "UpdateDirectoryConfig", ::AWS::AppStream::UpdateDirectoryConfigRequest, ::AWS::AppStream::UpdateDirectoryConfigResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidParameterCombinationException, InvalidRoleException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Updates the specified entitlement.
    cbor_operation update_entitlement, "UpdateEntitlement", ::AWS::AppStream::UpdateEntitlementRequest, ::AWS::AppStream::UpdateEntitlementResponse,
      errors: [ConcurrentModificationException, EntitlementNotFoundException, OperationNotPermittedException, ResourceNotFoundException]

    # Updates the specified fleet.
    #
    # If the fleet is in the `STOPPED` state, you can update any attribute
    # except the fleet name.
    #
    # If the fleet is in the `RUNNING` state, you can update the following
    # based on the fleet type:
    #
    # - Always-On and On-Demand fleet types You can update the
    #   `DisplayName`, `ComputeCapacity`, `ImageARN`, `ImageName`,
    #   `IdleDisconnectTimeoutInSeconds`, and `RootVolumeConfig`, and
    #   `DisconnectTimeoutInSeconds` attributes.
    # - Elastic fleet type You can update the `DisplayName`,
    #   `IdleDisconnectTimeoutInSeconds`, `DisconnectTimeoutInSeconds`,
    #   `MaxConcurrentSessions`, `SessionScriptS3Location` and
    #   `UsbDeviceFilterStrings` attributes.
    #
    # If the fleet is in the `STARTING` or `STOPPED` state, you can't update
    # it.
    cbor_operation update_fleet, "UpdateFleet", ::AWS::AppStream::UpdateFleetRequest, ::AWS::AppStream::UpdateFleetResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, RequestLimitExceededException, ResourceInUseException, ResourceNotAvailableException, ResourceNotFoundException]

    # Updates the specified fields for the specified image builder. The
    # image builder must be in the STOPPED state.
    cbor_operation update_image_builder, "UpdateImageBuilder", ::AWS::AppStream::UpdateImageBuilderRequest, ::AWS::AppStream::UpdateImageBuilderResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, OperationNotPermittedException, RequestLimitExceededException, ResourceNotFoundException]

    # Adds or updates permissions for the specified private image.
    cbor_operation update_image_permissions, "UpdateImagePermissions", ::AWS::AppStream::UpdateImagePermissionsRequest, ::AWS::AppStream::UpdateImagePermissionsResponse,
      errors: [LimitExceededException, ResourceNotAvailableException, ResourceNotFoundException]

    # Updates the specified fields for the specified stack.
    cbor_operation update_stack, "UpdateStack", ::AWS::AppStream::UpdateStackRequest, ::AWS::AppStream::UpdateStackResponse,
      errors: [ConcurrentModificationException, IncompatibleImageException, InvalidAccountStatusException, InvalidParameterCombinationException, InvalidRoleException, LimitExceededException, OperationNotPermittedException, ResourceInUseException, ResourceNotFoundException]

    # Updates custom branding that customizes the appearance of the
    # streaming application catalog page.
    cbor_operation update_theme_for_stack, "UpdateThemeForStack", ::AWS::AppStream::UpdateThemeForStackRequest, ::AWS::AppStream::UpdateThemeForStackResponse,
      errors: [ConcurrentModificationException, InvalidAccountStatusException, InvalidParameterCombinationException, LimitExceededException, OperationNotPermittedException, ResourceNotFoundException]

    def describe_app_block_builder_app_block_associations_pages(input : DescribeAppBlockBuilderAppBlockAssociationsRequest) : ::Iterator(DescribeAppBlockBuilderAppBlockAssociationsResponse)
      Paginators::DescribeAppBlockBuilderAppBlockAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_app_block_builder_app_block_associations_pages, DescribeAppBlockBuilderAppBlockAssociationsRequest, ::Iterator(DescribeAppBlockBuilderAppBlockAssociationsResponse))

    def describe_app_block_builder_app_block_associations_each_item(input : DescribeAppBlockBuilderAppBlockAssociationsRequest) : ::Iterator(AppBlockBuilderAppBlockAssociation)
      describe_app_block_builder_app_block_associations_pages(input).flat_map do |page|
        page.app_block_builder_app_block_associations || ::Array(AppBlockBuilderAppBlockAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_app_block_builder_app_block_associations_each_item, DescribeAppBlockBuilderAppBlockAssociationsRequest, ::Iterator(AppBlockBuilderAppBlockAssociation))

    def describe_app_block_builders_pages(input : DescribeAppBlockBuildersRequest) : ::Iterator(DescribeAppBlockBuildersResponse)
      Paginators::DescribeAppBlockBuilders.new(self, input)
    end

    define_kwargs_overload(:describe_app_block_builders_pages, DescribeAppBlockBuildersRequest, ::Iterator(DescribeAppBlockBuildersResponse))

    def describe_app_block_builders_each_item(input : DescribeAppBlockBuildersRequest) : ::Iterator(AppBlockBuilder)
      describe_app_block_builders_pages(input).flat_map do |page|
        page.app_block_builders || ::Array(AppBlockBuilder?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_app_block_builders_each_item, DescribeAppBlockBuildersRequest, ::Iterator(AppBlockBuilder))

    def describe_image_permissions_pages(input : DescribeImagePermissionsRequest) : ::Iterator(DescribeImagePermissionsResponse)
      Paginators::DescribeImagePermissions.new(self, input)
    end

    define_kwargs_overload(:describe_image_permissions_pages, DescribeImagePermissionsRequest, ::Iterator(DescribeImagePermissionsResponse))

    def describe_image_permissions_each_item(input : DescribeImagePermissionsRequest) : ::Iterator(SharedImagePermissions)
      describe_image_permissions_pages(input).flat_map do |page|
        page.shared_image_permissions_list || ::Array(SharedImagePermissions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_image_permissions_each_item, DescribeImagePermissionsRequest, ::Iterator(SharedImagePermissions))

    def describe_images_pages(input : DescribeImagesRequest) : ::Iterator(DescribeImagesResponse)
      Paginators::DescribeImages.new(self, input)
    end

    define_kwargs_overload(:describe_images_pages, DescribeImagesRequest, ::Iterator(DescribeImagesResponse))

    def describe_images_each_item(input : DescribeImagesRequest) : ::Iterator(Image)
      describe_images_pages(input).flat_map do |page|
        page.images || ::Array(Image?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_images_each_item, DescribeImagesRequest, ::Iterator(Image))

    def wait_until_fleet_started(input : DescribeFleetsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFleetsResponse
      AWS::Waiters.poll(
        waiter_name: "FleetStarted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFleetsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fleets(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.fleets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "RUNNING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.fleets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "STOPPING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.fleets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "STOPPED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeFleetsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fleet_started, DescribeFleetsRequest, DescribeFleetsResponse)

    def wait_until_fleet_stopped(input : DescribeFleetsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeFleetsResponse
      AWS::Waiters.poll(
        waiter_name: "FleetStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeFleetsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_fleets(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.fleets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "STOPPED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.fleets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "STARTING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.fleets).try(&.map { |__el| __el.try(&.state) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "RUNNING" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeFleetsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fleet_stopped, DescribeFleetsRequest, DescribeFleetsResponse)
    OPERATIONS = {
      {name: :associate_app_block_builder_app_block, input: AssociateAppBlockBuilderAppBlockRequest, output: AssociateAppBlockBuilderAppBlockResponse, kind: :request},
      {name: :associate_application_fleet, input: AssociateApplicationFleetRequest, output: AssociateApplicationFleetResponse, kind: :request},
      {name: :associate_application_to_entitlement, input: AssociateApplicationToEntitlementRequest, output: AssociateApplicationToEntitlementResponse, kind: :request},
      {name: :associate_fleet, input: AssociateFleetRequest, output: AssociateFleetResponse, kind: :request},
      {name: :associate_software_to_image_builder, input: AssociateSoftwareToImageBuilderRequest, output: AssociateSoftwareToImageBuilderResponse, kind: :request},
      {name: :batch_associate_user_stack, input: BatchAssociateUserStackRequest, output: BatchAssociateUserStackResponse, kind: :request},
      {name: :batch_disassociate_user_stack, input: BatchDisassociateUserStackRequest, output: BatchDisassociateUserStackResponse, kind: :request},
      {name: :copy_image, input: CopyImageRequest, output: CopyImageResponse, kind: :request},
      {name: :create_app_block, input: CreateAppBlockRequest, output: CreateAppBlockResponse, kind: :request},
      {name: :create_app_block_builder, input: CreateAppBlockBuilderRequest, output: CreateAppBlockBuilderResponse, kind: :request},
      {name: :create_app_block_builder_streaming_url, input: CreateAppBlockBuilderStreamingURLRequest, output: CreateAppBlockBuilderStreamingURLResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_directory_config, input: CreateDirectoryConfigRequest, output: CreateDirectoryConfigResponse, kind: :request},
      {name: :create_entitlement, input: CreateEntitlementRequest, output: CreateEntitlementResponse, kind: :request},
      {name: :create_export_image_task, input: CreateExportImageTaskRequest, output: CreateExportImageTaskResponse, kind: :request},
      {name: :create_fleet, input: CreateFleetRequest, output: CreateFleetResponse, kind: :request},
      {name: :create_image_builder, input: CreateImageBuilderRequest, output: CreateImageBuilderResponse, kind: :request},
      {name: :create_image_builder_streaming_url, input: CreateImageBuilderStreamingURLRequest, output: CreateImageBuilderStreamingURLResponse, kind: :request},
      {name: :create_imported_image, input: CreateImportedImageRequest, output: CreateImportedImageResponse, kind: :request},
      {name: :create_stack, input: CreateStackRequest, output: CreateStackResponse, kind: :request},
      {name: :create_streaming_url, input: CreateStreamingURLRequest, output: CreateStreamingURLResponse, kind: :request},
      {name: :create_theme_for_stack, input: CreateThemeForStackRequest, output: CreateThemeForStackResponse, kind: :request},
      {name: :create_updated_image, input: CreateUpdatedImageRequest, output: CreateUpdatedImageResponse, kind: :request},
      {name: :create_usage_report_subscription, input: CreateUsageReportSubscriptionRequest, output: CreateUsageReportSubscriptionResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_app_block, input: DeleteAppBlockRequest, output: DeleteAppBlockResponse, kind: :request},
      {name: :delete_app_block_builder, input: DeleteAppBlockBuilderRequest, output: DeleteAppBlockBuilderResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_directory_config, input: DeleteDirectoryConfigRequest, output: DeleteDirectoryConfigResponse, kind: :request},
      {name: :delete_entitlement, input: DeleteEntitlementRequest, output: DeleteEntitlementResponse, kind: :request},
      {name: :delete_fleet, input: DeleteFleetRequest, output: DeleteFleetResponse, kind: :request},
      {name: :delete_image, input: DeleteImageRequest, output: DeleteImageResponse, kind: :request},
      {name: :delete_image_builder, input: DeleteImageBuilderRequest, output: DeleteImageBuilderResponse, kind: :request},
      {name: :delete_image_permissions, input: DeleteImagePermissionsRequest, output: DeleteImagePermissionsResponse, kind: :request},
      {name: :delete_stack, input: DeleteStackRequest, output: DeleteStackResponse, kind: :request},
      {name: :delete_theme_for_stack, input: DeleteThemeForStackRequest, output: DeleteThemeForStackResponse, kind: :request},
      {name: :delete_usage_report_subscription, input: DeleteUsageReportSubscriptionRequest, output: DeleteUsageReportSubscriptionResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :describe_app_block_builder_app_block_associations, input: DescribeAppBlockBuilderAppBlockAssociationsRequest, output: DescribeAppBlockBuilderAppBlockAssociationsResponse, kind: :request},
      {name: :describe_app_block_builders, input: DescribeAppBlockBuildersRequest, output: DescribeAppBlockBuildersResponse, kind: :request},
      {name: :describe_app_blocks, input: DescribeAppBlocksRequest, output: DescribeAppBlocksResponse, kind: :request},
      {name: :describe_application_fleet_associations, input: DescribeApplicationFleetAssociationsRequest, output: DescribeApplicationFleetAssociationsResponse, kind: :request},
      {name: :describe_applications, input: DescribeApplicationsRequest, output: DescribeApplicationsResponse, kind: :request},
      {name: :describe_app_license_usage, input: DescribeAppLicenseUsageRequest, output: DescribeAppLicenseUsageResponse, kind: :request},
      {name: :describe_directory_configs, input: DescribeDirectoryConfigsRequest, output: DescribeDirectoryConfigsResponse, kind: :request},
      {name: :describe_entitlements, input: DescribeEntitlementsRequest, output: DescribeEntitlementsResponse, kind: :request},
      {name: :describe_fleets, input: DescribeFleetsRequest, output: DescribeFleetsResponse, kind: :request},
      {name: :describe_image_builders, input: DescribeImageBuildersRequest, output: DescribeImageBuildersResponse, kind: :request},
      {name: :describe_image_permissions, input: DescribeImagePermissionsRequest, output: DescribeImagePermissionsResponse, kind: :request},
      {name: :describe_images, input: DescribeImagesRequest, output: DescribeImagesResponse, kind: :request},
      {name: :describe_sessions, input: DescribeSessionsRequest, output: DescribeSessionsResponse, kind: :request},
      {name: :describe_software_associations, input: DescribeSoftwareAssociationsRequest, output: DescribeSoftwareAssociationsResponse, kind: :request},
      {name: :describe_stacks, input: DescribeStacksRequest, output: DescribeStacksResponse, kind: :request},
      {name: :describe_theme_for_stack, input: DescribeThemeForStackRequest, output: DescribeThemeForStackResponse, kind: :request},
      {name: :describe_usage_report_subscriptions, input: DescribeUsageReportSubscriptionsRequest, output: DescribeUsageReportSubscriptionsResponse, kind: :request},
      {name: :describe_users, input: DescribeUsersRequest, output: DescribeUsersResponse, kind: :request},
      {name: :describe_user_stack_associations, input: DescribeUserStackAssociationsRequest, output: DescribeUserStackAssociationsResponse, kind: :request},
      {name: :disable_user, input: DisableUserRequest, output: DisableUserResponse, kind: :request},
      {name: :disassociate_app_block_builder_app_block, input: DisassociateAppBlockBuilderAppBlockRequest, output: DisassociateAppBlockBuilderAppBlockResponse, kind: :request},
      {name: :disassociate_application_fleet, input: DisassociateApplicationFleetRequest, output: DisassociateApplicationFleetResponse, kind: :request},
      {name: :disassociate_application_from_entitlement, input: DisassociateApplicationFromEntitlementRequest, output: DisassociateApplicationFromEntitlementResponse, kind: :request},
      {name: :disassociate_fleet, input: DisassociateFleetRequest, output: DisassociateFleetResponse, kind: :request},
      {name: :disassociate_software_from_image_builder, input: DisassociateSoftwareFromImageBuilderRequest, output: DisassociateSoftwareFromImageBuilderResponse, kind: :request},
      {name: :drain_session_instance, input: DrainSessionInstanceRequest, output: DrainSessionInstanceResponse, kind: :request},
      {name: :enable_user, input: EnableUserRequest, output: EnableUserResponse, kind: :request},
      {name: :expire_session, input: ExpireSessionRequest, output: ExpireSessionResponse, kind: :request},
      {name: :get_export_image_task, input: GetExportImageTaskRequest, output: GetExportImageTaskResponse, kind: :request},
      {name: :list_associated_fleets, input: ListAssociatedFleetsRequest, output: ListAssociatedFleetsResponse, kind: :request},
      {name: :list_associated_stacks, input: ListAssociatedStacksRequest, output: ListAssociatedStacksResponse, kind: :request},
      {name: :list_entitled_applications, input: ListEntitledApplicationsRequest, output: ListEntitledApplicationsResponse, kind: :request},
      {name: :list_export_image_tasks, input: ListExportImageTasksRequest, output: ListExportImageTasksResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_app_block_builder, input: StartAppBlockBuilderRequest, output: StartAppBlockBuilderResponse, kind: :request},
      {name: :start_fleet, input: StartFleetRequest, output: StartFleetResponse, kind: :request},
      {name: :start_image_builder, input: StartImageBuilderRequest, output: StartImageBuilderResponse, kind: :request},
      {name: :start_software_deployment_to_image_builder, input: StartSoftwareDeploymentToImageBuilderRequest, output: StartSoftwareDeploymentToImageBuilderResponse, kind: :request},
      {name: :stop_app_block_builder, input: StopAppBlockBuilderRequest, output: StopAppBlockBuilderResponse, kind: :request},
      {name: :stop_fleet, input: StopFleetRequest, output: StopFleetResponse, kind: :request},
      {name: :stop_image_builder, input: StopImageBuilderRequest, output: StopImageBuilderResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_app_block_builder, input: UpdateAppBlockBuilderRequest, output: UpdateAppBlockBuilderResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_directory_config, input: UpdateDirectoryConfigRequest, output: UpdateDirectoryConfigResponse, kind: :request},
      {name: :update_entitlement, input: UpdateEntitlementRequest, output: UpdateEntitlementResponse, kind: :request},
      {name: :update_fleet, input: UpdateFleetRequest, output: UpdateFleetResponse, kind: :request},
      {name: :update_image_builder, input: UpdateImageBuilderRequest, output: UpdateImageBuilderResponse, kind: :request},
      {name: :update_image_permissions, input: UpdateImagePermissionsRequest, output: UpdateImagePermissionsResponse, kind: :request},
      {name: :update_stack, input: UpdateStackRequest, output: UpdateStackResponse, kind: :request},
      {name: :update_theme_for_stack, input: UpdateThemeForStackRequest, output: UpdateThemeForStackResponse, kind: :request},
    }
  end
end
