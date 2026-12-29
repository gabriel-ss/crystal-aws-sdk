require "../core/clients/rest_xml"
require "../core/codecs/http_field"
require "../core/codecs/restxml_error_dispatch"
require "../core/codecs/xml_writer"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::S3Control
  class Client
    include RestXMLClient

    def initialize(config = Config.default)
      super("s3-control", config, signing_name: "s3", sdk_id: "S3 Control")
    end

    # Associate your S3 Access Grants instance with an Amazon Web Services
    # IAM Identity Center instance. IAM Identity Center instances, including
    # new ones, use the legacy experience until you turn on the [simplified
    # experience for trusted identity
    # propagation](https://docs.aws.amazon.com/singlesignon/latest/userguide/simplified-tip-overview.html).
    # You need this association only if your instance uses the legacy
    # experience. If your instance uses the simplified experience, or if
    # your users sign in through IAM federation, you don't need an
    # association.
    #
    # Permissions
    #
    # You must have the `s3:AssociateAccessGrantsIdentityCenter` permission
    # to use this operation.
    #
    # Additional Permissions
    #
    # You must also have the following permissions: `sso:CreateApplication`,
    # `sso:PutApplicationGrant`, and
    # `sso:PutApplicationAuthenticationMethod`.
    def associate_access_grants_identity_center(input : AssociateAccessGrantsIdentityCenterRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/identitycenter"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "AssociateAccessGrantsIdentityCenter", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:associate_access_grants_identity_center, ::AWS::S3Control::AssociateAccessGrantsIdentityCenterRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _associate_access_grants_identity_center_request_parts(input : AssociateAccessGrantsIdentityCenterRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/identitycenter"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "AssociateAccessGrantsIdentityCenter",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates an access grant that gives a grantee access to your S3 data.
    # The grantee can be an IAM user or role, a directory user or group, or
    # an attribute. Before you can create a grant, you must have an S3
    # Access Grants instance in the same Region as the S3 data. You can
    # create an S3 Access Grants instance using the
    # [CreateAccessGrantsInstance](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessGrantsInstance.html).
    # You must also have registered at least one S3 data location in your S3
    # Access Grants instance using
    # [CreateAccessGrantsLocation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessGrantsLocation.html).
    #
    # Permissions
    #
    # You must have the `s3:CreateAccessGrant` permission to use this
    # operation.
    #
    # Additional Permissions
    #
    # To create a grant with an `ApplicationArn`, you must also have the
    # `sso:DescribeInstance` permission. Other grants don't require
    # additional permissions.
    def create_access_grant(input : CreateAccessGrantRequest) : CreateAccessGrantResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/grant"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateAccessGrant", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateAccessGrantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_access_grant, ::AWS::S3Control::CreateAccessGrantRequest, ::AWS::S3Control::CreateAccessGrantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_access_grant_request_parts(input : CreateAccessGrantRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/grant"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateAccessGrant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates an S3 Access Grants instance, which serves as a logical
    # grouping for access grants. You can create one S3 Access Grants
    # instance per Region per account.
    #
    # Permissions
    #
    # You must have the `s3:CreateAccessGrantsInstance` permission to use
    # this operation.
    #
    # Additional Permissions
    #
    # To associate an IAM Identity Center instance with your S3 Access
    # Grants instance, you must also have the `sso:DescribeInstance`,
    # `sso:CreateApplication`, `sso:PutApplicationGrant`, and
    # `sso:PutApplicationAuthenticationMethod` permissions.
    def create_access_grants_instance(input : CreateAccessGrantsInstanceRequest) : CreateAccessGrantsInstanceResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateAccessGrantsInstance", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateAccessGrantsInstanceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_access_grants_instance, ::AWS::S3Control::CreateAccessGrantsInstanceRequest, ::AWS::S3Control::CreateAccessGrantsInstanceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_access_grants_instance_request_parts(input : CreateAccessGrantsInstanceRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateAccessGrantsInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # The S3 data location that you would like to register in your S3 Access
    # Grants instance. Your S3 data must be in the same Region as your S3
    # Access Grants instance. The location can be one of the following:
    #
    # - The default S3 location `s3://`
    # - A bucket - `S3://`
    # - A bucket and prefix - `S3:///`
    #
    # When you register a location, you must include the IAM role that has
    # permission to manage the S3 location that you are registering. Give S3
    # Access Grants permission to assume this role [using a
    # policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-grants-location.html).
    # S3 Access Grants assumes this role to manage access to the location
    # and to vend temporary credentials to grantees or client applications.
    #
    # Permissions
    #
    # You must have the `s3:CreateAccessGrantsLocation` permission to use
    # this operation.
    #
    # Additional Permissions
    #
    # You must also have the following permission for the specified IAM
    # role: `iam:PassRole`
    def create_access_grants_location(input : CreateAccessGrantsLocationRequest) : CreateAccessGrantsLocationResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/location"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateAccessGrantsLocation", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateAccessGrantsLocationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_access_grants_location, ::AWS::S3Control::CreateAccessGrantsLocationRequest, ::AWS::S3Control::CreateAccessGrantsLocationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_access_grants_location_request_parts(input : CreateAccessGrantsLocationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/location"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateAccessGrantsLocation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates an access point and associates it to a specified bucket. For
    # more information, see [Managing access to shared datasets with access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points.html)
    # or [Managing access to shared datasets in directory buckets with
    # access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-directory-buckets.html)
    # in the *Amazon S3 User Guide*.
    #
    # To create an access point and attach it to a volume on an Amazon FSx
    # file system, see
    # [CreateAndAttachS3AccessPoint](https://docs.aws.amazon.com/fsx/latest/APIReference/API_CreateAndAttachS3AccessPoint.html)
    # in the *Amazon FSx API Reference*.
    #
    # **Note:**
    #
    # S3 on Outposts only supports VPC-style access points.
    #
    # For more information, see [Accessing Amazon S3 on Outposts using
    # virtual private cloud (VPC) only access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPoint.html#API_control_CreateAccessPoint_Examples)
    # section.
    #
    # The following actions are related to `CreateAccessPoint`:
    #
    # - [GetAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPoint.html)
    # - [DeleteAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPoint.html)
    # - [ListAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPoints.html)
    # - [ListAccessPointsForDirectoryBuckets](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPointsForDirectoryBuckets.html)
    def create_access_point(input : CreateAccessPointRequest) : CreateAccessPointResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "CreateAccessPointRequest", "name")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "CreateAccessPoint", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateAccessPointResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_access_point, ::AWS::S3Control::CreateAccessPointRequest, ::AWS::S3Control::CreateAccessPointResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_access_point_request_parts(input : CreateAccessPointRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "CreateAccessPointRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "CreateAccessPoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Creates an Object Lambda Access Point. For more information, see
    # [Transforming objects with Object Lambda Access
    # Points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/transforming-objects.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to
    # `CreateAccessPointForObjectLambda`:
    #
    # - [DeleteAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointForObjectLambda.html)
    # - [GetAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointForObjectLambda.html)
    # - [ListAccessPointsForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPointsForObjectLambda.html)
    def create_access_point_for_object_lambda(input : CreateAccessPointForObjectLambdaRequest) : CreateAccessPointForObjectLambdaResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "CreateAccessPointForObjectLambdaRequest", "name")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "CreateAccessPointForObjectLambda", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateAccessPointForObjectLambdaResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_access_point_for_object_lambda, ::AWS::S3Control::CreateAccessPointForObjectLambdaRequest, ::AWS::S3Control::CreateAccessPointForObjectLambdaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_access_point_for_object_lambda_request_parts(input : CreateAccessPointForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "CreateAccessPointForObjectLambdaRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "CreateAccessPointForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This action creates an Amazon S3 on Outposts bucket. To create an S3
    # bucket, see [Create
    # Bucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_CreateBucket.html)
    # in the *Amazon S3 API Reference*.
    #
    # Creates a new Outposts bucket. By creating the bucket, you become the
    # bucket owner. To create an Outposts bucket, you must have S3 on
    # Outposts. For more information, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in *Amazon S3 User Guide*.
    #
    # Not every string is an acceptable bucket name. For information on
    # bucket naming restrictions, see [Working with Amazon S3
    # Buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/BucketRestrictions.html#bucketnamingrules).
    #
    # S3 on Outposts buckets support:
    #
    # - Tags
    # - LifecycleConfigurations for deleting expired objects
    #
    # For a complete list of restrictions and Amazon S3 feature limitations
    # on S3 on Outposts, see [Amazon S3 on Outposts Restrictions and
    # Limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OnOutpostsRestrictionsLimitations.html).
    #
    # For an example of the request syntax for Amazon S3 on Outposts that
    # uses the S3 on Outposts endpoint hostname prefix and
    # `x-amz-outpost-id` in your API request, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateBucket.html#API_control_CreateBucket_Examples)
    # section.
    #
    # The following actions are related to `CreateBucket` for Amazon S3 on
    # Outposts:
    #
    # - [PutObject](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutObject.html)
    # - [GetBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucket.html)
    # - [DeleteBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucket.html)
    # - [CreateAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPoint.html)
    # - [PutAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointPolicy.html)
    def create_bucket(input : CreateBucketRequest) : CreateBucketResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "CreateBucketRequest", "bucket")))}.join("")
      headers = input.make_headers
      body = input.create_bucket_configuration.try(&.make_xml_body("CreateBucketConfiguration")) || ""
      response = exec("PUT", path, "CreateBucket", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new)
      body = response.body
      return CreateBucketResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "BucketAlreadyExists"     then raise BucketAlreadyExists.from_response(response, body)
      when "BucketAlreadyOwnedByYou" then raise BucketAlreadyOwnedByYou.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_bucket, ::AWS::S3Control::CreateBucketRequest, ::AWS::S3Control::CreateBucketResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_bucket_request_parts(input : CreateBucketRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "CreateBucketRequest", "bucket")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "CreateBucket",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        body: input.create_bucket_configuration.try(&.make_xml_body("CreateBucketConfiguration")) || "",
        content_type: "application/xml",
      )
    end

    # This operation creates an S3 Batch Operations job.
    #
    # You can use S3 Batch Operations to perform large-scale batch actions
    # on Amazon S3 objects. Batch Operations can run a single action on
    # lists of Amazon S3 objects that you specify. For more information, see
    # [S3 Batch
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/batch-ops.html)
    # in the *Amazon S3 User Guide*.
    #
    # Permissions
    #
    # For information about permissions required to use the Batch
    # Operations, see [Granting permissions for S3 Batch
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/batch-ops-iam-role-policies.html)
    # in the *Amazon S3 User Guide*.
    #
    # Related actions include:
    #
    # - [DescribeJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeJob.html)
    # - [ListJobs](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListJobs.html)
    # - [UpdateJobPriority](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobPriority.html)
    # - [UpdateJobStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobStatus.html)
    # - [JobOperation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_JobOperation.html)
    def create_job(input : CreateJobRequest) : CreateJobResponse
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/jobs"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateJob", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateJobResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "BadRequestException"      then raise BadRequestException.from_response(response, body)
      when "IdempotencyException"     then raise IdempotencyException.from_response(response, body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_job, ::AWS::S3Control::CreateJobRequest, ::AWS::S3Control::CreateJobResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_job_request_parts(input : CreateJobRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/jobs"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateJob",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Creates a Multi-Region Access Point and associates it with the
    # specified buckets. For more information about creating Multi-Region
    # Access Points, see [Creating Multi-Region Access
    # Points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/CreatingMultiRegionAccessPoints.html)
    # in the *Amazon S3 User Guide*.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # This request is asynchronous, meaning that you might receive a
    # response before the command has completed. When this request provides
    # a response, it provides a token that you can use to monitor the status
    # of the request with `DescribeMultiRegionAccessPointOperation`.
    #
    # The following actions are related to `CreateMultiRegionAccessPoint`:
    #
    # - [DeleteMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteMultiRegionAccessPoint.html)
    # - [DescribeMultiRegionAccessPointOperation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeMultiRegionAccessPointOperation.html)
    # - [GetMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPoint.html)
    # - [ListMultiRegionAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListMultiRegionAccessPoints.html)
    def create_multi_region_access_point(input : CreateMultiRegionAccessPointRequest) : CreateMultiRegionAccessPointResponse
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/async-requests/mrap/create"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateMultiRegionAccessPoint", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return CreateMultiRegionAccessPointResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_multi_region_access_point, ::AWS::S3Control::CreateMultiRegionAccessPointRequest, ::AWS::S3Control::CreateMultiRegionAccessPointResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_multi_region_access_point_request_parts(input : CreateMultiRegionAccessPointRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/async-requests/mrap/create"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateMultiRegionAccessPoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a new S3 Storage Lens group and associates it with the
    # specified Amazon Web Services account ID. An S3 Storage Lens group is
    # a custom grouping of objects based on prefix, suffix, object tags,
    # object size, object age, or a combination of these filters. For each
    # Storage Lens group that you’ve created, you can also optionally add
    # Amazon Web Services resource tags. For more information about S3
    # Storage Lens groups, see [Working with S3 Storage Lens
    # groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-lens-groups-overview.html).
    #
    # To use this operation, you must have the permission to perform the
    # `s3:CreateStorageLensGroup` action. If you’re trying to create a
    # Storage Lens group with Amazon Web Services resource tags, you must
    # also have permission to perform the `s3:TagResource` action. For more
    # information about the required Storage Lens Groups permissions, see
    # [Setting account permissions to use S3 Storage Lens
    # groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_iam_permissions.html#storage_lens_groups_permissions).
    #
    # For information about Storage Lens groups errors, see [List of Amazon
    # S3 Storage Lens error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3LensErrorCodeList).
    def create_storage_lens_group(input : CreateStorageLensGroupRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/storagelensgroup"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateStorageLensGroup", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:create_storage_lens_group, ::AWS::S3Control::CreateStorageLensGroupRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_storage_lens_group_request_parts(input : CreateStorageLensGroupRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/storagelensgroup"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateStorageLensGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Deletes the access grant from the S3 Access Grants instance. You
    # cannot undo an access grant deletion and the grantee will no longer
    # have access to the S3 data.
    #
    # Permissions
    #
    # You must have the `s3:DeleteAccessGrant` permission to use this
    # operation.
    def delete_access_grant(input : DeleteAccessGrantRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/grant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grant_id, "DeleteAccessGrantRequest", "access_grant_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessGrant", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_grant, ::AWS::S3Control::DeleteAccessGrantRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_grant_request_parts(input : DeleteAccessGrantRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/grant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grant_id, "DeleteAccessGrantRequest", "access_grant_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessGrant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deletes your S3 Access Grants instance. You must first delete the
    # access grants and locations before S3 Access Grants can delete the
    # instance. See
    # [DeleteAccessGrant](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessGrant.html)
    # and
    # [DeleteAccessGrantsLocation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessGrantsLocation.html).
    # If you have associated an IAM Identity Center instance with your S3
    # Access Grants instance, you must first dissassociate the Identity
    # Center instance from the S3 Access Grants instance before you can
    # delete the S3 Access Grants instance. See
    # [AssociateAccessGrantsIdentityCenter](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_AssociateAccessGrantsIdentityCenter.html)
    # and
    # [DissociateAccessGrantsIdentityCenter](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DissociateAccessGrantsIdentityCenter.html).
    #
    # Permissions
    #
    # You must have the `s3:DeleteAccessGrantsInstance` permission to use
    # this operation.
    def delete_access_grants_instance(input : DeleteAccessGrantsInstanceRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance"
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessGrantsInstance", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_grants_instance, ::AWS::S3Control::DeleteAccessGrantsInstanceRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_grants_instance_request_parts(input : DeleteAccessGrantsInstanceRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessGrantsInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deletes the resource policy of the S3 Access Grants instance. The
    # resource policy is used to manage cross-account access to your S3
    # Access Grants instance. By deleting the resource policy, you delete
    # any cross-account permissions to your S3 Access Grants instance.
    #
    # Permissions
    #
    # You must have the `s3:DeleteAccessGrantsInstanceResourcePolicy`
    # permission to use this operation.
    def delete_access_grants_instance_resource_policy(input : DeleteAccessGrantsInstanceResourcePolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/resourcepolicy"
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessGrantsInstanceResourcePolicy", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_grants_instance_resource_policy, ::AWS::S3Control::DeleteAccessGrantsInstanceResourcePolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_grants_instance_resource_policy_request_parts(input : DeleteAccessGrantsInstanceResourcePolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/resourcepolicy"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessGrantsInstanceResourcePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deregisters a location from your S3 Access Grants instance. You can
    # only delete a location registration from an S3 Access Grants instance
    # if there are no grants associated with this location. See [Delete a
    # grant](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessGrant.html)
    # for information on how to delete grants. You need to have at least one
    # registered location in your S3 Access Grants instance in order to
    # create access grants.
    #
    # Permissions
    #
    # You must have the `s3:DeleteAccessGrantsLocation` permission to use
    # this operation.
    def delete_access_grants_location(input : DeleteAccessGrantsLocationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/location/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grants_location_id, "DeleteAccessGrantsLocationRequest", "access_grants_location_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessGrantsLocation", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_grants_location, ::AWS::S3Control::DeleteAccessGrantsLocationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_grants_location_request_parts(input : DeleteAccessGrantsLocationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/location/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grants_location_id, "DeleteAccessGrantsLocationRequest", "access_grants_location_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessGrantsLocation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deletes the specified access point.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPoint.html#API_control_DeleteAccessPoint_Examples)
    # section.
    #
    # The following actions are related to `DeleteAccessPoint`:
    #
    # - [CreateAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPoint.html)
    # - [GetAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPoint.html)
    # - [ListAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPoints.html)
    def delete_access_point(input : DeleteAccessPointRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessPoint", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_point, ::AWS::S3Control::DeleteAccessPointRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_point_request_parts(input : DeleteAccessPointRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessPoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Deletes the specified Object Lambda Access Point.
    #
    # The following actions are related to
    # `DeleteAccessPointForObjectLambda`:
    #
    # - [CreateAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPointForObjectLambda.html)
    # - [GetAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointForObjectLambda.html)
    # - [ListAccessPointsForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPointsForObjectLambda.html)
    def delete_access_point_for_object_lambda(input : DeleteAccessPointForObjectLambdaRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointForObjectLambdaRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessPointForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_point_for_object_lambda, ::AWS::S3Control::DeleteAccessPointForObjectLambdaRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_point_for_object_lambda_request_parts(input : DeleteAccessPointForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointForObjectLambdaRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessPointForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deletes the access point policy for the specified access point.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointPolicy.html#API_control_DeleteAccessPointPolicy_Examples)
    # section.
    #
    # The following actions are related to `DeleteAccessPointPolicy`:
    #
    # - [PutAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointPolicy.html)
    # - [GetAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointPolicy.html)
    def delete_access_point_policy(input : DeleteAccessPointPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessPointPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_point_policy, ::AWS::S3Control::DeleteAccessPointPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_point_policy_request_parts(input : DeleteAccessPointPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessPointPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Removes the resource policy for an Object Lambda Access Point.
    #
    # The following actions are related to
    # `DeleteAccessPointPolicyForObjectLambda`:
    #
    # - [GetAccessPointPolicyForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointPolicyForObjectLambda.html)
    # - [PutAccessPointPolicyForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointPolicyForObjectLambda.html)
    def delete_access_point_policy_for_object_lambda(input : DeleteAccessPointPolicyForObjectLambdaRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointPolicyForObjectLambdaRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessPointPolicyForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_point_policy_for_object_lambda, ::AWS::S3Control::DeleteAccessPointPolicyForObjectLambdaRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_point_policy_for_object_lambda_request_parts(input : DeleteAccessPointPolicyForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointPolicyForObjectLambdaRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessPointPolicyForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deletes an existing access point scope for a directory bucket.
    #
    # **Note:**
    #
    # When you delete the scope of an access point, all prefixes and
    # permissions are deleted.
    #
    # To use this operation, you must have the permission to perform the
    # `s3express:DeleteAccessPointScope` action.
    #
    # For information about REST API errors, see [REST error
    # responses](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#RESTErrorResponses).
    def delete_access_point_scope(input : DeleteAccessPointScopeRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointScopeRequest", "name"))), "/scope"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteAccessPointScope", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_access_point_scope, ::AWS::S3Control::DeleteAccessPointScopeRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_access_point_scope_request_parts(input : DeleteAccessPointScopeRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteAccessPointScopeRequest", "name"))), "/scope"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteAccessPointScope",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action deletes an Amazon S3 on Outposts bucket. To delete an S3
    # bucket, see
    # [DeleteBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_DeleteBucket.html)
    # in the *Amazon S3 API Reference*.
    #
    # Deletes the Amazon S3 on Outposts bucket. All objects (including all
    # object versions and delete markers) in the bucket must be deleted
    # before the bucket itself can be deleted. For more information, see
    # [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in *Amazon S3 User Guide*.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucket.html#API_control_DeleteBucket_Examples)
    # section.
    #
    # **Related Resources**
    #
    # - [CreateBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateBucket.html)
    # - [GetBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucket.html)
    # - [DeleteObject](https://docs.aws.amazon.com/AmazonS3/latest/API/API_DeleteObject.html)
    def delete_bucket(input : DeleteBucketRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketRequest", "bucket")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteBucket", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_bucket, ::AWS::S3Control::DeleteBucketRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_bucket_request_parts(input : DeleteBucketRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketRequest", "bucket")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteBucket",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action deletes an Amazon S3 on Outposts bucket's lifecycle
    # configuration. To delete an S3 bucket's lifecycle configuration, see
    # [DeleteBucketLifecycle](https://docs.aws.amazon.com/AmazonS3/latest/API/API_DeleteBucketLifecycle.html)
    # in the *Amazon S3 API Reference*.
    #
    # Deletes the lifecycle configuration from the specified Outposts
    # bucket. Amazon S3 on Outposts removes all the lifecycle configuration
    # rules in the lifecycle subresource associated with the bucket. Your
    # objects never expire, and Amazon S3 on Outposts no longer
    # automatically deletes any objects on the basis of rules contained in
    # the deleted lifecycle configuration. For more information, see [Using
    # Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in *Amazon S3 User Guide*.
    #
    # To use this operation, you must have permission to perform the
    # `s3-outposts:PutLifecycleConfiguration` action. By default, the bucket
    # owner has this permission and the Outposts bucket owner can grant this
    # permission to others.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketLifecycleConfiguration.html#API_control_DeleteBucketLifecycleConfiguration_Examples)
    # section.
    #
    # For more information about object expiration, see [Elements to
    # Describe Lifecycle
    # Actions](https://docs.aws.amazon.com/AmazonS3/latest/dev/intro-lifecycle-rules.html#intro-lifecycle-rules-actions).
    #
    # Related actions include:
    #
    # - [PutBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketLifecycleConfiguration.html)
    # - [GetBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketLifecycleConfiguration.html)
    def delete_bucket_lifecycle_configuration(input : DeleteBucketLifecycleConfigurationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketLifecycleConfigurationRequest", "bucket"))), "/lifecycleconfiguration"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteBucketLifecycleConfiguration", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_bucket_lifecycle_configuration, ::AWS::S3Control::DeleteBucketLifecycleConfigurationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_bucket_lifecycle_configuration_request_parts(input : DeleteBucketLifecycleConfigurationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketLifecycleConfigurationRequest", "bucket"))), "/lifecycleconfiguration"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteBucketLifecycleConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action deletes an Amazon S3 on Outposts bucket policy. To delete
    # an S3 bucket policy, see
    # [DeleteBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_DeleteBucketPolicy.html)
    # in the *Amazon S3 API Reference*.
    #
    # This implementation of the DELETE action uses the policy subresource
    # to delete the policy of a specified Amazon S3 on Outposts bucket. If
    # you are using an identity other than the root user of the Amazon Web
    # Services account that owns the bucket, the calling identity must have
    # the `s3-outposts:DeleteBucketPolicy` permissions on the specified
    # Outposts bucket and belong to the bucket owner's account to use this
    # action. For more information, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in *Amazon S3 User Guide*.
    #
    # If you don't have `DeleteBucketPolicy` permissions, Amazon S3 returns
    # a `403 Access Denied` error. If you have the correct permissions, but
    # you're not using an identity that belongs to the bucket owner's
    # account, Amazon S3 returns a `405 Method Not Allowed` error.
    #
    # **Important:**
    #
    # As a security precaution, the root user of the Amazon Web Services
    # account that owns a bucket can always use this action, even if the
    # policy explicitly denies the root user the ability to perform this
    # action.
    #
    # For more information about bucket policies, see [Using Bucket Policies
    # and User
    # Policies](https://docs.aws.amazon.com/AmazonS3/latest/dev/using-iam-policies.html).
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketPolicy.html#API_control_DeleteBucketPolicy_Examples)
    # section.
    #
    # The following actions are related to `DeleteBucketPolicy`:
    #
    # - [GetBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketPolicy.html)
    # - [PutBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketPolicy.html)
    def delete_bucket_policy(input : DeleteBucketPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketPolicyRequest", "bucket"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteBucketPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_bucket_policy, ::AWS::S3Control::DeleteBucketPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_bucket_policy_request_parts(input : DeleteBucketPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketPolicyRequest", "bucket"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteBucketPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation deletes an Amazon S3 on Outposts bucket's replication
    # configuration. To delete an S3 bucket's replication configuration, see
    # [DeleteBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_DeleteBucketReplication.html)
    # in the *Amazon S3 API Reference*.
    #
    # Deletes the replication configuration from the specified S3 on
    # Outposts bucket.
    #
    # To use this operation, you must have permissions to perform the
    # `s3-outposts:PutReplicationConfiguration` action. The Outposts bucket
    # owner has this permission by default and can grant it to others. For
    # more information about permissions, see [Setting up IAM with S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsIAM.html)
    # and [Managing access to S3 on Outposts
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsBucketPolicy.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # It can take a while to propagate `PUT` or `DELETE` requests for a
    # replication configuration to all S3 on Outposts systems. Therefore,
    # the replication configuration that's returned by a `GET` request soon
    # after a `PUT` or `DELETE` request might return a more recent result
    # than what's on the Outpost. If an Outpost is offline, the delay in
    # updating the replication configuration on that Outpost can be
    # significant.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketReplication.html#API_control_DeleteBucketReplication_Examples)
    # section.
    #
    # For information about S3 replication on Outposts configuration, see
    # [Replicating objects for S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsReplication.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following operations are related to `DeleteBucketReplication`:
    #
    # - [PutBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketReplication.html)
    # - [GetBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketReplication.html)
    def delete_bucket_replication(input : DeleteBucketReplicationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketReplicationRequest", "bucket"))), "/replication"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteBucketReplication", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_bucket_replication, ::AWS::S3Control::DeleteBucketReplicationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_bucket_replication_request_parts(input : DeleteBucketReplicationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketReplicationRequest", "bucket"))), "/replication"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteBucketReplication",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action deletes an Amazon S3 on Outposts bucket's tags. To delete
    # an S3 bucket tags, see
    # [DeleteBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_DeleteBucketTagging.html)
    # in the *Amazon S3 API Reference*.
    #
    # Deletes the tags from the Outposts bucket. For more information, see
    # [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in *Amazon S3 User Guide*.
    #
    # To use this action, you must have permission to perform the
    # `PutBucketTagging` action. By default, the bucket owner has this
    # permission and can grant this permission to others.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketTagging.html#API_control_DeleteBucketTagging_Examples)
    # section.
    #
    # The following actions are related to `DeleteBucketTagging`:
    #
    # - [GetBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketTagging.html)
    # - [PutBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketTagging.html)
    def delete_bucket_tagging(input : DeleteBucketTaggingRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketTaggingRequest", "bucket"))), "/tagging"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteBucketTagging", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_bucket_tagging, ::AWS::S3Control::DeleteBucketTaggingRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_bucket_tagging_request_parts(input : DeleteBucketTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "DeleteBucketTaggingRequest", "bucket"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteBucketTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Removes the entire tag set from the specified S3 Batch Operations job.
    #
    # Permissions
    #
    # To use the `DeleteJobTagging` operation, you must have permission to
    # perform the `s3:DeleteJobTagging` action. For more information, see
    # [Controlling access and labeling jobs using
    # tags](https://docs.aws.amazon.com/AmazonS3/latest/dev/batch-ops-managing-jobs.html#batch-ops-job-tags)
    # in the *Amazon S3 User Guide*.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [GetJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetJobTagging.html)
    # - [PutJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutJobTagging.html)
    def delete_job_tagging(input : DeleteJobTaggingRequest) : DeleteJobTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "DeleteJobTaggingRequest", "job_id"))), "/tagging"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteJobTagging", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return DeleteJobTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "NotFoundException"        then raise NotFoundException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_job_tagging, ::AWS::S3Control::DeleteJobTaggingRequest, ::AWS::S3Control::DeleteJobTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_job_tagging_request_parts(input : DeleteJobTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "DeleteJobTaggingRequest", "job_id"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteJobTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Deletes a Multi-Region Access Point. This action does not delete the
    # buckets associated with the Multi-Region Access Point, only the
    # Multi-Region Access Point itself.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # This request is asynchronous, meaning that you might receive a
    # response before the command has completed. When this request provides
    # a response, it provides a token that you can use to monitor the status
    # of the request with `DescribeMultiRegionAccessPointOperation`.
    #
    # The following actions are related to `DeleteMultiRegionAccessPoint`:
    #
    # - [CreateMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateMultiRegionAccessPoint.html)
    # - [DescribeMultiRegionAccessPointOperation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeMultiRegionAccessPointOperation.html)
    # - [GetMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPoint.html)
    # - [ListMultiRegionAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListMultiRegionAccessPoints.html)
    def delete_multi_region_access_point(input : DeleteMultiRegionAccessPointRequest) : DeleteMultiRegionAccessPointResponse
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/async-requests/mrap/delete"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "DeleteMultiRegionAccessPoint", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return DeleteMultiRegionAccessPointResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_multi_region_access_point, ::AWS::S3Control::DeleteMultiRegionAccessPointRequest, ::AWS::S3Control::DeleteMultiRegionAccessPointResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_multi_region_access_point_request_parts(input : DeleteMultiRegionAccessPointRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/async-requests/mrap/delete"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DeleteMultiRegionAccessPoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Removes the `PublicAccessBlock` configuration for an Amazon Web
    # Services account. This operation might be restricted when the account
    # is managed by organization-level Block Public Access policies.
    # You’ll get an Access Denied (403) error when the account is managed
    # by organization-level Block Public Access policies. Organization-level
    # policies override account-level settings, preventing direct
    # account-level modifications. For more information, see [Using Amazon
    # S3 block public
    # access](https://docs.aws.amazon.com/AmazonS3/latest/dev/access-control-block-public-access.html).
    #
    # Related actions include:
    #
    # - [GetPublicAccessBlock](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetPublicAccessBlock.html)
    # - [PutPublicAccessBlock](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutPublicAccessBlock.html)
    def delete_public_access_block(input : DeletePublicAccessBlockRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/configuration/publicAccessBlock"
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeletePublicAccessBlock", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_public_access_block, ::AWS::S3Control::DeletePublicAccessBlockRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_public_access_block_request_parts(input : DeletePublicAccessBlockRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/configuration/publicAccessBlock"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeletePublicAccessBlock",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Deletes the Amazon S3 Storage Lens configuration. For more information
    # about S3 Storage Lens, see [Assessing your storage activity and usage
    # with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:DeleteStorageLensConfiguration` action. For more information, see
    # [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def delete_storage_lens_configuration(input : DeleteStorageLensConfigurationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "DeleteStorageLensConfigurationRequest", "config_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteStorageLensConfiguration", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_storage_lens_configuration, ::AWS::S3Control::DeleteStorageLensConfigurationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_storage_lens_configuration_request_parts(input : DeleteStorageLensConfigurationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "DeleteStorageLensConfigurationRequest", "config_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteStorageLensConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Deletes the Amazon S3 Storage Lens configuration tags. For more
    # information about S3 Storage Lens, see [Assessing your storage
    # activity and usage with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:DeleteStorageLensConfigurationTagging` action. For more
    # information, see [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def delete_storage_lens_configuration_tagging(input : DeleteStorageLensConfigurationTaggingRequest) : DeleteStorageLensConfigurationTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "DeleteStorageLensConfigurationTaggingRequest", "config_id"))), "/tagging"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteStorageLensConfigurationTagging", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return DeleteStorageLensConfigurationTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_storage_lens_configuration_tagging, ::AWS::S3Control::DeleteStorageLensConfigurationTaggingRequest, ::AWS::S3Control::DeleteStorageLensConfigurationTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_storage_lens_configuration_tagging_request_parts(input : DeleteStorageLensConfigurationTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "DeleteStorageLensConfigurationTaggingRequest", "config_id"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteStorageLensConfigurationTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Deletes an existing S3 Storage Lens group.
    #
    # To use this operation, you must have the permission to perform the
    # `s3:DeleteStorageLensGroup` action. For more information about the
    # required Storage Lens Groups permissions, see [Setting account
    # permissions to use S3 Storage Lens
    # groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_iam_permissions.html#storage_lens_groups_permissions).
    #
    # For information about Storage Lens groups errors, see [List of Amazon
    # S3 Storage Lens error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3LensErrorCodeList).
    def delete_storage_lens_group(input : DeleteStorageLensGroupRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelensgroup/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteStorageLensGroupRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteStorageLensGroup", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:delete_storage_lens_group, ::AWS::S3Control::DeleteStorageLensGroupRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_storage_lens_group_request_parts(input : DeleteStorageLensGroupRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelensgroup/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteStorageLensGroupRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteStorageLensGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Retrieves the configuration parameters and status for a Batch
    # Operations job. For more information, see [S3 Batch
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/batch-ops.html)
    # in the *Amazon S3 User Guide*.
    #
    # Permissions
    #
    # To use the `DescribeJob` operation, you must have permission to
    # perform the `s3:DescribeJob` action.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [ListJobs](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListJobs.html)
    # - [UpdateJobPriority](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobPriority.html)
    # - [UpdateJobStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobStatus.html)
    def describe_job(input : DescribeJobRequest) : DescribeJobResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "DescribeJobRequest", "job_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "DescribeJob", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return DescribeJobResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "BadRequestException"      then raise BadRequestException.from_response(response, body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "NotFoundException"        then raise NotFoundException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:describe_job, ::AWS::S3Control::DescribeJobRequest, ::AWS::S3Control::DescribeJobResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _describe_job_request_parts(input : DescribeJobRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "DescribeJobRequest", "job_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "DescribeJob",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Retrieves the status of an asynchronous request to manage a
    # Multi-Region Access Point. For more information about managing
    # Multi-Region Access Points and how asynchronous requests work, see
    # [Using Multi-Region Access
    # Points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MrapOperations.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to `GetMultiRegionAccessPoint`:
    #
    # - [CreateMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateMultiRegionAccessPoint.html)
    # - [DeleteMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteMultiRegionAccessPoint.html)
    # - [GetMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPoint.html)
    # - [ListMultiRegionAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListMultiRegionAccessPoints.html)
    def describe_multi_region_access_point_operation(input : DescribeMultiRegionAccessPointOperationRequest) : DescribeMultiRegionAccessPointOperationResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/async-requests/mrap/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.request_token_arn, "DescribeMultiRegionAccessPointOperationRequest", "request_token_arn")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "DescribeMultiRegionAccessPointOperation", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return DescribeMultiRegionAccessPointOperationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:describe_multi_region_access_point_operation, ::AWS::S3Control::DescribeMultiRegionAccessPointOperationRequest, ::AWS::S3Control::DescribeMultiRegionAccessPointOperationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _describe_multi_region_access_point_operation_request_parts(input : DescribeMultiRegionAccessPointOperationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/async-requests/mrap/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.request_token_arn, "DescribeMultiRegionAccessPointOperationRequest", "request_token_arn")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "DescribeMultiRegionAccessPointOperation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Dissociates the Amazon Web Services IAM Identity Center instance from
    # the S3 Access Grants instance.
    #
    # If your IAM Identity Center instance uses the simplified experience
    # for trusted identity propagation, you can dissociate it. Your grants
    # that use IAM Identity Center user and group IDs keep working. Grants
    # with an application ARN stop giving access. To keep access for those
    # users, create grants without an application ARN. Before you
    # dissociate, confirm that your users can still access their data.
    #
    # Permissions
    #
    # You must have the `s3:DissociateAccessGrantsIdentityCenter` permission
    # to use this operation.
    #
    # Additional Permissions
    #
    # You must have the `sso:DeleteApplication` permission to use this
    # operation.
    def dissociate_access_grants_identity_center(input : DissociateAccessGrantsIdentityCenterRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/identitycenter"
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DissociateAccessGrantsIdentityCenter", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:dissociate_access_grants_identity_center, ::AWS::S3Control::DissociateAccessGrantsIdentityCenterRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _dissociate_access_grants_identity_center_request_parts(input : DissociateAccessGrantsIdentityCenterRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/identitycenter"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DissociateAccessGrantsIdentityCenter",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Get the details of an access grant from your S3 Access Grants
    # instance.
    #
    # Permissions
    #
    # You must have the `s3:GetAccessGrant` permission to use this
    # operation.
    def get_access_grant(input : GetAccessGrantRequest) : GetAccessGrantResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/grant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grant_id, "GetAccessGrantRequest", "access_grant_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessGrant", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessGrantResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_grant, ::AWS::S3Control::GetAccessGrantRequest, ::AWS::S3Control::GetAccessGrantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_grant_request_parts(input : GetAccessGrantRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/grant/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grant_id, "GetAccessGrantRequest", "access_grant_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessGrant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Retrieves the S3 Access Grants instance for a Region in your account.
    #
    # Permissions
    #
    # You must have the `s3:GetAccessGrantsInstance` permission to use this
    # operation.
    #
    # **Note:**
    #
    # `GetAccessGrantsInstance` is not supported for cross-account access.
    # You can only call the API from the account that owns the S3 Access
    # Grants instance.
    def get_access_grants_instance(input : GetAccessGrantsInstanceRequest) : GetAccessGrantsInstanceResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessGrantsInstance", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessGrantsInstanceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_grants_instance, ::AWS::S3Control::GetAccessGrantsInstanceRequest, ::AWS::S3Control::GetAccessGrantsInstanceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_grants_instance_request_parts(input : GetAccessGrantsInstanceRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessGrantsInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Retrieve the S3 Access Grants instance that contains a particular
    # prefix.
    #
    # Permissions
    #
    # You must have the `s3:GetAccessGrantsInstanceForPrefix` permission for
    # the caller account to use this operation.
    #
    # Additional Permissions
    #
    # The prefix owner account must grant you the following permissions to
    # their S3 Access Grants instance:
    # `s3:GetAccessGrantsInstanceForPrefix`.
    def get_access_grants_instance_for_prefix(input : GetAccessGrantsInstanceForPrefixRequest) : GetAccessGrantsInstanceForPrefixResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/prefix"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessGrantsInstanceForPrefix", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessGrantsInstanceForPrefixResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_grants_instance_for_prefix, ::AWS::S3Control::GetAccessGrantsInstanceForPrefixRequest, ::AWS::S3Control::GetAccessGrantsInstanceForPrefixResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_grants_instance_for_prefix_request_parts(input : GetAccessGrantsInstanceForPrefixRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/prefix"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessGrantsInstanceForPrefix",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns the resource policy of the S3 Access Grants instance.
    #
    # Permissions
    #
    # You must have the `s3:GetAccessGrantsInstanceResourcePolicy`
    # permission to use this operation.
    def get_access_grants_instance_resource_policy(input : GetAccessGrantsInstanceResourcePolicyRequest) : GetAccessGrantsInstanceResourcePolicyResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/resourcepolicy"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessGrantsInstanceResourcePolicy", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessGrantsInstanceResourcePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_grants_instance_resource_policy, ::AWS::S3Control::GetAccessGrantsInstanceResourcePolicyRequest, ::AWS::S3Control::GetAccessGrantsInstanceResourcePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_grants_instance_resource_policy_request_parts(input : GetAccessGrantsInstanceResourcePolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/resourcepolicy"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessGrantsInstanceResourcePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Retrieves the details of a particular location registered in your S3
    # Access Grants instance.
    #
    # Permissions
    #
    # You must have the `s3:GetAccessGrantsLocation` permission to use this
    # operation.
    def get_access_grants_location(input : GetAccessGrantsLocationRequest) : GetAccessGrantsLocationResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/location/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grants_location_id, "GetAccessGrantsLocationRequest", "access_grants_location_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessGrantsLocation", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessGrantsLocationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_grants_location, ::AWS::S3Control::GetAccessGrantsLocationRequest, ::AWS::S3Control::GetAccessGrantsLocationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_grants_location_request_parts(input : GetAccessGrantsLocationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/location/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grants_location_id, "GetAccessGrantsLocationRequest", "access_grants_location_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessGrantsLocation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns configuration information about the specified access point.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPoint.html#API_control_GetAccessPoint_Examples)
    # section.
    #
    # The following actions are related to `GetAccessPoint`:
    #
    # - [CreateAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPoint.html)
    # - [DeleteAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPoint.html)
    # - [ListAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPoints.html)
    def get_access_point(input : GetAccessPointRequest) : GetAccessPointResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPoint", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point, ::AWS::S3Control::GetAccessPointRequest, ::AWS::S3Control::GetAccessPointResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_request_parts(input : GetAccessPointRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns configuration for an Object Lambda Access Point.
    #
    # The following actions are related to
    # `GetAccessPointConfigurationForObjectLambda`:
    #
    # - [PutAccessPointConfigurationForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointConfigurationForObjectLambda.html)
    def get_access_point_configuration_for_object_lambda(input : GetAccessPointConfigurationForObjectLambdaRequest) : GetAccessPointConfigurationForObjectLambdaResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointConfigurationForObjectLambdaRequest", "name"))), "/configuration"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointConfigurationForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointConfigurationForObjectLambdaResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_configuration_for_object_lambda, ::AWS::S3Control::GetAccessPointConfigurationForObjectLambdaRequest, ::AWS::S3Control::GetAccessPointConfigurationForObjectLambdaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_configuration_for_object_lambda_request_parts(input : GetAccessPointConfigurationForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointConfigurationForObjectLambdaRequest", "name"))), "/configuration"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointConfigurationForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns configuration information about the specified Object Lambda
    # Access Point
    #
    # The following actions are related to `GetAccessPointForObjectLambda`:
    #
    # - [CreateAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPointForObjectLambda.html)
    # - [DeleteAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointForObjectLambda.html)
    # - [ListAccessPointsForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPointsForObjectLambda.html)
    def get_access_point_for_object_lambda(input : GetAccessPointForObjectLambdaRequest) : GetAccessPointForObjectLambdaResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointForObjectLambdaRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointForObjectLambdaResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_for_object_lambda, ::AWS::S3Control::GetAccessPointForObjectLambdaRequest, ::AWS::S3Control::GetAccessPointForObjectLambdaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_for_object_lambda_request_parts(input : GetAccessPointForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointForObjectLambdaRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns the access point policy associated with the specified access
    # point.
    #
    # The following actions are related to `GetAccessPointPolicy`:
    #
    # - [PutAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointPolicy.html)
    # - [DeleteAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointPolicy.html)
    def get_access_point_policy(input : GetAccessPointPolicyRequest) : GetAccessPointPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_policy, ::AWS::S3Control::GetAccessPointPolicyRequest, ::AWS::S3Control::GetAccessPointPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_policy_request_parts(input : GetAccessPointPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns the resource policy for an Object Lambda Access Point.
    #
    # The following actions are related to
    # `GetAccessPointPolicyForObjectLambda`:
    #
    # - [DeleteAccessPointPolicyForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointPolicyForObjectLambda.html)
    # - [PutAccessPointPolicyForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointPolicyForObjectLambda.html)
    def get_access_point_policy_for_object_lambda(input : GetAccessPointPolicyForObjectLambdaRequest) : GetAccessPointPolicyForObjectLambdaResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyForObjectLambdaRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointPolicyForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointPolicyForObjectLambdaResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_policy_for_object_lambda, ::AWS::S3Control::GetAccessPointPolicyForObjectLambdaRequest, ::AWS::S3Control::GetAccessPointPolicyForObjectLambdaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_policy_for_object_lambda_request_parts(input : GetAccessPointPolicyForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyForObjectLambdaRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointPolicyForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Indicates whether the specified access point currently has a policy
    # that allows public access. For more information about public access
    # through access points, see [Managing Data Access with Amazon S3 access
    # points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points.html)
    # in the *Amazon S3 User Guide*.
    def get_access_point_policy_status(input : GetAccessPointPolicyStatusRequest) : GetAccessPointPolicyStatusResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyStatusRequest", "name"))), "/policyStatus"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointPolicyStatus", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointPolicyStatusResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_policy_status, ::AWS::S3Control::GetAccessPointPolicyStatusRequest, ::AWS::S3Control::GetAccessPointPolicyStatusResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_policy_status_request_parts(input : GetAccessPointPolicyStatusRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyStatusRequest", "name"))), "/policyStatus"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointPolicyStatus",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns the status of the resource policy associated with an Object
    # Lambda Access Point.
    def get_access_point_policy_status_for_object_lambda(input : GetAccessPointPolicyStatusForObjectLambdaRequest) : GetAccessPointPolicyStatusForObjectLambdaResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyStatusForObjectLambdaRequest", "name"))), "/policyStatus"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointPolicyStatusForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetAccessPointPolicyStatusForObjectLambdaResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_policy_status_for_object_lambda, ::AWS::S3Control::GetAccessPointPolicyStatusForObjectLambdaRequest, ::AWS::S3Control::GetAccessPointPolicyStatusForObjectLambdaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_policy_status_for_object_lambda_request_parts(input : GetAccessPointPolicyStatusForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointPolicyStatusForObjectLambdaRequest", "name"))), "/policyStatus"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointPolicyStatusForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns the access point scope for a directory bucket.
    #
    # To use this operation, you must have the permission to perform the
    # `s3express:GetAccessPointScope` action.
    #
    # For information about REST API errors, see [REST error
    # responses](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#RESTErrorResponses).
    def get_access_point_scope(input : GetAccessPointScopeRequest) : GetAccessPointScopeResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointScopeRequest", "name"))), "/scope"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccessPointScope", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true))
      body = response.body
      return GetAccessPointScopeResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_access_point_scope, ::AWS::S3Control::GetAccessPointScopeRequest, ::AWS::S3Control::GetAccessPointScopeResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_access_point_scope_request_parts(input : GetAccessPointScopeRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetAccessPointScopeRequest", "name"))), "/scope"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccessPointScope",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true),
        body: nil,
      )
    end

    # Gets an Amazon S3 on Outposts bucket. For more information, see [Using
    # Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # If you are using an identity other than the root user of the Amazon
    # Web Services account that owns the Outposts bucket, the calling
    # identity must have the `s3-outposts:GetBucket` permissions on the
    # specified Outposts bucket and belong to the Outposts bucket owner's
    # account in order to use this action. Only users from Outposts bucket
    # owner account with the right permissions can perform actions on an
    # Outposts bucket.
    #
    # If you don't have `s3-outposts:GetBucket` permissions or you're not
    # using an identity that belongs to the bucket owner's account, Amazon
    # S3 returns a `403 Access Denied` error.
    #
    # The following actions are related to `GetBucket` for Amazon S3 on
    # Outposts:
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucket.html#API_control_GetBucket_Examples)
    # section.
    #
    # - [PutObject](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutObject.html)
    # - [CreateBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateBucket.html)
    # - [DeleteBucket](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucket.html)
    def get_bucket(input : GetBucketRequest) : GetBucketResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketRequest", "bucket")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetBucket", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetBucketResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_bucket, ::AWS::S3Control::GetBucketRequest, ::AWS::S3Control::GetBucketResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_bucket_request_parts(input : GetBucketRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketRequest", "bucket")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetBucket",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action gets an Amazon S3 on Outposts bucket's lifecycle
    # configuration. To get an S3 bucket's lifecycle configuration, see
    # [GetBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetBucketLifecycleConfiguration.html)
    # in the *Amazon S3 API Reference*.
    #
    # Returns the lifecycle configuration information set on the Outposts
    # bucket. For more information, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # and for information about lifecycle configuration, see [Object
    # Lifecycle
    # Management](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lifecycle-mgmt.html)
    # in *Amazon S3 User Guide*.
    #
    # To use this action, you must have permission to perform the
    # `s3-outposts:GetLifecycleConfiguration` action. The Outposts bucket
    # owner has this permission, by default. The bucket owner can grant this
    # permission to others. For more information about permissions, see
    # [Permissions Related to Bucket Subresource
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-with-s3-actions.html#using-with-s3-actions-related-to-bucket-subresources)
    # and [Managing Access Permissions to Your Amazon S3
    # Resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-access-control.html).
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketLifecycleConfiguration.html#API_control_GetBucketLifecycleConfiguration_Examples)
    # section.
    #
    # `GetBucketLifecycleConfiguration` has the following special error:
    #
    # - Error code: `NoSuchLifecycleConfiguration` Description: The
    #   lifecycle configuration does not exist.
    # - HTTP Status Code: 404 Not Found
    # - SOAP Fault Code Prefix: Client
    #
    # The following actions are related to
    # `GetBucketLifecycleConfiguration`:
    #
    # - [PutBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketLifecycleConfiguration.html)
    # - [DeleteBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketLifecycleConfiguration.html)
    def get_bucket_lifecycle_configuration(input : GetBucketLifecycleConfigurationRequest) : GetBucketLifecycleConfigurationResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketLifecycleConfigurationRequest", "bucket"))), "/lifecycleconfiguration"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetBucketLifecycleConfiguration", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetBucketLifecycleConfigurationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_bucket_lifecycle_configuration, ::AWS::S3Control::GetBucketLifecycleConfigurationRequest, ::AWS::S3Control::GetBucketLifecycleConfigurationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_bucket_lifecycle_configuration_request_parts(input : GetBucketLifecycleConfigurationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketLifecycleConfigurationRequest", "bucket"))), "/lifecycleconfiguration"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetBucketLifecycleConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action gets a bucket policy for an Amazon S3 on Outposts bucket.
    # To get a policy for an S3 bucket, see
    # [GetBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetBucketPolicy.html)
    # in the *Amazon S3 API Reference*.
    #
    # Returns the policy of a specified Outposts bucket. For more
    # information, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # If you are using an identity other than the root user of the Amazon
    # Web Services account that owns the bucket, the calling identity must
    # have the `GetBucketPolicy` permissions on the specified bucket and
    # belong to the bucket owner's account in order to use this action.
    #
    # Only users from Outposts bucket owner account with the right
    # permissions can perform actions on an Outposts bucket. If you don't
    # have `s3-outposts:GetBucketPolicy` permissions or you're not using an
    # identity that belongs to the bucket owner's account, Amazon S3 returns
    # a `403 Access Denied` error.
    #
    # **Important:**
    #
    # As a security precaution, the root user of the Amazon Web Services
    # account that owns a bucket can always use this action, even if the
    # policy explicitly denies the root user the ability to perform this
    # action.
    #
    # For more information about bucket policies, see [Using Bucket Policies
    # and User
    # Policies](https://docs.aws.amazon.com/AmazonS3/latest/dev/using-iam-policies.html).
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketPolicy.html#API_control_GetBucketPolicy_Examples)
    # section.
    #
    # The following actions are related to `GetBucketPolicy`:
    #
    # - [GetObject](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetObject.html)
    # - [PutBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketPolicy.html)
    # - [DeleteBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketPolicy.html)
    def get_bucket_policy(input : GetBucketPolicyRequest) : GetBucketPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketPolicyRequest", "bucket"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetBucketPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetBucketPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_bucket_policy, ::AWS::S3Control::GetBucketPolicyRequest, ::AWS::S3Control::GetBucketPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_bucket_policy_request_parts(input : GetBucketPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketPolicyRequest", "bucket"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetBucketPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation gets an Amazon S3 on Outposts bucket's replication
    # configuration. To get an S3 bucket's replication configuration, see
    # [GetBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetBucketReplication.html)
    # in the *Amazon S3 API Reference*.
    #
    # Returns the replication configuration of an S3 on Outposts bucket. For
    # more information about S3 on Outposts, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*. For information about S3 replication on
    # Outposts configuration, see [Replicating objects for S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsReplication.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # It can take a while to propagate `PUT` or `DELETE` requests for a
    # replication configuration to all S3 on Outposts systems. Therefore,
    # the replication configuration that's returned by a `GET` request soon
    # after a `PUT` or `DELETE` request might return a more recent result
    # than what's on the Outpost. If an Outpost is offline, the delay in
    # updating the replication configuration on that Outpost can be
    # significant.
    #
    # This action requires permissions for the
    # `s3-outposts:GetReplicationConfiguration` action. The Outposts bucket
    # owner has this permission by default and can grant it to others. For
    # more information about permissions, see [Setting up IAM with S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsIAM.html)
    # and [Managing access to S3 on Outposts
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsBucketPolicy.html)
    # in the *Amazon S3 User Guide*.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketReplication.html#API_control_GetBucketReplication_Examples)
    # section.
    #
    # If you include the `Filter` element in a replication configuration,
    # you must also include the `DeleteMarkerReplication`, `Status`, and
    # `Priority` elements. The response also returns those elements.
    #
    # For information about S3 on Outposts replication failure reasons, see
    # [Replication failure
    # reasons](https://docs.aws.amazon.com/AmazonS3/latest/userguide/outposts-replication-eventbridge.html#outposts-replication-failure-codes)
    # in the *Amazon S3 User Guide*.
    #
    # The following operations are related to `GetBucketReplication`:
    #
    # - [PutBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketReplication.html)
    # - [DeleteBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketReplication.html)
    def get_bucket_replication(input : GetBucketReplicationRequest) : GetBucketReplicationResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketReplicationRequest", "bucket"))), "/replication"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetBucketReplication", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetBucketReplicationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_bucket_replication, ::AWS::S3Control::GetBucketReplicationRequest, ::AWS::S3Control::GetBucketReplicationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_bucket_replication_request_parts(input : GetBucketReplicationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketReplicationRequest", "bucket"))), "/replication"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetBucketReplication",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This action gets an Amazon S3 on Outposts bucket's tags. To get an S3
    # bucket tags, see
    # [GetBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetBucketTagging.html)
    # in the *Amazon S3 API Reference*.
    #
    # Returns the tag set associated with the Outposts bucket. For more
    # information, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # To use this action, you must have permission to perform the
    # `GetBucketTagging` action. By default, the bucket owner has this
    # permission and can grant this permission to others.
    #
    # `GetBucketTagging` has the following special error:
    #
    # - Error code: `NoSuchTagSetError` Description: There is no tag set
    #   associated with the bucket.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketTagging.html#API_control_GetBucketTagging_Examples)
    # section.
    #
    # The following actions are related to `GetBucketTagging`:
    #
    # - [PutBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketTagging.html)
    # - [DeleteBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketTagging.html)
    def get_bucket_tagging(input : GetBucketTaggingRequest) : GetBucketTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketTaggingRequest", "bucket"))), "/tagging"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetBucketTagging", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetBucketTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_bucket_tagging, ::AWS::S3Control::GetBucketTaggingRequest, ::AWS::S3Control::GetBucketTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_bucket_tagging_request_parts(input : GetBucketTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketTaggingRequest", "bucket"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetBucketTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation returns the versioning state for S3 on Outposts buckets
    # only. To return the versioning state for an S3 bucket, see
    # [GetBucketVersioning](https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetBucketVersioning.html)
    # in the *Amazon S3 API Reference*.
    #
    # Returns the versioning state for an S3 on Outposts bucket. With S3
    # Versioning, you can save multiple distinct copies of your objects and
    # recover from unintended user actions and application failures.
    #
    # If you've never set versioning on your bucket, it has no versioning
    # state. In that case, the `GetBucketVersioning` request does not return
    # a versioning state value.
    #
    # For more information about versioning, see
    # [Versioning](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html)
    # in the *Amazon S3 User Guide*.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketVersioning.html#API_control_GetBucketVersioning_Examples)
    # section.
    #
    # The following operations are related to `GetBucketVersioning` for S3
    # on Outposts.
    #
    # - [PutBucketVersioning](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketVersioning.html)
    # - [PutBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketLifecycleConfiguration.html)
    # - [GetBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketLifecycleConfiguration.html)
    def get_bucket_versioning(input : GetBucketVersioningRequest) : GetBucketVersioningResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketVersioningRequest", "bucket"))), "/versioning"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetBucketVersioning", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetBucketVersioningResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_bucket_versioning, ::AWS::S3Control::GetBucketVersioningRequest, ::AWS::S3Control::GetBucketVersioningResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_bucket_versioning_request_parts(input : GetBucketVersioningRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "GetBucketVersioningRequest", "bucket"))), "/versioning"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetBucketVersioning",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns a temporary access credential from S3 Access Grants to the
    # grantee or client application. The [temporary
    # credential](https://docs.aws.amazon.com/STS/latest/APIReference/API_Credentials.html)
    # is an Amazon Web Services STS token that grants them access to the S3
    # data. By default, S3 Access Grants searches for a matching grant in
    # the instance of the Amazon Web Services account ID in the request. To
    # also search instances shared with the caller through Amazon Web
    # Services Resource Access Manager (RAM), set the `InstanceScope`
    # parameter to `ALL`.
    #
    # S3 Access Grants considers every identity in a request when it matches
    # grants. It matches grants for the IAM role used for the session, the
    # directory user, and the user's groups. For users who sign in through
    # IAM federation, it also matches grants for the user's attributes. A
    # user's grants can use the user's name or IAM Identity Center ID, and
    # S3 Access Grants matches both. A group's grants can use the group's
    # display name or ID, and S3 Access Grants matches both. Group grants
    # and grants that use an IAM Identity Center ID match federated users
    # only when your IAM identity provider is configured for [group-based
    # access](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_tip_federation_configure_group_access.html).
    #
    # If more than one grant matches, S3 Access Grants returns credentials
    # for the grant whose location most closely matches the requested
    # target. If two grants match the target equally closely, a user grant
    # takes priority over a group grant. A group grant takes priority over
    # an attribute grant, and an attribute grant over an IAM grant.
    #
    # In some cases, S3 Access Grants looks up the user in IAM Identity
    # Center. This happens when your IAM identity provider is configured for
    # group-based access, or when your IAM Identity Center instance uses the
    # simplified experience. If S3 Access Grants can't find the user, it
    # denies the request. No grant applies, including grants for the IAM
    # role. Each user needs an IAM Identity Center username that matches
    # their subject.
    #
    # Permissions
    #
    # You must have the `s3:GetDataAccess` permission to use this operation.
    #
    # Additional Permissions
    #
    # The IAM role that S3 Access Grants assumes must have the following
    # permissions specified in the trust policy when registering the
    # location: `sts:AssumeRole`, for directory users or groups
    # `sts:SetContext`, and for IAM users or roles `sts:SetSourceIdentity`.
    def get_data_access(input : GetDataAccessRequest) : GetDataAccessResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/dataaccess"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetDataAccess", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true, response_contains_sensitive: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetDataAccessResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_data_access, ::AWS::S3Control::GetDataAccessRequest, ::AWS::S3Control::GetDataAccessResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_data_access_request_parts(input : GetDataAccessRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/dataaccess"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetDataAccess",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns the tags on an S3 Batch Operations job.
    #
    # Permissions
    #
    # To use the `GetJobTagging` operation, you must have permission to
    # perform the `s3:GetJobTagging` action. For more information, see
    # [Controlling access and labeling jobs using
    # tags](https://docs.aws.amazon.com/AmazonS3/latest/dev/batch-ops-managing-jobs.html#batch-ops-job-tags)
    # in the *Amazon S3 User Guide*.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [PutJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutJobTagging.html)
    # - [DeleteJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteJobTagging.html)
    def get_job_tagging(input : GetJobTaggingRequest) : GetJobTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "GetJobTaggingRequest", "job_id"))), "/tagging"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetJobTagging", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetJobTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "NotFoundException"        then raise NotFoundException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_job_tagging, ::AWS::S3Control::GetJobTaggingRequest, ::AWS::S3Control::GetJobTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_job_tagging_request_parts(input : GetJobTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "GetJobTaggingRequest", "job_id"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetJobTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns configuration information about the specified Multi-Region
    # Access Point.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to `GetMultiRegionAccessPoint`:
    #
    # - [CreateMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateMultiRegionAccessPoint.html)
    # - [DeleteMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteMultiRegionAccessPoint.html)
    # - [DescribeMultiRegionAccessPointOperation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeMultiRegionAccessPointOperation.html)
    # - [ListMultiRegionAccessPoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListMultiRegionAccessPoints.html)
    def get_multi_region_access_point(input : GetMultiRegionAccessPointRequest) : GetMultiRegionAccessPointResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetMultiRegionAccessPointRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetMultiRegionAccessPoint", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetMultiRegionAccessPointResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_multi_region_access_point, ::AWS::S3Control::GetMultiRegionAccessPointRequest, ::AWS::S3Control::GetMultiRegionAccessPointResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_multi_region_access_point_request_parts(input : GetMultiRegionAccessPointRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetMultiRegionAccessPointRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetMultiRegionAccessPoint",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns the access control policy of the specified Multi-Region Access
    # Point.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to
    # `GetMultiRegionAccessPointPolicy`:
    #
    # - [GetMultiRegionAccessPointPolicyStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPointPolicyStatus.html)
    # - [PutMultiRegionAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutMultiRegionAccessPointPolicy.html)
    def get_multi_region_access_point_policy(input : GetMultiRegionAccessPointPolicyRequest) : GetMultiRegionAccessPointPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetMultiRegionAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetMultiRegionAccessPointPolicy", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetMultiRegionAccessPointPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_multi_region_access_point_policy, ::AWS::S3Control::GetMultiRegionAccessPointPolicyRequest, ::AWS::S3Control::GetMultiRegionAccessPointPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_multi_region_access_point_policy_request_parts(input : GetMultiRegionAccessPointPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetMultiRegionAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetMultiRegionAccessPointPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Indicates whether the specified Multi-Region Access Point has an
    # access control policy that allows public access.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to
    # `GetMultiRegionAccessPointPolicyStatus`:
    #
    # - [GetMultiRegionAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPointPolicy.html)
    # - [PutMultiRegionAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutMultiRegionAccessPointPolicy.html)
    def get_multi_region_access_point_policy_status(input : GetMultiRegionAccessPointPolicyStatusRequest) : GetMultiRegionAccessPointPolicyStatusResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetMultiRegionAccessPointPolicyStatusRequest", "name"))), "/policystatus"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetMultiRegionAccessPointPolicyStatus", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetMultiRegionAccessPointPolicyStatusResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_multi_region_access_point_policy_status, ::AWS::S3Control::GetMultiRegionAccessPointPolicyStatusRequest, ::AWS::S3Control::GetMultiRegionAccessPointPolicyStatusResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_multi_region_access_point_policy_status_request_parts(input : GetMultiRegionAccessPointPolicyStatusRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetMultiRegionAccessPointPolicyStatusRequest", "name"))), "/policystatus"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetMultiRegionAccessPointPolicyStatus",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns the routing configuration for a Multi-Region Access Point,
    # indicating which Regions are active or passive.
    #
    # To obtain routing control changes and failover requests, use the
    # Amazon S3 failover control infrastructure endpoints in these five
    # Amazon Web Services Regions:
    #
    # - `us-east-1`
    # - `us-west-2`
    # - `ap-southeast-2`
    # - `ap-northeast-1`
    # - `eu-west-1`
    def get_multi_region_access_point_routes(input : GetMultiRegionAccessPointRoutesRequest) : GetMultiRegionAccessPointRoutesResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.mrap, "GetMultiRegionAccessPointRoutesRequest", "mrap"))), "/routes"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetMultiRegionAccessPointRoutes", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetMultiRegionAccessPointRoutesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_multi_region_access_point_routes, ::AWS::S3Control::GetMultiRegionAccessPointRoutesRequest, ::AWS::S3Control::GetMultiRegionAccessPointRoutesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_multi_region_access_point_routes_request_parts(input : GetMultiRegionAccessPointRoutesRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.mrap, "GetMultiRegionAccessPointRoutesRequest", "mrap"))), "/routes"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetMultiRegionAccessPointRoutes",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Retrieves the `PublicAccessBlock` configuration for an Amazon Web
    # Services account. This operation returns the effective account-level
    # configuration, which may inherit from organization-level policies. For
    # more information, see [Using Amazon S3 block public
    # access](https://docs.aws.amazon.com/AmazonS3/latest/dev/access-control-block-public-access.html).
    #
    # Related actions include:
    #
    # - [DeletePublicAccessBlock](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeletePublicAccessBlock.html)
    # - [PutPublicAccessBlock](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutPublicAccessBlock.html)
    def get_public_access_block(input : GetPublicAccessBlockRequest) : GetPublicAccessBlockResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/configuration/publicAccessBlock"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetPublicAccessBlock", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetPublicAccessBlockResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "NoSuchPublicAccessBlockConfiguration" then raise NoSuchPublicAccessBlockConfiguration.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_public_access_block, ::AWS::S3Control::GetPublicAccessBlockRequest, ::AWS::S3Control::GetPublicAccessBlockResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_public_access_block_request_parts(input : GetPublicAccessBlockRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/configuration/publicAccessBlock"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetPublicAccessBlock",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Gets the Amazon S3 Storage Lens configuration. For more information,
    # see [Assessing your storage activity and usage with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*. For a complete list of S3 Storage Lens
    # metrics, see [S3 Storage Lens metrics
    # glossary](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_metrics_glossary.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:GetStorageLensConfiguration` action. For more information, see
    # [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def get_storage_lens_configuration(input : GetStorageLensConfigurationRequest) : GetStorageLensConfigurationResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "GetStorageLensConfigurationRequest", "config_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetStorageLensConfiguration", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetStorageLensConfigurationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_storage_lens_configuration, ::AWS::S3Control::GetStorageLensConfigurationRequest, ::AWS::S3Control::GetStorageLensConfigurationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_storage_lens_configuration_request_parts(input : GetStorageLensConfigurationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "GetStorageLensConfigurationRequest", "config_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetStorageLensConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Gets the tags of Amazon S3 Storage Lens configuration. For more
    # information about S3 Storage Lens, see [Assessing your storage
    # activity and usage with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:GetStorageLensConfigurationTagging` action. For more information,
    # see [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def get_storage_lens_configuration_tagging(input : GetStorageLensConfigurationTaggingRequest) : GetStorageLensConfigurationTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "GetStorageLensConfigurationTaggingRequest", "config_id"))), "/tagging"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetStorageLensConfigurationTagging", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetStorageLensConfigurationTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_storage_lens_configuration_tagging, ::AWS::S3Control::GetStorageLensConfigurationTaggingRequest, ::AWS::S3Control::GetStorageLensConfigurationTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_storage_lens_configuration_tagging_request_parts(input : GetStorageLensConfigurationTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "GetStorageLensConfigurationTaggingRequest", "config_id"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetStorageLensConfigurationTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Retrieves the Storage Lens group configuration details.
    #
    # To use this operation, you must have the permission to perform the
    # `s3:GetStorageLensGroup` action. For more information about the
    # required Storage Lens Groups permissions, see [Setting account
    # permissions to use S3 Storage Lens
    # groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_iam_permissions.html#storage_lens_groups_permissions).
    #
    # For information about Storage Lens groups errors, see [List of Amazon
    # S3 Storage Lens error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3LensErrorCodeList).
    def get_storage_lens_group(input : GetStorageLensGroupRequest) : GetStorageLensGroupResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelensgroup/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetStorageLensGroupRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetStorageLensGroup", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return GetStorageLensGroupResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_storage_lens_group, ::AWS::S3Control::GetStorageLensGroupRequest, ::AWS::S3Control::GetStorageLensGroupResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_storage_lens_group_request_parts(input : GetStorageLensGroupRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelensgroup/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "GetStorageLensGroupRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetStorageLensGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns the list of access grants in your S3 Access Grants instance.
    #
    # Permissions
    #
    # You must have the `s3:ListAccessGrants` permission to use this
    # operation.
    def list_access_grants(input : ListAccessGrantsRequest) : ListAccessGrantsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/grants"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAccessGrants", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListAccessGrantsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_access_grants, ::AWS::S3Control::ListAccessGrantsRequest, ::AWS::S3Control::ListAccessGrantsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_access_grants_request_parts(input : ListAccessGrantsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/grants"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAccessGrants",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns a list of S3 Access Grants instances. An S3 Access Grants
    # instance serves as a logical grouping for your individual access
    # grants. You can only have one S3 Access Grants instance per Region per
    # account.
    #
    # Permissions
    #
    # You must have the `s3:ListAccessGrantsInstances` permission to use
    # this operation.
    def list_access_grants_instances(input : ListAccessGrantsInstancesRequest) : ListAccessGrantsInstancesResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstances"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAccessGrantsInstances", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListAccessGrantsInstancesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_access_grants_instances, ::AWS::S3Control::ListAccessGrantsInstancesRequest, ::AWS::S3Control::ListAccessGrantsInstancesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_access_grants_instances_request_parts(input : ListAccessGrantsInstancesRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstances"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAccessGrantsInstances",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns a list of the locations registered in your S3 Access Grants
    # instance.
    #
    # Permissions
    #
    # You must have the `s3:ListAccessGrantsLocations` permission to use
    # this operation.
    def list_access_grants_locations(input : ListAccessGrantsLocationsRequest) : ListAccessGrantsLocationsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/locations"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAccessGrantsLocations", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListAccessGrantsLocationsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_access_grants_locations, ::AWS::S3Control::ListAccessGrantsLocationsRequest, ::AWS::S3Control::ListAccessGrantsLocationsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_access_grants_locations_request_parts(input : ListAccessGrantsLocationsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/locations"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAccessGrantsLocations",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns a list of the access points. You can retrieve up to 1,000
    # access points per call. If the call returns more than 1,000 access
    # points (or the number specified in `maxResults`, whichever is less),
    # the response will include a continuation token that you can use to
    # list the additional access points.
    #
    # Returns only access points attached to S3 buckets by default. To
    # return all access points specify `DataSourceType` as `ALL`.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPoint.html#API_control_GetAccessPoint_Examples)
    # section.
    #
    # The following actions are related to `ListAccessPoints`:
    #
    # - [CreateAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPoint.html)
    # - [DeleteAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPoint.html)
    # - [GetAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPoint.html)
    def list_access_points(input : ListAccessPointsRequest) : ListAccessPointsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accesspoint"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAccessPoints", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListAccessPointsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_access_points, ::AWS::S3Control::ListAccessPointsRequest, ::AWS::S3Control::ListAccessPointsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_access_points_request_parts(input : ListAccessPointsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accesspoint"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAccessPoints",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Returns a list of the access points that are owned by the Amazon Web
    # Services account and that are associated with the specified directory
    # bucket.
    #
    # To list access points for general purpose buckets, see
    # [ListAccesspoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListAccessPoints.html).
    #
    # To use this operation, you must have the permission to perform the
    # `s3express:ListAccessPointsForDirectoryBuckets` action.
    #
    # For information about REST API errors, see [REST error
    # responses](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#RESTErrorResponses).
    def list_access_points_for_directory_buckets(input : ListAccessPointsForDirectoryBucketsRequest) : ListAccessPointsForDirectoryBucketsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accesspointfordirectory"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAccessPointsForDirectoryBuckets", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true))
      body = response.body
      return ListAccessPointsForDirectoryBucketsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_access_points_for_directory_buckets, ::AWS::S3Control::ListAccessPointsForDirectoryBucketsRequest, ::AWS::S3Control::ListAccessPointsForDirectoryBucketsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_access_points_for_directory_buckets_request_parts(input : ListAccessPointsForDirectoryBucketsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accesspointfordirectory"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAccessPointsForDirectoryBuckets",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns some or all (up to 1,000) access points associated with the
    # Object Lambda Access Point per call. If there are more access points
    # than what can be returned in one call, the response will include a
    # continuation token that you can use to list the additional access
    # points.
    #
    # The following actions are related to
    # `ListAccessPointsForObjectLambda`:
    #
    # - [CreateAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateAccessPointForObjectLambda.html)
    # - [DeleteAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointForObjectLambda.html)
    # - [GetAccessPointForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointForObjectLambda.html)
    def list_access_points_for_object_lambda(input : ListAccessPointsForObjectLambdaRequest) : ListAccessPointsForObjectLambdaResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accesspointforobjectlambda"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListAccessPointsForObjectLambda", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListAccessPointsForObjectLambdaResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_access_points_for_object_lambda, ::AWS::S3Control::ListAccessPointsForObjectLambdaRequest, ::AWS::S3Control::ListAccessPointsForObjectLambdaResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_access_points_for_object_lambda_request_parts(input : ListAccessPointsForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accesspointforobjectlambda"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListAccessPointsForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Use this API to list the access grants that grant the caller access to
    # Amazon S3 data through S3 Access Grants. The caller (grantee) can be
    # an Identity and Access Management (IAM) identity or a corporate
    # directory identity from IAM Identity Center or IAM federation. You
    # must pass the Amazon Web Services account of the S3 data owner
    # (grantor) in the request. By default, S3 Access Grants returns grants
    # from the instance of the Amazon Web Services account ID in the
    # request. To return grants from all instances shared with the caller's
    # account through Amazon Web Services Resource Access Manager (RAM), set
    # the `InstanceScope` parameter to `ALL`. You can, optionally, narrow
    # the results by `GrantScope`, using a fragment of the data's S3 path,
    # and S3 Access Grants will return only the grants with a path that
    # contains the path fragment. You can also pass the
    # `AllowedByApplication` filter in the request, which returns only the
    # grants authorized for applications, whether the application is the
    # caller's Identity Center application or any other application (`ALL`).
    # For more information, see [List the caller's access
    # grants](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-grants-list-grants.html)
    # in the *Amazon S3 User Guide*.
    #
    # For a corporate user, the results include grants for the IAM role, the
    # user, and the user's groups. For users who sign in through IAM
    # federation, they also include grants for the user's attributes. S3
    # Access Grants denies the request if it can't find the user in IAM
    # Identity Center. This applies when your IAM identity provider is
    # configured for [group-based
    # access](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_tip_federation_configure_group_access.html),
    # or when your IAM Identity Center instance uses the simplified
    # experience.
    #
    # Some sessions come from IAM federation or from an IAM Identity Center
    # instance that uses the simplified experience for trusted identity
    # propagation. The results for these sessions don't include grants with
    # an application ARN, because those grants don't match them. For these
    # sessions, the `AllowedByApplication` filter doesn't change the
    # results.
    #
    # Permissions
    #
    # You must have the `s3:ListCallerAccessGrants` permission to use this
    # operation.
    def list_caller_access_grants(input : ListCallerAccessGrantsRequest) : ListCallerAccessGrantsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/caller/grants"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListCallerAccessGrants", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListCallerAccessGrantsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_caller_access_grants, ::AWS::S3Control::ListCallerAccessGrantsRequest, ::AWS::S3Control::ListCallerAccessGrantsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_caller_access_grants_request_parts(input : ListCallerAccessGrantsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/caller/grants"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListCallerAccessGrants",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Lists current S3 Batch Operations jobs as well as the jobs that have
    # ended within the last 90 days for the Amazon Web Services account
    # making the request. For more information, see [S3 Batch
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/batch-ops.html)
    # in the *Amazon S3 User Guide*.
    #
    # Permissions
    #
    # To use the `ListJobs` operation, you must have permission to perform
    # the `s3:ListJobs` action.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [DescribeJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeJob.html)
    # - [UpdateJobPriority](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobPriority.html)
    # - [UpdateJobStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobStatus.html)
    def list_jobs(input : ListJobsRequest) : ListJobsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/jobs"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListJobs", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListJobsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InternalServiceException"  then raise InternalServiceException.from_response(response, body)
      when "InvalidNextTokenException" then raise InvalidNextTokenException.from_response(response, body)
      when "InvalidRequestException"   then raise InvalidRequestException.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_jobs, ::AWS::S3Control::ListJobsRequest, ::AWS::S3Control::ListJobsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_jobs_request_parts(input : ListJobsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/jobs"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListJobs",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns a list of the Multi-Region Access Points currently associated
    # with the specified Amazon Web Services account. Each call can return
    # up to 100 Multi-Region Access Points, the maximum number of
    # Multi-Region Access Points that can be associated with a single
    # account.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to `ListMultiRegionAccessPoint`:
    #
    # - [CreateMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateMultiRegionAccessPoint.html)
    # - [DeleteMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteMultiRegionAccessPoint.html)
    # - [DescribeMultiRegionAccessPointOperation](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeMultiRegionAccessPointOperation.html)
    # - [GetMultiRegionAccessPoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPoint.html)
    def list_multi_region_access_points(input : ListMultiRegionAccessPointsRequest) : ListMultiRegionAccessPointsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/mrap/instances"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListMultiRegionAccessPoints", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListMultiRegionAccessPointsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_multi_region_access_points, ::AWS::S3Control::ListMultiRegionAccessPointsRequest, ::AWS::S3Control::ListMultiRegionAccessPointsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_multi_region_access_points_request_parts(input : ListMultiRegionAccessPointsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/mrap/instances"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListMultiRegionAccessPoints",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Returns a list of all Outposts buckets in an Outpost that are owned by
    # the authenticated sender of the request. For more information, see
    # [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # For an example of the request syntax for Amazon S3 on Outposts that
    # uses the S3 on Outposts endpoint hostname prefix and
    # `x-amz-outpost-id` in your request, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListRegionalBuckets.html#API_control_ListRegionalBuckets_Examples)
    # section.
    def list_regional_buckets(input : ListRegionalBucketsRequest) : ListRegionalBucketsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/bucket"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListRegionalBuckets", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListRegionalBucketsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_regional_buckets, ::AWS::S3Control::ListRegionalBucketsRequest, ::AWS::S3Control::ListRegionalBucketsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_regional_buckets_request_parts(input : ListRegionalBucketsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/bucket"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListRegionalBuckets",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Gets a list of Amazon S3 Storage Lens configurations. For more
    # information about S3 Storage Lens, see [Assessing your storage
    # activity and usage with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:ListStorageLensConfigurations` action. For more information, see
    # [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def list_storage_lens_configurations(input : ListStorageLensConfigurationsRequest) : ListStorageLensConfigurationsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/storagelens"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListStorageLensConfigurations", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListStorageLensConfigurationsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_storage_lens_configurations, ::AWS::S3Control::ListStorageLensConfigurationsRequest, ::AWS::S3Control::ListStorageLensConfigurationsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_storage_lens_configurations_request_parts(input : ListStorageLensConfigurationsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/storagelens"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListStorageLensConfigurations",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Lists all the Storage Lens groups in the specified home Region.
    #
    # To use this operation, you must have the permission to perform the
    # `s3:ListStorageLensGroups` action. For more information about the
    # required Storage Lens Groups permissions, see [Setting account
    # permissions to use S3 Storage Lens
    # groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_iam_permissions.html#storage_lens_groups_permissions).
    #
    # For information about Storage Lens groups errors, see [List of Amazon
    # S3 Storage Lens error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3LensErrorCodeList).
    def list_storage_lens_groups(input : ListStorageLensGroupsRequest) : ListStorageLensGroupsResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/storagelensgroup"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListStorageLensGroups", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListStorageLensGroupsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_storage_lens_groups, ::AWS::S3Control::ListStorageLensGroupsRequest, ::AWS::S3Control::ListStorageLensGroupsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_storage_lens_groups_request_parts(input : ListStorageLensGroupsRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/storagelensgroup"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListStorageLensGroups",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # This operation allows you to list all of the tags for a specified
    # resource. Each tag is a label consisting of a key and value. Tags can
    # help you organize, track costs for, and control access to resources.
    #
    # **Note:**
    #
    # This operation is only supported for the following Amazon S3
    # resources:
    #
    # - [General purpose
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/buckets-tagging.html)
    # - [Access Points for directory
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-db-tagging.html)
    # - [Access Points for general purpose
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-tagging.html)
    # - [Directory
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/directory-buckets-tagging.html)
    # - [S3 Storage Lens
    #   groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-lens-groups.html)
    # - [S3 Access Grants instances, registered locations, and
    #   grants](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-grants-tagging.html).
    #
    # Permissions
    #
    # For general purpose buckets, access points for general purpose
    # buckets, Storage Lens groups, and S3 Access Grants, you must have the
    # `s3:ListTagsForResource` permission to use this operation.
    #
    # Directory bucket permissions
    #
    # For directory buckets, you must have the
    # `s3express:ListTagsForResource` permission to use this operation. For
    # more information about directory buckets policies and permissions, see
    # [Identity and Access Management (IAM) for S3 Express One
    # Zone](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-express-permissions.html)
    # in the *Amazon S3 User Guide*.
    #
    # HTTP Host header syntax
    #
    # **Directory buckets** - The HTTP Host header syntax is
    # `s3express-control.region.amazonaws.com`.
    #
    # For information about S3 Tagging errors, see [List of Amazon S3
    # Tagging error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3TaggingErrorCodeList).
    def list_tags_for_resource(input : ListTagsForResourceRequest) : ListTagsForResourceResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/tags/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "ListTagsForResourceRequest", "resource_arn")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTagsForResource", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return ListTagsForResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:list_tags_for_resource, ::AWS::S3Control::ListTagsForResourceRequest, ::AWS::S3Control::ListTagsForResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_tags_for_resource_request_parts(input : ListTagsForResourceRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/tags/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "ListTagsForResourceRequest", "resource_arn")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTagsForResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Updates the resource policy of the S3 Access Grants instance.
    #
    # Permissions
    #
    # You must have the `s3:PutAccessGrantsInstanceResourcePolicy`
    # permission to use this operation.
    def put_access_grants_instance_resource_policy(input : PutAccessGrantsInstanceResourcePolicyRequest) : PutAccessGrantsInstanceResourcePolicyResponse
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/resourcepolicy"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutAccessGrantsInstanceResourcePolicy", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return PutAccessGrantsInstanceResourcePolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_access_grants_instance_resource_policy, ::AWS::S3Control::PutAccessGrantsInstanceResourcePolicyRequest, ::AWS::S3Control::PutAccessGrantsInstanceResourcePolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_access_grants_instance_resource_policy_request_parts(input : PutAccessGrantsInstanceResourcePolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/accessgrantsinstance/resourcepolicy"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutAccessGrantsInstanceResourcePolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Replaces configuration for an Object Lambda Access Point.
    #
    # The following actions are related to
    # `PutAccessPointConfigurationForObjectLambda`:
    #
    # - [GetAccessPointConfigurationForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointConfigurationForObjectLambda.html)
    def put_access_point_configuration_for_object_lambda(input : PutAccessPointConfigurationForObjectLambdaRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointConfigurationForObjectLambdaRequest", "name"))), "/configuration"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutAccessPointConfigurationForObjectLambda", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_access_point_configuration_for_object_lambda, ::AWS::S3Control::PutAccessPointConfigurationForObjectLambdaRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_access_point_configuration_for_object_lambda_request_parts(input : PutAccessPointConfigurationForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointConfigurationForObjectLambdaRequest", "name"))), "/configuration"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutAccessPointConfigurationForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Associates an access policy with the specified access point. Each
    # access point can have only one policy, so a request made to this API
    # replaces any existing policy associated with the specified access
    # point.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutAccessPointPolicy.html#API_control_PutAccessPointPolicy_Examples)
    # section.
    #
    # The following actions are related to `PutAccessPointPolicy`:
    #
    # - [GetAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointPolicy.html)
    # - [DeleteAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointPolicy.html)
    def put_access_point_policy(input : PutAccessPointPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutAccessPointPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_access_point_policy, ::AWS::S3Control::PutAccessPointPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_access_point_policy_request_parts(input : PutAccessPointPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointPolicyRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutAccessPointPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Creates or replaces resource policy for an Object Lambda Access Point.
    # For an example policy, see [Creating Object Lambda Access
    # Points](https://docs.aws.amazon.com/AmazonS3/latest/userguide/olap-create.html#olap-create-cli)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to
    # `PutAccessPointPolicyForObjectLambda`:
    #
    # - [DeleteAccessPointPolicyForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteAccessPointPolicyForObjectLambda.html)
    # - [GetAccessPointPolicyForObjectLambda](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetAccessPointPolicyForObjectLambda.html)
    def put_access_point_policy_for_object_lambda(input : PutAccessPointPolicyForObjectLambdaRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointPolicyForObjectLambdaRequest", "name"))), "/policy"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutAccessPointPolicyForObjectLambda", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_access_point_policy_for_object_lambda, ::AWS::S3Control::PutAccessPointPolicyForObjectLambdaRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_access_point_policy_for_object_lambda_request_parts(input : PutAccessPointPolicyForObjectLambdaRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspointforobjectlambda/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointPolicyForObjectLambdaRequest", "name"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutAccessPointPolicyForObjectLambda",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates or replaces the access point scope for a directory bucket. You
    # can use the access point scope to restrict access to specific
    # prefixes, API operations, or a combination of both.
    #
    # **Note:**
    #
    # You can specify any amount of prefixes, but the total length of
    # characters of all prefixes must be less than 256 bytes in size.
    #
    # To use this operation, you must have the permission to perform the
    # `s3express:PutAccessPointScope` action.
    #
    # For information about REST API errors, see [REST error
    # responses](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#RESTErrorResponses).
    def put_access_point_scope(input : PutAccessPointScopeRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointScopeRequest", "name"))), "/scope"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutAccessPointScope", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_access_point_scope, ::AWS::S3Control::PutAccessPointScopeRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_access_point_scope_request_parts(input : PutAccessPointScopeRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accesspoint/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "PutAccessPointScopeRequest", "name"))), "/scope"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutAccessPointScope",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true, use_s3_express_control_endpoint: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This action puts a lifecycle configuration to an Amazon S3 on Outposts
    # bucket. To put a lifecycle configuration to an S3 bucket, see
    # [PutBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutBucketLifecycleConfiguration.html)
    # in the *Amazon S3 API Reference*.
    #
    # Creates a new lifecycle configuration for the S3 on Outposts bucket or
    # replaces an existing lifecycle configuration. Outposts buckets only
    # support lifecycle configurations that delete/expire objects after a
    # certain period of time and abort incomplete multipart uploads.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketLifecycleConfiguration.html#API_control_PutBucketLifecycleConfiguration_Examples)
    # section.
    #
    # The following actions are related to
    # `PutBucketLifecycleConfiguration`:
    #
    # - [GetBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketLifecycleConfiguration.html)
    # - [DeleteBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketLifecycleConfiguration.html)
    def put_bucket_lifecycle_configuration(input : PutBucketLifecycleConfigurationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketLifecycleConfigurationRequest", "bucket"))), "/lifecycleconfiguration"}.join("")
      headers = input.make_headers
      body = input.lifecycle_configuration.try(&.make_xml_body("LifecycleConfiguration")) || ""
      response = exec("PUT", path, "PutBucketLifecycleConfiguration", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_bucket_lifecycle_configuration, ::AWS::S3Control::PutBucketLifecycleConfigurationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_bucket_lifecycle_configuration_request_parts(input : PutBucketLifecycleConfigurationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketLifecycleConfigurationRequest", "bucket"))), "/lifecycleconfiguration"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutBucketLifecycleConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.lifecycle_configuration.try(&.make_xml_body("LifecycleConfiguration")) || "",
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This action puts a bucket policy to an Amazon S3 on Outposts bucket.
    # To put a policy on an S3 bucket, see
    # [PutBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutBucketPolicy.html)
    # in the *Amazon S3 API Reference*.
    #
    # Applies an Amazon S3 bucket policy to an Outposts bucket. For more
    # information, see [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # If you are using an identity other than the root user of the Amazon
    # Web Services account that owns the Outposts bucket, the calling
    # identity must have the `PutBucketPolicy` permissions on the specified
    # Outposts bucket and belong to the bucket owner's account in order to
    # use this action.
    #
    # If you don't have `PutBucketPolicy` permissions, Amazon S3 returns a
    # `403 Access Denied` error. If you have the correct permissions, but
    # you're not using an identity that belongs to the bucket owner's
    # account, Amazon S3 returns a `405 Method Not Allowed` error.
    #
    # **Important:**
    #
    # As a security precaution, the root user of the Amazon Web Services
    # account that owns a bucket can always use this action, even if the
    # policy explicitly denies the root user the ability to perform this
    # action.
    #
    # For more information about bucket policies, see [Using Bucket Policies
    # and User
    # Policies](https://docs.aws.amazon.com/AmazonS3/latest/dev/using-iam-policies.html).
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketPolicy.html#API_control_PutBucketPolicy_Examples)
    # section.
    #
    # The following actions are related to `PutBucketPolicy`:
    #
    # - [GetBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketPolicy.html)
    # - [DeleteBucketPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketPolicy.html)
    def put_bucket_policy(input : PutBucketPolicyRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketPolicyRequest", "bucket"))), "/policy"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutBucketPolicy", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_bucket_policy, ::AWS::S3Control::PutBucketPolicyRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_bucket_policy_request_parts(input : PutBucketPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketPolicyRequest", "bucket"))), "/policy"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutBucketPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This action creates an Amazon S3 on Outposts bucket's replication
    # configuration. To create an S3 bucket's replication configuration, see
    # [PutBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutBucketReplication.html)
    # in the *Amazon S3 API Reference*.
    #
    # Creates a replication configuration or replaces an existing one. For
    # information about S3 replication on Outposts configuration, see
    # [Replicating objects for S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsReplication.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # It can take a while to propagate `PUT` or `DELETE` requests for a
    # replication configuration to all S3 on Outposts systems. Therefore,
    # the replication configuration that's returned by a `GET` request soon
    # after a `PUT` or `DELETE` request might return a more recent result
    # than what's on the Outpost. If an Outpost is offline, the delay in
    # updating the replication configuration on that Outpost can be
    # significant.
    #
    # Specify the replication configuration in the request body. In the
    # replication configuration, you provide the following information:
    #
    # - The name of the destination bucket or buckets where you want S3 on
    #   Outposts to replicate objects
    # - The Identity and Access Management (IAM) role that S3 on Outposts
    #   can assume to replicate objects on your behalf
    # - Other relevant information, such as replication rules
    #
    # A replication configuration must include at least one rule and can
    # contain a maximum of 100. Each rule identifies a subset of objects to
    # replicate by filtering the objects in the source Outposts bucket. To
    # choose additional subsets of objects to replicate, add a rule for each
    # subset.
    #
    # To specify a subset of the objects in the source Outposts bucket to
    # apply a replication rule to, add the `Filter` element as a child of
    # the `Rule` element. You can filter objects based on an object key
    # prefix, one or more object tags, or both. When you add the `Filter`
    # element in the configuration, you must also add the following
    # elements: `DeleteMarkerReplication`, `Status`, and `Priority`.
    #
    # Using `PutBucketReplication` on Outposts requires that both the source
    # and destination buckets must have versioning enabled. For information
    # about enabling versioning on a bucket, see [Managing S3 Versioning for
    # your S3 on Outposts
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsManagingVersioning.html).
    #
    # For information about S3 on Outposts replication failure reasons, see
    # [Replication failure
    # reasons](https://docs.aws.amazon.com/AmazonS3/latest/userguide/outposts-replication-eventbridge.html#outposts-replication-failure-codes)
    # in the *Amazon S3 User Guide*.
    #
    # **Handling Replication of Encrypted Objects**
    #
    # Outposts buckets are encrypted at all times. All the objects in the
    # source Outposts bucket are encrypted and can be replicated. Also, all
    # the replicas in the destination Outposts bucket are encrypted with the
    # same encryption key as the objects in the source Outposts bucket.
    #
    # **Permissions**
    #
    # To create a `PutBucketReplication` request, you must have
    # `s3-outposts:PutReplicationConfiguration` permissions for the bucket.
    # The Outposts bucket owner has this permission by default and can grant
    # it to others. For more information about permissions, see [Setting up
    # IAM with S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsIAM.html)
    # and [Managing access to S3 on Outposts
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsBucketPolicy.html).
    #
    # **Note:**
    #
    # To perform this operation, the user or role must also have the
    # `iam:CreateRole` and `iam:PassRole` permissions. For more information,
    # see [Granting a user permissions to pass a role to an Amazon Web
    # Services
    # service](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html).
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketReplication.html#API_control_PutBucketReplication_Examples)
    # section.
    #
    # The following operations are related to `PutBucketReplication`:
    #
    # - [GetBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketReplication.html)
    # - [DeleteBucketReplication](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketReplication.html)
    def put_bucket_replication(input : PutBucketReplicationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketReplicationRequest", "bucket"))), "/replication"}.join("")
      headers = input.make_headers
      body = input.replication_configuration.try(&.make_xml_body("ReplicationConfiguration")) || ""
      response = exec("PUT", path, "PutBucketReplication", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_bucket_replication, ::AWS::S3Control::PutBucketReplicationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_bucket_replication_request_parts(input : PutBucketReplicationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketReplicationRequest", "bucket"))), "/replication"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutBucketReplication",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.replication_configuration.try(&.make_xml_body("ReplicationConfiguration")) || "",
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This action puts tags on an Amazon S3 on Outposts bucket. To put tags
    # on an S3 bucket, see
    # [PutBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutBucketTagging.html)
    # in the *Amazon S3 API Reference*.
    #
    # Sets the tags for an S3 on Outposts bucket. For more information, see
    # [Using Amazon S3 on
    # Outposts](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3onOutposts.html)
    # in the *Amazon S3 User Guide*.
    #
    # Use tags to organize your Amazon Web Services bill to reflect your own
    # cost structure. To do this, sign up to get your Amazon Web Services
    # account bill with tag key values included. Then, to see the cost of
    # combined resources, organize your billing information according to
    # resources with the same tag key values. For example, you can tag
    # several resources with a specific application name, and then organize
    # your billing information to see the total cost of that application
    # across several services. For more information, see [Cost allocation
    # and
    # tagging](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html).
    #
    # **Note:**
    #
    # Within a bucket, if you add a tag that has the same key as an existing
    # tag, the new value overwrites the old value. For more information, see
    # [Using cost allocation in Amazon S3 bucket
    # tags](https://docs.aws.amazon.com/AmazonS3/latest/userguide/CostAllocTagging.html).
    #
    # To use this action, you must have permissions to perform the
    # `s3-outposts:PutBucketTagging` action. The Outposts bucket owner has
    # this permission by default and can grant this permission to others.
    # For more information about permissions, see [Permissions Related to
    # Bucket Subresource
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-with-s3-actions.html#using-with-s3-actions-related-to-bucket-subresources)
    # and [Managing access permissions to your Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-access-control.html).
    #
    # `PutBucketTagging` has the following special errors:
    #
    # - Error code: `InvalidTagError` Description: The tag provided was not
    #   a valid tag. This error can occur if the tag did not pass input
    #   validation. For information about tag restrictions, see
    #   [User-Defined Tag
    #   Restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/allocation-tag-restrictions.html)
    #   and [Amazon Web Services-Generated Cost Allocation Tag
    #   Restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/aws-tag-restrictions.html).
    #
    # Error code: `MalformedXMLError`
    #
    # - Description: The XML provided does not match the schema.
    #
    # Error code: `OperationAbortedError`
    #
    # - Description: A conflicting conditional action is currently in
    #   progress against this resource. Try again.
    #
    # Error code: `InternalError`
    #
    # - Description: The service was unable to apply the provided tag to the
    #   bucket.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketTagging.html#API_control_PutBucketTagging_Examples)
    # section.
    #
    # The following actions are related to `PutBucketTagging`:
    #
    # - [GetBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketTagging.html)
    # - [DeleteBucketTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteBucketTagging.html)
    def put_bucket_tagging(input : PutBucketTaggingRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketTaggingRequest", "bucket"))), "/tagging"}.join("")
      headers = input.make_headers
      body = input.tagging.try(&.make_xml_body("Tagging")) || ""
      response = exec("PUT", path, "PutBucketTagging", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_bucket_tagging, ::AWS::S3Control::PutBucketTaggingRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_bucket_tagging_request_parts(input : PutBucketTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketTaggingRequest", "bucket"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutBucketTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.tagging.try(&.make_xml_body("Tagging")) || "",
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation sets the versioning state for S3 on Outposts buckets
    # only. To set the versioning state for an S3 bucket, see
    # [PutBucketVersioning](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutBucketVersioning.html)
    # in the *Amazon S3 API Reference*.
    #
    # Sets the versioning state for an S3 on Outposts bucket. With S3
    # Versioning, you can save multiple distinct copies of your objects and
    # recover from unintended user actions and application failures.
    #
    # You can set the versioning state to one of the following:
    #
    # - **Enabled** - Enables versioning for the objects in the bucket. All
    #   objects added to the bucket receive a unique version ID.
    # - **Suspended** - Suspends versioning for the objects in the bucket.
    #   All objects added to the bucket receive the version ID `null`.
    #
    # If you've never set versioning on your bucket, it has no versioning
    # state. In that case, a
    # [GetBucketVersioning](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketVersioning.html)
    # request does not return a versioning state value.
    #
    # When you enable S3 Versioning, for each object in your bucket, you
    # have a current version and zero or more noncurrent versions. You can
    # configure your bucket S3 Lifecycle rules to expire noncurrent versions
    # after a specified time period. For more information, see [Creating and
    # managing a lifecycle configuration for your S3 on Outposts
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/S3OutpostsLifecycleManaging.html)
    # in the *Amazon S3 User Guide*.
    #
    # If you have an object expiration lifecycle configuration in your
    # non-versioned bucket and you want to maintain the same permanent
    # delete behavior when you enable versioning, you must add a noncurrent
    # expiration policy. The noncurrent expiration lifecycle configuration
    # will manage the deletes of the noncurrent object versions in the
    # version-enabled bucket. For more information, see
    # [Versioning](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html)
    # in the *Amazon S3 User Guide*.
    #
    # All Amazon S3 on Outposts REST API requests for this action require an
    # additional parameter of `x-amz-outpost-id` to be passed with the
    # request. In addition, you must use an S3 on Outposts endpoint hostname
    # prefix instead of `s3-control`. For an example of the request syntax
    # for Amazon S3 on Outposts that uses the S3 on Outposts endpoint
    # hostname prefix and the `x-amz-outpost-id` derived by using the access
    # point ARN, see the
    # [Examples](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketVersioning.html#API_control_PutBucketVersioning_Examples)
    # section.
    #
    # The following operations are related to `PutBucketVersioning` for S3
    # on Outposts.
    #
    # - [GetBucketVersioning](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketVersioning.html)
    # - [PutBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_PutBucketLifecycleConfiguration.html)
    # - [GetBucketLifecycleConfiguration](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetBucketLifecycleConfiguration.html)
    def put_bucket_versioning(input : PutBucketVersioningRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketVersioningRequest", "bucket"))), "/versioning"}.join("")
      headers = input.make_headers
      body = input.versioning_configuration.try(&.make_xml_body("VersioningConfiguration")) || ""
      response = exec("PUT", path, "PutBucketVersioning", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_bucket_versioning, ::AWS::S3Control::PutBucketVersioningRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_bucket_versioning_request_parts(input : PutBucketVersioningRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/bucket/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.bucket, "PutBucketVersioningRequest", "bucket"))), "/versioning"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutBucketVersioning",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.versioning_configuration.try(&.make_xml_body("VersioningConfiguration")) || "",
        content_type: "application/xml",
      )
    end

    # Sets the supplied tag-set on an S3 Batch Operations job.
    #
    # A tag is a key-value pair. You can associate S3 Batch Operations tags
    # with any job by sending a PUT request against the tagging subresource
    # that is associated with the job. To modify the existing tag set, you
    # can either replace the existing tag set entirely, or make changes
    # within the existing tag set by retrieving the existing tag set using
    # [GetJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetJobTagging.html),
    # modify that tag set, and use this operation to replace the tag set
    # with the one you modified. For more information, see [Controlling
    # access and labeling jobs using
    # tags](https://docs.aws.amazon.com/AmazonS3/latest/dev/batch-ops-managing-jobs.html#batch-ops-job-tags)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # - If you send this request with an empty tag set, Amazon S3 deletes
    #   the existing tag set on the Batch Operations job. If you use this
    #   method, you are charged for a Tier 1 Request (PUT). For more
    #   information, see [Amazon S3
    #   pricing](http://aws.amazon.com/s3/pricing/).
    # - For deleting existing tags for your Batch Operations job, a
    #   [DeleteJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteJobTagging.html)
    #   request is preferred because it achieves the same result without
    #   incurring charges.
    # - A few things to consider about using tags: Amazon S3 limits the
    #   maximum number of tags to 50 tags per job.
    # - You can associate up to 50 tags with a job as long as they have
    #   unique tag keys.
    # - A tag key can be up to 128 Unicode characters in length, and tag
    #   values can be up to 256 Unicode characters in length.
    # - The key and values are case sensitive.
    # - For tagging-related restrictions related to characters and
    #   encodings, see [User-Defined Tag
    #   Restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/allocation-tag-restrictions.html)
    #   in the *Billing and Cost Management User Guide*.
    #
    # Permissions
    #
    # To use the `PutJobTagging` operation, you must have permission to
    # perform the `s3:PutJobTagging` action.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [GetJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetJobTagging.html)
    # - [DeleteJobTagging](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeleteJobTagging.html)
    def put_job_tagging(input : PutJobTaggingRequest) : PutJobTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "PutJobTaggingRequest", "job_id"))), "/tagging"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutJobTagging", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return PutJobTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "NotFoundException"        then raise NotFoundException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      when "TooManyTagsException"     then raise TooManyTagsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:put_job_tagging, ::AWS::S3Control::PutJobTaggingRequest, ::AWS::S3Control::PutJobTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_job_tagging_request_parts(input : PutJobTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "PutJobTaggingRequest", "job_id"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutJobTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Associates an access control policy with the specified Multi-Region
    # Access Point. Each Multi-Region Access Point can have only one policy,
    # so a request made to this action replaces any existing policy that is
    # associated with the specified Multi-Region Access Point.
    #
    # This action will always be routed to the US West (Oregon) Region. For
    # more information about the restrictions around working with
    # Multi-Region Access Points, see [Multi-Region Access Point
    # restrictions and
    # limitations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/MultiRegionAccessPointRestrictions.html)
    # in the *Amazon S3 User Guide*.
    #
    # The following actions are related to
    # `PutMultiRegionAccessPointPolicy`:
    #
    # - [GetMultiRegionAccessPointPolicy](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPointPolicy.html)
    # - [GetMultiRegionAccessPointPolicyStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetMultiRegionAccessPointPolicyStatus.html)
    def put_multi_region_access_point_policy(input : PutMultiRegionAccessPointPolicyRequest) : PutMultiRegionAccessPointPolicyResponse
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/async-requests/mrap/put-policy"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "PutMultiRegionAccessPointPolicy", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return PutMultiRegionAccessPointPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_multi_region_access_point_policy, ::AWS::S3Control::PutMultiRegionAccessPointPolicyRequest, ::AWS::S3Control::PutMultiRegionAccessPointPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_multi_region_access_point_policy_request_parts(input : PutMultiRegionAccessPointPolicyRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/v20180820/async-requests/mrap/put-policy"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PutMultiRegionAccessPointPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Creates or modifies the `PublicAccessBlock` configuration for an
    # Amazon Web Services account. This operation may be restricted when the
    # account is managed by organization-level Block Public Access policies.
    # You might get an Access Denied (403) error when the account is managed
    # by organization-level Block Public Access policies. Organization-level
    # policies override account-level settings, preventing direct
    # account-level modifications. For this operation, users must have the
    # `s3:PutAccountPublicAccessBlock` permission. For more information, see
    # [Using Amazon S3 block public
    # access](https://docs.aws.amazon.com/AmazonS3/latest/dev/access-control-block-public-access.html).
    #
    # Related actions include:
    #
    # - [GetPublicAccessBlock](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_GetPublicAccessBlock.html)
    # - [DeletePublicAccessBlock](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DeletePublicAccessBlock.html)
    def put_public_access_block(input : PutPublicAccessBlockRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/v20180820/configuration/publicAccessBlock"
      headers = input.make_headers
      body = input.public_access_block_configuration.try(&.make_xml_body("PublicAccessBlockConfiguration")) || ""
      response = exec("PUT", path, "PutPublicAccessBlock", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_public_access_block, ::AWS::S3Control::PutPublicAccessBlockRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_public_access_block_request_parts(input : PutPublicAccessBlockRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/v20180820/configuration/publicAccessBlock"
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutPublicAccessBlock",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.public_access_block_configuration.try(&.make_xml_body("PublicAccessBlockConfiguration")) || "",
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Puts an Amazon S3 Storage Lens configuration. For more information
    # about S3 Storage Lens, see [Working with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*. For a complete list of S3 Storage Lens
    # metrics, see [S3 Storage Lens metrics
    # glossary](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_metrics_glossary.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:PutStorageLensConfiguration` action. For more information, see
    # [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def put_storage_lens_configuration(input : PutStorageLensConfigurationRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "PutStorageLensConfigurationRequest", "config_id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutStorageLensConfiguration", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_storage_lens_configuration, ::AWS::S3Control::PutStorageLensConfigurationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_storage_lens_configuration_request_parts(input : PutStorageLensConfigurationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "PutStorageLensConfigurationRequest", "config_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutStorageLensConfiguration",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Put or replace tags on an existing Amazon S3 Storage Lens
    # configuration. For more information about S3 Storage Lens, see
    # [Assessing your storage activity and usage with Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens.html)
    # in the *Amazon S3 User Guide*.
    #
    # **Note:**
    #
    # To use this action, you must have permission to perform the
    # `s3:PutStorageLensConfigurationTagging` action. For more information,
    # see [Setting permissions to use Amazon S3 Storage
    # Lens](https://docs.aws.amazon.com/AmazonS3/latest/dev/storage_lens_iam_permissions.html)
    # in the *Amazon S3 User Guide*.
    def put_storage_lens_configuration_tagging(input : PutStorageLensConfigurationTaggingRequest) : PutStorageLensConfigurationTaggingResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "PutStorageLensConfigurationTaggingRequest", "config_id"))), "/tagging"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "PutStorageLensConfigurationTagging", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return PutStorageLensConfigurationTaggingResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_storage_lens_configuration_tagging, ::AWS::S3Control::PutStorageLensConfigurationTaggingRequest, ::AWS::S3Control::PutStorageLensConfigurationTaggingResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_storage_lens_configuration_tagging_request_parts(input : PutStorageLensConfigurationTaggingRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelens/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.config_id, "PutStorageLensConfigurationTaggingRequest", "config_id"))), "/tagging"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "PutStorageLensConfigurationTagging",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # This operation is not supported by directory buckets.
    #
    # Submits an updated route configuration for a Multi-Region Access
    # Point. This API operation updates the routing status for the specified
    # Regions from active to passive, or from passive to active. A value of
    # `0` indicates a passive status, which means that traffic won't be
    # routed to the specified Region. A value of `100` indicates an active
    # status, which means that traffic will be routed to the specified
    # Region. At least one Region must be active at all times.
    #
    # When the routing configuration is changed, any in-progress operations
    # (uploads, copies, deletes, and so on) to formerly active Regions will
    # continue to run to their final completion state (success or failure).
    # The routing configurations of any Regions that aren’t specified
    # remain unchanged.
    #
    # **Note:**
    #
    # Updated routing configurations might not be immediately applied. It
    # can take up to 2 minutes for your changes to take effect.
    #
    # To submit routing control changes and failover requests, use the
    # Amazon S3 failover control infrastructure endpoints in these five
    # Amazon Web Services Regions:
    #
    # - `us-east-1`
    # - `us-west-2`
    # - `ap-southeast-2`
    # - `ap-northeast-1`
    # - `eu-west-1`
    def submit_multi_region_access_point_routes(input : SubmitMultiRegionAccessPointRoutesRequest) : SubmitMultiRegionAccessPointRoutesResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.mrap, "SubmitMultiRegionAccessPointRoutesRequest", "mrap"))), "/routes"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PATCH", path, "SubmitMultiRegionAccessPointRoutes", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return SubmitMultiRegionAccessPointRoutesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:submit_multi_region_access_point_routes, ::AWS::S3Control::SubmitMultiRegionAccessPointRoutesRequest, ::AWS::S3Control::SubmitMultiRegionAccessPointRoutesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _submit_multi_region_access_point_routes_request_parts(input : SubmitMultiRegionAccessPointRoutesRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/mrap/instances/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.mrap, "SubmitMultiRegionAccessPointRoutesRequest", "mrap"))), "/routes"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PATCH",
        operation_name: "SubmitMultiRegionAccessPointRoutes",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a new user-defined tag or updates an existing tag. Each tag is
    # a label consisting of a key and value that is applied to your
    # resource. Tags can help you organize, track costs for, and control
    # access to your resources. You can add up to 50 Amazon Web Services
    # resource tags for each S3 resource.
    #
    # **Note:**
    #
    # This operation is only supported for the following Amazon S3 resource:
    #
    # - [General purpose
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/buckets-tagging.html)
    # - [Access Points for directory
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-db-tagging.html)
    # - [Access Points for general purpose
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-tagging.html)
    # - [Directory
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/directory-buckets-tagging.html)
    # - [S3 Storage Lens
    #   groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-lens-groups.html)
    # - [S3 Access Grants instances, registered locations, or
    #   grants](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-grants-tagging.html).
    #
    # Permissions
    #
    # For general purpose buckets, access points for general purpose
    # buckets, Storage Lens groups, and S3 Access Grants, you must have the
    # `s3:TagResource` permission to use this operation.
    #
    # Directory bucket permissions
    #
    # For directory buckets, you must have the `s3express:TagResource`
    # permission to use this operation. For more information about directory
    # buckets policies and permissions, see [Identity and Access Management
    # (IAM) for S3 Express One
    # Zone](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-express-permissions.html)
    # in the *Amazon S3 User Guide*.
    #
    # HTTP Host header syntax
    #
    # **Directory buckets** - The HTTP Host header syntax is
    # `s3express-control.region.amazonaws.com`.
    #
    # For information about S3 Tagging errors, see [List of Amazon S3
    # Tagging error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3TaggingErrorCodeList).
    def tag_resource(input : TagResourceRequest) : TagResourceResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/tags/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "TagResourceRequest", "resource_arn")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "TagResource", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return TagResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:tag_resource, ::AWS::S3Control::TagResourceRequest, ::AWS::S3Control::TagResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _tag_resource_request_parts(input : TagResourceRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/tags/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "TagResourceRequest", "resource_arn")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "TagResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This operation removes the specified user-defined tags from an S3
    # resource. You can pass one or more tag keys.
    #
    # **Note:**
    #
    # This operation is only supported for the following Amazon S3
    # resources:
    #
    # - [General purpose
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/buckets-tagging.html)
    # - [Access Points for directory
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-db-tagging.html)
    # - [Access Points for general purpose
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-tagging.html)
    # - [Directory
    #   buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/directory-buckets-tagging.html)
    # - [S3 Storage Lens
    #   groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-lens-groups.html)
    # - [S3 Access Grants instances, registered locations, and
    #   grants](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-grants-tagging.html).
    #
    # Permissions
    #
    # For general purpose buckets, access points for general purpose
    # buckets, Storage Lens groups, and S3 Access Grants, you must have the
    # `s3:UntagResource` permission to use this operation.
    #
    # Directory bucket permissions
    #
    # For directory buckets, you must have the `s3express:UntagResource`
    # permission to use this operation. For more information about directory
    # buckets policies and permissions, see [Identity and Access Management
    # (IAM) for S3 Express One
    # Zone](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-express-permissions.html)
    # in the *Amazon S3 User Guide*.
    #
    # HTTP Host header syntax
    #
    # **Directory buckets** - The HTTP Host header syntax is
    # `s3express-control.region.amazonaws.com`.
    #
    # For information about S3 Tagging errors, see [List of Amazon S3
    # Tagging error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3TaggingErrorCodeList).
    def untag_resource(input : UntagResourceRequest) : UntagResourceResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/tags/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "UntagResourceRequest", "resource_arn")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "UntagResource", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return UntagResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:untag_resource, ::AWS::S3Control::UntagResourceRequest, ::AWS::S3Control::UntagResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _untag_resource_request_parts(input : UntagResourceRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/tags/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_arn, "UntagResourceRequest", "resource_arn")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "UntagResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Updates the IAM role of a registered location in your S3 Access Grants
    # instance.
    #
    # Permissions
    #
    # You must have the `s3:UpdateAccessGrantsLocation` permission to use
    # this operation.
    #
    # Additional Permissions
    #
    # You must also have the following permission: `iam:PassRole`
    def update_access_grants_location(input : UpdateAccessGrantsLocationRequest) : UpdateAccessGrantsLocationResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/location/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grants_location_id, "UpdateAccessGrantsLocationRequest", "access_grants_location_id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateAccessGrantsLocation", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compute_content_md5: true), endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return UpdateAccessGrantsLocationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:update_access_grants_location, ::AWS::S3Control::UpdateAccessGrantsLocationRequest, ::AWS::S3Control::UpdateAccessGrantsLocationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_access_grants_location_request_parts(input : UpdateAccessGrantsLocationRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/accessgrantsinstance/location/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.access_grants_location_id, "UpdateAccessGrantsLocationRequest", "access_grants_location_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateAccessGrantsLocation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates an existing S3 Batch Operations job's priority. For more
    # information, see [S3 Batch
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/batch-ops.html)
    # in the *Amazon S3 User Guide*.
    #
    # Permissions
    #
    # To use the `UpdateJobPriority` operation, you must have permission to
    # perform the `s3:UpdateJobPriority` action.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [ListJobs](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListJobs.html)
    # - [DescribeJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeJob.html)
    # - [UpdateJobStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobStatus.html)
    def update_job_priority(input : UpdateJobPriorityRequest) : UpdateJobPriorityResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "UpdateJobPriorityRequest", "job_id"))), "/priority"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "UpdateJobPriority", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return UpdateJobPriorityResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "BadRequestException"      then raise BadRequestException.from_response(response, body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "NotFoundException"        then raise NotFoundException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_job_priority, ::AWS::S3Control::UpdateJobPriorityRequest, ::AWS::S3Control::UpdateJobPriorityResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_job_priority_request_parts(input : UpdateJobPriorityRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "UpdateJobPriorityRequest", "job_id"))), "/priority"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateJobPriority",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Updates the status for the specified job. Use this operation to
    # confirm that you want to run a job or to cancel an existing job. For
    # more information, see [S3 Batch
    # Operations](https://docs.aws.amazon.com/AmazonS3/latest/userguide/batch-ops.html)
    # in the *Amazon S3 User Guide*.
    #
    # Permissions
    #
    # To use the `UpdateJobStatus` operation, you must have permission to
    # perform the `s3:UpdateJobStatus` action.
    #
    # Related actions include:
    #
    # - [CreateJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_CreateJob.html)
    # - [ListJobs](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_ListJobs.html)
    # - [DescribeJob](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_DescribeJob.html)
    # - [UpdateJobStatus](https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_UpdateJobStatus.html)
    def update_job_status(input : UpdateJobStatusRequest) : UpdateJobStatusResponse
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "UpdateJobStatusRequest", "job_id"))), "/status"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "UpdateJobStatus", headers, body, input.make_params, content_type: nil, endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return UpdateJobStatusResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "BadRequestException"      then raise BadRequestException.from_response(response, body)
      when "InternalServiceException" then raise InternalServiceException.from_response(response, body)
      when "JobStatusException"       then raise JobStatusException.from_response(response, body)
      when "NotFoundException"        then raise NotFoundException.from_response(response, body)
      when "TooManyRequestsException" then raise TooManyRequestsException.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_job_status, ::AWS::S3Control::UpdateJobStatusRequest, ::AWS::S3Control::UpdateJobStatusResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_job_status_request_parts(input : UpdateJobStatusRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/jobs/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.job_id, "UpdateJobStatusRequest", "job_id"))), "/status"}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateJobStatus",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: nil,
      )
    end

    # Updates the existing Storage Lens group.
    #
    # To use this operation, you must have the permission to perform the
    # `s3:UpdateStorageLensGroup` action. For more information about the
    # required Storage Lens Groups permissions, see [Setting account
    # permissions to use S3 Storage Lens
    # groups](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage_lens_iam_permissions.html#storage_lens_groups_permissions).
    #
    # For information about Storage Lens groups errors, see [List of Amazon
    # S3 Storage Lens error
    # codes](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html#S3LensErrorCodeList).
    def update_storage_lens_group(input : UpdateStorageLensGroupRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelensgroup/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "UpdateStorageLensGroupRequest", "name")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "UpdateStorageLensGroup", headers, body, input.make_params, content_type: "application/xml", endpoint_params: input.context_params, static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:update_storage_lens_group, ::AWS::S3Control::UpdateStorageLensGroupRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_storage_lens_group_request_parts(input : UpdateStorageLensGroupRequest) : ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/v20180820/storagelensgroup/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "UpdateStorageLensGroupRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::S3Control::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "UpdateStorageLensGroup",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: input.context_params,
        static_endpoint_params: ::AWS::S3Control::Client::EndpointParams.new(requires_account_id: true),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def list_access_grants_pages(input : ListAccessGrantsRequest) : ::Iterator(ListAccessGrantsResponse)
      Paginators::ListAccessGrants.new(self, input)
    end

    define_kwargs_overload(:list_access_grants_pages, ListAccessGrantsRequest, ::Iterator(ListAccessGrantsResponse))

    def list_access_grants_each_item(input : ListAccessGrantsRequest) : ::Iterator(ListAccessGrantEntry)
      list_access_grants_pages(input).flat_map do |page|
        page.access_grants_list || ::Array(ListAccessGrantEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_grants_each_item, ListAccessGrantsRequest, ::Iterator(ListAccessGrantEntry))

    def list_access_grants_instances_pages(input : ListAccessGrantsInstancesRequest) : ::Iterator(ListAccessGrantsInstancesResponse)
      Paginators::ListAccessGrantsInstances.new(self, input)
    end

    define_kwargs_overload(:list_access_grants_instances_pages, ListAccessGrantsInstancesRequest, ::Iterator(ListAccessGrantsInstancesResponse))

    def list_access_grants_instances_each_item(input : ListAccessGrantsInstancesRequest) : ::Iterator(ListAccessGrantsInstanceEntry)
      list_access_grants_instances_pages(input).flat_map do |page|
        page.access_grants_instances_list || ::Array(ListAccessGrantsInstanceEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_grants_instances_each_item, ListAccessGrantsInstancesRequest, ::Iterator(ListAccessGrantsInstanceEntry))

    def list_access_grants_locations_pages(input : ListAccessGrantsLocationsRequest) : ::Iterator(ListAccessGrantsLocationsResponse)
      Paginators::ListAccessGrantsLocations.new(self, input)
    end

    define_kwargs_overload(:list_access_grants_locations_pages, ListAccessGrantsLocationsRequest, ::Iterator(ListAccessGrantsLocationsResponse))

    def list_access_grants_locations_each_item(input : ListAccessGrantsLocationsRequest) : ::Iterator(ListAccessGrantsLocationsEntry)
      list_access_grants_locations_pages(input).flat_map do |page|
        page.access_grants_locations_list || ::Array(ListAccessGrantsLocationsEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_grants_locations_each_item, ListAccessGrantsLocationsRequest, ::Iterator(ListAccessGrantsLocationsEntry))

    def list_access_points_pages(input : ListAccessPointsRequest) : ::Iterator(ListAccessPointsResponse)
      Paginators::ListAccessPoints.new(self, input)
    end

    define_kwargs_overload(:list_access_points_pages, ListAccessPointsRequest, ::Iterator(ListAccessPointsResponse))

    def list_access_points_each_item(input : ListAccessPointsRequest) : ::Iterator(AccessPoint)
      list_access_points_pages(input).flat_map do |page|
        page.access_point_list || ::Array(AccessPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_points_each_item, ListAccessPointsRequest, ::Iterator(AccessPoint))

    def list_access_points_for_directory_buckets_pages(input : ListAccessPointsForDirectoryBucketsRequest) : ::Iterator(ListAccessPointsForDirectoryBucketsResponse)
      Paginators::ListAccessPointsForDirectoryBuckets.new(self, input)
    end

    define_kwargs_overload(:list_access_points_for_directory_buckets_pages, ListAccessPointsForDirectoryBucketsRequest, ::Iterator(ListAccessPointsForDirectoryBucketsResponse))

    def list_access_points_for_directory_buckets_each_item(input : ListAccessPointsForDirectoryBucketsRequest) : ::Iterator(AccessPoint)
      list_access_points_for_directory_buckets_pages(input).flat_map do |page|
        page.access_point_list || ::Array(AccessPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_points_for_directory_buckets_each_item, ListAccessPointsForDirectoryBucketsRequest, ::Iterator(AccessPoint))

    def list_access_points_for_object_lambda_pages(input : ListAccessPointsForObjectLambdaRequest) : ::Iterator(ListAccessPointsForObjectLambdaResponse)
      Paginators::ListAccessPointsForObjectLambda.new(self, input)
    end

    define_kwargs_overload(:list_access_points_for_object_lambda_pages, ListAccessPointsForObjectLambdaRequest, ::Iterator(ListAccessPointsForObjectLambdaResponse))

    def list_access_points_for_object_lambda_each_item(input : ListAccessPointsForObjectLambdaRequest) : ::Iterator(ObjectLambdaAccessPoint)
      list_access_points_for_object_lambda_pages(input).flat_map do |page|
        page.object_lambda_access_point_list || ::Array(ObjectLambdaAccessPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_points_for_object_lambda_each_item, ListAccessPointsForObjectLambdaRequest, ::Iterator(ObjectLambdaAccessPoint))

    def list_caller_access_grants_pages(input : ListCallerAccessGrantsRequest) : ::Iterator(ListCallerAccessGrantsResponse)
      Paginators::ListCallerAccessGrants.new(self, input)
    end

    define_kwargs_overload(:list_caller_access_grants_pages, ListCallerAccessGrantsRequest, ::Iterator(ListCallerAccessGrantsResponse))

    def list_caller_access_grants_each_item(input : ListCallerAccessGrantsRequest) : ::Iterator(ListCallerAccessGrantsEntry)
      list_caller_access_grants_pages(input).flat_map do |page|
        page.caller_access_grants_list || ::Array(ListCallerAccessGrantsEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_caller_access_grants_each_item, ListCallerAccessGrantsRequest, ::Iterator(ListCallerAccessGrantsEntry))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobListDescriptor)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobListDescriptor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobListDescriptor))

    def list_multi_region_access_points_pages(input : ListMultiRegionAccessPointsRequest) : ::Iterator(ListMultiRegionAccessPointsResponse)
      Paginators::ListMultiRegionAccessPoints.new(self, input)
    end

    define_kwargs_overload(:list_multi_region_access_points_pages, ListMultiRegionAccessPointsRequest, ::Iterator(ListMultiRegionAccessPointsResponse))

    def list_multi_region_access_points_each_item(input : ListMultiRegionAccessPointsRequest) : ::Iterator(MultiRegionAccessPointReport)
      list_multi_region_access_points_pages(input).flat_map do |page|
        page.access_points || ::Array(MultiRegionAccessPointReport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multi_region_access_points_each_item, ListMultiRegionAccessPointsRequest, ::Iterator(MultiRegionAccessPointReport))

    def list_regional_buckets_pages(input : ListRegionalBucketsRequest) : ::Iterator(ListRegionalBucketsResponse)
      Paginators::ListRegionalBuckets.new(self, input)
    end

    define_kwargs_overload(:list_regional_buckets_pages, ListRegionalBucketsRequest, ::Iterator(ListRegionalBucketsResponse))

    def list_regional_buckets_each_item(input : ListRegionalBucketsRequest) : ::Iterator(RegionalBucket)
      list_regional_buckets_pages(input).flat_map do |page|
        page.regional_bucket_list || ::Array(RegionalBucket?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_regional_buckets_each_item, ListRegionalBucketsRequest, ::Iterator(RegionalBucket))

    def list_storage_lens_configurations_pages(input : ListStorageLensConfigurationsRequest) : ::Iterator(ListStorageLensConfigurationsResponse)
      Paginators::ListStorageLensConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_storage_lens_configurations_pages, ListStorageLensConfigurationsRequest, ::Iterator(ListStorageLensConfigurationsResponse))

    def list_storage_lens_configurations_each_item(input : ListStorageLensConfigurationsRequest) : ::Iterator(ListStorageLensConfigurationEntry)
      list_storage_lens_configurations_pages(input).flat_map do |page|
        page.storage_lens_configuration_list || ::Array(ListStorageLensConfigurationEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_storage_lens_configurations_each_item, ListStorageLensConfigurationsRequest, ::Iterator(ListStorageLensConfigurationEntry))

    def list_storage_lens_groups_pages(input : ListStorageLensGroupsRequest) : ::Iterator(ListStorageLensGroupsResponse)
      Paginators::ListStorageLensGroups.new(self, input)
    end

    define_kwargs_overload(:list_storage_lens_groups_pages, ListStorageLensGroupsRequest, ::Iterator(ListStorageLensGroupsResponse))

    def list_storage_lens_groups_each_item(input : ListStorageLensGroupsRequest) : ::Iterator(ListStorageLensGroupEntry)
      list_storage_lens_groups_pages(input).flat_map do |page|
        page.storage_lens_group_list || ::Array(ListStorageLensGroupEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_storage_lens_groups_each_item, ListStorageLensGroupsRequest, ::Iterator(ListStorageLensGroupEntry))
    OPERATIONS = {
      {name: :associate_access_grants_identity_center, input: AssociateAccessGrantsIdentityCenterRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :create_access_grant, input: CreateAccessGrantRequest, output: CreateAccessGrantResponse, kind: :request, presign_unsafe: true},
      {name: :create_access_grants_instance, input: CreateAccessGrantsInstanceRequest, output: CreateAccessGrantsInstanceResponse, kind: :request, presign_unsafe: true},
      {name: :create_access_grants_location, input: CreateAccessGrantsLocationRequest, output: CreateAccessGrantsLocationResponse, kind: :request, presign_unsafe: true},
      {name: :create_access_point, input: CreateAccessPointRequest, output: CreateAccessPointResponse, kind: :request},
      {name: :create_access_point_for_object_lambda, input: CreateAccessPointForObjectLambdaRequest, output: CreateAccessPointForObjectLambdaResponse, kind: :request},
      {name: :create_bucket, input: CreateBucketRequest, output: CreateBucketResponse, kind: :request, presign_unsafe: true},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_multi_region_access_point, input: CreateMultiRegionAccessPointRequest, output: CreateMultiRegionAccessPointResponse, kind: :request, presign_unsafe: true},
      {name: :create_storage_lens_group, input: CreateStorageLensGroupRequest, output: Nil, kind: :request},
      {name: :delete_access_grant, input: DeleteAccessGrantRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :delete_access_grants_instance, input: DeleteAccessGrantsInstanceRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :delete_access_grants_instance_resource_policy, input: DeleteAccessGrantsInstanceResourcePolicyRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :delete_access_grants_location, input: DeleteAccessGrantsLocationRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :delete_access_point, input: DeleteAccessPointRequest, output: Nil, kind: :request},
      {name: :delete_access_point_for_object_lambda, input: DeleteAccessPointForObjectLambdaRequest, output: Nil, kind: :request},
      {name: :delete_access_point_policy, input: DeleteAccessPointPolicyRequest, output: Nil, kind: :request},
      {name: :delete_access_point_policy_for_object_lambda, input: DeleteAccessPointPolicyForObjectLambdaRequest, output: Nil, kind: :request},
      {name: :delete_access_point_scope, input: DeleteAccessPointScopeRequest, output: Nil, kind: :request},
      {name: :delete_bucket, input: DeleteBucketRequest, output: Nil, kind: :request},
      {name: :delete_bucket_lifecycle_configuration, input: DeleteBucketLifecycleConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_bucket_policy, input: DeleteBucketPolicyRequest, output: Nil, kind: :request},
      {name: :delete_bucket_replication, input: DeleteBucketReplicationRequest, output: Nil, kind: :request},
      {name: :delete_bucket_tagging, input: DeleteBucketTaggingRequest, output: Nil, kind: :request},
      {name: :delete_job_tagging, input: DeleteJobTaggingRequest, output: DeleteJobTaggingResponse, kind: :request},
      {name: :delete_multi_region_access_point, input: DeleteMultiRegionAccessPointRequest, output: DeleteMultiRegionAccessPointResponse, kind: :request, presign_unsafe: true},
      {name: :delete_public_access_block, input: DeletePublicAccessBlockRequest, output: Nil, kind: :request},
      {name: :delete_storage_lens_configuration, input: DeleteStorageLensConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_storage_lens_configuration_tagging, input: DeleteStorageLensConfigurationTaggingRequest, output: DeleteStorageLensConfigurationTaggingResponse, kind: :request},
      {name: :delete_storage_lens_group, input: DeleteStorageLensGroupRequest, output: Nil, kind: :request},
      {name: :describe_job, input: DescribeJobRequest, output: DescribeJobResponse, kind: :request},
      {name: :describe_multi_region_access_point_operation, input: DescribeMultiRegionAccessPointOperationRequest, output: DescribeMultiRegionAccessPointOperationResponse, kind: :request, presign_unsafe: true},
      {name: :dissociate_access_grants_identity_center, input: DissociateAccessGrantsIdentityCenterRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :get_access_grant, input: GetAccessGrantRequest, output: GetAccessGrantResponse, kind: :request, presign_unsafe: true},
      {name: :get_access_grants_instance, input: GetAccessGrantsInstanceRequest, output: GetAccessGrantsInstanceResponse, kind: :request, presign_unsafe: true},
      {name: :get_access_grants_instance_for_prefix, input: GetAccessGrantsInstanceForPrefixRequest, output: GetAccessGrantsInstanceForPrefixResponse, kind: :request, presign_unsafe: true},
      {name: :get_access_grants_instance_resource_policy, input: GetAccessGrantsInstanceResourcePolicyRequest, output: GetAccessGrantsInstanceResourcePolicyResponse, kind: :request, presign_unsafe: true},
      {name: :get_access_grants_location, input: GetAccessGrantsLocationRequest, output: GetAccessGrantsLocationResponse, kind: :request, presign_unsafe: true},
      {name: :get_access_point, input: GetAccessPointRequest, output: GetAccessPointResponse, kind: :request},
      {name: :get_access_point_configuration_for_object_lambda, input: GetAccessPointConfigurationForObjectLambdaRequest, output: GetAccessPointConfigurationForObjectLambdaResponse, kind: :request},
      {name: :get_access_point_for_object_lambda, input: GetAccessPointForObjectLambdaRequest, output: GetAccessPointForObjectLambdaResponse, kind: :request},
      {name: :get_access_point_policy, input: GetAccessPointPolicyRequest, output: GetAccessPointPolicyResponse, kind: :request},
      {name: :get_access_point_policy_for_object_lambda, input: GetAccessPointPolicyForObjectLambdaRequest, output: GetAccessPointPolicyForObjectLambdaResponse, kind: :request},
      {name: :get_access_point_policy_status, input: GetAccessPointPolicyStatusRequest, output: GetAccessPointPolicyStatusResponse, kind: :request},
      {name: :get_access_point_policy_status_for_object_lambda, input: GetAccessPointPolicyStatusForObjectLambdaRequest, output: GetAccessPointPolicyStatusForObjectLambdaResponse, kind: :request},
      {name: :get_access_point_scope, input: GetAccessPointScopeRequest, output: GetAccessPointScopeResponse, kind: :request},
      {name: :get_bucket, input: GetBucketRequest, output: GetBucketResponse, kind: :request},
      {name: :get_bucket_lifecycle_configuration, input: GetBucketLifecycleConfigurationRequest, output: GetBucketLifecycleConfigurationResponse, kind: :request},
      {name: :get_bucket_policy, input: GetBucketPolicyRequest, output: GetBucketPolicyResponse, kind: :request},
      {name: :get_bucket_replication, input: GetBucketReplicationRequest, output: GetBucketReplicationResponse, kind: :request},
      {name: :get_bucket_tagging, input: GetBucketTaggingRequest, output: GetBucketTaggingResponse, kind: :request},
      {name: :get_bucket_versioning, input: GetBucketVersioningRequest, output: GetBucketVersioningResponse, kind: :request},
      {name: :get_data_access, input: GetDataAccessRequest, output: GetDataAccessResponse, kind: :request, presign_unsafe: true},
      {name: :get_job_tagging, input: GetJobTaggingRequest, output: GetJobTaggingResponse, kind: :request},
      {name: :get_multi_region_access_point, input: GetMultiRegionAccessPointRequest, output: GetMultiRegionAccessPointResponse, kind: :request, presign_unsafe: true},
      {name: :get_multi_region_access_point_policy, input: GetMultiRegionAccessPointPolicyRequest, output: GetMultiRegionAccessPointPolicyResponse, kind: :request, presign_unsafe: true},
      {name: :get_multi_region_access_point_policy_status, input: GetMultiRegionAccessPointPolicyStatusRequest, output: GetMultiRegionAccessPointPolicyStatusResponse, kind: :request, presign_unsafe: true},
      {name: :get_multi_region_access_point_routes, input: GetMultiRegionAccessPointRoutesRequest, output: GetMultiRegionAccessPointRoutesResponse, kind: :request, presign_unsafe: true},
      {name: :get_public_access_block, input: GetPublicAccessBlockRequest, output: GetPublicAccessBlockResponse, kind: :request},
      {name: :get_storage_lens_configuration, input: GetStorageLensConfigurationRequest, output: GetStorageLensConfigurationResponse, kind: :request},
      {name: :get_storage_lens_configuration_tagging, input: GetStorageLensConfigurationTaggingRequest, output: GetStorageLensConfigurationTaggingResponse, kind: :request},
      {name: :get_storage_lens_group, input: GetStorageLensGroupRequest, output: GetStorageLensGroupResponse, kind: :request},
      {name: :list_access_grants, input: ListAccessGrantsRequest, output: ListAccessGrantsResponse, kind: :request, presign_unsafe: true},
      {name: :list_access_grants_instances, input: ListAccessGrantsInstancesRequest, output: ListAccessGrantsInstancesResponse, kind: :request, presign_unsafe: true},
      {name: :list_access_grants_locations, input: ListAccessGrantsLocationsRequest, output: ListAccessGrantsLocationsResponse, kind: :request, presign_unsafe: true},
      {name: :list_access_points, input: ListAccessPointsRequest, output: ListAccessPointsResponse, kind: :request},
      {name: :list_access_points_for_directory_buckets, input: ListAccessPointsForDirectoryBucketsRequest, output: ListAccessPointsForDirectoryBucketsResponse, kind: :request},
      {name: :list_access_points_for_object_lambda, input: ListAccessPointsForObjectLambdaRequest, output: ListAccessPointsForObjectLambdaResponse, kind: :request},
      {name: :list_caller_access_grants, input: ListCallerAccessGrantsRequest, output: ListCallerAccessGrantsResponse, kind: :request, presign_unsafe: true},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_multi_region_access_points, input: ListMultiRegionAccessPointsRequest, output: ListMultiRegionAccessPointsResponse, kind: :request, presign_unsafe: true},
      {name: :list_regional_buckets, input: ListRegionalBucketsRequest, output: ListRegionalBucketsResponse, kind: :request},
      {name: :list_storage_lens_configurations, input: ListStorageLensConfigurationsRequest, output: ListStorageLensConfigurationsResponse, kind: :request},
      {name: :list_storage_lens_groups, input: ListStorageLensGroupsRequest, output: ListStorageLensGroupsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_access_grants_instance_resource_policy, input: PutAccessGrantsInstanceResourcePolicyRequest, output: PutAccessGrantsInstanceResourcePolicyResponse, kind: :request, presign_unsafe: true},
      {name: :put_access_point_configuration_for_object_lambda, input: PutAccessPointConfigurationForObjectLambdaRequest, output: Nil, kind: :request},
      {name: :put_access_point_policy, input: PutAccessPointPolicyRequest, output: Nil, kind: :request},
      {name: :put_access_point_policy_for_object_lambda, input: PutAccessPointPolicyForObjectLambdaRequest, output: Nil, kind: :request},
      {name: :put_access_point_scope, input: PutAccessPointScopeRequest, output: Nil, kind: :request},
      {name: :put_bucket_lifecycle_configuration, input: PutBucketLifecycleConfigurationRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :put_bucket_policy, input: PutBucketPolicyRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :put_bucket_replication, input: PutBucketReplicationRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :put_bucket_tagging, input: PutBucketTaggingRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :put_bucket_versioning, input: PutBucketVersioningRequest, output: Nil, kind: :request, presign_unsafe: true},
      {name: :put_job_tagging, input: PutJobTaggingRequest, output: PutJobTaggingResponse, kind: :request},
      {name: :put_multi_region_access_point_policy, input: PutMultiRegionAccessPointPolicyRequest, output: PutMultiRegionAccessPointPolicyResponse, kind: :request, presign_unsafe: true},
      {name: :put_public_access_block, input: PutPublicAccessBlockRequest, output: Nil, kind: :request},
      {name: :put_storage_lens_configuration, input: PutStorageLensConfigurationRequest, output: Nil, kind: :request},
      {name: :put_storage_lens_configuration_tagging, input: PutStorageLensConfigurationTaggingRequest, output: PutStorageLensConfigurationTaggingResponse, kind: :request},
      {name: :submit_multi_region_access_point_routes, input: SubmitMultiRegionAccessPointRoutesRequest, output: SubmitMultiRegionAccessPointRoutesResponse, kind: :request, presign_unsafe: true},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_grants_location, input: UpdateAccessGrantsLocationRequest, output: UpdateAccessGrantsLocationResponse, kind: :request, presign_unsafe: true},
      {name: :update_job_priority, input: UpdateJobPriorityRequest, output: UpdateJobPriorityResponse, kind: :request},
      {name: :update_job_status, input: UpdateJobStatusRequest, output: UpdateJobStatusResponse, kind: :request},
      {name: :update_storage_lens_group, input: UpdateStorageLensGroupRequest, output: Nil, kind: :request},
    }
  end
end
