require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GameLiftStreams
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "gameliftstreams", sdk_id: "GameLiftStreams")
    end

    private RETRYABLE_ERRORS_ADDSTREAMGROUPLOCATIONS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ADDSTREAMGROUPLOCATIONS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEAPPLICATIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEAPPLICATIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESTREAMSESSIONADMINSHELL  = ::Set(::String){"InternalServerException", "StreamSessionAccessNotReadyException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESTREAMSESSIONADMINSHELL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESTREAMSESSIONCONNECTION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESTREAMSESSIONCONNECTION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESTREAMURL                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESTREAMURL               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEAPPLICATIONS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEAPPLICATIONS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_EXPORTSTREAMSESSIONFILES       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_EXPORTSTREAMSESSIONFILES      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTREAMSESSION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTREAMSESSION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTREAMURL                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTREAMURL                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPLICATIONSHADERCACHES    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPLICATIONSHADERCACHES   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTREAMSESSIONS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTREAMSESSIONS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTREAMSESSIONSBYACCOUNT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTREAMSESSIONSBYACCOUNT   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTREAMURLS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTREAMURLS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVESTREAMGROUPLOCATIONS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REMOVESTREAMGROUPLOCATIONS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REVOKESTREAMURL                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REVOKESTREAMURL               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTSTREAMSESSION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTSTREAMSESSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TERMINATESTREAMSESSION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TERMINATESTREAMSESSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPPLICATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPLICATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPLICATION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPLICATION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPLICATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPPLICATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPLICATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPLICATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPLICATIONS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPLICATIONS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESTREAMGROUP              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESTREAMGROUP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTREAMGROUP                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTREAMGROUP                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESTREAMGROUP              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESTREAMGROUP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESTREAMGROUP              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESTREAMGROUP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTREAMGROUPS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTREAMGROUPS              = ::Set(::String){"ThrottlingException"}
    # Add locations that can host stream sessions. To add a location, the
    # stream group must be in `ACTIVE` status. You configure locations and
    # their corresponding capacity for each stream group. Creating a stream
    # group in a location that's nearest to your end users can help minimize
    # latency and improve quality.
    #
    # This operation provisions stream capacity at the specified locations.
    # By default, all locations have 1 or 2 capacity, depending on the
    # stream class option: 2 for 'High' and 1 for 'Ultra' and 'Win2022'.
    # This operation also copies the content files of all associated
    # applications to an internal S3 bucket at each location. This allows
    # Amazon GameLift Streams to host performant stream sessions.
    rest_operation add_stream_group_locations, "AddStreamGroupLocations", ::AWS::GameLiftStreams::AddStreamGroupLocationsRequest, ::AWS::GameLiftStreams::AddStreamGroupLocationsResponse, "POST", "/streamgroups/{Identifier}/locations", path_shape: "AddStreamGroupLocationsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDSTREAMGROUPLOCATIONS, throttling_error_codes: THROTTLING_ERRORS_ADDSTREAMGROUPLOCATIONS}

    # When you associate, or link, an application with a stream group, then
    # Amazon GameLift Streams can launch the application using the stream
    # group's allocated compute resources. The stream group must be in
    # `ACTIVE` status. You can reverse this action by using
    # [DisassociateApplications](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_DisassociateApplications.html).
    #
    # If a stream group does not already have a linked application, Amazon
    # GameLift Streams will automatically assign the first application
    # provided in `ApplicationIdentifiers` as the default.
    rest_operation associate_applications, "AssociateApplications", ::AWS::GameLiftStreams::AssociateApplicationsRequest, ::AWS::GameLiftStreams::AssociateApplicationsResponse, "POST", "/streamgroups/{Identifier}/associations", path_shape: "AssociateApplicationsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEAPPLICATIONS, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEAPPLICATIONS}

    # Creates an administrative terminal session with full access to the
    # live runtime environment of the Amazon GameLift Streams stream
    # session. Use the returned credentials (`SessionId`, `StreamUrl` and
    # `TokenValue`) with the Amazon Web Services Systems Manager [Session
    # Manager
    # plugin](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html)
    # for the CLI to access the terminal session.
    #
    # The stream session must be in one of the following statuses: `ACTIVE`,
    # `CONNECTED`, `PENDING_CLIENT_RECONNECTION`, or `RECONNECTING`.
    #
    # The `StreamUrl` is valid for 60 seconds. After it expires, call this
    # operation again to get a new URL.
    #
    # **Important:**
    #
    # The returned credentials grant full access to the live runtime
    # environment of the Amazon GameLift Streams stream session. The
    # operator who connects to the terminal session has the same level of
    # access that your Amazon GameLift Streams applications have, including
    # potentially user input, screen images, and application data files.
    # Grant permissions to call this operation only to trusted IAM
    # identities that require live runtime environment access.
    rest_operation create_stream_session_admin_shell, "CreateStreamSessionAdminShell", ::AWS::GameLiftStreams::CreateStreamSessionAdminShellRequest, ::AWS::GameLiftStreams::CreateStreamSessionAdminShellResponse, "POST", "/streamgroups/{Identifier}/streamsessions/{StreamSessionIdentifier}/access", path_shape: "CreateStreamSessionAdminShellInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, StreamSessionAccessNotReadyException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESTREAMSESSIONADMINSHELL, throttling_error_codes: THROTTLING_ERRORS_CREATESTREAMSESSIONADMINSHELL}

    # Enables clients to reconnect to a stream session while preserving all
    # session state and data in the disconnected session. This reconnection
    # process can be initiated when a stream session is in either
    # `PENDING_CLIENT_RECONNECTION` or `ACTIVE` status. The process works as
    # follows:
    #
    # - Initial disconnect: - When a client disconnects or loses connection,
    #   the stream session transitions from `CONNECTED` to
    #   `PENDING_CLIENT_RECONNECTION`
    # - Reconnection time window: - Clients have `ConnectionTimeoutSeconds`
    #   (defined in
    #   [StartStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_StartStreamSession.html))
    #   to reconnect before session termination - Your backend server must
    #   call **CreateStreamSessionConnection** to initiate reconnection -
    #   Session transitions to `RECONNECTING` status
    # - Reconnection completion: - On successful
    #   **CreateStreamSessionConnection**, session status changes to
    #   `ACTIVE` - Provide the new connection information to the requesting
    #   client - Client must establish connection within
    #   `ConnectionTimeoutSeconds` - Session terminates automatically if
    #   client fails to connect in time
    #
    # For more information about the stream session lifecycle, see [Stream
    # sessions](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/stream-sessions.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    #
    # To begin re-connecting to an existing stream session, specify the
    # stream group ID and stream session ID that you want to reconnect to,
    # and the signal request to use with the stream.
    rest_operation create_stream_session_connection, "CreateStreamSessionConnection", ::AWS::GameLiftStreams::CreateStreamSessionConnectionRequest, ::AWS::GameLiftStreams::CreateStreamSessionConnectionResponse, "POST", "/streamgroups/{Identifier}/streamsessions/{StreamSessionIdentifier}/connections", path_shape: "CreateStreamSessionConnectionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESTREAMSESSIONCONNECTION, throttling_error_codes: THROTTLING_ERRORS_CREATESTREAMSESSIONCONNECTION},
      idempotency_token: true

    # Creates a stream URL that grants temporary access to a stream session
    # in a web browser without requiring an Amazon Web Services account or
    # client integration.
    #
    # You can use the stream URL to start a stream session up to the number
    # of times set by `UsageLimit`, until it expires after
    # `UrlExpiresAfterMinutes`. Each successful use starts a new stream
    # session.
    #
    # To make the request idempotent, provide a `ClientToken`.
    rest_operation create_stream_url, "CreateStreamUrl", ::AWS::GameLiftStreams::CreateStreamUrlRequest, ::AWS::GameLiftStreams::CreateStreamUrlResponse, "POST", "/streamgroups/{Identifier}/streamurls", path_shape: "CreateStreamUrlInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESTREAMURL, throttling_error_codes: THROTTLING_ERRORS_CREATESTREAMURL},
      idempotency_token: true

    # When you disassociate, or unlink, an application from a stream group,
    # you can no longer stream this application by using that stream group's
    # allocated compute resources. Any streams in process will continue
    # until they terminate, which helps avoid interrupting an end-user's
    # stream. Amazon GameLift Streams will not initiate new streams in the
    # stream group using the disassociated application. The disassociate
    # action does not affect the stream capacity of a stream group. To
    # disassociate an application, the stream group must be in `ACTIVE`
    # status.
    #
    # If you disassociate the default application, Amazon GameLift Streams
    # will automatically choose a new default application from the remaining
    # associated applications. To change which application is the default
    # application, call
    # [UpdateStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_UpdateStreamGroup.html)
    # and specify a new `DefaultApplicationIdentifier`.
    rest_operation disassociate_applications, "DisassociateApplications", ::AWS::GameLiftStreams::DisassociateApplicationsRequest, ::AWS::GameLiftStreams::DisassociateApplicationsResponse, "POST", "/streamgroups/{Identifier}/disassociations", path_shape: "DisassociateApplicationsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEAPPLICATIONS, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEAPPLICATIONS}

    # Export the files that your application modifies or generates in a
    # stream session, which can help you debug or verify your application.
    # When your application runs, it generates output files such as logs,
    # diagnostic information, crash dumps, save files, user data,
    # screenshots, and so on. The files can be defined by the engine or
    # frameworks that your application uses, or information that you've
    # programmed your application to output.
    #
    # You can only call this action on a stream session that is in progress,
    # specifically in one of the following statuses `ACTIVE`, `CONNECTED`,
    # `PENDING_CLIENT_RECONNECTION`, and `RECONNECTING`. You must provide an
    # Amazon Simple Storage Service (Amazon S3) bucket to store the files
    # in. When the session ends, Amazon GameLift Streams produces a
    # compressed folder that contains all of the files and directories that
    # were modified or created by the application during the stream session.
    # AWS uses your security credentials to authenticate and authorize
    # access to your Amazon S3 bucket.
    #
    # Amazon GameLift Streams collects the following generated and modified
    # files. Find them in the corresponding folders in the `.zip` archive.
    #
    # - `application/`: The folder where your application or game is stored.
    #
    # - `profile/`: The user profile folder.
    # - `temp/`: The system temp folder.
    #
    # To verify the status of the exported files, use GetStreamSession.
    #
    # To delete the files, delete the object in the S3 bucket.
    rest_operation export_stream_session_files, "ExportStreamSessionFiles", ::AWS::GameLiftStreams::ExportStreamSessionFilesRequest, ::AWS::GameLiftStreams::ExportStreamSessionFilesResponse, "PUT", "/streamgroups/{Identifier}/streamsessions/{StreamSessionIdentifier}/exportfiles", path_shape: "ExportStreamSessionFilesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXPORTSTREAMSESSIONFILES, throttling_error_codes: THROTTLING_ERRORS_EXPORTSTREAMSESSIONFILES}

    # Retrieves properties for a Amazon GameLift Streams stream session
    # resource. Specify the Amazon Resource Name (ARN) of the stream session
    # that you want to retrieve and its stream group ARN. If the operation
    # is successful, it returns properties for the requested resource.
    rest_operation get_stream_session, "GetStreamSession", ::AWS::GameLiftStreams::GetStreamSessionRequest, ::AWS::GameLiftStreams::GetStreamSessionResponse, "GET", "/streamgroups/{Identifier}/streamsessions/{StreamSessionIdentifier}", path_shape: "GetStreamSessionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSTREAMSESSION, throttling_error_codes: THROTTLING_ERRORS_GETSTREAMSESSION}

    # Retrieves properties for a stream URL, including its current status,
    # usage, and the stream sessions started through it.
    #
    # If you delete the stream group or application that backs the stream
    # URL, this operation updates the status of the stream URL to `REVOKED`.
    rest_operation get_stream_url, "GetStreamUrl", ::AWS::GameLiftStreams::GetStreamUrlRequest, ::AWS::GameLiftStreams::GetStreamUrlResponse, "GET", "/streamgroups/{Identifier}/streamurls/{StreamUrlIdentifier}", path_shape: "GetStreamUrlInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSTREAMURL, throttling_error_codes: THROTTLING_ERRORS_GETSTREAMURL}

    # Lists the shader caches associated with an Amazon GameLift Streams
    # application. Each shader cache entry includes its status, associated
    # stream groups, and size in bytes.
    #
    # Returns shader caches associated with the specified Amazon GameLift
    # Streams application in all statuses.
    rest_operation list_application_shader_caches, "ListApplicationShaderCaches", ::AWS::GameLiftStreams::ListApplicationShaderCachesRequest, ::AWS::GameLiftStreams::ListApplicationShaderCachesResponse, "GET", "/applications/{Identifier}/shadercaches", path_shape: "ListApplicationShaderCachesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPLICATIONSHADERCACHES, throttling_error_codes: THROTTLING_ERRORS_LISTAPPLICATIONSHADERCACHES}

    # Retrieves a list of Amazon GameLift Streams stream sessions that a
    # stream group is hosting.
    #
    # To retrieve stream sessions, specify the stream group, and optionally
    # filter by stream session status. You can paginate the results as
    # needed.
    #
    # This operation returns the requested stream sessions in no particular
    # order.
    rest_operation list_stream_sessions, "ListStreamSessions", ::AWS::GameLiftStreams::ListStreamSessionsRequest, ::AWS::GameLiftStreams::ListStreamSessionsResponse, "GET", "/streamgroups/{Identifier}/streamsessions", path_shape: "ListStreamSessionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSTREAMSESSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSTREAMSESSIONS}

    # Retrieves a list of Amazon GameLift Streams stream sessions that this
    # user account has access to.
    #
    # In the returned list of stream sessions, the `ExportFilesMetadata`
    # property only shows the `Status` value. To get the `OutpurUri` and
    # `StatusReason` values, use
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html).
    #
    # We don't recommend using this operation to regularly check stream
    # session statuses because it's costly. Instead, to check status updates
    # for a specific stream session, use
    # [GetStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamSession.html).
    rest_operation list_stream_sessions_by_account, "ListStreamSessionsByAccount", ::AWS::GameLiftStreams::ListStreamSessionsByAccountRequest, ::AWS::GameLiftStreams::ListStreamSessionsByAccountResponse, "GET", "/streamsessions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSTREAMSESSIONSBYACCOUNT, throttling_error_codes: THROTTLING_ERRORS_LISTSTREAMSESSIONSBYACCOUNT}

    # Retrieves a list of the stream URLs in the current Amazon Web Services
    # Region for your Amazon Web Services account. You can filter the
    # results by status or by stream group. Use the pagination parameters to
    # retrieve results as a set of sequential pages. If you delete the
    # stream group or application that backs a stream URL, this operation
    # updates that stream URL's status to `REVOKED`.
    rest_operation list_stream_urls, "ListStreamUrls", ::AWS::GameLiftStreams::ListStreamUrlsRequest, ::AWS::GameLiftStreams::ListStreamUrlsResponse, "GET", "/streamurls",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSTREAMURLS, throttling_error_codes: THROTTLING_ERRORS_LISTSTREAMURLS}

    # Retrieves all tags assigned to a Amazon GameLift Streams resource. To
    # list tags for a resource, specify the ARN value for the resource.
    #
    # **Learn more**
    #
    # [Tagging Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*
    #
    # [Amazon Web Services Tagging
    # Strategies](http://aws.amazon.com/answers/account-management/aws-tagging-strategies/)
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::GameLiftStreams::ListTagsForResourceRequest, ::AWS::GameLiftStreams::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Removes a set of remote locations from this stream group. To remove a
    # location, the stream group must be in `ACTIVE` status. When you remove
    # a location, Amazon GameLift Streams releases allocated compute
    # resources in that location. Stream sessions can no longer start from
    # removed locations in a stream group. Amazon GameLift Streams also
    # deletes the content files of all associated applications that were in
    # Amazon GameLift Streams's internal Amazon S3 bucket at this location.
    #
    # You cannot remove the Amazon Web Services Region location where you
    # initially created this stream group, known as the primary location.
    # However, you can set the stream capacity to zero to avoid incurring
    # costs for allocated compute resources in that location.
    rest_operation remove_stream_group_locations, "RemoveStreamGroupLocations", ::AWS::GameLiftStreams::RemoveStreamGroupLocationsRequest, nil, "DELETE", "/streamgroups/{Identifier}/locations", return_type: Nil, path_shape: "RemoveStreamGroupLocationsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVESTREAMGROUPLOCATIONS, throttling_error_codes: THROTTLING_ERRORS_REMOVESTREAMGROUPLOCATIONS}

    # Revokes a stream URL so that it can no longer start new stream
    # sessions. By default, stream sessions that are already running
    # continue until they end on their own. To also end running sessions,
    # set `RevocationMode` to `REVOKE_AND_TERMINATE_SESSIONS`.
    #
    # Revoking a stream URL is permanent. The status of the stream URL
    # changes to `REVOKED`.
    rest_operation revoke_stream_url, "RevokeStreamUrl", ::AWS::GameLiftStreams::RevokeStreamUrlRequest, nil, "POST", "/streamgroups/{Identifier}/streamurls/{StreamUrlIdentifier}/revoke", return_type: Nil, path_shape: "RevokeStreamUrlInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKESTREAMURL, throttling_error_codes: THROTTLING_ERRORS_REVOKESTREAMURL}

    # This action initiates a new stream session and outputs connection
    # information that clients can use to access the stream. A stream
    # session refers to an instance of a stream that Amazon GameLift Streams
    # transmits from the server to the end-user. A stream session runs on a
    # compute resource that a stream group has allocated. The start stream
    # session process works as follows:
    #
    # - Prerequisites: - You must have a stream group in `ACTIVE` status -
    #   You must have idle or on-demand capacity in a stream group in the
    #   location you want to stream from - You must have at least one
    #   application associated to the stream group (use
    #   [AssociateApplications](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_AssociateApplications.html)
    #   if needed)
    # - Start stream request: - Your backend server calls
    #   **StartStreamSession** to initiate connection - Amazon GameLift
    #   Streams creates the stream session resource, assigns an Amazon
    #   Resource Name (ARN) value, and begins searching for available stream
    #   capacity to run the stream - Session transitions to `ACTIVATING`
    #   status
    # - Placement completion: - If Amazon GameLift Streams is successful in
    #   finding capacity for the stream, the stream session status changes
    #   to `ACTIVE` status and **StartStreamSession** returns stream
    #   connection information - If Amazon GameLift Streams was not
    #   successful in finding capacity within the placement timeout period
    #   (defined according to the capacity type and platform type), the
    #   stream session status changes to `ERROR` status and
    #   **StartStreamSession** returns a `StatusReason` of
    #   `placementTimeout`
    # - Connection completion: - Provide the new connection information to
    #   the requesting client - Client must establish connection within
    #   `ConnectionTimeoutSeconds` (specified in **StartStreamSession**
    #   parameters) - Session terminates automatically if client fails to
    #   connect in time
    #
    # For more information about the stream session lifecycle, see [Stream
    # sessions](https://docs.aws.amazon.com/gameliftstreams/latest/developerguide/stream-sessions.html)
    # in the *Amazon GameLift Streams Developer Guide*.
    #
    # Timeouts to be aware of that affect a stream session:
    #
    # - **Placement timeout**: The amount of time that Amazon GameLift
    #   Streams has to find capacity for a stream request. Placement timeout
    #   varies based on the capacity type used to fulfill your stream
    #   request: **Always-on capacity**: 75 seconds
    # - **On-demand capacity**: Linux/Proton runtimes: 90 seconds
    # - Windows runtime: 10 minutes
    #
    # **Connection timeout**: The amount of time that Amazon GameLift
    # Streams waits for a client to connect to a stream session in `ACTIVE`
    # status, or reconnect to a stream session in
    # `PENDING_CLIENT_RECONNECTION` status, the latter of which occurs when
    # a client disconnects or loses connection from a stream session. If no
    # client connects before the timeout, Amazon GameLift Streams terminates
    # the stream session. This value is specified by
    # `ConnectionTimeoutSeconds` in the `StartStreamSession` parameters.
    #
    # **Maximum session length**: A stream session will be terminated after
    # this amount of time has elapsed since it started, regardless of any
    # existing client connections. This value is specified by
    # `SessionLengthSeconds` in the `StartStreamSession` parameters.
    #
    # To start a new stream session, specify a stream group ID and
    # application ID, along with the transport protocol and signal request
    # to use with the stream session.
    #
    # For stream groups that have multiple locations, provide a set of
    # locations ordered by priority using a `Locations` parameter. Amazon
    # GameLift Streams will start a single stream session in the next
    # available location. An application must be finished replicating to a
    # remote location before the remote location can host a stream.
    #
    # To reconnect to a stream session after a client disconnects or loses
    # connection, use
    # [CreateStreamSessionConnection](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_CreateStreamSessionConnection.html).
    rest_operation start_stream_session, "StartStreamSession", ::AWS::GameLiftStreams::StartStreamSessionRequest, ::AWS::GameLiftStreams::StartStreamSessionResponse, "POST", "/streamgroups/{Identifier}/streamsessions", path_shape: "StartStreamSessionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTSTREAMSESSION, throttling_error_codes: THROTTLING_ERRORS_STARTSTREAMSESSION},
      idempotency_token: true

    # Assigns one or more tags to a Amazon GameLift Streams resource. Use
    # tags to organize Amazon Web Services resources for a range of
    # purposes. You can assign tags to the following Amazon GameLift Streams
    # resource types:
    #
    # - Application
    # - StreamGroup
    #
    # **Learn more**
    #
    # [Tagging Amazon Web Services
    # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
    # in the *Amazon Web Services General Reference*
    #
    # [Amazon Web Services Tagging
    # Strategies](http://aws.amazon.com/answers/account-management/aws-tagging-strategies/)
    rest_operation tag_resource, "TagResource", ::AWS::GameLiftStreams::TagResourceRequest, ::AWS::GameLiftStreams::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Permanently terminates an active stream session. When called, the
    # stream session status changes to `TERMINATING`. You can terminate a
    # stream session in any status except `ACTIVATING`. If the stream
    # session is in `ACTIVATING` status, an exception is thrown.
    rest_operation terminate_stream_session, "TerminateStreamSession", ::AWS::GameLiftStreams::TerminateStreamSessionRequest, nil, "DELETE", "/streamgroups/{Identifier}/streamsessions/{StreamSessionIdentifier}", return_type: Nil, path_shape: "TerminateStreamSessionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TERMINATESTREAMSESSION, throttling_error_codes: THROTTLING_ERRORS_TERMINATESTREAMSESSION}

    # Removes one or more tags from a Amazon GameLift Streams resource. To
    # remove tags, specify the Amazon GameLift Streams resource and a list
    # of one or more tags to remove.
    rest_operation untag_resource, "UntagResource", ::AWS::GameLiftStreams::UntagResourceRequest, ::AWS::GameLiftStreams::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates an application resource in Amazon GameLift Streams, which
    # specifies the application content you want to stream, such as a game
    # build or other software, and configures the settings to run it.
    #
    # Before you create an application, upload your application content
    # files to an Amazon Simple Storage Service (Amazon S3) bucket. For more
    # information, see **Getting Started** in the Amazon GameLift Streams
    # Developer Guide.
    #
    # **Important:**
    #
    # Make sure that your files in the Amazon S3 bucket are the correct
    # version you want to use. If you change the files at a later time, you
    # will need to create a new Amazon GameLift Streams application.
    #
    # **Note:**
    #
    # Creating an application is the only time Amazon GameLift Streams
    # accesses your Amazon S3 bucket. After the application reaches `READY`
    # status, you can delete the original files from your Amazon S3 bucket
    # without affecting the application.
    #
    # If the request is successful, Amazon GameLift Streams begins to create
    # an application and sets the status to `INITIALIZED`. When an
    # application reaches `READY` status, you can use the application to set
    # up stream groups and start streams. To track application status, call
    # [GetApplication](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetApplication.html).
    rest_operation create_application, "CreateApplication", ::AWS::GameLiftStreams::CreateApplicationRequest, ::AWS::GameLiftStreams::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPLICATION},
      idempotency_token: true

    # Retrieves properties for an Amazon GameLift Streams application
    # resource. Specify the ID of the application that you want to retrieve.
    # If the operation is successful, it returns properties for the
    # requested application.
    rest_operation get_application, "GetApplication", ::AWS::GameLiftStreams::GetApplicationRequest, ::AWS::GameLiftStreams::GetApplicationResponse, "GET", "/applications/{Identifier}", path_shape: "GetApplicationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_GETAPPLICATION}

    # Updates the mutable configuration settings for a Amazon GameLift
    # Streams application resource. You can change the `Description`,
    # `ApplicationLogOutputUri`, and `ApplicationLogPaths`.
    #
    # To update application settings, specify the application ID and provide
    # the new values. If the operation is successful, it returns the
    # complete updated set of settings for the application.
    rest_operation update_application, "UpdateApplication", ::AWS::GameLiftStreams::UpdateApplicationRequest, ::AWS::GameLiftStreams::UpdateApplicationResponse, "PATCH", "/applications/{Identifier}", path_shape: "UpdateApplicationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPPLICATION}

    # Permanently deletes an Amazon GameLift Streams application resource.
    # This also deletes the application content files stored with Amazon
    # GameLift Streams. However, this does not delete the original files
    # that you uploaded to your Amazon S3 bucket; you can delete these any
    # time after Amazon GameLift Streams creates an application, which is
    # the only time Amazon GameLift Streams accesses your Amazon S3 bucket.
    #
    # You can only delete an application that meets the following
    # conditions:
    #
    # - The application is in `READY` or `ERROR` status. You cannot delete
    #   an application that's in `PROCESSING` or `INITIALIZED` status.
    # - The application is not the default application of any stream groups.
    #   You must first delete the stream group by using
    #   [DeleteStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_DeleteStreamGroup.html).
    # - The application is not linked to any stream groups. You must first
    #   unlink the stream group by using
    #   [DisassociateApplications](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_DisassociateApplications.html).
    # - An application is not streaming in any ongoing stream session. You
    #   must wait until the client ends the stream session or call
    #   [TerminateStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_TerminateStreamSession.html)
    #   to end the stream.
    #
    # If any active stream groups exist for this application, this request
    # returns a `ValidationException`.
    rest_operation delete_application, "DeleteApplication", ::AWS::GameLiftStreams::DeleteApplicationRequest, nil, "DELETE", "/applications/{Identifier}", return_type: Nil, path_shape: "DeleteApplicationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPLICATION, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPLICATION}

    # Retrieves a list of all Amazon GameLift Streams applications that are
    # associated with the Amazon Web Services account in use. This operation
    # returns applications in all statuses, in no particular order. You can
    # paginate the results as needed.
    rest_operation list_applications, "ListApplications", ::AWS::GameLiftStreams::ListApplicationsRequest, ::AWS::GameLiftStreams::ListApplicationsResponse, "GET", "/applications",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPLICATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPLICATIONS}

    # Stream groups manage how Amazon GameLift Streams allocates resources
    # and handles concurrent streams, allowing you to effectively manage
    # capacity and costs. Within a stream group, you specify an application
    # to stream, streaming locations and their capacity, and the stream
    # class you want to use when streaming applications to your end-users. A
    # stream class defines the hardware configuration of the compute
    # resources that Amazon GameLift Streams will use when streaming, such
    # as the CPU, GPU, and memory.
    #
    # Stream capacity represents the number of concurrent streams that can
    # be active at a time. You set stream capacity per location, per stream
    # group. The following capacity settings are available:
    #
    # - **Always-on capacity**: This setting, if non-zero, indicates minimum
    #   streaming capacity which is allocated to you and is never released
    #   back to the service. You pay for this base level of capacity at all
    #   times, whether used or idle.
    # - **Maximum capacity**: This indicates the maximum capacity that the
    #   service can allocate for you. Newly created streams may take a few
    #   minutes to start. Capacity is released back to the service when
    #   idle. You pay for capacity that is allocated to you until it is
    #   released.
    # - **Target-idle capacity**: This indicates idle capacity which the
    #   service pre-allocates and holds for you in anticipation of future
    #   activity. This helps to insulate your users from capacity-allocation
    #   delays. You pay for capacity which is held in this intentional idle
    #   state.
    #
    # Values for capacity must be whole number multiples of the tenancy
    # value of the stream group's stream class.
    #
    # To adjust the capacity of any `ACTIVE` stream group, call
    # [UpdateStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_UpdateStreamGroup.html).
    #
    # If the `CreateStreamGroup` request is successful, Amazon GameLift
    # Streams assigns a unique ID to the stream group resource and sets the
    # status to `ACTIVATING`. It can take a few minutes for Amazon GameLift
    # Streams to finish creating the stream group while it searches for
    # unallocated compute resources and provisions them. When complete, the
    # stream group status will be `ACTIVE` and you can start stream sessions
    # by using
    # [StartStreamSession](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_StartStreamSession.html).
    # To check the stream group's status, call
    # [GetStreamGroup](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_GetStreamGroup.html).
    #
    # Stream groups should be recreated every 3-4 weeks to pick up important
    # service updates and fixes. Stream groups that are older than 180 days
    # can no longer be updated with new application associations. Stream
    # groups expire when they are 365 days old, at which point they can no
    # longer stream sessions. The exact expiration date is indicated by the
    # date value in the `ExpiresAt` field.
    rest_operation create_stream_group, "CreateStreamGroup", ::AWS::GameLiftStreams::CreateStreamGroupRequest, ::AWS::GameLiftStreams::CreateStreamGroupResponse, "POST", "/streamgroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESTREAMGROUP, throttling_error_codes: THROTTLING_ERRORS_CREATESTREAMGROUP},
      idempotency_token: true

    # Retrieves properties for a Amazon GameLift Streams stream group
    # resource. Specify the ID of the stream group that you want to
    # retrieve. If the operation is successful, it returns properties for
    # the requested stream group.
    rest_operation get_stream_group, "GetStreamGroup", ::AWS::GameLiftStreams::GetStreamGroupRequest, ::AWS::GameLiftStreams::GetStreamGroupResponse, "GET", "/streamgroups/{Identifier}", path_shape: "GetStreamGroupInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSTREAMGROUP, throttling_error_codes: THROTTLING_ERRORS_GETSTREAMGROUP}

    # Updates the configuration settings for an Amazon GameLift Streams
    # stream group resource. To update a stream group, it must be in
    # `ACTIVE` status. You can change the description, the set of locations,
    # and the requested capacity of a stream group per location. If you want
    # to change the stream class, create a new stream group.
    #
    # Stream capacity represents the number of concurrent streams that can
    # be active at a time. You set stream capacity per location, per stream
    # group. The following capacity settings are available:
    #
    # - **Always-on capacity**: This setting, if non-zero, indicates minimum
    #   streaming capacity which is allocated to you and is never released
    #   back to the service. You pay for this base level of capacity at all
    #   times, whether used or idle.
    # - **Maximum capacity**: This indicates the maximum capacity that the
    #   service can allocate for you. Newly created streams may take a few
    #   minutes to start. Capacity is released back to the service when
    #   idle. You pay for capacity that is allocated to you until it is
    #   released.
    # - **Target-idle capacity**: This indicates idle capacity which the
    #   service pre-allocates and holds for you in anticipation of future
    #   activity. This helps to insulate your users from capacity-allocation
    #   delays. You pay for capacity which is held in this intentional idle
    #   state.
    #
    # Values for capacity must be whole number multiples of the tenancy
    # value of the stream group's stream class.
    #
    # To update a stream group, specify the stream group's Amazon Resource
    # Name (ARN) and provide the new values. If the request is successful,
    # Amazon GameLift Streams returns the complete updated metadata for the
    # stream group. Expired stream groups cannot be updated.
    rest_operation update_stream_group, "UpdateStreamGroup", ::AWS::GameLiftStreams::UpdateStreamGroupRequest, ::AWS::GameLiftStreams::UpdateStreamGroupResponse, "PATCH", "/streamgroups/{Identifier}", path_shape: "UpdateStreamGroupInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESTREAMGROUP, throttling_error_codes: THROTTLING_ERRORS_UPDATESTREAMGROUP}

    # Permanently deletes all compute resources and information related to a
    # stream group. To delete a stream group, specify the unique stream
    # group identifier. During the deletion process, the stream group's
    # status is `DELETING`. This operation stops streams in progress and
    # prevents new streams from starting. As a best practice, before
    # deleting the stream group, call
    # [ListStreamSessions](https://docs.aws.amazon.com/gameliftstreams/latest/apireference/API_ListStreamSessions.html)
    # to check for streams in progress and take action to stop them. When
    # you delete a stream group, any application associations referring to
    # that stream group are automatically removed.
    rest_operation delete_stream_group, "DeleteStreamGroup", ::AWS::GameLiftStreams::DeleteStreamGroupRequest, nil, "DELETE", "/streamgroups/{Identifier}", return_type: Nil, path_shape: "DeleteStreamGroupInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESTREAMGROUP, throttling_error_codes: THROTTLING_ERRORS_DELETESTREAMGROUP}

    # Retrieves a list of all Amazon GameLift Streams stream groups that are
    # associated with the Amazon Web Services account in use. This operation
    # returns stream groups in all statuses, in no particular order. You can
    # paginate the results as needed.
    rest_operation list_stream_groups, "ListStreamGroups", ::AWS::GameLiftStreams::ListStreamGroupsRequest, ::AWS::GameLiftStreams::ListStreamGroupsResponse, "GET", "/streamgroups",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTREAMGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTSTREAMGROUPS}

    def list_stream_sessions_pages(input : ListStreamSessionsRequest) : ::Iterator(ListStreamSessionsResponse)
      Paginators::ListStreamSessions.new(self, input)
    end

    define_kwargs_overload(:list_stream_sessions_pages, ListStreamSessionsRequest, ::Iterator(ListStreamSessionsResponse))

    def list_stream_sessions_each_item(input : ListStreamSessionsRequest) : ::Iterator(StreamSessionSummary)
      list_stream_sessions_pages(input).flat_map do |page|
        page.items || ::Array(StreamSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stream_sessions_each_item, ListStreamSessionsRequest, ::Iterator(StreamSessionSummary))

    def list_stream_sessions_by_account_pages(input : ListStreamSessionsByAccountRequest) : ::Iterator(ListStreamSessionsByAccountResponse)
      Paginators::ListStreamSessionsByAccount.new(self, input)
    end

    define_kwargs_overload(:list_stream_sessions_by_account_pages, ListStreamSessionsByAccountRequest, ::Iterator(ListStreamSessionsByAccountResponse))

    def list_stream_sessions_by_account_each_item(input : ListStreamSessionsByAccountRequest) : ::Iterator(StreamSessionSummary)
      list_stream_sessions_by_account_pages(input).flat_map do |page|
        page.items || ::Array(StreamSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stream_sessions_by_account_each_item, ListStreamSessionsByAccountRequest, ::Iterator(StreamSessionSummary))

    def list_stream_urls_pages(input : ListStreamUrlsRequest) : ::Iterator(ListStreamUrlsResponse)
      Paginators::ListStreamUrls.new(self, input)
    end

    define_kwargs_overload(:list_stream_urls_pages, ListStreamUrlsRequest, ::Iterator(ListStreamUrlsResponse))

    def list_stream_urls_each_item(input : ListStreamUrlsRequest) : ::Iterator(StreamUrlSummary)
      list_stream_urls_pages(input).flat_map do |page|
        page.items || ::Array(StreamUrlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stream_urls_each_item, ListStreamUrlsRequest, ::Iterator(StreamUrlSummary))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.items || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_stream_groups_pages(input : ListStreamGroupsRequest) : ::Iterator(ListStreamGroupsResponse)
      Paginators::ListStreamGroups.new(self, input)
    end

    define_kwargs_overload(:list_stream_groups_pages, ListStreamGroupsRequest, ::Iterator(ListStreamGroupsResponse))

    def list_stream_groups_each_item(input : ListStreamGroupsRequest) : ::Iterator(StreamGroupSummary)
      list_stream_groups_pages(input).flat_map do |page|
        page.items || ::Array(StreamGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stream_groups_each_item, ListStreamGroupsRequest, ::Iterator(StreamGroupSummary))

    # Waits until a stream session is active
    def wait_until_stream_session_active(input : GetStreamSessionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetStreamSessionResponse
      AWS::Waiters.poll(
        waiter_name: "StreamSessionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetStreamSessionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_stream_session(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(GetStreamSessionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stream_session_active, GetStreamSessionRequest, GetStreamSessionResponse)

    # Waits until an application is ready
    def wait_until_application_ready(input : GetApplicationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetApplicationResponse
      AWS::Waiters.poll(
        waiter_name: "ApplicationReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetApplicationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_application(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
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
      end.as(GetApplicationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_application_ready, GetApplicationRequest, GetApplicationResponse)

    # Waits until an application is deleted
    def wait_until_application_deleted(input : GetApplicationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ApplicationDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetApplicationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_application(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_application_deleted, GetApplicationRequest, ::Nil)

    # Waits until a stream group is active
    def wait_until_stream_group_active(input : GetStreamGroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetStreamGroupResponse
      AWS::Waiters.poll(
        waiter_name: "StreamGroupActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetStreamGroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_stream_group(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE_WITH_ERRORS" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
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
      end.as(GetStreamGroupResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_stream_group_active, GetStreamGroupRequest, GetStreamGroupResponse)

    # Waits until a stream group is deleted
    def wait_until_stream_group_deleted(input : GetStreamGroupRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "StreamGroupDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : GetStreamGroupResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_stream_group(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_stream_group_deleted, GetStreamGroupRequest, ::Nil)
    OPERATIONS = {
      {name: :add_stream_group_locations, input: AddStreamGroupLocationsRequest, output: AddStreamGroupLocationsResponse, kind: :request},
      {name: :associate_applications, input: AssociateApplicationsRequest, output: AssociateApplicationsResponse, kind: :request},
      {name: :create_stream_session_admin_shell, input: CreateStreamSessionAdminShellRequest, output: CreateStreamSessionAdminShellResponse, kind: :request},
      {name: :create_stream_session_connection, input: CreateStreamSessionConnectionRequest, output: CreateStreamSessionConnectionResponse, kind: :request},
      {name: :create_stream_url, input: CreateStreamUrlRequest, output: CreateStreamUrlResponse, kind: :request},
      {name: :disassociate_applications, input: DisassociateApplicationsRequest, output: DisassociateApplicationsResponse, kind: :request},
      {name: :export_stream_session_files, input: ExportStreamSessionFilesRequest, output: ExportStreamSessionFilesResponse, kind: :request},
      {name: :get_stream_session, input: GetStreamSessionRequest, output: GetStreamSessionResponse, kind: :request},
      {name: :get_stream_url, input: GetStreamUrlRequest, output: GetStreamUrlResponse, kind: :request},
      {name: :list_application_shader_caches, input: ListApplicationShaderCachesRequest, output: ListApplicationShaderCachesResponse, kind: :request},
      {name: :list_stream_sessions, input: ListStreamSessionsRequest, output: ListStreamSessionsResponse, kind: :request},
      {name: :list_stream_sessions_by_account, input: ListStreamSessionsByAccountRequest, output: ListStreamSessionsByAccountResponse, kind: :request},
      {name: :list_stream_urls, input: ListStreamUrlsRequest, output: ListStreamUrlsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :remove_stream_group_locations, input: RemoveStreamGroupLocationsRequest, output: Nil, kind: :request},
      {name: :revoke_stream_url, input: RevokeStreamUrlRequest, output: Nil, kind: :request},
      {name: :start_stream_session, input: StartStreamSessionRequest, output: StartStreamSessionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :terminate_stream_session, input: TerminateStreamSessionRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: Nil, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :create_stream_group, input: CreateStreamGroupRequest, output: CreateStreamGroupResponse, kind: :request},
      {name: :get_stream_group, input: GetStreamGroupRequest, output: GetStreamGroupResponse, kind: :request},
      {name: :update_stream_group, input: UpdateStreamGroupRequest, output: UpdateStreamGroupResponse, kind: :request},
      {name: :delete_stream_group, input: DeleteStreamGroupRequest, output: Nil, kind: :request},
      {name: :list_stream_groups, input: ListStreamGroupsRequest, output: ListStreamGroupsResponse, kind: :request},
    }
  end
end
