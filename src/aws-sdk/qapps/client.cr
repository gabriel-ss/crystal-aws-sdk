require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::QApps
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("data.qapps", config, signing_name: "qapps", sdk_id: "QApps")
    end

    private RETRYABLE_ERRORS_ASSOCIATELIBRARYITEMREVIEW     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATELIBRARYITEMREVIEW    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEQAPPWITHUSER          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEQAPPWITHUSER         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHCREATECATEGORY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHCREATECATEGORY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETECATEGORY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDELETECATEGORY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATECATEGORY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATECATEGORY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELIBRARYITEM              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATELIBRARYITEM             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPRESIGNEDURL             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPRESIGNEDURL            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEQAPP                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEQAPP                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELIBRARYITEM              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETELIBRARYITEM             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEQAPP                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEQAPP                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEQAPPPERMISSIONS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEQAPPPERMISSIONS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATELIBRARYITEMREVIEW  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATELIBRARYITEMREVIEW = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEQAPPFROMUSER       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEQAPPFROMUSER      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_EXPORTQAPPSESSIONDATA          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_EXPORTQAPPSESSIONDATA         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLIBRARYITEM                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLIBRARYITEM                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQAPP                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQAPP                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQAPPSESSION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQAPPSESSION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQAPPSESSIONMETADATA         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQAPPSESSIONMETADATA        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_IMPORTDOCUMENT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_IMPORTDOCUMENT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCATEGORIES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCATEGORIES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLIBRARYITEMS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLIBRARYITEMS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQAPPS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQAPPS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQAPPSESSIONDATA            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQAPPSESSIONDATA           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PREDICTQAPP                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PREDICTQAPP                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQAPPSESSION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTQAPPSESSION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPQAPPSESSION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPQAPPSESSION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELIBRARYITEM              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELIBRARYITEM             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELIBRARYITEMMETADATA      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELIBRARYITEMMETADATA     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQAPP                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQAPP                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQAPPPERMISSIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQAPPPERMISSIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQAPPSESSION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQAPPSESSION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQAPPSESSIONMETADATA      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQAPPSESSIONMETADATA     = ::Set(::String){"ThrottlingException"}
    # Associates a rating or review for a library item with the user
    # submitting the request. This increments the rating count for the
    # specified library item.
    rest_operation associate_library_item_review, "AssociateLibraryItemReview", ::AWS::QApps::AssociateLibraryItemReviewRequest, nil, "POST", "/catalog.associateItemRating", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATELIBRARYITEMREVIEW, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATELIBRARYITEMREVIEW}

    # This operation creates a link between the user's identity calling the
    # operation and a specific Q App. This is useful to mark the Q App as a
    # *favorite* for the user if the user doesn't own the Amazon Q App so
    # they can still run it and see it in their inventory of Q Apps.
    rest_operation associate_q_app_with_user, "AssociateQAppWithUser", ::AWS::QApps::AssociateQAppWithUserRequest, nil, "POST", "/apps.install", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEQAPPWITHUSER, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEQAPPWITHUSER}

    # Creates Categories for the Amazon Q Business application environment
    # instance. Web experience users use Categories to tag and filter
    # library items. For more information, see [Custom labels for Amazon Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/qapps-custom-labels.html).
    rest_operation batch_create_category, "BatchCreateCategory", ::AWS::QApps::BatchCreateCategoryRequest, nil, "POST", "/catalog.createCategories", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHCREATECATEGORY, throttling_error_codes: THROTTLING_ERRORS_BATCHCREATECATEGORY}

    # Deletes Categories for the Amazon Q Business application environment
    # instance. Web experience users use Categories to tag and filter
    # library items. For more information, see [Custom labels for Amazon Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/qapps-custom-labels.html).
    rest_operation batch_delete_category, "BatchDeleteCategory", ::AWS::QApps::BatchDeleteCategoryRequest, nil, "POST", "/catalog.deleteCategories", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETECATEGORY, throttling_error_codes: THROTTLING_ERRORS_BATCHDELETECATEGORY}

    # Updates Categories for the Amazon Q Business application environment
    # instance. Web experience users use Categories to tag and filter
    # library items. For more information, see [Custom labels for Amazon Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/qapps-custom-labels.html).
    rest_operation batch_update_category, "BatchUpdateCategory", ::AWS::QApps::BatchUpdateCategoryRequest, nil, "POST", "/catalog.updateCategories", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATECATEGORY, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATECATEGORY}

    # Creates a new library item for an Amazon Q App, allowing it to be
    # discovered and used by other allowed users.
    rest_operation create_library_item, "CreateLibraryItem", ::AWS::QApps::CreateLibraryItemRequest, ::AWS::QApps::CreateLibraryItemResponse, "POST", "/catalog.createItem",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELIBRARYITEM, throttling_error_codes: THROTTLING_ERRORS_CREATELIBRARYITEM}

    # Creates a presigned URL for an S3 POST operation to upload a file. You
    # can use this URL to set a default file for a `FileUploadCard` in a Q
    # App definition or to provide a file for a single Q App run. The
    # `scope` parameter determines how the file will be used, either at the
    # app definition level or the app session level.
    #
    # **Note:**
    #
    # The IAM permissions are derived from the `qapps:ImportDocument`
    # action. For more information on the IAM policy for Amazon Q Apps, see
    # [IAM permissions for using Amazon Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/deploy-q-apps-iam-permissions.html).
    rest_operation create_presigned_url, "CreatePresignedUrl", ::AWS::QApps::CreatePresignedUrlRequest, ::AWS::QApps::CreatePresignedUrlResponse, "POST", "/apps.createPresignedUrl",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPRESIGNEDURL, throttling_error_codes: THROTTLING_ERRORS_CREATEPRESIGNEDURL}

    # Creates a new Amazon Q App based on the provided definition. The Q App
    # definition specifies the cards and flow of the Q App. This operation
    # also calculates the dependencies between the cards by inspecting the
    # references in the prompts.
    rest_operation create_q_app, "CreateQApp", ::AWS::QApps::CreateQAppRequest, ::AWS::QApps::CreateQAppResponse, "POST", "/apps.create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ContentTooLargeException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQAPP, throttling_error_codes: THROTTLING_ERRORS_CREATEQAPP}

    # Deletes a library item for an Amazon Q App, removing it from the
    # library so it can no longer be discovered or used by other users.
    rest_operation delete_library_item, "DeleteLibraryItem", ::AWS::QApps::DeleteLibraryItemRequest, nil, "POST", "/catalog.deleteItem", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELIBRARYITEM, throttling_error_codes: THROTTLING_ERRORS_DELETELIBRARYITEM}

    # Deletes an Amazon Q App owned by the user. If the Q App was previously
    # published to the library, it is also removed from the library.
    rest_operation delete_q_app, "DeleteQApp", ::AWS::QApps::DeleteQAppRequest, nil, "POST", "/apps.delete", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQAPP, throttling_error_codes: THROTTLING_ERRORS_DELETEQAPP}

    # Describes read permissions for a Amazon Q App in Amazon Q Business
    # application environment instance.
    rest_operation describe_q_app_permissions, "DescribeQAppPermissions", ::AWS::QApps::DescribeQAppPermissionsRequest, ::AWS::QApps::DescribeQAppPermissionsResponse, "GET", "/apps.describeQAppPermissions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEQAPPPERMISSIONS, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEQAPPPERMISSIONS}

    # Removes a rating or review previously submitted by the user for a
    # library item.
    rest_operation disassociate_library_item_review, "DisassociateLibraryItemReview", ::AWS::QApps::DisassociateLibraryItemReviewRequest, nil, "POST", "/catalog.disassociateItemRating", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATELIBRARYITEMREVIEW, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATELIBRARYITEMREVIEW}

    # Disassociates a Q App from a user removing the user's access to run
    # the Q App.
    rest_operation disassociate_q_app_from_user, "DisassociateQAppFromUser", ::AWS::QApps::DisassociateQAppFromUserRequest, nil, "POST", "/apps.uninstall", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEQAPPFROMUSER, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEQAPPFROMUSER}

    # Exports the collected data of a Q App data collection session.
    rest_operation export_q_app_session_data, "ExportQAppSessionData", ::AWS::QApps::ExportQAppSessionDataRequest, ::AWS::QApps::ExportQAppSessionDataResponse, "POST", "/runtime.exportQAppSessionData",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXPORTQAPPSESSIONDATA, throttling_error_codes: THROTTLING_ERRORS_EXPORTQAPPSESSIONDATA}

    # Retrieves details about a library item for an Amazon Q App, including
    # its metadata, categories, ratings, and usage statistics.
    rest_operation get_library_item, "GetLibraryItem", ::AWS::QApps::GetLibraryItemRequest, ::AWS::QApps::GetLibraryItemResponse, "GET", "/catalog.getItem",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLIBRARYITEM, throttling_error_codes: THROTTLING_ERRORS_GETLIBRARYITEM}

    # Retrieves the full details of an Q App, including its definition
    # specifying the cards and flow.
    rest_operation get_q_app, "GetQApp", ::AWS::QApps::GetQAppRequest, ::AWS::QApps::GetQAppResponse, "GET", "/apps.get",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQAPP, throttling_error_codes: THROTTLING_ERRORS_GETQAPP}

    # Retrieves the current state and results for an active session of an
    # Amazon Q App.
    rest_operation get_q_app_session, "GetQAppSession", ::AWS::QApps::GetQAppSessionRequest, ::AWS::QApps::GetQAppSessionResponse, "GET", "/runtime.getQAppSession",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQAPPSESSION, throttling_error_codes: THROTTLING_ERRORS_GETQAPPSESSION}

    # Retrieves the current configuration of a Q App session.
    rest_operation get_q_app_session_metadata, "GetQAppSessionMetadata", ::AWS::QApps::GetQAppSessionMetadataRequest, ::AWS::QApps::GetQAppSessionMetadataResponse, "GET", "/runtime.getQAppSessionMetadata",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQAPPSESSIONMETADATA, throttling_error_codes: THROTTLING_ERRORS_GETQAPPSESSIONMETADATA}

    # Uploads a file that can then be used either as a default in a
    # `FileUploadCard` from Q App definition or as a file that is used
    # inside a single Q App run. The purpose of the document is determined
    # by a scope parameter that indicates whether it is at the app
    # definition level or at the app session level.
    rest_operation import_document, "ImportDocument", ::AWS::QApps::ImportDocumentRequest, ::AWS::QApps::ImportDocumentResponse, "POST", "/apps.importDocument",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ContentTooLargeException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_IMPORTDOCUMENT, throttling_error_codes: THROTTLING_ERRORS_IMPORTDOCUMENT}

    # Lists the categories of a Amazon Q Business application environment
    # instance. For more information, see [Custom labels for Amazon Q
    # Apps](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/qapps-custom-labels.html).
    rest_operation list_categories, "ListCategories", ::AWS::QApps::ListCategoriesRequest, ::AWS::QApps::ListCategoriesResponse, "GET", "/catalog.listCategories",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCATEGORIES, throttling_error_codes: THROTTLING_ERRORS_LISTCATEGORIES}

    # Lists the library items for Amazon Q Apps that are published and
    # available for users in your Amazon Web Services account.
    rest_operation list_library_items, "ListLibraryItems", ::AWS::QApps::ListLibraryItemsRequest, ::AWS::QApps::ListLibraryItemsResponse, "GET", "/catalog.list",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLIBRARYITEMS, throttling_error_codes: THROTTLING_ERRORS_LISTLIBRARYITEMS}

    # Lists the Amazon Q Apps owned by or associated with the user either
    # because they created it or because they used it from the library in
    # the past. The user identity is extracted from the credentials used to
    # invoke this operation..
    rest_operation list_q_apps, "ListQApps", ::AWS::QApps::ListQAppsRequest, ::AWS::QApps::ListQAppsResponse, "GET", "/apps.list",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQAPPS, throttling_error_codes: THROTTLING_ERRORS_LISTQAPPS}

    # Lists the collected data of a Q App data collection session.
    rest_operation list_q_app_session_data, "ListQAppSessionData", ::AWS::QApps::ListQAppSessionDataRequest, ::AWS::QApps::ListQAppSessionDataResponse, "GET", "/runtime.listQAppSessionData",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQAPPSESSIONDATA, throttling_error_codes: THROTTLING_ERRORS_LISTQAPPSESSIONDATA}

    # Lists the tags associated with an Amazon Q Apps resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::QApps::ListTagsForResourceRequest, ::AWS::QApps::ListTagsForResourceResponse, "GET", "/tags/{resourceARN}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Generates an Amazon Q App definition based on either a conversation or
    # a problem statement provided as input.The resulting app definition can
    # be used to call `CreateQApp`. This API doesn't create Amazon Q Apps
    # directly.
    rest_operation predict_q_app, "PredictQApp", ::AWS::QApps::PredictQAppRequest, ::AWS::QApps::PredictQAppResponse, "POST", "/apps.predictQApp",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PREDICTQAPP, throttling_error_codes: THROTTLING_ERRORS_PREDICTQAPP}

    # Starts a new session for an Amazon Q App, allowing inputs to be
    # provided and the app to be run.
    #
    # **Note:**
    #
    # Each Q App session will be condensed into a single conversation in the
    # web experience.
    rest_operation start_q_app_session, "StartQAppSession", ::AWS::QApps::StartQAppSessionRequest, ::AWS::QApps::StartQAppSessionResponse, "POST", "/runtime.startQAppSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQAPPSESSION, throttling_error_codes: THROTTLING_ERRORS_STARTQAPPSESSION}

    # Stops an active session for an Amazon Q App.This deletes all data
    # related to the session and makes it invalid for future uses. The
    # results of the session will be persisted as part of the conversation.
    rest_operation stop_q_app_session, "StopQAppSession", ::AWS::QApps::StopQAppSessionRequest, nil, "POST", "/runtime.deleteMiniAppRun", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPQAPPSESSION, throttling_error_codes: THROTTLING_ERRORS_STOPQAPPSESSION}

    # Associates tags with an Amazon Q Apps resource.
    rest_operation tag_resource, "TagResource", ::AWS::QApps::TagResourceRequest, ::AWS::QApps::TagResourceResponse, "POST", "/tags/{resourceARN}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Disassociates tags from an Amazon Q Apps resource.
    rest_operation untag_resource, "UntagResource", ::AWS::QApps::UntagResourceRequest, ::AWS::QApps::UntagResourceResponse, "DELETE", "/tags/{resourceARN}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the library item for an Amazon Q App.
    rest_operation update_library_item, "UpdateLibraryItem", ::AWS::QApps::UpdateLibraryItemRequest, ::AWS::QApps::UpdateLibraryItemResponse, "POST", "/catalog.updateItem",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELIBRARYITEM, throttling_error_codes: THROTTLING_ERRORS_UPDATELIBRARYITEM}

    # Updates the verification status of a library item for an Amazon Q App.
    rest_operation update_library_item_metadata, "UpdateLibraryItemMetadata", ::AWS::QApps::UpdateLibraryItemMetadataRequest, nil, "POST", "/catalog.updateItemMetadata", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELIBRARYITEMMETADATA, throttling_error_codes: THROTTLING_ERRORS_UPDATELIBRARYITEMMETADATA}

    # Updates an existing Amazon Q App, allowing modifications to its title,
    # description, and definition.
    rest_operation update_q_app, "UpdateQApp", ::AWS::QApps::UpdateQAppRequest, ::AWS::QApps::UpdateQAppResponse, "POST", "/apps.update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ContentTooLargeException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQAPP, throttling_error_codes: THROTTLING_ERRORS_UPDATEQAPP}

    # Updates read permissions for a Amazon Q App in Amazon Q Business
    # application environment instance.
    rest_operation update_q_app_permissions, "UpdateQAppPermissions", ::AWS::QApps::UpdateQAppPermissionsRequest, ::AWS::QApps::UpdateQAppPermissionsResponse, "POST", "/apps.updateQAppPermissions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQAPPPERMISSIONS, throttling_error_codes: THROTTLING_ERRORS_UPDATEQAPPPERMISSIONS}

    # Updates the session for a given Q App `sessionId`. This is only valid
    # when at least one card of the session is in the `WAITING` state. Data
    # for each `WAITING` card can be provided as input. If inputs are not
    # provided, the call will be accepted but session will not move forward.
    # Inputs for cards that are not in the `WAITING` status will be ignored.
    rest_operation update_q_app_session, "UpdateQAppSession", ::AWS::QApps::UpdateQAppSessionRequest, ::AWS::QApps::UpdateQAppSessionResponse, "POST", "/runtime.updateQAppSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQAPPSESSION, throttling_error_codes: THROTTLING_ERRORS_UPDATEQAPPSESSION}

    # Updates the configuration metadata of a session for a given Q App
    # `sessionId`.
    rest_operation update_q_app_session_metadata, "UpdateQAppSessionMetadata", ::AWS::QApps::UpdateQAppSessionMetadataRequest, ::AWS::QApps::UpdateQAppSessionMetadataResponse, "POST", "/runtime.updateQAppSessionMetadata",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQAPPSESSIONMETADATA, throttling_error_codes: THROTTLING_ERRORS_UPDATEQAPPSESSIONMETADATA}

    def list_library_items_pages(input : ListLibraryItemsRequest) : ::Iterator(ListLibraryItemsResponse)
      Paginators::ListLibraryItems.new(self, input)
    end

    define_kwargs_overload(:list_library_items_pages, ListLibraryItemsRequest, ::Iterator(ListLibraryItemsResponse))

    def list_library_items_each_item(input : ListLibraryItemsRequest) : ::Iterator(LibraryItemMember)
      list_library_items_pages(input).flat_map do |page|
        page.library_items || ::Array(LibraryItemMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_library_items_each_item, ListLibraryItemsRequest, ::Iterator(LibraryItemMember))

    def list_q_apps_pages(input : ListQAppsRequest) : ::Iterator(ListQAppsResponse)
      Paginators::ListQApps.new(self, input)
    end

    define_kwargs_overload(:list_q_apps_pages, ListQAppsRequest, ::Iterator(ListQAppsResponse))

    def list_q_apps_each_item(input : ListQAppsRequest) : ::Iterator(UserAppItem)
      list_q_apps_pages(input).flat_map do |page|
        page.apps || ::Array(UserAppItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_q_apps_each_item, ListQAppsRequest, ::Iterator(UserAppItem))
    OPERATIONS = {
      {name: :associate_library_item_review, input: AssociateLibraryItemReviewRequest, output: Nil, kind: :request},
      {name: :associate_q_app_with_user, input: AssociateQAppWithUserRequest, output: Nil, kind: :request},
      {name: :batch_create_category, input: BatchCreateCategoryRequest, output: Nil, kind: :request},
      {name: :batch_delete_category, input: BatchDeleteCategoryRequest, output: Nil, kind: :request},
      {name: :batch_update_category, input: BatchUpdateCategoryRequest, output: Nil, kind: :request},
      {name: :create_library_item, input: CreateLibraryItemRequest, output: CreateLibraryItemResponse, kind: :request},
      {name: :create_presigned_url, input: CreatePresignedUrlRequest, output: CreatePresignedUrlResponse, kind: :request},
      {name: :create_q_app, input: CreateQAppRequest, output: CreateQAppResponse, kind: :request},
      {name: :delete_library_item, input: DeleteLibraryItemRequest, output: Nil, kind: :request},
      {name: :delete_q_app, input: DeleteQAppRequest, output: Nil, kind: :request},
      {name: :describe_q_app_permissions, input: DescribeQAppPermissionsRequest, output: DescribeQAppPermissionsResponse, kind: :request},
      {name: :disassociate_library_item_review, input: DisassociateLibraryItemReviewRequest, output: Nil, kind: :request},
      {name: :disassociate_q_app_from_user, input: DisassociateQAppFromUserRequest, output: Nil, kind: :request},
      {name: :export_q_app_session_data, input: ExportQAppSessionDataRequest, output: ExportQAppSessionDataResponse, kind: :request},
      {name: :get_library_item, input: GetLibraryItemRequest, output: GetLibraryItemResponse, kind: :request},
      {name: :get_q_app, input: GetQAppRequest, output: GetQAppResponse, kind: :request},
      {name: :get_q_app_session, input: GetQAppSessionRequest, output: GetQAppSessionResponse, kind: :request},
      {name: :get_q_app_session_metadata, input: GetQAppSessionMetadataRequest, output: GetQAppSessionMetadataResponse, kind: :request},
      {name: :import_document, input: ImportDocumentRequest, output: ImportDocumentResponse, kind: :request},
      {name: :list_categories, input: ListCategoriesRequest, output: ListCategoriesResponse, kind: :request},
      {name: :list_library_items, input: ListLibraryItemsRequest, output: ListLibraryItemsResponse, kind: :request},
      {name: :list_q_apps, input: ListQAppsRequest, output: ListQAppsResponse, kind: :request},
      {name: :list_q_app_session_data, input: ListQAppSessionDataRequest, output: ListQAppSessionDataResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :predict_q_app, input: PredictQAppRequest, output: PredictQAppResponse, kind: :request},
      {name: :start_q_app_session, input: StartQAppSessionRequest, output: StartQAppSessionResponse, kind: :request},
      {name: :stop_q_app_session, input: StopQAppSessionRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_library_item, input: UpdateLibraryItemRequest, output: UpdateLibraryItemResponse, kind: :request},
      {name: :update_library_item_metadata, input: UpdateLibraryItemMetadataRequest, output: Nil, kind: :request},
      {name: :update_q_app, input: UpdateQAppRequest, output: UpdateQAppResponse, kind: :request},
      {name: :update_q_app_permissions, input: UpdateQAppPermissionsRequest, output: UpdateQAppPermissionsResponse, kind: :request},
      {name: :update_q_app_session, input: UpdateQAppSessionRequest, output: UpdateQAppSessionResponse, kind: :request},
      {name: :update_q_app_session_metadata, input: UpdateQAppSessionMetadataRequest, output: UpdateQAppSessionMetadataResponse, kind: :request},
    }
  end
end
