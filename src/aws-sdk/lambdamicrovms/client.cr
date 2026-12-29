require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LambdaMicrovms
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "lambda", sdk_id: "Lambda Microvms")
    end

    private RETRYABLE_ERRORS_CREATEMICROVMIMAGE               = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMICROVMIMAGE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMANAGEDMICROVMIMAGES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDMICROVMIMAGES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RUNMICROVM                       = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RUNMICROVM                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMICROVM                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMICROVM                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TERMINATEMICROVM                 = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TERMINATEMICROVM                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMICROVMS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMICROVMS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMICROVMAUTHTOKEN           = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMICROVMAUTHTOKEN          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMICROVMSHELLAUTHTOKEN      = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMICROVMSHELLAUTHTOKEN     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESUMEMICROVM                    = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESUMEMICROVM                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SUSPENDMICROVM                   = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SUSPENDMICROVM                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMICROVMIMAGE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMICROVMIMAGE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMICROVMIMAGE               = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMICROVMIMAGE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMICROVMIMAGES                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMICROVMIMAGES               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMICROVMIMAGEVERSION        = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMICROVMIMAGEVERSION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMICROVMIMAGEBUILD             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMICROVMIMAGEBUILD            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMICROVMIMAGEVERSION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMICROVMIMAGEVERSION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMANAGEDMICROVMIMAGEVERSIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDMICROVMIMAGEVERSIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMICROVMIMAGEBUILDS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMICROVMIMAGEBUILDS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMICROVMIMAGEVERSIONS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMICROVMIMAGEVERSIONS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMICROVMIMAGE               = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMICROVMIMAGE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMICROVMIMAGEVERSION        = ::Set(::String){"ConflictException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMICROVMIMAGEVERSION       = ::Set(::String){"ThrottlingException"}
    # Creates a MicroVM image from the specified code artifact and base
    # image. The build is asynchronous — the image transitions from
    # CREATING to CREATED on success, or CREATE_FAILED on failure. Use
    # GetMicrovmImage to poll for completion.
    rest_operation create_microvm_image, "CreateMicrovmImage", ::AWS::LambdaMicrovms::CreateMicrovmImageRequest, ::AWS::LambdaMicrovms::CreateMicrovmImageResponse, "POST", "/2025-09-09/microvm-images",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMICROVMIMAGE, throttling_error_codes: THROTTLING_ERRORS_CREATEMICROVMIMAGE},
      idempotency_token: true

    # Lists AWS managed MicroVM images available for use as base images. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    rest_operation list_managed_microvm_images, "ListManagedMicrovmImages", ::AWS::LambdaMicrovms::ListManagedMicrovmImagesRequest, ::AWS::LambdaMicrovms::ListManagedMicrovmImagesResponse, "GET", "/2025-09-09/managed-microvm-images",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDMICROVMIMAGES, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDMICROVMIMAGES}

    # Lists the tags associated with a Lambda MicroVM resource.
    rest_operation list_tags, "ListTags", ::AWS::LambdaMicrovms::ListTagsRequest, ::AWS::LambdaMicrovms::ListTagsResponse, "GET", "/2017-03-31/tags/{Resource}", path_shape: "ListTagsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGS, throttling_error_codes: THROTTLING_ERRORS_LISTTAGS}

    # Adds tags to a Lambda MicroVM resource.
    rest_operation tag_resource, "TagResource", ::AWS::LambdaMicrovms::TagResourceRequest, nil, "POST", "/2017-03-31/tags/{Resource}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a Lambda MicroVM resource.
    rest_operation untag_resource, "UntagResource", ::AWS::LambdaMicrovms::UntagResourceRequest, nil, "DELETE", "/2017-03-31/tags/{Resource}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Runs a new MicroVM from the specified image. The MicroVM starts in
    # PENDING state and transitions to RUNNING once provisioning completes.
    # To connect, generate an authentication token using
    # CreateMicrovmAuthToken.
    rest_operation run_microvm, "RunMicrovm", ::AWS::LambdaMicrovms::RunMicrovmRequest, ::AWS::LambdaMicrovms::RunMicrovmResponse, "POST", "/2025-09-09/microvms",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InsufficientCapacityException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RUNMICROVM, throttling_error_codes: THROTTLING_ERRORS_RUNMICROVM},
      idempotency_token: true

    # Retrieves the details of a specific MicroVM, including its state,
    # endpoint, image information, and configuration. The state field is
    # eventually consistent — determine readiness by connecting to the
    # endpoint.
    rest_operation get_microvm, "GetMicrovm", ::AWS::LambdaMicrovms::GetMicrovmRequest, ::AWS::LambdaMicrovms::GetMicrovmResponse, "GET", "/2025-09-09/microvms/{microvmIdentifier}", path_shape: "GetMicrovmRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMICROVM, throttling_error_codes: THROTTLING_ERRORS_GETMICROVM}

    # Terminates a MicroVM. This operation is idempotent; terminating a
    # MicroVM that has already been terminated succeeds without error.
    rest_operation terminate_microvm, "TerminateMicrovm", ::AWS::LambdaMicrovms::TerminateMicrovmRequest, ::AWS::LambdaMicrovms::TerminateMicrovmResponse, "DELETE", "/2025-09-09/microvms/{microvmIdentifier}", path_shape: "TerminateMicrovmRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TERMINATEMICROVM, throttling_error_codes: THROTTLING_ERRORS_TERMINATEMICROVM}

    # Lists MicroVMs in the account with optional filtering by image and
    # version. We recommend using pagination to ensure that the operation
    # returns quickly and successfully.
    rest_operation list_microvms, "ListMicrovms", ::AWS::LambdaMicrovms::ListMicrovmsRequest, ::AWS::LambdaMicrovms::ListMicrovmsResponse, "GET", "/2025-09-09/microvms",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMICROVMS, throttling_error_codes: THROTTLING_ERRORS_LISTMICROVMS}

    # Creates an authentication token for accessing a running MicroVM. The
    # token grants access to the specified ports on the MicroVM endpoint.
    rest_operation create_microvm_auth_token, "CreateMicrovmAuthToken", ::AWS::LambdaMicrovms::CreateMicrovmAuthTokenRequest, ::AWS::LambdaMicrovms::CreateMicrovmAuthTokenResponse, "POST", "/2025-09-09/microvms/{microvmIdentifier}/auth-token", path_shape: "CreateMicrovmAuthTokenRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMICROVMAUTHTOKEN, throttling_error_codes: THROTTLING_ERRORS_CREATEMICROVMAUTHTOKEN}

    # Creates a shell authentication token for interactive shell access to a
    # running MicroVM. The MicroVM must have been run with the SHELL_INGRESS
    # network connector attached.
    rest_operation create_microvm_shell_auth_token, "CreateMicrovmShellAuthToken", ::AWS::LambdaMicrovms::CreateMicrovmShellAuthTokenRequest, ::AWS::LambdaMicrovms::CreateMicrovmShellAuthTokenResponse, "POST", "/2025-09-09/microvms/{microvmIdentifier}/shell-auth-token", path_shape: "CreateMicrovmShellAuthTokenRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMICROVMSHELLAUTHTOKEN, throttling_error_codes: THROTTLING_ERRORS_CREATEMICROVMSHELLAUTHTOKEN}

    # Resumes a suspended MicroVM, restoring it to RUNNING state with all
    # state intact. The MicroVM must be in SUSPENDED state.
    rest_operation resume_microvm, "ResumeMicrovm", ::AWS::LambdaMicrovms::ResumeMicrovmRequest, ::AWS::LambdaMicrovms::ResumeMicrovmResponse, "POST", "/2025-09-09/microvms/{microvmIdentifier}/resume", path_shape: "ResumeMicrovmRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESUMEMICROVM, throttling_error_codes: THROTTLING_ERRORS_RESUMEMICROVM}

    # Suspends a running MicroVM, preserving its full memory and disk state.
    # The MicroVM transitions through SUSPENDING to SUSPENDED. To restore,
    # call ResumeMicrovm or send traffic to the endpoint if
    # autoResumeEnabled is true.
    rest_operation suspend_microvm, "SuspendMicrovm", ::AWS::LambdaMicrovms::SuspendMicrovmRequest, ::AWS::LambdaMicrovms::SuspendMicrovmResponse, "POST", "/2025-09-09/microvms/{microvmIdentifier}/suspend", path_shape: "SuspendMicrovmRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SUSPENDMICROVM, throttling_error_codes: THROTTLING_ERRORS_SUSPENDMICROVM}

    # Retrieves the details of a MicroVM image, including its state,
    # versions, and configuration.
    rest_operation get_microvm_image, "GetMicrovmImage", ::AWS::LambdaMicrovms::GetMicrovmImageRequest, ::AWS::LambdaMicrovms::GetMicrovmImageResponse, "GET", "/2025-09-09/microvm-images/{imageIdentifier}", path_shape: "GetMicrovmImageInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMICROVMIMAGE, throttling_error_codes: THROTTLING_ERRORS_GETMICROVMIMAGE}

    # Deletes a MicroVM image. This operation is idempotent; deleting an
    # image that has already been deleted succeeds without error.
    rest_operation delete_microvm_image, "DeleteMicrovmImage", ::AWS::LambdaMicrovms::DeleteMicrovmImageRequest, ::AWS::LambdaMicrovms::DeleteMicrovmImageResponse, "DELETE", "/2025-09-09/microvm-images/{imageIdentifier}", path_shape: "DeleteMicrovmImageInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMICROVMIMAGE, throttling_error_codes: THROTTLING_ERRORS_DELETEMICROVMIMAGE}

    # Lists MicroVM images in the account with optional name filtering. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    rest_operation list_microvm_images, "ListMicrovmImages", ::AWS::LambdaMicrovms::ListMicrovmImagesRequest, ::AWS::LambdaMicrovms::ListMicrovmImagesResponse, "GET", "/2025-09-09/microvm-images",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMICROVMIMAGES, throttling_error_codes: THROTTLING_ERRORS_LISTMICROVMIMAGES}

    # Deletes a specific version of a MicroVM image. This operation is
    # idempotent; deleting a version that has already been deleted succeeds
    # without error.
    rest_operation delete_microvm_image_version, "DeleteMicrovmImageVersion", ::AWS::LambdaMicrovms::DeleteMicrovmImageVersionRequest, ::AWS::LambdaMicrovms::DeleteMicrovmImageVersionResponse, "DELETE", "/2025-09-09/microvm-images/{imageIdentifier}/versions/{imageVersion}", path_shape: "DeleteMicrovmImageVersionInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMICROVMIMAGEVERSION, throttling_error_codes: THROTTLING_ERRORS_DELETEMICROVMIMAGEVERSION}

    # Retrieves the details of a specific MicroVM image build, including its
    # state, target architecture, and snapshot information.
    rest_operation get_microvm_image_build, "GetMicrovmImageBuild", ::AWS::LambdaMicrovms::GetMicrovmImageBuildRequest, ::AWS::LambdaMicrovms::GetMicrovmImageBuildResponse, "GET", "/2025-09-09/microvm-images/{imageIdentifier}/versions/{imageVersion}/builds/{buildId}", path_shape: "GetMicrovmImageBuildInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMICROVMIMAGEBUILD, throttling_error_codes: THROTTLING_ERRORS_GETMICROVMIMAGEBUILD}

    # Retrieves the details of a specific version of a MicroVM image,
    # including its configuration, state, and build information.
    rest_operation get_microvm_image_version, "GetMicrovmImageVersion", ::AWS::LambdaMicrovms::GetMicrovmImageVersionRequest, ::AWS::LambdaMicrovms::GetMicrovmImageVersionResponse, "GET", "/2025-09-09/microvm-images/{imageIdentifier}/versions/{imageVersion}", path_shape: "GetMicrovmImageVersionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMICROVMIMAGEVERSION, throttling_error_codes: THROTTLING_ERRORS_GETMICROVMIMAGEVERSION}

    # Lists versions of a managed MicroVM image. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_managed_microvm_image_versions, "ListManagedMicrovmImageVersions", ::AWS::LambdaMicrovms::ListManagedMicrovmImageVersionsRequest, ::AWS::LambdaMicrovms::ListManagedMicrovmImageVersionsResponse, "GET", "/2025-09-09/managed-microvm-images/{imageIdentifier}/versions", path_shape: "ListManagedMicrovmImageVersionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDMICROVMIMAGEVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDMICROVMIMAGEVERSIONS}

    # Lists builds for a MicroVM image version with optional filtering by
    # architecture and chipset. We recommend using pagination to ensure that
    # the operation returns quickly and successfully.
    rest_operation list_microvm_image_builds, "ListMicrovmImageBuilds", ::AWS::LambdaMicrovms::ListMicrovmImageBuildsRequest, ::AWS::LambdaMicrovms::ListMicrovmImageBuildsResponse, "GET", "/2025-09-09/microvm-images/{imageIdentifier}/versions/{imageVersion}/builds", path_shape: "ListMicrovmImageBuildsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMICROVMIMAGEBUILDS, throttling_error_codes: THROTTLING_ERRORS_LISTMICROVMIMAGEBUILDS}

    # Lists versions of a MicroVM image. We recommend using pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation list_microvm_image_versions, "ListMicrovmImageVersions", ::AWS::LambdaMicrovms::ListMicrovmImageVersionsRequest, ::AWS::LambdaMicrovms::ListMicrovmImageVersionsResponse, "GET", "/2025-09-09/microvm-images/{imageIdentifier}/versions", path_shape: "ListMicrovmImageVersionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTMICROVMIMAGEVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTMICROVMIMAGEVERSIONS}

    # Updates the configuration of a MicroVM image and triggers a new
    # version build. This operation uses PUT semantics — all required
    # fields (codeArtifact, baseImageArn, buildRoleArn) must be provided
    # with every request.
    rest_operation update_microvm_image, "UpdateMicrovmImage", ::AWS::LambdaMicrovms::UpdateMicrovmImageRequest, ::AWS::LambdaMicrovms::UpdateMicrovmImageResponse, "PUT", "/2025-09-09/microvm-images/{imageIdentifier}", path_shape: "UpdateMicrovmImageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMICROVMIMAGE, throttling_error_codes: THROTTLING_ERRORS_UPDATEMICROVMIMAGE},
      idempotency_token: true

    # Updates the status of a specific MicroVM image version.
    rest_operation update_microvm_image_version, "UpdateMicrovmImageVersion", ::AWS::LambdaMicrovms::UpdateMicrovmImageVersionRequest, ::AWS::LambdaMicrovms::UpdateMicrovmImageVersionResponse, "PATCH", "/2025-09-09/microvm-images/{imageIdentifier}/versions/{imageVersion}", path_shape: "UpdateMicrovmImageVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMICROVMIMAGEVERSION, throttling_error_codes: THROTTLING_ERRORS_UPDATEMICROVMIMAGEVERSION}

    def list_managed_microvm_images_pages(input : ListManagedMicrovmImagesRequest) : ::Iterator(ListManagedMicrovmImagesResponse)
      Paginators::ListManagedMicrovmImages.new(self, input)
    end

    define_kwargs_overload(:list_managed_microvm_images_pages, ListManagedMicrovmImagesRequest, ::Iterator(ListManagedMicrovmImagesResponse))

    def list_managed_microvm_images_each_item(input : ListManagedMicrovmImagesRequest) : ::Iterator(ManagedMicrovmImageSummary)
      list_managed_microvm_images_pages(input).flat_map do |page|
        page.items || ::Array(ManagedMicrovmImageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_microvm_images_each_item, ListManagedMicrovmImagesRequest, ::Iterator(ManagedMicrovmImageSummary))

    def list_microvms_pages(input : ListMicrovmsRequest) : ::Iterator(ListMicrovmsResponse)
      Paginators::ListMicrovms.new(self, input)
    end

    define_kwargs_overload(:list_microvms_pages, ListMicrovmsRequest, ::Iterator(ListMicrovmsResponse))

    def list_microvms_each_item(input : ListMicrovmsRequest) : ::Iterator(MicrovmItem)
      list_microvms_pages(input).flat_map do |page|
        page.items || ::Array(MicrovmItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microvms_each_item, ListMicrovmsRequest, ::Iterator(MicrovmItem))

    def list_microvm_images_pages(input : ListMicrovmImagesRequest) : ::Iterator(ListMicrovmImagesResponse)
      Paginators::ListMicrovmImages.new(self, input)
    end

    define_kwargs_overload(:list_microvm_images_pages, ListMicrovmImagesRequest, ::Iterator(ListMicrovmImagesResponse))

    def list_microvm_images_each_item(input : ListMicrovmImagesRequest) : ::Iterator(MicrovmImageSummary)
      list_microvm_images_pages(input).flat_map do |page|
        page.items || ::Array(MicrovmImageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microvm_images_each_item, ListMicrovmImagesRequest, ::Iterator(MicrovmImageSummary))

    def list_managed_microvm_image_versions_pages(input : ListManagedMicrovmImageVersionsRequest) : ::Iterator(ListManagedMicrovmImageVersionsResponse)
      Paginators::ListManagedMicrovmImageVersions.new(self, input)
    end

    define_kwargs_overload(:list_managed_microvm_image_versions_pages, ListManagedMicrovmImageVersionsRequest, ::Iterator(ListManagedMicrovmImageVersionsResponse))

    def list_managed_microvm_image_versions_each_item(input : ListManagedMicrovmImageVersionsRequest) : ::Iterator(ManagedMicrovmImageVersion)
      list_managed_microvm_image_versions_pages(input).flat_map do |page|
        page.items || ::Array(ManagedMicrovmImageVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_microvm_image_versions_each_item, ListManagedMicrovmImageVersionsRequest, ::Iterator(ManagedMicrovmImageVersion))

    def list_microvm_image_builds_pages(input : ListMicrovmImageBuildsRequest) : ::Iterator(ListMicrovmImageBuildsResponse)
      Paginators::ListMicrovmImageBuilds.new(self, input)
    end

    define_kwargs_overload(:list_microvm_image_builds_pages, ListMicrovmImageBuildsRequest, ::Iterator(ListMicrovmImageBuildsResponse))

    def list_microvm_image_builds_each_item(input : ListMicrovmImageBuildsRequest) : ::Iterator(MicrovmImageBuildSummary)
      list_microvm_image_builds_pages(input).flat_map do |page|
        page.items || ::Array(MicrovmImageBuildSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microvm_image_builds_each_item, ListMicrovmImageBuildsRequest, ::Iterator(MicrovmImageBuildSummary))

    def list_microvm_image_versions_pages(input : ListMicrovmImageVersionsRequest) : ::Iterator(ListMicrovmImageVersionsResponse)
      Paginators::ListMicrovmImageVersions.new(self, input)
    end

    define_kwargs_overload(:list_microvm_image_versions_pages, ListMicrovmImageVersionsRequest, ::Iterator(ListMicrovmImageVersionsResponse))

    def list_microvm_image_versions_each_item(input : ListMicrovmImageVersionsRequest) : ::Iterator(MicrovmImageVersionSummary)
      list_microvm_image_versions_pages(input).flat_map do |page|
        page.items || ::Array(MicrovmImageVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microvm_image_versions_each_item, ListMicrovmImageVersionsRequest, ::Iterator(MicrovmImageVersionSummary))
    OPERATIONS = {
      {name: :create_microvm_image, input: CreateMicrovmImageRequest, output: CreateMicrovmImageResponse, kind: :request},
      {name: :list_managed_microvm_images, input: ListManagedMicrovmImagesRequest, output: ListManagedMicrovmImagesResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :run_microvm, input: RunMicrovmRequest, output: RunMicrovmResponse, kind: :request},
      {name: :get_microvm, input: GetMicrovmRequest, output: GetMicrovmResponse, kind: :request},
      {name: :terminate_microvm, input: TerminateMicrovmRequest, output: TerminateMicrovmResponse, kind: :request},
      {name: :list_microvms, input: ListMicrovmsRequest, output: ListMicrovmsResponse, kind: :request},
      {name: :create_microvm_auth_token, input: CreateMicrovmAuthTokenRequest, output: CreateMicrovmAuthTokenResponse, kind: :request},
      {name: :create_microvm_shell_auth_token, input: CreateMicrovmShellAuthTokenRequest, output: CreateMicrovmShellAuthTokenResponse, kind: :request},
      {name: :resume_microvm, input: ResumeMicrovmRequest, output: ResumeMicrovmResponse, kind: :request},
      {name: :suspend_microvm, input: SuspendMicrovmRequest, output: SuspendMicrovmResponse, kind: :request},
      {name: :get_microvm_image, input: GetMicrovmImageRequest, output: GetMicrovmImageResponse, kind: :request},
      {name: :delete_microvm_image, input: DeleteMicrovmImageRequest, output: DeleteMicrovmImageResponse, kind: :request},
      {name: :list_microvm_images, input: ListMicrovmImagesRequest, output: ListMicrovmImagesResponse, kind: :request},
      {name: :delete_microvm_image_version, input: DeleteMicrovmImageVersionRequest, output: DeleteMicrovmImageVersionResponse, kind: :request},
      {name: :get_microvm_image_build, input: GetMicrovmImageBuildRequest, output: GetMicrovmImageBuildResponse, kind: :request},
      {name: :get_microvm_image_version, input: GetMicrovmImageVersionRequest, output: GetMicrovmImageVersionResponse, kind: :request},
      {name: :list_managed_microvm_image_versions, input: ListManagedMicrovmImageVersionsRequest, output: ListManagedMicrovmImageVersionsResponse, kind: :request},
      {name: :list_microvm_image_builds, input: ListMicrovmImageBuildsRequest, output: ListMicrovmImageBuildsResponse, kind: :request},
      {name: :list_microvm_image_versions, input: ListMicrovmImageVersionsRequest, output: ListMicrovmImageVersionsResponse, kind: :request},
      {name: :update_microvm_image, input: UpdateMicrovmImageRequest, output: UpdateMicrovmImageResponse, kind: :request},
      {name: :update_microvm_image_version, input: UpdateMicrovmImageVersionRequest, output: UpdateMicrovmImageVersionResponse, kind: :request},
    }
  end
end
