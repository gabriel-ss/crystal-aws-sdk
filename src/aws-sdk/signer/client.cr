require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Signer
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("signer", config, sdk_id: "signer")
    end

    # Adds cross-account permissions to a signing profile.
    rest_operation add_profile_permission, "AddProfilePermission", ::AWS::Signer::AddProfilePermissionRequest, ::AWS::Signer::AddProfilePermissionResponse, "POST", "/signing-profiles/{profileName}/permissions", path_shape: "AddProfilePermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ServiceLimitExceededException, TooManyRequestsException, ValidationException]

    # Changes the state of an `ACTIVE` signing profile to `CANCELED`. 			A
    # canceled profile is still viewable with the `ListSigningProfiles`
    # 				operation, but it cannot perform new signing jobs. See [Data
    # Retention](https://docs.aws.amazon.com/signer/latest/developerguide/retention.html)
    # for more information on scheduled deletion of a canceled signing
    # profile.
    rest_operation cancel_signing_profile, "CancelSigningProfile", ::AWS::Signer::CancelSigningProfileRequest, nil, "DELETE", "/signing-profiles/{profileName}", return_type: Nil, path_shape: "CancelSigningProfileRequest",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException]

    # Returns information about a specific code signing job. You specify the
    # job by using the 				`jobId` value that is returned by the
    # StartSigningJob 			operation.
    rest_operation describe_signing_job, "DescribeSigningJob", ::AWS::Signer::DescribeSigningJobRequest, ::AWS::Signer::DescribeSigningJobResponse, "GET", "/signing-jobs/{jobId}", path_shape: "DescribeSigningJobRequest",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException]

    # Retrieves the revocation status of one or more of the signing profile,
    # signing job, 			and signing certificate.
    rest_operation get_revocation_status, "GetRevocationStatus", ::AWS::Signer::GetRevocationStatusRequest, ::AWS::Signer::GetRevocationStatusResponse, "GET", "/revocations",
      errors: [AccessDeniedException, InternalServiceErrorException, TooManyRequestsException, ValidationException],
      host_prefix: "data-"

    # Returns information on a specific signing platform.
    rest_operation get_signing_platform, "GetSigningPlatform", ::AWS::Signer::GetSigningPlatformRequest, ::AWS::Signer::GetSigningPlatformResponse, "GET", "/signing-platforms/{platformId}", path_shape: "GetSigningPlatformRequest",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException]

    # Returns information on a specific signing profile.
    rest_operation get_signing_profile, "GetSigningProfile", ::AWS::Signer::GetSigningProfileRequest, ::AWS::Signer::GetSigningProfileResponse, "GET", "/signing-profiles/{profileName}", path_shape: "GetSigningProfileRequest",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the cross-account permissions associated with a signing profile.
    rest_operation list_profile_permissions, "ListProfilePermissions", ::AWS::Signer::ListProfilePermissionsRequest, ::AWS::Signer::ListProfilePermissionsResponse, "GET", "/signing-profiles/{profileName}/permissions", path_shape: "ListProfilePermissionsRequest",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Lists all your signing jobs. You can use the `maxResults` parameter to
    # limit the 			number of signing jobs that are returned in the response.
    # If additional jobs remain to 			be listed, AWS Signer returns a
    # `nextToken` value. Use this value in 			subsequent calls to
    # `ListSigningJobs` to fetch the remaining values. You can 			continue
    # calling `ListSigningJobs` with your `maxResults` 			parameter and with
    # new values that Signer returns in the `nextToken` 			parameter until
    # all of your signing jobs have been returned.
    rest_operation list_signing_jobs, "ListSigningJobs", ::AWS::Signer::ListSigningJobsRequest, ::AWS::Signer::ListSigningJobsResponse, "GET", "/signing-jobs",
      errors: [AccessDeniedException, InternalServiceErrorException, TooManyRequestsException, ValidationException]

    # Lists all signing platforms available in AWS Signer that match the
    # request parameters. If 			additional jobs remain to be listed, Signer
    # returns a `nextToken` value. 			Use this value in subsequent calls to
    # `ListSigningJobs` to fetch the 			remaining values. You can continue
    # calling `ListSigningJobs` with your 				`maxResults` parameter and
    # with new values that Signer returns in the 				`nextToken` parameter
    # until all of your signing jobs have been 			returned.
    rest_operation list_signing_platforms, "ListSigningPlatforms", ::AWS::Signer::ListSigningPlatformsRequest, ::AWS::Signer::ListSigningPlatformsResponse, "GET", "/signing-platforms",
      errors: [AccessDeniedException, InternalServiceErrorException, TooManyRequestsException, ValidationException]

    # Lists all available signing profiles in your AWS account. Returns only
    # profiles with an 				`ACTIVE` status unless the `includeCanceled`
    # request field is 			set to `true`. If additional jobs remain to be
    # listed, AWS Signer returns a 				`nextToken` value. Use this value in
    # subsequent calls to 				`ListSigningJobs` to fetch the remaining
    # values. You can continue calling 				`ListSigningJobs` with your
    # `maxResults` parameter and with 			new values that Signer returns in
    # the `nextToken` parameter until all of 			your signing jobs have been
    # returned.
    rest_operation list_signing_profiles, "ListSigningProfiles", ::AWS::Signer::ListSigningProfilesRequest, ::AWS::Signer::ListSigningProfilesResponse, "GET", "/signing-profiles",
      errors: [AccessDeniedException, InternalServiceErrorException, TooManyRequestsException]

    # Returns a list of the tags associated with a signing profile resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Signer::ListTagsForResourceRequest, ::AWS::Signer::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Creates a signing profile. A signing profile is a code-signing
    # template that can be used to 			carry out a pre-defined signing job.
    rest_operation put_signing_profile, "PutSigningProfile", ::AWS::Signer::PutSigningProfileRequest, ::AWS::Signer::PutSigningProfileResponse, "PUT", "/signing-profiles/{profileName}", path_shape: "PutSigningProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Removes cross-account permissions from a signing profile.
    rest_operation remove_profile_permission, "RemoveProfilePermission", ::AWS::Signer::RemoveProfilePermissionRequest, ::AWS::Signer::RemoveProfilePermissionResponse, "DELETE", "/signing-profiles/{profileName}/permissions/{statementId}", path_shape: "RemoveProfilePermissionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Changes the state of a signing job to `REVOKED`. This indicates that
    # the signature is no 			longer valid.
    rest_operation revoke_signature, "RevokeSignature", ::AWS::Signer::RevokeSignatureRequest, nil, "PUT", "/signing-jobs/{jobId}/revoke", return_type: Nil, path_shape: "RevokeSignatureRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Changes the state of a signing profile to `REVOKED`. This indicates
    # that signatures 			generated using the signing profile after an
    # effective start date are no longer 			valid. A revoked profile is
    # still viewable with the `ListSigningProfiles` 				operation, but it
    # cannot perform new signing jobs. See [Data
    # Retention](https://docs.aws.amazon.com/signer/latest/developerguide/retention.html)
    # 					for more information on scheduled deletion of a revoked signing
    # profile.
    rest_operation revoke_signing_profile, "RevokeSigningProfile", ::AWS::Signer::RevokeSigningProfileRequest, nil, "PUT", "/signing-profiles/{profileName}/revoke", return_type: Nil, path_shape: "RevokeSigningProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Signs a binary payload and returns a signature envelope.
    rest_operation sign_payload, "SignPayload", ::AWS::Signer::SignPayloadRequest, ::AWS::Signer::SignPayloadResponse, "POST", "/signing-jobs/with-payload",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Initiates a signing job to be performed on the code provided. Signing
    # jobs are 			viewable by the `ListSigningJobs` operation. Note the
    # following requirements:
    #
    # - You must create an Amazon S3 source bucket. For more information,
    #   see [Creating a
    #   Bucket](http://docs.aws.amazon.com/AmazonS3/latest/gsg/CreatingABucket.html)
    #   in the *Amazon S3 Getting Started Guide*.
    # - Your S3 source bucket must be version enabled.
    # - You must create an S3 destination bucket. AWS Signer uses your S3
    #   destination bucket to write your signed code.
    # - You specify the name of the source and destination buckets when
    #   calling the `StartSigningJob` operation.
    # - You must ensure the S3 buckets are from the same Region as the
    #   signing profile. Cross-Region signing isn't supported.
    # - You must also specify a request token that identifies your request
    #   to Signer.
    #
    # You can call the DescribeSigningJob and the ListSigningJobs actions
    # after you call 			`StartSigningJob`.
    #
    # For a Java example that shows how to use this action, see
    # [StartSigningJob](https://docs.aws.amazon.com/signer/latest/developerguide/api-startsigningjob.html).
    rest_operation start_signing_job, "StartSigningJob", ::AWS::Signer::StartSigningJobRequest, ::AWS::Signer::StartSigningJobResponse, "POST", "/signing-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, TooManyRequestsException, ValidationException],
      idempotency_token: true

    # Adds one or more tags to a signing profile. Tags are labels that you
    # can use to 			identify and organize your AWS resources. Each tag
    # consists of a key and an optional 			value. To specify the signing
    # profile, use its Amazon Resource Name (ARN). To specify 			the tag,
    # use a key-value pair.
    rest_operation tag_resource, "TagResource", ::AWS::Signer::TagResourceRequest, ::AWS::Signer::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Removes one or more tags from a signing profile. To remove the tags,
    # specify a list of 			tag keys.
    rest_operation untag_resource, "UntagResource", ::AWS::Signer::UntagResourceRequest, ::AWS::Signer::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    def list_signing_jobs_pages(input : ListSigningJobsRequest) : ::Iterator(ListSigningJobsResponse)
      Paginators::ListSigningJobs.new(self, input)
    end

    define_kwargs_overload(:list_signing_jobs_pages, ListSigningJobsRequest, ::Iterator(ListSigningJobsResponse))

    def list_signing_jobs_each_item(input : ListSigningJobsRequest) : ::Iterator(SigningJob)
      list_signing_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(SigningJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signing_jobs_each_item, ListSigningJobsRequest, ::Iterator(SigningJob))

    def list_signing_platforms_pages(input : ListSigningPlatformsRequest) : ::Iterator(ListSigningPlatformsResponse)
      Paginators::ListSigningPlatforms.new(self, input)
    end

    define_kwargs_overload(:list_signing_platforms_pages, ListSigningPlatformsRequest, ::Iterator(ListSigningPlatformsResponse))

    def list_signing_platforms_each_item(input : ListSigningPlatformsRequest) : ::Iterator(SigningPlatform)
      list_signing_platforms_pages(input).flat_map do |page|
        page.platforms || ::Array(SigningPlatform?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signing_platforms_each_item, ListSigningPlatformsRequest, ::Iterator(SigningPlatform))

    def list_signing_profiles_pages(input : ListSigningProfilesRequest) : ::Iterator(ListSigningProfilesResponse)
      Paginators::ListSigningProfiles.new(self, input)
    end

    define_kwargs_overload(:list_signing_profiles_pages, ListSigningProfilesRequest, ::Iterator(ListSigningProfilesResponse))

    def list_signing_profiles_each_item(input : ListSigningProfilesRequest) : ::Iterator(SigningProfile)
      list_signing_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(SigningProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signing_profiles_each_item, ListSigningProfilesRequest, ::Iterator(SigningProfile))

    def wait_until_successful_signing_job(input : DescribeSigningJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeSigningJobResponse
      AWS::Waiters.poll(
        waiter_name: "SuccessfulSigningJob",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeSigningJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_signing_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Succeeded" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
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
      end.as(DescribeSigningJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_successful_signing_job, DescribeSigningJobRequest, DescribeSigningJobResponse)
    OPERATIONS = {
      {name: :add_profile_permission, input: AddProfilePermissionRequest, output: AddProfilePermissionResponse, kind: :request},
      {name: :cancel_signing_profile, input: CancelSigningProfileRequest, output: Nil, kind: :request},
      {name: :describe_signing_job, input: DescribeSigningJobRequest, output: DescribeSigningJobResponse, kind: :request},
      {name: :get_revocation_status, input: GetRevocationStatusRequest, output: GetRevocationStatusResponse, kind: :request},
      {name: :get_signing_platform, input: GetSigningPlatformRequest, output: GetSigningPlatformResponse, kind: :request},
      {name: :get_signing_profile, input: GetSigningProfileRequest, output: GetSigningProfileResponse, kind: :request},
      {name: :list_profile_permissions, input: ListProfilePermissionsRequest, output: ListProfilePermissionsResponse, kind: :request},
      {name: :list_signing_jobs, input: ListSigningJobsRequest, output: ListSigningJobsResponse, kind: :request},
      {name: :list_signing_platforms, input: ListSigningPlatformsRequest, output: ListSigningPlatformsResponse, kind: :request},
      {name: :list_signing_profiles, input: ListSigningProfilesRequest, output: ListSigningProfilesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_signing_profile, input: PutSigningProfileRequest, output: PutSigningProfileResponse, kind: :request},
      {name: :remove_profile_permission, input: RemoveProfilePermissionRequest, output: RemoveProfilePermissionResponse, kind: :request},
      {name: :revoke_signature, input: RevokeSignatureRequest, output: Nil, kind: :request},
      {name: :revoke_signing_profile, input: RevokeSigningProfileRequest, output: Nil, kind: :request},
      {name: :sign_payload, input: SignPayloadRequest, output: SignPayloadResponse, kind: :request},
      {name: :start_signing_job, input: StartSigningJobRequest, output: StartSigningJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
