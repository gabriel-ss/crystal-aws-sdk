require "../core/clients/rest_xml"
require "../core/codecs/http_field"
require "../core/codecs/restxml_error_dispatch"
require "../core/codecs/xml_writer"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "../customizations/route53/id_prefix_strip"
require "./service_error"

module AWS::Route53
  class Client
    include RestXMLClient

    def initialize(config = Config.default)
      # Strips the doubled prefix when a returned ID
      # (`/hostedzone/Z123`) is passed back into a path; runs before
      # signing.
      super("route53", config,
        service_middlewares: [AWS::Route53IdPrefixStripMiddleware.new] of AWS::Middleware::Base, sdk_id: "Route 53")
    end

    # Activates a key-signing key (KSK) so that it can be used for signing
    # by DNSSEC. This 			operation changes the KSK status to `ACTIVE`.
    def activate_key_signing_key(input : ActivateKeySigningKeyRequest) : ActivateKeySigningKeyResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/keysigningkey/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ActivateKeySigningKeyRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "ActivateKeySigningKeyRequest", "name"))), "/activate"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "ActivateKeySigningKey", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ActivateKeySigningKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"     then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"               then raise InvalidInput.from_response(response, body)
      when "InvalidKeySigningKeyStatus" then raise InvalidKeySigningKeyStatus.from_response(response, body)
      when "InvalidKMSArn"              then raise InvalidKMSArn.from_response(response, body)
      when "InvalidSigningStatus"       then raise InvalidSigningStatus.from_response(response, body)
      when "NoSuchKeySigningKey"        then raise NoSuchKeySigningKey.from_response(response, body)
      else                                   raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:activate_key_signing_key, ::AWS::Route53::ActivateKeySigningKeyRequest, ::AWS::Route53::ActivateKeySigningKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _activate_key_signing_key_request_parts(input : ActivateKeySigningKeyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/keysigningkey/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ActivateKeySigningKeyRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "ActivateKeySigningKeyRequest", "name"))), "/activate"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ActivateKeySigningKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Associates an Amazon VPC with a private hosted zone.
    #
    # **Important:**
    #
    # To perform the association, the VPC and the private hosted zone must
    # already 				exist. You can't convert a public hosted zone into a
    # private hosted zone.
    #
    # **Note:**
    #
    # If you want to associate a VPC that was created by using one Amazon
    # Web Services account with a private hosted zone that was created by
    # using a 				different account, the Amazon Web Services account that
    # created the private hosted 				zone must first submit a
    # `CreateVPCAssociationAuthorization` request. 				Then the account that
    # created the VPC must submit an 					`AssociateVPCWithHostedZone`
    # request.
    #
    # **Note:**
    #
    # When granting access, the hosted zone and the Amazon VPC must belong
    # to 				the same partition. A partition is a group of Amazon Web
    # Services Regions. Each 					Amazon Web Services account is scoped to
    # one partition.
    #
    # The following are the supported partitions:
    #
    # - `aws` - Amazon Web Services Regions
    # - `aws-cn` - China Regions
    # - `aws-us-gov` - Amazon Web Services GovCloud (US) Region
    #
    # For more information, see [Access
    # Management](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # 				in the *Amazon Web Services General Reference*.
    def associate_vpc_with_hosted_zone(input : AssociateVPCWithHostedZoneRequest) : AssociateVPCWithHostedZoneResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "AssociateVPCWithHostedZoneRequest", "hosted_zone_id"))), "/associatevpc"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "AssociateVPCWithHostedZone", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return AssociateVPCWithHostedZoneResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConflictingDomainExists"  then raise ConflictingDomainExists.from_response(response, body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "InvalidVPCId"             then raise InvalidVPCId.from_response(response, body)
      when "LimitsExceeded"           then raise LimitsExceeded.from_response(response, body)
      when "NoSuchHostedZone"         then raise NoSuchHostedZone.from_response(response, body)
      when "NotAuthorizedException"   then raise NotAuthorizedException.from_response(response, body)
      when "PriorRequestNotComplete"  then raise PriorRequestNotComplete.from_response(response, body)
      when "PublicZoneVPCAssociation" then raise PublicZoneVPCAssociation.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:associate_vpc_with_hosted_zone, ::AWS::Route53::AssociateVPCWithHostedZoneRequest, ::AWS::Route53::AssociateVPCWithHostedZoneResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _associate_vpc_with_hosted_zone_request_parts(input : AssociateVPCWithHostedZoneRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "AssociateVPCWithHostedZoneRequest", "hosted_zone_id"))), "/associatevpc"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "AssociateVPCWithHostedZone",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates, changes, or deletes CIDR blocks within a collection. Contains
    # authoritative 			IP information mapping blocks to one or multiple
    # locations.
    #
    # A change request can update multiple locations in a collection at a
    # time, which is 			helpful if you want to move one or more CIDR blocks
    # from one location to another in one 			transaction, without downtime.
    #
    # **Limits**
    #
    # The max number of CIDR blocks included in the request is 1000. As a
    # result, big updates 			require multiple API calls.
    #
    # **PUT and DELETE_IF_EXISTS**
    #
    # Use `ChangeCidrCollection` to perform the following actions:
    #
    # - `PUT`: Create a CIDR block within the specified collection.
    # - `DELETE_IF_EXISTS`: Delete an existing CIDR block from the
    #   collection.
    def change_cidr_collection(input : ChangeCidrCollectionRequest) : ChangeCidrCollectionResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "ChangeCidrCollectionRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ChangeCidrCollection", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ChangeCidrCollectionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "CidrBlockInUseException"                then raise CidrBlockInUseException.from_response(response, body)
      when "CidrCollectionVersionMismatchException" then raise CidrCollectionVersionMismatchException.from_response(response, body)
      when "ConcurrentModification"                 then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                           then raise InvalidInput.from_response(response, body)
      when "LimitsExceeded"                         then raise LimitsExceeded.from_response(response, body)
      when "NoSuchCidrCollectionException"          then raise NoSuchCidrCollectionException.from_response(response, body)
      else                                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:change_cidr_collection, ::AWS::Route53::ChangeCidrCollectionRequest, ::AWS::Route53::ChangeCidrCollectionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _change_cidr_collection_request_parts(input : ChangeCidrCollectionRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "ChangeCidrCollectionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ChangeCidrCollection",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates, changes, or deletes a resource record set, which contains
    # authoritative DNS 			information for a specified domain name or
    # subdomain name. For example, you can use
    # 				`ChangeResourceRecordSets` to create a resource record set that
    # routes 			traffic for test.example.com to a web server that has an IP
    # address of 			192.0.2.44.
    #
    # **Deleting Resource Record Sets**
    #
    # To delete a resource record set, you must specify all the same values
    # that you 			specified when you created it.
    #
    # **Change Batches and Transactional Changes**
    #
    # The request body must include a document with a
    # 				`ChangeResourceRecordSetsRequest` element. The request body
    # contains a 			list of change items, known as a change batch. Change
    # batches are considered 			transactional changes. Route 53 validates
    # the changes in the request and then either 			makes all or none of the
    # changes in the change batch request. This ensures that DNS 			routing
    # isn't adversely affected by partial changes to the resource record
    # sets in a 			hosted zone.
    #
    # For example, suppose a change batch request contains two changes: it
    # deletes the 				`CNAME` resource record set for www.example.com and
    # creates an alias 			resource record set for www.example.com. If
    # validation for both records succeeds, Route 			53 deletes the first
    # resource record set and creates the second resource record set in a
    # 			single operation. If validation for either the `DELETE` or the
    # 				`CREATE` action fails, then the request is canceled, and the
    # original 				`CNAME` record continues to exist.
    #
    # **Note:**
    #
    # If you try to delete the same resource record set more than once in a
    # single 				change batch, Route 53 returns an `InvalidChangeBatch`
    # error.
    #
    # **Protected Resource Record Sets**
    #
    # If a resource record set protection exists for a name and type, Route
    # 53 rejects any 			change in the change batch that creates, updates, or
    # deletes a resource record set with 			that name and type. Because
    # change batches are transactional, Route 53 rejects the 			entire
    # request and returns an `InvalidChangeBatch` error. Route 53 identifies
    # 			each protected resource record set in the error message and
    # includes the protection's 			comment, if any. To make the change,
    # first delete the protection by using
    # 				`DeleteResourceRecordSetProtections`. To see which resource record
    # sets 			are protected, use `ListResourceRecordSetProtections`.
    #
    # **Traffic Flow**
    #
    # To create resource record sets for complex routing configurations, use
    # either the 			traffic flow visual editor in the Route 53 console or
    # the API actions for traffic 			policies and traffic policy instances.
    # Save the configuration as a traffic policy, then 			associate the
    # traffic policy with one or more domain names (such as example.com) or
    # 			subdomain names (such as www.example.com), in the same hosted zone
    # or in multiple hosted 			zones. You can roll back the updates if the
    # new configuration isn't performing as 			expected. For more
    # information, see [Using Traffic Flow to Route 				DNS
    # Traffic](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/traffic-flow.html)
    # in the *Amazon Route 53 Developer 			Guide*.
    #
    # **Create, Delete, and Upsert**
    #
    # Use `ChangeResourceRecordsSetsRequest` to perform the following
    # 			actions:
    #
    # - `CREATE`: Creates a resource record set that has the specified
    #   values.
    # - `DELETE`: Deletes an existing resource record set that has the
    #   specified values.
    # - `UPSERT`: If a resource set doesn't exist, Route 53 creates it. If a
    #   resource set exists Route 53 updates it with the values in the
    #   request.
    #
    # **Syntaxes for Creating, Updating, and Deleting Resource Record
    # 				Sets**
    #
    # The syntax for a request depends on the type of resource record set
    # that you want to 			create, delete, or update, such as weighted,
    # alias, or failover. The XML elements in 			your request must appear in
    # the order listed in the syntax.
    #
    # For an example for each type of resource record set, see "Examples."
    #
    # Don't refer to the syntax in the "Parameter Syntax" section, which
    # includes 			all of the elements for every kind of resource record set
    # that you can create, delete, 			or update by using
    # `ChangeResourceRecordSets`.
    #
    # **Change Propagation to Route 53 DNS Servers**
    #
    # When you submit a `ChangeResourceRecordSets` request, Route 53
    # propagates your 			changes to all of the Route 53 authoritative DNS
    # servers managing the hosted zone. While 			your changes are
    # propagating, `GetChange` returns a status of 				`PENDING`. When
    # propagation is complete, `GetChange` returns a 			status of `INSYNC`.
    # Changes generally propagate to all Route 53 name servers 			managing
    # the hosted zone within 60 seconds. For more information, see
    # [GetChange](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetChange.html).
    #
    # **Limits on ChangeResourceRecordSets Requests**
    #
    # For information about the limits on a `ChangeResourceRecordSets`
    # request, 			see
    # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
    # in the *Amazon Route 53 Developer Guide*.
    def change_resource_record_sets(input : ChangeResourceRecordSetsRequest) : ChangeResourceRecordSetsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ChangeResourceRecordSetsRequest", "hosted_zone_id"))), "/rrset"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ChangeResourceRecordSets", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ChangeResourceRecordSetsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidChangeBatch"      then raise InvalidChangeBatch.from_response(response, body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck"       then raise NoSuchHealthCheck.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:change_resource_record_sets, ::AWS::Route53::ChangeResourceRecordSetsRequest, ::AWS::Route53::ChangeResourceRecordSetsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _change_resource_record_sets_request_parts(input : ChangeResourceRecordSetsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ChangeResourceRecordSetsRequest", "hosted_zone_id"))), "/rrset"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ChangeResourceRecordSets",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Adds, edits, or deletes tags for a health check, a health check
    # source, or a hosted zone.
    #
    # For information about using tags for cost allocation, see [Using Cost
    # Allocation
    # 				Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Billing and Cost Management User Guide*.
    def change_tags_for_resource(input : ChangeTagsForResourceRequest) : ChangeTagsForResourceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/tags/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_type, "ChangeTagsForResourceRequest", "resource_type"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_id, "ChangeTagsForResourceRequest", "resource_id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ChangeTagsForResource", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ChangeTagsForResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck"       then raise NoSuchHealthCheck.from_response(response, body)
      when "NoSuchHealthCheckSource" then raise NoSuchHealthCheckSource.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      when "ThrottlingException"     then raise ThrottlingException.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:change_tags_for_resource, ::AWS::Route53::ChangeTagsForResourceRequest, ::AWS::Route53::ChangeTagsForResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _change_tags_for_resource_request_parts(input : ChangeTagsForResourceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/tags/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_type, "ChangeTagsForResourceRequest", "resource_type"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_id, "ChangeTagsForResourceRequest", "resource_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ChangeTagsForResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a CIDR collection in the current Amazon Web Services account.
    def create_cidr_collection(input : CreateCidrCollectionRequest) : CreateCidrCollectionResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/cidrcollection"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateCidrCollection", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateCidrCollectionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "CidrCollectionAlreadyExistsException" then raise CidrCollectionAlreadyExistsException.from_response(response, body)
      when "ConcurrentModification"               then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                         then raise InvalidInput.from_response(response, body)
      when "LimitsExceeded"                       then raise LimitsExceeded.from_response(response, body)
      else                                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_cidr_collection, ::AWS::Route53::CreateCidrCollectionRequest, ::AWS::Route53::CreateCidrCollectionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_cidr_collection_request_parts(input : CreateCidrCollectionRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/cidrcollection"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateCidrCollection",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a new health check.
    #
    # For information about adding health checks to resource record sets,
    # see
    # [HealthCheckId](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ResourceRecordSet.html#Route53-Type-ResourceRecordSet-HealthCheckId)
    # in
    # [ChangeResourceRecordSets](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ChangeResourceRecordSets.html).
    #
    # **ELB Load Balancers**
    #
    # If you're registering EC2 instances with an Elastic Load Balancing
    # (ELB) load 			balancer, do not create Amazon Route 53 health checks
    # for the EC2 instances. When you 			register an EC2 instance with a
    # load balancer, you configure settings for an ELB health 			check,
    # which performs a similar function to a Route 53 health check.
    #
    # **Private Hosted Zones**
    #
    # You can associate health checks with failover resource record sets in
    # a private hosted 			zone. Note the following:
    #
    # - For a public health check, Route 53 health checkers are outside the
    #   VPC. To check the health of an endpoint within a VPC by IP address,
    #   you must assign a public IP address to the instance in the VPC.
    # - To check the health of an endpoint within a VPC by using a private
    #   IP address, use a private endpoint health check (`EndpointType` of
    #   `PRIVATE`). For more information, see `CreateHealthCheckSource`.
    # - You can configure a health checker to check the health of an
    #   external resource that the instance relies on, such as a database
    #   server.
    # - You can create a CloudWatch metric, associate an alarm with the
    #   metric, and then create a health check that is based on the state of
    #   the alarm. For example, you might create a CloudWatch metric that
    #   checks the status of the Amazon EC2 `StatusCheckFailed` metric, add
    #   an alarm to the metric, and then create a health check that is based
    #   on the state of the alarm. For information about creating CloudWatch
    #   metrics and alarms by using the CloudWatch console, see the [Amazon
    #   CloudWatch User
    #   Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/WhatIsCloudWatch.html).
    def create_health_check(input : CreateHealthCheckRequest) : CreateHealthCheckResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthcheck"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateHealthCheck", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateHealthCheckResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "HealthCheckAlreadyExists" then raise HealthCheckAlreadyExists.from_response(response, body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "TooManyHealthChecks"      then raise TooManyHealthChecks.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_health_check, ::AWS::Route53::CreateHealthCheckRequest, ::AWS::Route53::CreateHealthCheckResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_health_check_request_parts(input : CreateHealthCheckRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthcheck"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateHealthCheck",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a health check source, which defines the virtual private cloud
    # (VPC), subnets, and security groups from which Route 53 sends private
    # endpoint health check requests. To use this operation, you must have
    # the `route53:CreateHealthCheckSource` permission. You must also have
    # permission to create a service-linked role.
    #
    # Specify a VPC, one subnet in each Availability Zone that Route 53
    # uses for private endpoint health checks in the Amazon Web Services
    # Region, and one or more security groups for each subnet. The security
    # groups must allow outbound traffic to the endpoints that you want to
    # check.
    #
    # Route 53 creates a health check source asynchronously, and the
    # initial `HealthCheckSourceStatus` is `CREATE_PENDING`. Call
    # `GetHealthCheckSource` until the status is `CREATE_COMPLETED` before
    # you create health checks that use the source. You can't change the
    # configuration of a health check source after you create it.
    #
    # If AWS Identity and Access Management (IAM) is still deleting the
    # Route 53 service-linked role for your account, the request fails with
    # `InvalidInput`. Retry after the deletion completes.
    def create_health_check_source(input : CreateHealthCheckSourceRequest) : CreateHealthCheckSourceResponse
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthchecksource"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateHealthCheckSource", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateHealthCheckSourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "HealthCheckSourceAlreadyExists" then raise HealthCheckSourceAlreadyExists.from_response(response, body)
      when "InvalidInput"                   then raise InvalidInput.from_response(response, body)
      when "InvalidVPCId"                   then raise InvalidVPCId.from_response(response, body)
      when "TooManyHealthCheckSources"      then raise TooManyHealthCheckSources.from_response(response, body)
      else                                       raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_health_check_source, ::AWS::Route53::CreateHealthCheckSourceRequest, ::AWS::Route53::CreateHealthCheckSourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_health_check_source_request_parts(input : CreateHealthCheckSourceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthchecksource"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateHealthCheckSource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a new public or private hosted zone. You create records in a
    # public hosted 			zone to define how you want to route traffic on the
    # internet for a domain, such as 			example.com, and its subdomains
    # (apex.example.com, acme.example.com). You create records 			in a
    # private hosted zone to define how you want to route traffic for a
    # domain and its 			subdomains within one or more Amazon Virtual Private
    # Clouds (Amazon VPCs).
    #
    # **Important:**
    #
    # You can't convert a public hosted zone to a private hosted zone or
    # vice versa. 				Instead, you must create a new hosted zone with the
    # same name and create new 				resource record sets.
    #
    # For more information about charges for hosted zones, see [Amazon
    # Route 53 Pricing](http://aws.amazon.com/route53/pricing/).
    #
    # Note the following:
    #
    # - You can't create a hosted zone for a top-level domain (TLD) such as
    #   .com.
    # - For public hosted zones, Route 53 automatically creates a default
    #   SOA record and four NS records for the zone. For more information
    #   about SOA and NS records, see [NS and SOA Records that Route 53
    #   Creates for a Hosted
    #   Zone](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/SOA-NSrecords.html)
    #   in the *Amazon Route 53 Developer Guide*. If you want to use the
    #   same name servers for multiple public hosted zones, you can
    #   optionally associate a reusable delegation set with the hosted zone.
    #   See the `DelegationSetId` element.
    # - If your domain is registered with a registrar other than Route 53,
    #   you must update the name servers with your registrar to make Route
    #   53 the DNS service for the domain. For more information, see
    #   [Migrating DNS Service for an Existing Domain to Amazon Route
    #   53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/MigratingDNS.html)
    #   in the *Amazon Route 53 Developer Guide*.
    #
    # When you submit a `CreateHostedZone` request, the initial status of
    # the 			hosted zone is `PENDING`. For public hosted zones, this means
    # that the NS and 			SOA records are not yet available on all Route 53
    # DNS servers. When the NS and 			SOA records are available, the status
    # of the zone changes to `INSYNC`.
    #
    # The `CreateHostedZone` request requires the caller to have an
    # 				`ec2:DescribeVpcs` permission.
    #
    # **Note:**
    #
    # When creating private hosted zones, the Amazon VPC must belong to the
    # same 				partition where the hosted zone is created. A partition is a
    # group of Amazon Web Services Regions. Each Amazon Web Services account
    # is scoped to one 				partition.
    #
    # The following are the supported partitions:
    #
    # - `aws` - Amazon Web Services Regions
    # - `aws-cn` - China Regions
    # - `aws-us-gov` - Amazon Web Services GovCloud (US) Region
    #
    # For more information, see [Access
    # Management](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # 				in the *Amazon Web Services General Reference*.
    def create_hosted_zone(input : CreateHostedZoneRequest) : CreateHostedZoneResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzone"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateHostedZone", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateHostedZoneResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConflictingDomainExists"   then raise ConflictingDomainExists.from_response(response, body)
      when "DelegationSetNotAvailable" then raise DelegationSetNotAvailable.from_response(response, body)
      when "DelegationSetNotReusable"  then raise DelegationSetNotReusable.from_response(response, body)
      when "HostedZoneAlreadyExists"   then raise HostedZoneAlreadyExists.from_response(response, body)
      when "InvalidDomainName"         then raise InvalidDomainName.from_response(response, body)
      when "InvalidInput"              then raise InvalidInput.from_response(response, body)
      when "InvalidVPCId"              then raise InvalidVPCId.from_response(response, body)
      when "NoSuchDelegationSet"       then raise NoSuchDelegationSet.from_response(response, body)
      when "TooManyHostedZones"        then raise TooManyHostedZones.from_response(response, body)
      else                                  raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_hosted_zone, ::AWS::Route53::CreateHostedZoneRequest, ::AWS::Route53::CreateHostedZoneResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_hosted_zone_request_parts(input : CreateHostedZoneRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzone"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateHostedZone",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a new key-signing key (KSK) associated with a hosted zone. You
    # can only have 			two KSKs per hosted zone.
    def create_key_signing_key(input : CreateKeySigningKeyRequest) : CreateKeySigningKeyResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/keysigningkey"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateKeySigningKey", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateKeySigningKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"     then raise ConcurrentModification.from_response(response, body)
      when "InvalidArgument"            then raise InvalidArgument.from_response(response, body)
      when "InvalidInput"               then raise InvalidInput.from_response(response, body)
      when "InvalidKeySigningKeyName"   then raise InvalidKeySigningKeyName.from_response(response, body)
      when "InvalidKeySigningKeyStatus" then raise InvalidKeySigningKeyStatus.from_response(response, body)
      when "InvalidKMSArn"              then raise InvalidKMSArn.from_response(response, body)
      when "InvalidSigningStatus"       then raise InvalidSigningStatus.from_response(response, body)
      when "KeySigningKeyAlreadyExists" then raise KeySigningKeyAlreadyExists.from_response(response, body)
      when "NoSuchHostedZone"           then raise NoSuchHostedZone.from_response(response, body)
      when "TooManyKeySigningKeys"      then raise TooManyKeySigningKeys.from_response(response, body)
      else                                   raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_key_signing_key, ::AWS::Route53::CreateKeySigningKeyRequest, ::AWS::Route53::CreateKeySigningKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_key_signing_key_request_parts(input : CreateKeySigningKeyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/keysigningkey"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateKeySigningKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a configuration for DNS query logging. After you create a
    # query logging 			configuration, Amazon Route 53 begins to publish log
    # data to an Amazon CloudWatch Logs 			log group.
    #
    # DNS query logs contain information about the queries that Route 53
    # receives for a 			specified public hosted zone, such as the following:
    #
    # - Route 53 edge location that responded to the DNS query
    # - Domain or subdomain that was requested
    # - DNS record type, such as A or AAAA
    # - DNS response code, such as `NoError` or `ServFail`
    #
    # Log Group and Resource Policy
    #
    # Before you create a query logging configuration, perform the following
    # 						operations.
    #
    # **Note:**
    #
    # If you create a query logging configuration using the Route 53
    # 							console, Route 53 performs these operations automatically.
    #
    # - Create a CloudWatch Logs log group, and make note of the ARN, which
    #   you specify when you create a query logging configuration. Note the
    #   following: - You must create the log group in the us-east-1 region.
    #   - You must use the same Amazon Web Services account to create the
    #   log group and the hosted zone that you want to configure query
    #   logging for. - When you create log groups for query logging, we
    #   recommend that you use a consistent prefix, for example:
    #   `/aws/route53/hosted zone name` In the next step, you'll create a
    #   resource policy, which controls access to one or more log groups and
    #   the associated Amazon Web Services resources, such as Route 53
    #   hosted zones. There's a limit on the number of resource policies
    #   that you can create, so we recommend that you use a consistent
    #   prefix so you can use the same resource policy for all the log
    #   groups that you create for query logging.
    # - Create a CloudWatch Logs resource policy, and give it the
    #   permissions that Route 53 needs to create log streams and to send
    #   query logs to log streams. You must create the CloudWatch Logs
    #   resource policy in the us-east-1 region. For the value of
    #   `Resource`, specify the ARN for the log group that you created in
    #   the previous step. To use the same resource policy for all the
    #   CloudWatch Logs log groups that you created for query logging
    #   configurations, replace the hosted zone name with `*`, for example:
    #   `arn:aws:logs:us-east-1:123412341234:log-group:/aws/route53/*` To
    #   avoid the confused deputy problem, a security issue where an entity
    #   without a permission for an action can coerce a more-privileged
    #   entity to perform it, you can optionally limit the permissions that
    #   a service has to a resource in a resource-based policy by supplying
    #   the following values: - For `aws:SourceArn`, supply the hosted zone
    #   ARN used in creating the query logging configuration. For example,
    #   `aws:SourceArn: arn:aws:route53:::hostedzone/hosted zone ID`. - For
    #   `aws:SourceAccount`, supply the account ID for the account that
    #   creates the query logging configuration. For example,
    #   `aws:SourceAccount:111111111111`. For more information, see [The
    #   confused deputy
    #   problem](https://docs.aws.amazon.com/IAM/latest/UserGuide/confused-deputy.html)
    #   in the *Amazon Web Services IAM User Guide*. You can't use the
    #   CloudWatch console to create or edit a resource policy. You must use
    #   the CloudWatch API, one of the Amazon Web Services SDKs, or the CLI.
    #
    # Log Streams and Edge Locations
    #
    # When Route 53 finishes creating the configuration for DNS query
    # logging, 						it does the following:
    #
    # - Creates a log stream for an edge location the first time that the
    #   edge location responds to DNS queries for the specified hosted zone.
    #   That log stream is used to log all queries that Route 53 responds to
    #   for that edge location.
    # - Begins to send query logs to the applicable log stream.
    #
    # The name of each log stream is in the following format:
    #
    # `hosted zone ID/edge location 								code`
    #
    # The edge location code is a three-letter code and an arbitrarily
    # assigned 						number, for example, DFW3. The three-letter code
    # typically corresponds with 						the International Air Transport
    # Association airport code for an airport near 						the edge location.
    # (These abbreviations might change in the future.) For a 						list of
    # edge locations, see "The Route 53 Global Network" on the [Route 53
    # Product Details](http://aws.amazon.com/route53/details/) 						page.
    #
    # Queries That Are Logged
    #
    # Query logs contain only the queries that DNS resolvers forward to
    # Route 						53. If a DNS resolver has already cached the response to a
    # query (such as 						the IP address for a load balancer for
    # example.com), the resolver will 						continue to return the cached
    # response. It doesn't forward another query to 						Route 53 until the
    # TTL for the corresponding resource record set expires. 						Depending
    # on how many DNS queries are submitted for a resource record set,
    # 						and depending on the TTL for that resource record set, query
    # logs might 						contain information about only one query out of every
    # several thousand 						queries that are submitted to DNS. For more
    # information about how DNS works, 						see [Routing 							Internet
    # Traffic to Your Website or Web
    # Application](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/welcome-dns-service.html)
    # in the 							*Amazon Route 53 Developer Guide*.
    #
    # Log File Format
    #
    # For a list of the values in each query log and the format of each
    # value, 						see [Logging DNS
    # 							Queries](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/query-logs.html)
    # in the *Amazon Route 53 Developer 							Guide*.
    #
    # Pricing
    #
    # For information about charges for query logs, see [Amazon CloudWatch
    # Pricing](http://aws.amazon.com/cloudwatch/pricing/).
    #
    # How to Stop Logging
    #
    # If you want Route 53 to stop sending query logs to CloudWatch Logs,
    # delete 						the query logging configuration. For more information,
    # see
    # [DeleteQueryLoggingConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_DeleteQueryLoggingConfig.html).
    def create_query_logging_config(input : CreateQueryLoggingConfigRequest) : CreateQueryLoggingConfigResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/queryloggingconfig"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateQueryLoggingConfig", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateQueryLoggingConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"                   then raise ConcurrentModification.from_response(response, body)
      when "InsufficientCloudWatchLogsResourcePolicy" then raise InsufficientCloudWatchLogsResourcePolicy.from_response(response, body)
      when "InvalidInput"                             then raise InvalidInput.from_response(response, body)
      when "NoSuchCloudWatchLogsLogGroup"             then raise NoSuchCloudWatchLogsLogGroup.from_response(response, body)
      when "NoSuchHostedZone"                         then raise NoSuchHostedZone.from_response(response, body)
      when "QueryLoggingConfigAlreadyExists"          then raise QueryLoggingConfigAlreadyExists.from_response(response, body)
      else                                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_query_logging_config, ::AWS::Route53::CreateQueryLoggingConfigRequest, ::AWS::Route53::CreateQueryLoggingConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_query_logging_config_request_parts(input : CreateQueryLoggingConfigRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/queryloggingconfig"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateQueryLoggingConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates one or more resource record set protections in a hosted zone.
    # A protection applies to every resource record set in the hosted zone
    # that has the specified name and type. While a protection exists, Route
    # 53 rejects any `ChangeResourceRecordSets` request that creates,
    # updates, or deletes a resource record set with that name and type, and
    # returns an `InvalidChangeBatch` error. To change a protected resource
    # record set, first delete its protection by using
    # `DeleteResourceRecordSetProtections`.
    #
    # You can create a protection for a name and type that doesn't have a
    # resource record set yet. In that case, Route 53 also rejects requests
    # to create that resource record set.
    #
    # You can't delete a hosted zone that has protections. To delete the
    # hosted zone, first delete all of its protections by using
    # `DeleteResourceRecordSetProtections`.
    #
    # The request is atomic. Route 53 either creates all of the protections
    # in the request or none of them. If one or more entries fail, the
    # response is an error that lists the failing entries and the reason
    # that each one failed. Route 53 checks for invalid entries before it
    # checks for existing protections, so if any entry is invalid, the error
    # lists only the invalid entries.
    #
    # The error that Route 53 returns depends on the failures:
    #
    # - If every entry already has a protection, Route 53 returns a
    #   `ProtectionAlreadyExists` error.
    # - For any other combination of failures, Route 53 returns an
    #   `InvalidResourceRecordSetProtectionBatch` error.
    #
    # You can specify up to 100 protections in one request. The number of
    # protections that you can have in a hosted zone is limited by a quota.
    # If the request would exceed that quota, Route 53 returns a
    # `LimitsExceeded` error.
    def create_resource_record_set_protections(input : CreateResourceRecordSetProtectionsRequest) : CreateResourceRecordSetProtectionsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "CreateResourceRecordSetProtectionsRequest", "hosted_zone_id"))), "/rrsetprotection"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateResourceRecordSetProtections", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateResourceRecordSetProtectionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                            then raise InvalidInput.from_response(response, body)
      when "InvalidResourceRecordSetProtectionBatch" then raise InvalidResourceRecordSetProtectionBatch.from_response(response, body)
      when "LimitsExceeded"                          then raise LimitsExceeded.from_response(response, body)
      when "NoSuchHostedZone"                        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete"                 then raise PriorRequestNotComplete.from_response(response, body)
      when "ProtectionAlreadyExists"                 then raise ProtectionAlreadyExists.from_response(response, body)
      else                                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_resource_record_set_protections, ::AWS::Route53::CreateResourceRecordSetProtectionsRequest, ::AWS::Route53::CreateResourceRecordSetProtectionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_resource_record_set_protections_request_parts(input : CreateResourceRecordSetProtectionsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "CreateResourceRecordSetProtectionsRequest", "hosted_zone_id"))), "/rrsetprotection"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateResourceRecordSetProtections",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a delegation set (a group of four name servers) that can be
    # reused by multiple 			hosted zones that were created by the same
    # Amazon Web Services account.
    #
    # You can also create a reusable delegation set that uses the four name
    # servers that are 			associated with an existing hosted zone. Specify
    # the hosted zone ID in the 				`CreateReusableDelegationSet` request.
    #
    # **Note:**
    #
    # You can't associate a reusable delegation set with a private hosted
    # zone.
    #
    # For information about using a reusable delegation set to configure
    # white label name 			servers, see [Configuring White 				Label Name
    # Servers](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/white-label-name-servers.html).
    #
    # The process for migrating existing hosted zones to use a reusable
    # delegation set is 			comparable to the process for configuring white
    # label name servers. You need to perform 			the following steps:
    #
    # - Create a reusable delegation set.
    # - Recreate hosted zones, and reduce the TTL to 60 seconds or less.
    # - Recreate resource record sets in the new hosted zones.
    # - Change the registrar's name servers to use the name servers for the
    #   new hosted zones.
    # - Monitor traffic for the website or application.
    # - Change TTLs back to their original values.
    #
    # If you want to migrate existing hosted zones to use a reusable
    # delegation set, the 			existing hosted zones can't use any of the name
    # servers that are assigned to the 			reusable delegation set. If one or
    # more hosted zones do use one or more name servers 			that are assigned
    # to the reusable delegation set, you can do one of the 			following:
    #
    # - For small numbers of hosted zones—up to a few hundred—it's
    #   relatively easy to create reusable delegation sets until you get one
    #   that has four name servers that don't overlap with any of the name
    #   servers in your hosted zones.
    # - For larger numbers of hosted zones, the easiest solution is to use
    #   more than one reusable delegation set.
    # - For larger numbers of hosted zones, you can also migrate hosted
    #   zones that have overlapping name servers to hosted zones that don't
    #   have overlapping name servers, then migrate the hosted zones again
    #   to use the reusable delegation set.
    def create_reusable_delegation_set(input : CreateReusableDelegationSetRequest) : CreateReusableDelegationSetResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/delegationset"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateReusableDelegationSet", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateReusableDelegationSetResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "DelegationSetAlreadyCreated"  then raise DelegationSetAlreadyCreated.from_response(response, body)
      when "DelegationSetAlreadyReusable" then raise DelegationSetAlreadyReusable.from_response(response, body)
      when "DelegationSetNotAvailable"    then raise DelegationSetNotAvailable.from_response(response, body)
      when "HostedZoneNotFound"           then raise HostedZoneNotFound.from_response(response, body)
      when "InvalidArgument"              then raise InvalidArgument.from_response(response, body)
      when "InvalidInput"                 then raise InvalidInput.from_response(response, body)
      when "LimitsExceeded"               then raise LimitsExceeded.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_reusable_delegation_set, ::AWS::Route53::CreateReusableDelegationSetRequest, ::AWS::Route53::CreateReusableDelegationSetResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_reusable_delegation_set_request_parts(input : CreateReusableDelegationSetRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/delegationset"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateReusableDelegationSet",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a traffic policy, which you use to create multiple DNS
    # resource record sets 			for one domain name (such as example.com) or
    # one subdomain name (such as 			www.example.com).
    def create_traffic_policy(input : CreateTrafficPolicyRequest) : CreateTrafficPolicyResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicy"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateTrafficPolicy", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateTrafficPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                 then raise InvalidInput.from_response(response, body)
      when "InvalidTrafficPolicyDocument" then raise InvalidTrafficPolicyDocument.from_response(response, body)
      when "TooManyTrafficPolicies"       then raise TooManyTrafficPolicies.from_response(response, body)
      when "TrafficPolicyAlreadyExists"   then raise TrafficPolicyAlreadyExists.from_response(response, body)
      else                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_traffic_policy, ::AWS::Route53::CreateTrafficPolicyRequest, ::AWS::Route53::CreateTrafficPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_traffic_policy_request_parts(input : CreateTrafficPolicyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicy"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateTrafficPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates resource record sets in a specified hosted zone based on the
    # settings in a 			specified traffic policy version. In addition,
    # `CreateTrafficPolicyInstance` 			associates the resource record sets
    # with a specified domain name (such as example.com) 			or subdomain
    # name (such as www.example.com). Amazon Route 53 responds to DNS
    # queries for 			the domain or subdomain name by using the resource
    # record sets that 				`CreateTrafficPolicyInstance` created.
    #
    # **Note:**
    #
    # After you submit an `CreateTrafficPolicyInstance` request, there's a
    # 				brief delay while Amazon Route 53 creates the resource record sets
    # that are 				specified in the traffic policy definition. 				Use
    # `GetTrafficPolicyInstance` with the `id` of new traffic policy
    # instance to confirm that the `CreateTrafficPolicyInstance` 				request
    # completed successfully. For more information, see the 				`State`
    # response element.
    def create_traffic_policy_instance(input : CreateTrafficPolicyInstanceRequest) : CreateTrafficPolicyInstanceResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstance"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateTrafficPolicyInstance", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateTrafficPolicyInstanceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                       then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone"                   then raise NoSuchHostedZone.from_response(response, body)
      when "NoSuchTrafficPolicy"                then raise NoSuchTrafficPolicy.from_response(response, body)
      when "TooManyTrafficPolicyInstances"      then raise TooManyTrafficPolicyInstances.from_response(response, body)
      when "TrafficPolicyInstanceAlreadyExists" then raise TrafficPolicyInstanceAlreadyExists.from_response(response, body)
      else                                           raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_traffic_policy_instance, ::AWS::Route53::CreateTrafficPolicyInstanceRequest, ::AWS::Route53::CreateTrafficPolicyInstanceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_traffic_policy_instance_request_parts(input : CreateTrafficPolicyInstanceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstance"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateTrafficPolicyInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Creates a new version of an existing traffic policy. When you create a
    # new version of 			a traffic policy, you specify the ID of the traffic
    # policy that you want to update and a 			JSON-formatted document that
    # describes the new version. You use traffic policies to 			create
    # multiple DNS resource record sets for one domain name (such as
    # example.com) or 			one subdomain name (such as www.example.com). You
    # can create a maximum of 1000 versions 			of a traffic policy. If you
    # reach the limit and need to create another version, you'll 			need to
    # start a new traffic policy.
    def create_traffic_policy_version(input : CreateTrafficPolicyVersionRequest) : CreateTrafficPolicyVersionResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "CreateTrafficPolicyVersionRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateTrafficPolicyVersion", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateTrafficPolicyVersionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"                       then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                                 then raise InvalidInput.from_response(response, body)
      when "InvalidTrafficPolicyDocument"                 then raise InvalidTrafficPolicyDocument.from_response(response, body)
      when "NoSuchTrafficPolicy"                          then raise NoSuchTrafficPolicy.from_response(response, body)
      when "TooManyTrafficPolicyVersionsForCurrentPolicy" then raise TooManyTrafficPolicyVersionsForCurrentPolicy.from_response(response, body)
      else                                                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_traffic_policy_version, ::AWS::Route53::CreateTrafficPolicyVersionRequest, ::AWS::Route53::CreateTrafficPolicyVersionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_traffic_policy_version_request_parts(input : CreateTrafficPolicyVersionRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "CreateTrafficPolicyVersionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateTrafficPolicyVersion",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Authorizes the Amazon Web Services account that created a specified
    # VPC to submit an 				`AssociateVPCWithHostedZone` request to associate
    # the VPC with a 			specified hosted zone that was created by a
    # different account. To submit a 				`CreateVPCAssociationAuthorization`
    # request, you must use the account 			that created the hosted zone.
    # After you authorize the association, use the account that 			created
    # the VPC to submit an `AssociateVPCWithHostedZone` request.
    #
    # **Note:**
    #
    # If you want to associate multiple VPCs that you created by using one
    # account with 				a hosted zone that you created by using a different
    # account, you must submit one 				authorization request for each VPC.
    def create_vpc_association_authorization(input : CreateVPCAssociationAuthorizationRequest) : CreateVPCAssociationAuthorizationResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "CreateVPCAssociationAuthorizationRequest", "hosted_zone_id"))), "/authorizevpcassociation"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "CreateVPCAssociationAuthorization", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return CreateVPCAssociationAuthorizationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"              then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                        then raise InvalidInput.from_response(response, body)
      when "InvalidVPCId"                        then raise InvalidVPCId.from_response(response, body)
      when "NoSuchHostedZone"                    then raise NoSuchHostedZone.from_response(response, body)
      when "TooManyVPCAssociationAuthorizations" then raise TooManyVPCAssociationAuthorizations.from_response(response, body)
      else                                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:create_vpc_association_authorization, ::AWS::Route53::CreateVPCAssociationAuthorizationRequest, ::AWS::Route53::CreateVPCAssociationAuthorizationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _create_vpc_association_authorization_request_parts(input : CreateVPCAssociationAuthorizationRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "CreateVPCAssociationAuthorizationRequest", "hosted_zone_id"))), "/authorizevpcassociation"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "CreateVPCAssociationAuthorization",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Deactivates a key-signing key (KSK) so that it will not be used for
    # signing by DNSSEC. 			This operation changes the KSK status to
    # `INACTIVE`.
    def deactivate_key_signing_key(input : DeactivateKeySigningKeyRequest) : DeactivateKeySigningKeyResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/keysigningkey/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeactivateKeySigningKeyRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeactivateKeySigningKeyRequest", "name"))), "/deactivate"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "DeactivateKeySigningKey", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeactivateKeySigningKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"        then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                  then raise InvalidInput.from_response(response, body)
      when "InvalidKeySigningKeyStatus"    then raise InvalidKeySigningKeyStatus.from_response(response, body)
      when "InvalidSigningStatus"          then raise InvalidSigningStatus.from_response(response, body)
      when "KeySigningKeyInParentDSRecord" then raise KeySigningKeyInParentDSRecord.from_response(response, body)
      when "KeySigningKeyInUse"            then raise KeySigningKeyInUse.from_response(response, body)
      when "NoSuchKeySigningKey"           then raise NoSuchKeySigningKey.from_response(response, body)
      else                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:deactivate_key_signing_key, ::AWS::Route53::DeactivateKeySigningKeyRequest, ::AWS::Route53::DeactivateKeySigningKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _deactivate_key_signing_key_request_parts(input : DeactivateKeySigningKeyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/keysigningkey/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeactivateKeySigningKeyRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeactivateKeySigningKeyRequest", "name"))), "/deactivate"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DeactivateKeySigningKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a CIDR collection in the current Amazon Web Services account.
    # The collection 			must be empty before it can be deleted.
    def delete_cidr_collection(input : DeleteCidrCollectionRequest) : DeleteCidrCollectionResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteCidrCollectionRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteCidrCollection", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteCidrCollectionResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "CidrCollectionInUseException"  then raise CidrCollectionInUseException.from_response(response, body)
      when "ConcurrentModification"        then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                  then raise InvalidInput.from_response(response, body)
      when "NoSuchCidrCollectionException" then raise NoSuchCidrCollectionException.from_response(response, body)
      else                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_cidr_collection, ::AWS::Route53::DeleteCidrCollectionRequest, ::AWS::Route53::DeleteCidrCollectionResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_cidr_collection_request_parts(input : DeleteCidrCollectionRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteCidrCollectionRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteCidrCollection",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a health check.
    #
    # **Important:**
    #
    # Amazon Route 53 does not prevent you from deleting a health check even
    # if the 				health check is associated with one or more resource record
    # sets. If you delete a 				health check and you don't update the
    # associated resource record sets, the future 				status of the health
    # check can't be predicted and may change. This will affect the
    # 				routing of DNS queries for your DNS failover configuration. For
    # more information, 				see [Replacing and Deleting Health
    # Checks](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/health-checks-creating-deleting.html#health-checks-deleting.html)
    # in the *Amazon Route 53 					Developer Guide*.
    #
    # If you're using Cloud Map and you configured Cloud Map to create a
    # Route 53 			health check when you register an instance, you can't use
    # the Route 53 				`DeleteHealthCheck` command to delete the health
    # check. The health check 			is deleted automatically when you
    # deregister the instance; there can be a delay of 			several hours
    # before the health check is deleted from Route 53.
    def delete_health_check(input : DeleteHealthCheckRequest) : DeleteHealthCheckResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "DeleteHealthCheckRequest", "health_check_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteHealthCheck", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteHealthCheckResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "HealthCheckInUse"  then raise HealthCheckInUse.from_response(response, body)
      when "InvalidInput"      then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck" then raise NoSuchHealthCheck.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_health_check, ::AWS::Route53::DeleteHealthCheckRequest, ::AWS::Route53::DeleteHealthCheckResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_health_check_request_parts(input : DeleteHealthCheckRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "DeleteHealthCheckRequest", "health_check_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteHealthCheck",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a health check source. Before you delete a health check
    # source, delete or update any health checks that reference it.
    # Otherwise, the request fails with `InvalidInput`. The request also
    # fails with `InvalidInput` if the status of the health check source is
    # `CREATE_PENDING` or `CREATE_IN_PROGRESS`. Wait until the status is
    # `CREATE_COMPLETED` or `CREATE_FAILED`, and then try again.
    #
    # Route 53 deletes a health check source asynchronously, and the
    # initial `HealthCheckSourceStatus` is `DELETE_PENDING`. Call
    # `GetHealthCheckSource` to track progress. After the deletion
    # completes, `GetHealthCheckSource` returns `NoSuchHealthCheckSource`
    # and the health check source no longer appears in the results of
    # `ListHealthCheckSources`. If you delete a health check source that is
    # already deleted, the request fails with `NoSuchHealthCheckSource`.
    #
    # To use this operation, you must have the
    # `route53:DeleteHealthCheckSource` permission. You must also have
    # permission to create a service-linked role.
    def delete_health_check_source(input : DeleteHealthCheckSourceRequest) : DeleteHealthCheckSourceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthchecksource/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_source_id, "DeleteHealthCheckSourceRequest", "health_check_source_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteHealthCheckSource", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteHealthCheckSourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheckSource" then raise NoSuchHealthCheckSource.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_health_check_source, ::AWS::Route53::DeleteHealthCheckSourceRequest, ::AWS::Route53::DeleteHealthCheckSourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_health_check_source_request_parts(input : DeleteHealthCheckSourceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthchecksource/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_source_id, "DeleteHealthCheckSourceRequest", "health_check_source_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteHealthCheckSource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a hosted zone.
    #
    # If the hosted zone was created by another service, such as Cloud Map,
    # see 				[Deleting Public Hosted Zones That Were Created by Another
    # Service](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DeleteHostedZone.html#delete-public-hosted-zone-created-by-another-service)
    # in the 					*Amazon Route 53 Developer Guide* for information
    # 			about how to delete it. (The process is the same for public and
    # private hosted zones 			that were created by another service.)
    #
    # If you want to keep your domain registration but you want to stop
    # routing internet 			traffic to your website or web application, we
    # recommend that you delete resource record 			sets in the hosted zone
    # instead of deleting the hosted zone.
    #
    # **Important:**
    #
    # If you delete a hosted zone, you can't undelete it. You must create a
    # new hosted 				zone and update the name servers for your domain
    # registration, which can require up 				to 48 hours to take effect. (If
    # you delegated responsibility for a subdomain to a 				hosted zone and
    # you delete the child hosted zone, you must update the name servers
    # 				in the parent hosted zone.) In addition, if you delete a hosted
    # zone, someone could 				hijack the domain and route traffic to their
    # own resources using your domain 				name.
    #
    # If you want to avoid the monthly charge for the hosted zone, you can
    # transfer DNS 			service for the domain to a free DNS service. When you
    # transfer DNS service, you have to 			update the name servers for the
    # domain registration. If the domain is registered with 				Route 53,
    # see
    # [UpdateDomainNameservers](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_UpdateDomainNameservers.html)
    # for information about how to replace Route 53 name servers with name
    # servers for the new DNS service. If the domain is 			registered with
    # another registrar, use the method provided by the registrar to update
    # 			name servers for the domain registration. For more information,
    # perform an internet 			search on "free DNS service."
    #
    # You can delete a hosted zone only if it contains only the default SOA
    # and NS records 			and has DNSSEC signing disabled. If the hosted zone
    # contains other records or has DNSSEC 			enabled, you must delete the
    # records and disable DNSSEC before deletion. Attempting to 			delete a
    # hosted zone with additional records or DNSSEC enabled returns a
    # 				`HostedZoneNotEmpty` error. For information about deleting
    # records, see
    # 				[ChangeResourceRecordSets](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ChangeResourceRecordSets.html).
    #
    # You also can't delete a hosted zone that has resource record set
    # protections. To see 			the protections in a hosted zone, use
    # `ListResourceRecordSetProtections`. To 			delete them, use
    # `DeleteResourceRecordSetProtections`.
    #
    # To verify that the hosted zone has been deleted, do one of the
    # following:
    #
    # - Use the `GetHostedZone` action to request information about the
    #   hosted zone.
    # - Use the `ListHostedZones` action to get a list of the hosted zones
    #   associated with the current Amazon Web Services account.
    def delete_hosted_zone(input : DeleteHostedZoneRequest) : DeleteHostedZoneResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteHostedZoneRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteHostedZone", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteHostedZoneResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "HostedZoneNotEmpty"      then raise HostedZoneNotEmpty.from_response(response, body)
      when "InvalidDomainName"       then raise InvalidDomainName.from_response(response, body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_hosted_zone, ::AWS::Route53::DeleteHostedZoneRequest, ::AWS::Route53::DeleteHostedZoneResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_hosted_zone_request_parts(input : DeleteHostedZoneRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteHostedZoneRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteHostedZone",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a key-signing key (KSK). Before you can delete a KSK, you must
    # deactivate it. 			The KSK must be deactivated before you can delete it
    # regardless of whether the hosted 			zone is enabled for DNSSEC
    # signing.
    #
    # You can use
    # [DeactivateKeySigningKey](https://docs.aws.amazon.com/Route53/latest/APIReference/API_DeactivateKeySigningKey.html)
    # to deactivate the key before you delete it.
    #
    # Use
    # [GetDNSSEC](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetDNSSEC.html)
    # to verify that the KSK is in an `INACTIVE` 			status.
    def delete_key_signing_key(input : DeleteKeySigningKeyRequest) : DeleteKeySigningKeyResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/keysigningkey/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeleteKeySigningKeyRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteKeySigningKeyRequest", "name")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteKeySigningKey", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteKeySigningKeyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"     then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"               then raise InvalidInput.from_response(response, body)
      when "InvalidKeySigningKeyStatus" then raise InvalidKeySigningKeyStatus.from_response(response, body)
      when "InvalidKMSArn"              then raise InvalidKMSArn.from_response(response, body)
      when "InvalidSigningStatus"       then raise InvalidSigningStatus.from_response(response, body)
      when "NoSuchKeySigningKey"        then raise NoSuchKeySigningKey.from_response(response, body)
      else                                   raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_key_signing_key, ::AWS::Route53::DeleteKeySigningKeyRequest, ::AWS::Route53::DeleteKeySigningKeyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_key_signing_key_request_parts(input : DeleteKeySigningKeyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/keysigningkey/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeleteKeySigningKeyRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.name, "DeleteKeySigningKeyRequest", "name")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteKeySigningKey",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a configuration for DNS query logging. If you delete a
    # configuration, Amazon 			Route 53 stops sending query logs to
    # CloudWatch Logs. Route 53 doesn't delete any logs 			that are already
    # in CloudWatch Logs.
    #
    # For more information about DNS query logs, see
    # [CreateQueryLoggingConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateQueryLoggingConfig.html).
    def delete_query_logging_config(input : DeleteQueryLoggingConfigRequest) : DeleteQueryLoggingConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/queryloggingconfig/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteQueryLoggingConfigRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteQueryLoggingConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteQueryLoggingConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"   then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "NoSuchQueryLoggingConfig" then raise NoSuchQueryLoggingConfig.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_query_logging_config, ::AWS::Route53::DeleteQueryLoggingConfigRequest, ::AWS::Route53::DeleteQueryLoggingConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_query_logging_config_request_parts(input : DeleteQueryLoggingConfigRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/queryloggingconfig/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteQueryLoggingConfigRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteQueryLoggingConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes one or more resource record set protections from a hosted
    # zone. After a protection is deleted, you can change the resource
    # record sets that have that name and type by using
    # `ChangeResourceRecordSets`.
    #
    # The request is atomic. Route 53 either deletes all of the protections
    # in the request or none of them. If one or more entries fail, for
    # example because no protection exists for the specified name and type,
    # Route 53 returns an `InvalidResourceRecordSetProtectionBatch` error
    # that lists the failing entries and the reason that each one failed.
    #
    # You can specify up to 100 protections in one request.
    def delete_resource_record_set_protections(input : DeleteResourceRecordSetProtectionsRequest) : DeleteResourceRecordSetProtectionsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeleteResourceRecordSetProtectionsRequest", "hosted_zone_id"))), "/rrsetprotection/delete"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "DeleteResourceRecordSetProtections", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteResourceRecordSetProtectionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                            then raise InvalidInput.from_response(response, body)
      when "InvalidResourceRecordSetProtectionBatch" then raise InvalidResourceRecordSetProtectionBatch.from_response(response, body)
      when "NoSuchHostedZone"                        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete"                 then raise PriorRequestNotComplete.from_response(response, body)
      else                                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_resource_record_set_protections, ::AWS::Route53::DeleteResourceRecordSetProtectionsRequest, ::AWS::Route53::DeleteResourceRecordSetProtectionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_resource_record_set_protections_request_parts(input : DeleteResourceRecordSetProtectionsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeleteResourceRecordSetProtectionsRequest", "hosted_zone_id"))), "/rrsetprotection/delete"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DeleteResourceRecordSetProtections",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Deletes a reusable delegation set.
    #
    # **Important:**
    #
    # You can delete a reusable delegation set only if it isn't associated
    # with any 				hosted zones.
    #
    # To verify that the reusable delegation set is not associated with any
    # hosted zones, 			submit a
    # [GetReusableDelegationSet](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetReusableDelegationSet.html)
    # request and specify the ID of the reusable 			delegation set that you
    # want to delete.
    def delete_reusable_delegation_set(input : DeleteReusableDelegationSetRequest) : DeleteReusableDelegationSetResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/delegationset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteReusableDelegationSetRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteReusableDelegationSet", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteReusableDelegationSetResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "DelegationSetInUse"       then raise DelegationSetInUse.from_response(response, body)
      when "DelegationSetNotReusable" then raise DelegationSetNotReusable.from_response(response, body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "NoSuchDelegationSet"      then raise NoSuchDelegationSet.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_reusable_delegation_set, ::AWS::Route53::DeleteReusableDelegationSetRequest, ::AWS::Route53::DeleteReusableDelegationSetResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_reusable_delegation_set_request_parts(input : DeleteReusableDelegationSetRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/delegationset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteReusableDelegationSetRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteReusableDelegationSet",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a traffic policy.
    #
    # When you delete a traffic policy, Route 53 sets a flag on the policy
    # to indicate that 			it has been deleted. However, Route 53 never fully
    # deletes the traffic policy. Note the 			following:
    #
    # - Deleted traffic policies aren't listed if you run
    #   [ListTrafficPolicies](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListTrafficPolicies.html).
    # - There's no way to get a list of deleted policies.
    # - If you retain the ID of the policy, you can get information about
    #   the policy, including the traffic policy document, by running
    #   [GetTrafficPolicy](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GetTrafficPolicy.html).
    def delete_traffic_policy(input : DeleteTrafficPolicyRequest) : DeleteTrafficPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteTrafficPolicyRequest", "id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.version, "DeleteTrafficPolicyRequest", "version")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteTrafficPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteTrafficPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification" then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicy"    then raise NoSuchTrafficPolicy.from_response(response, body)
      when "TrafficPolicyInUse"     then raise TrafficPolicyInUse.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_traffic_policy, ::AWS::Route53::DeleteTrafficPolicyRequest, ::AWS::Route53::DeleteTrafficPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_traffic_policy_request_parts(input : DeleteTrafficPolicyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteTrafficPolicyRequest", "id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.version, "DeleteTrafficPolicyRequest", "version")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteTrafficPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Deletes a traffic policy instance and all of the resource record sets
    # that Amazon 			Route 53 created when you created the instance.
    #
    # **Note:**
    #
    # In the Route 53 console, traffic policy instances are known as policy
    # 				records.
    def delete_traffic_policy_instance(input : DeleteTrafficPolicyInstanceRequest) : DeleteTrafficPolicyInstanceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicyinstance/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteTrafficPolicyInstanceRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("DELETE", path, "DeleteTrafficPolicyInstance", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteTrafficPolicyInstanceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicyInstance" then raise NoSuchTrafficPolicyInstance.from_response(response, body)
      when "PriorRequestNotComplete"     then raise PriorRequestNotComplete.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_traffic_policy_instance, ::AWS::Route53::DeleteTrafficPolicyInstanceRequest, ::AWS::Route53::DeleteTrafficPolicyInstanceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_traffic_policy_instance_request_parts(input : DeleteTrafficPolicyInstanceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicyinstance/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "DeleteTrafficPolicyInstanceRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "DELETE",
        operation_name: "DeleteTrafficPolicyInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Removes authorization to submit an `AssociateVPCWithHostedZone`
    # request to 			associate a specified VPC with a hosted zone that was
    # created by a different account. 			You must use the account that
    # created the hosted zone to submit a
    # 				`DeleteVPCAssociationAuthorization` request.
    #
    # **Important:**
    #
    # Sending this request only prevents the Amazon Web Services account
    # that created the 				VPC from associating the VPC with the Amazon
    # Route 53 hosted zone in the future. If 				the VPC is already
    # associated with the hosted zone,
    # 					`DeleteVPCAssociationAuthorization` won't disassociate the VPC
    # from 				the hosted zone. If you want to delete an existing
    # association, use 					`DisassociateVPCFromHostedZone`.
    def delete_vpc_association_authorization(input : DeleteVPCAssociationAuthorizationRequest) : DeleteVPCAssociationAuthorizationResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeleteVPCAssociationAuthorizationRequest", "hosted_zone_id"))), "/deauthorizevpcassociation"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "DeleteVPCAssociationAuthorization", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DeleteVPCAssociationAuthorizationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"              then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"                        then raise InvalidInput.from_response(response, body)
      when "InvalidVPCId"                        then raise InvalidVPCId.from_response(response, body)
      when "NoSuchHostedZone"                    then raise NoSuchHostedZone.from_response(response, body)
      when "VPCAssociationAuthorizationNotFound" then raise VPCAssociationAuthorizationNotFound.from_response(response, body)
      else                                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:delete_vpc_association_authorization, ::AWS::Route53::DeleteVPCAssociationAuthorizationRequest, ::AWS::Route53::DeleteVPCAssociationAuthorizationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _delete_vpc_association_authorization_request_parts(input : DeleteVPCAssociationAuthorizationRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DeleteVPCAssociationAuthorizationRequest", "hosted_zone_id"))), "/deauthorizevpcassociation"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DeleteVPCAssociationAuthorization",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Disables DNSSEC signing in a specific hosted zone. This action does
    # not deactivate any 			key-signing keys (KSKs) that are active in the
    # hosted zone.
    def disable_hosted_zone_dnssec(input : DisableHostedZoneDNSSECRequest) : DisableHostedZoneDNSSECResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DisableHostedZoneDNSSECRequest", "hosted_zone_id"))), "/disable-dnssec"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "DisableHostedZoneDNSSEC", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DisableHostedZoneDNSSECResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"        then raise ConcurrentModification.from_response(response, body)
      when "DNSSECNotFound"                then raise DNSSECNotFound.from_response(response, body)
      when "InvalidArgument"               then raise InvalidArgument.from_response(response, body)
      when "InvalidInput"                  then raise InvalidInput.from_response(response, body)
      when "InvalidKeySigningKeyStatus"    then raise InvalidKeySigningKeyStatus.from_response(response, body)
      when "InvalidKMSArn"                 then raise InvalidKMSArn.from_response(response, body)
      when "KeySigningKeyInParentDSRecord" then raise KeySigningKeyInParentDSRecord.from_response(response, body)
      when "NoSuchHostedZone"              then raise NoSuchHostedZone.from_response(response, body)
      else                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:disable_hosted_zone_dnssec, ::AWS::Route53::DisableHostedZoneDNSSECRequest, ::AWS::Route53::DisableHostedZoneDNSSECResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _disable_hosted_zone_dnssec_request_parts(input : DisableHostedZoneDNSSECRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DisableHostedZoneDNSSECRequest", "hosted_zone_id"))), "/disable-dnssec"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DisableHostedZoneDNSSEC",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Disassociates an Amazon Virtual Private Cloud (Amazon VPC) from an
    # Amazon Route 53 			private hosted zone. Note the following:
    #
    # - You can't disassociate the last Amazon VPC from a private hosted
    #   zone.
    # - You can't convert a private hosted zone into a public hosted zone.
    # - You can submit a `DisassociateVPCFromHostedZone` request using
    #   either the account that created the hosted zone or the account that
    #   created the Amazon VPC.
    # - Some services, such as Cloud Map and Amazon Elastic File System
    #   (Amazon EFS) automatically create hosted zones and associate VPCs
    #   with the hosted zones. A service can create a hosted zone using your
    #   account or using its own account. You can disassociate a VPC from a
    #   hosted zone only if the service created the hosted zone using your
    #   account. When you run
    #   [DisassociateVPCFromHostedZone](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListHostedZonesByVPC.html),
    #   if the hosted zone has a value for `OwningAccount`, you can use
    #   `DisassociateVPCFromHostedZone`. If the hosted zone has a value for
    #   `OwningService`, you can't use `DisassociateVPCFromHostedZone`.
    #
    # **Note:**
    #
    # When revoking access, the hosted zone and the Amazon VPC must belong
    # to 				the same partition. A partition is a group of Amazon Web
    # Services Regions. Each 					Amazon Web Services account is scoped to
    # one partition.
    #
    # The following are the supported partitions:
    #
    # - `aws` - Amazon Web Services Regions
    # - `aws-cn` - China Regions
    # - `aws-us-gov` - Amazon Web Services GovCloud (US) Region
    #
    # For more information, see [Access
    # Management](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # 				in the *Amazon Web Services General Reference*.
    def disassociate_vpc_from_hosted_zone(input : DisassociateVPCFromHostedZoneRequest) : DisassociateVPCFromHostedZoneResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DisassociateVPCFromHostedZoneRequest", "hosted_zone_id"))), "/disassociatevpc"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "DisassociateVPCFromHostedZone", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return DisassociateVPCFromHostedZoneResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidVPCId"           then raise InvalidVPCId.from_response(response, body)
      when "LastVPCAssociation"     then raise LastVPCAssociation.from_response(response, body)
      when "NoSuchHostedZone"       then raise NoSuchHostedZone.from_response(response, body)
      when "VPCAssociationNotFound" then raise VPCAssociationNotFound.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:disassociate_vpc_from_hosted_zone, ::AWS::Route53::DisassociateVPCFromHostedZoneRequest, ::AWS::Route53::DisassociateVPCFromHostedZoneResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _disassociate_vpc_from_hosted_zone_request_parts(input : DisassociateVPCFromHostedZoneRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "DisassociateVPCFromHostedZoneRequest", "hosted_zone_id"))), "/disassociatevpc"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DisassociateVPCFromHostedZone",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Enables DNSSEC signing in a specific hosted zone.
    def enable_hosted_zone_dnssec(input : EnableHostedZoneDNSSECRequest) : EnableHostedZoneDNSSECResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "EnableHostedZoneDNSSECRequest", "hosted_zone_id"))), "/enable-dnssec"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "EnableHostedZoneDNSSEC", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return EnableHostedZoneDNSSECResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification"                then raise ConcurrentModification.from_response(response, body)
      when "DNSSECNotFound"                        then raise DNSSECNotFound.from_response(response, body)
      when "HostedZonePartiallyDelegated"          then raise HostedZonePartiallyDelegated.from_response(response, body)
      when "InvalidArgument"                       then raise InvalidArgument.from_response(response, body)
      when "InvalidInput"                          then raise InvalidInput.from_response(response, body)
      when "InvalidKeySigningKeyStatus"            then raise InvalidKeySigningKeyStatus.from_response(response, body)
      when "InvalidKMSArn"                         then raise InvalidKMSArn.from_response(response, body)
      when "KeySigningKeyWithActiveStatusNotFound" then raise KeySigningKeyWithActiveStatusNotFound.from_response(response, body)
      when "NoSuchHostedZone"                      then raise NoSuchHostedZone.from_response(response, body)
      else                                              raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:enable_hosted_zone_dnssec, ::AWS::Route53::EnableHostedZoneDNSSECRequest, ::AWS::Route53::EnableHostedZoneDNSSECResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _enable_hosted_zone_dnssec_request_parts(input : EnableHostedZoneDNSSECRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "EnableHostedZoneDNSSECRequest", "hosted_zone_id"))), "/enable-dnssec"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "EnableHostedZoneDNSSEC",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the specified limit for the current account, for example, the
    # maximum number of 			health checks that you can create using the
    # account.
    #
    # For the default limit, see
    # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
    # in the 				*Amazon Route 53 Developer Guide*. To request a higher
    # limit, 				[open a
    # case](https://console.aws.amazon.com/support/home#/case/create?issueType=service-limit-increase&limitType=service-code-route53).
    #
    # **Note:**
    #
    # You can also view account limits in Amazon Web Services Trusted
    # Advisor. Sign in to 				the Amazon Web Services Management Console and
    # open the Trusted Advisor console at
    # [https://console.aws.amazon.com/trustedadvisor/](https://console.aws.amazon.com/trustedadvisor).
    # Then choose **Service limits** in the navigation pane.
    def get_account_limit(input : GetAccountLimitRequest) : GetAccountLimitResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/accountlimit/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.type_, "GetAccountLimitRequest", "type_")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetAccountLimit", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetAccountLimitResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_account_limit, ::AWS::Route53::GetAccountLimitRequest, ::AWS::Route53::GetAccountLimitResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_account_limit_request_parts(input : GetAccountLimitRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/accountlimit/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.type_, "GetAccountLimitRequest", "type_")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetAccountLimit",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns the current status of a change batch request. The status is
    # one of the 			following values:
    #
    # - `PENDING` indicates that the changes in this request have not
    #   propagated to all Amazon Route 53 DNS servers managing the hosted
    #   zone. This is the initial status of all change batch requests.
    # - `INSYNC` indicates that the changes have propagated to all Route 53
    #   DNS servers managing the hosted zone.
    def get_change(input : GetChangeRequest) : GetChangeResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/change/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetChangeRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetChange", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetChangeResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      when "NoSuchChange" then raise NoSuchChange.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_change, ::AWS::Route53::GetChangeRequest, ::AWS::Route53::GetChangeResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_change_request_parts(input : GetChangeRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/change/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetChangeRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetChange",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Route 53 does not perform authorization for this API because it
    # retrieves information 			that is already available to the public.
    #
    # **Important:**
    #
    # `GetCheckerIpRanges` still works, but we recommend that you download
    # 				ip-ranges.json, which includes IP address ranges for all Amazon
    # Web Services 				services. For more information, see [IP Address
    # Ranges 					of Amazon Route 53
    # Servers](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/route-53-ip-addresses.html)
    # in the *Amazon Route 53 Developer 					Guide*.
    def get_checker_ip_ranges(input : GetCheckerIpRangesRequest) : GetCheckerIpRangesResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/checkeripranges"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetCheckerIpRanges", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetCheckerIpRangesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_checker_ip_ranges, ::AWS::Route53::GetCheckerIpRangesRequest, ::AWS::Route53::GetCheckerIpRangesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_checker_ip_ranges_request_parts(input : GetCheckerIpRangesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/checkeripranges"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetCheckerIpRanges",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns information about DNSSEC for a specific hosted zone, including
    # the key-signing 			keys (KSKs) in the hosted zone.
    def get_dnssec(input : GetDNSSECRequest) : GetDNSSECResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "GetDNSSECRequest", "hosted_zone_id"))), "/dnssec"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetDNSSEC", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetDNSSECResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidArgument"  then raise InvalidArgument.from_response(response, body)
      when "InvalidInput"     then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone" then raise NoSuchHostedZone.from_response(response, body)
      else                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_dnssec, ::AWS::Route53::GetDNSSECRequest, ::AWS::Route53::GetDNSSECResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_dnssec_request_parts(input : GetDNSSECRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "GetDNSSECRequest", "hosted_zone_id"))), "/dnssec"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetDNSSEC",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about whether a specified geographic location is
    # supported for Amazon 			Route 53 geolocation resource record sets.
    #
    # Route 53 does not perform authorization for this API because it
    # retrieves information 			that is already available to the public.
    #
    # Use the following syntax to determine whether a continent is supported
    # for 			geolocation:
    #
    # `GET /2013-04-01/geolocation?continentcode=two-letter abbreviation for
    # 					a continent`
    #
    # Use the following syntax to determine whether a country is supported
    # for 			geolocation:
    #
    # `GET /2013-04-01/geolocation?countrycode=two-character country
    # 					code`
    #
    # Use the following syntax to determine whether a subdivision of a
    # country is supported 			for geolocation:
    #
    # `GET /2013-04-01/geolocation?countrycode=two-character country
    # 					code&subdivisioncode=subdivision 			code`
    def get_geo_location(input : GetGeoLocationRequest) : GetGeoLocationResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/geolocation"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetGeoLocation", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetGeoLocationResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"      then raise InvalidInput.from_response(response, body)
      when "NoSuchGeoLocation" then raise NoSuchGeoLocation.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_geo_location, ::AWS::Route53::GetGeoLocationRequest, ::AWS::Route53::GetGeoLocationResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_geo_location_request_parts(input : GetGeoLocationRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/geolocation"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetGeoLocation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specified health check.
    def get_health_check(input : GetHealthCheckRequest) : GetHealthCheckResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "GetHealthCheckRequest", "health_check_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHealthCheck", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHealthCheckResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "IncompatibleVersion" then raise IncompatibleVersion.from_response(response, body)
      when "InvalidInput"        then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck"   then raise NoSuchHealthCheck.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_health_check, ::AWS::Route53::GetHealthCheckRequest, ::AWS::Route53::GetHealthCheckResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_health_check_request_parts(input : GetHealthCheckRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "GetHealthCheckRequest", "health_check_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHealthCheck",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves the number of health checks that are associated with the
    # current Amazon Web Services account.
    def get_health_check_count(input : GetHealthCheckCountRequest) : GetHealthCheckCountResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthcheckcount"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHealthCheckCount", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHealthCheckCountResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_health_check_count, ::AWS::Route53::GetHealthCheckCountRequest, ::AWS::Route53::GetHealthCheckCountResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_health_check_count_request_parts(input : GetHealthCheckCountRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthcheckcount"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHealthCheckCount",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the reason that a specified health check failed most recently.
    def get_health_check_last_failure_reason(input : GetHealthCheckLastFailureReasonRequest) : GetHealthCheckLastFailureReasonResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "GetHealthCheckLastFailureReasonRequest", "health_check_id"))), "/lastfailurereason"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHealthCheckLastFailureReason", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHealthCheckLastFailureReasonResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"      then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck" then raise NoSuchHealthCheck.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_health_check_last_failure_reason, ::AWS::Route53::GetHealthCheckLastFailureReasonRequest, ::AWS::Route53::GetHealthCheckLastFailureReasonResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_health_check_last_failure_reason_request_parts(input : GetHealthCheckLastFailureReasonRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "GetHealthCheckLastFailureReasonRequest", "health_check_id"))), "/lastfailurereason"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHealthCheckLastFailureReason",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specified health check source, including its
    # status and the virtual private cloud (VPC), subnets, and security
    # groups that it uses.
    def get_health_check_source(input : GetHealthCheckSourceRequest) : GetHealthCheckSourceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthchecksource/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_source_id, "GetHealthCheckSourceRequest", "health_check_source_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHealthCheckSource", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHealthCheckSourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheckSource" then raise NoSuchHealthCheckSource.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_health_check_source, ::AWS::Route53::GetHealthCheckSourceRequest, ::AWS::Route53::GetHealthCheckSourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_health_check_source_request_parts(input : GetHealthCheckSourceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthchecksource/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_source_id, "GetHealthCheckSourceRequest", "health_check_source_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHealthCheckSource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets status of a specified health check.
    #
    # **Important:**
    #
    # This API is intended for use during development to diagnose behavior.
    # It doesn’t 				support production use-cases with high query rates
    # that require immediate and 				actionable responses.
    def get_health_check_status(input : GetHealthCheckStatusRequest) : GetHealthCheckStatusResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "GetHealthCheckStatusRequest", "health_check_id"))), "/status"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHealthCheckStatus", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHealthCheckStatusResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"      then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck" then raise NoSuchHealthCheck.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_health_check_status, ::AWS::Route53::GetHealthCheckStatusRequest, ::AWS::Route53::GetHealthCheckStatusResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_health_check_status_request_parts(input : GetHealthCheckStatusRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "GetHealthCheckStatusRequest", "health_check_id"))), "/status"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHealthCheckStatus",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specified hosted zone including the four name
    # servers 			assigned to the hosted zone.
    #
    # returns the VPCs associated with the specified hosted zone and does
    # not reflect the VPC 			associations by Route 53 Profiles. To get the
    # associations to a Profile, call the
    # [ListProfileAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53profiles_ListProfileAssociations.html)
    # API.
    def get_hosted_zone(input : GetHostedZoneRequest) : GetHostedZoneResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetHostedZoneRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHostedZone", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHostedZoneResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"     then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone" then raise NoSuchHostedZone.from_response(response, body)
      else                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_hosted_zone, ::AWS::Route53::GetHostedZoneRequest, ::AWS::Route53::GetHostedZoneResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_hosted_zone_request_parts(input : GetHostedZoneRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetHostedZoneRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHostedZone",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns one change batch from the change history of a hosted zone,
    # including every change in the batch. Each resource record set is in
    # the same form that `ListResourceRecordSets` returns. For example, the
    # name is in lowercase and ends with a dot. For an `UPSERT` or a
    # `DELETE`, the response doesn't contain the values that the resource
    # record set had before the change.
    #
    # If the change batch isn't in the hosted zone's retained change
    # history, for example because it's in another hosted zone, it expired,
    # or it's from before `RetentionStartsAt`, Route 53 returns a
    # `NoSuchChange` error. If Change History isn't turned on for the hosted
    # zone, Route 53 returns a `FeatureNotEnabled` error.
    def get_hosted_zone_change_batch(input : GetHostedZoneChangeBatchRequest) : GetHostedZoneChangeBatchResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "GetHostedZoneChangeBatchRequest", "hosted_zone_id"))), "/changebatches/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.change_id, "GetHostedZoneChangeBatchRequest", "change_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHostedZoneChangeBatch", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHostedZoneChangeBatchResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FeatureNotEnabled" then raise FeatureNotEnabled.from_response(response, body)
      when "InvalidInput"      then raise InvalidInput.from_response(response, body)
      when "NoSuchChange"      then raise NoSuchChange.from_response(response, body)
      when "NoSuchHostedZone"  then raise NoSuchHostedZone.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_hosted_zone_change_batch, ::AWS::Route53::GetHostedZoneChangeBatchRequest, ::AWS::Route53::GetHostedZoneChangeBatchResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_hosted_zone_change_batch_request_parts(input : GetHostedZoneChangeBatchRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "GetHostedZoneChangeBatchRequest", "hosted_zone_id"))), "/changebatches/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.change_id, "GetHostedZoneChangeBatchRequest", "change_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHostedZoneChangeBatch",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves the number of hosted zones that are associated with the
    # current Amazon Web Services account.
    def get_hosted_zone_count(input : GetHostedZoneCountRequest) : GetHostedZoneCountResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzonecount"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHostedZoneCount", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHostedZoneCountResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_hosted_zone_count, ::AWS::Route53::GetHostedZoneCountRequest, ::AWS::Route53::GetHostedZoneCountResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_hosted_zone_count_request_parts(input : GetHostedZoneCountRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzonecount"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHostedZoneCount",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the specified limit for a specified hosted zone, for example, the
    # maximum number 			of records that you can create in the hosted zone.
    #
    # For the default limit, see
    # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
    # in the 				*Amazon Route 53 Developer Guide*. To request a higher
    # limit, 				[open a
    # case](https://console.aws.amazon.com/support/home#/case/create?issueType=service-limit-increase&limitType=service-code-route53).
    def get_hosted_zone_limit(input : GetHostedZoneLimitRequest) : GetHostedZoneLimitResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzonelimit/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "GetHostedZoneLimitRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.type_, "GetHostedZoneLimitRequest", "type_")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetHostedZoneLimit", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetHostedZoneLimitResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "HostedZoneNotPrivate" then raise HostedZoneNotPrivate.from_response(response, body)
      when "InvalidInput"         then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone"     then raise NoSuchHostedZone.from_response(response, body)
      else                             raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_hosted_zone_limit, ::AWS::Route53::GetHostedZoneLimitRequest, ::AWS::Route53::GetHostedZoneLimitResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_hosted_zone_limit_request_parts(input : GetHostedZoneLimitRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzonelimit/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "GetHostedZoneLimitRequest", "hosted_zone_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.type_, "GetHostedZoneLimitRequest", "type_")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetHostedZoneLimit",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specified configuration for DNS query
    # logging.
    #
    # For more information about DNS query logs, see
    # [CreateQueryLoggingConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateQueryLoggingConfig.html)
    # and [Logging DNS
    # 			Queries](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/query-logs.html).
    def get_query_logging_config(input : GetQueryLoggingConfigRequest) : GetQueryLoggingConfigResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/queryloggingconfig/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetQueryLoggingConfigRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetQueryLoggingConfig", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetQueryLoggingConfigResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "NoSuchQueryLoggingConfig" then raise NoSuchQueryLoggingConfig.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_query_logging_config, ::AWS::Route53::GetQueryLoggingConfigRequest, ::AWS::Route53::GetQueryLoggingConfigResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_query_logging_config_request_parts(input : GetQueryLoggingConfigRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/queryloggingconfig/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetQueryLoggingConfigRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetQueryLoggingConfig",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves information about a specified reusable delegation set,
    # including the four 			name servers that are assigned to the delegation
    # set.
    def get_reusable_delegation_set(input : GetReusableDelegationSetRequest) : GetReusableDelegationSetResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/delegationset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReusableDelegationSetRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetReusableDelegationSet", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetReusableDelegationSetResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "DelegationSetNotReusable" then raise DelegationSetNotReusable.from_response(response, body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "NoSuchDelegationSet"      then raise NoSuchDelegationSet.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_reusable_delegation_set, ::AWS::Route53::GetReusableDelegationSetRequest, ::AWS::Route53::GetReusableDelegationSetResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_reusable_delegation_set_request_parts(input : GetReusableDelegationSetRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/delegationset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReusableDelegationSetRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetReusableDelegationSet",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the maximum number of hosted zones that you can associate with
    # the specified 			reusable delegation set.
    #
    # For the default limit, see
    # [Limits](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html)
    # in the 				*Amazon Route 53 Developer Guide*. To request a higher
    # limit, 				[open a
    # case](https://console.aws.amazon.com/support/home#/case/create?issueType=service-limit-increase&limitType=service-code-route53).
    def get_reusable_delegation_set_limit(input : GetReusableDelegationSetLimitRequest) : GetReusableDelegationSetLimitResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/reusabledelegationsetlimit/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.delegation_set_id, "GetReusableDelegationSetLimitRequest", "delegation_set_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.type_, "GetReusableDelegationSetLimitRequest", "type_")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetReusableDelegationSetLimit", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetReusableDelegationSetLimitResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"        then raise InvalidInput.from_response(response, body)
      when "NoSuchDelegationSet" then raise NoSuchDelegationSet.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_reusable_delegation_set_limit, ::AWS::Route53::GetReusableDelegationSetLimitRequest, ::AWS::Route53::GetReusableDelegationSetLimitResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_reusable_delegation_set_limit_request_parts(input : GetReusableDelegationSetLimitRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/reusabledelegationsetlimit/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.delegation_set_id, "GetReusableDelegationSetLimitRequest", "delegation_set_id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.type_, "GetReusableDelegationSetLimitRequest", "type_")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetReusableDelegationSetLimit",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specific traffic policy version.
    #
    # For information about how of deleting a traffic policy affects the
    # response from 				`GetTrafficPolicy`, see
    # [DeleteTrafficPolicy](https://docs.aws.amazon.com/Route53/latest/APIReference/API_DeleteTrafficPolicy.html).
    def get_traffic_policy(input : GetTrafficPolicyRequest) : GetTrafficPolicyResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetTrafficPolicyRequest", "id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.version, "GetTrafficPolicyRequest", "version")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetTrafficPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetTrafficPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"        then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicy" then raise NoSuchTrafficPolicy.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_traffic_policy, ::AWS::Route53::GetTrafficPolicyRequest, ::AWS::Route53::GetTrafficPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_traffic_policy_request_parts(input : GetTrafficPolicyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetTrafficPolicyRequest", "id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.version, "GetTrafficPolicyRequest", "version")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetTrafficPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about a specified traffic policy instance.
    #
    # **Note:**
    #
    # 				Use `GetTrafficPolicyInstance` with the `id` of new traffic policy
    # instance to confirm that the 				`CreateTrafficPolicyInstance` or an
    # `UpdateTrafficPolicyInstance` request completed successfully. 				For
    # more information, see the `State` response 				element.
    #
    # **Note:**
    #
    # In the Route 53 console, traffic policy instances are known as policy
    # 				records.
    def get_traffic_policy_instance(input : GetTrafficPolicyInstanceRequest) : GetTrafficPolicyInstanceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicyinstance/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetTrafficPolicyInstanceRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetTrafficPolicyInstance", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetTrafficPolicyInstanceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicyInstance" then raise NoSuchTrafficPolicyInstance.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:get_traffic_policy_instance, ::AWS::Route53::GetTrafficPolicyInstanceRequest, ::AWS::Route53::GetTrafficPolicyInstanceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_traffic_policy_instance_request_parts(input : GetTrafficPolicyInstanceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicyinstance/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetTrafficPolicyInstanceRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetTrafficPolicyInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the number of traffic policy instances that are associated with
    # the current 				Amazon Web Services account.
    def get_traffic_policy_instance_count(input : GetTrafficPolicyInstanceCountRequest) : GetTrafficPolicyInstanceCountResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstancecount"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "GetTrafficPolicyInstanceCount", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return GetTrafficPolicyInstanceCountResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:get_traffic_policy_instance_count, ::AWS::Route53::GetTrafficPolicyInstanceCountRequest, ::AWS::Route53::GetTrafficPolicyInstanceCountResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_traffic_policy_instance_count_request_parts(input : GetTrafficPolicyInstanceCountRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstancecount"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetTrafficPolicyInstanceCount",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns a paginated list of location objects and their CIDR blocks.
    def list_cidr_blocks(input : ListCidrBlocksRequest) : ListCidrBlocksResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.collection_id, "ListCidrBlocksRequest", "collection_id"))), "/cidrblocks"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListCidrBlocks", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListCidrBlocksResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                  then raise InvalidInput.from_response(response, body)
      when "NoSuchCidrCollectionException" then raise NoSuchCidrCollectionException.from_response(response, body)
      when "NoSuchCidrLocationException"   then raise NoSuchCidrLocationException.from_response(response, body)
      else                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_cidr_blocks, ::AWS::Route53::ListCidrBlocksRequest, ::AWS::Route53::ListCidrBlocksResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_cidr_blocks_request_parts(input : ListCidrBlocksRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.collection_id, "ListCidrBlocksRequest", "collection_id"))), "/cidrblocks"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListCidrBlocks",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns a paginated list of CIDR collections in the Amazon Web
    # Services account 			(metadata only).
    def list_cidr_collections(input : ListCidrCollectionsRequest) : ListCidrCollectionsResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/cidrcollection"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListCidrCollections", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListCidrCollectionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_cidr_collections, ::AWS::Route53::ListCidrCollectionsRequest, ::AWS::Route53::ListCidrCollectionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_cidr_collections_request_parts(input : ListCidrCollectionsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/cidrcollection"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListCidrCollections",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns a paginated list of CIDR locations for the given collection
    # (metadata only, 			does not include CIDR blocks).
    def list_cidr_locations(input : ListCidrLocationsRequest) : ListCidrLocationsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.collection_id, "ListCidrLocationsRequest", "collection_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListCidrLocations", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListCidrLocationsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                  then raise InvalidInput.from_response(response, body)
      when "NoSuchCidrCollectionException" then raise NoSuchCidrCollectionException.from_response(response, body)
      else                                      raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_cidr_locations, ::AWS::Route53::ListCidrLocationsRequest, ::AWS::Route53::ListCidrLocationsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_cidr_locations_request_parts(input : ListCidrLocationsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/cidrcollection/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.collection_id, "ListCidrLocationsRequest", "collection_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListCidrLocations",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves a list of supported geographic locations.
    #
    # Countries are listed first, and continents are listed last. If Amazon
    # Route 53 			supports subdivisions for a country (for example, states
    # or provinces), the subdivisions 			for that country are listed in
    # alphabetical order immediately after the corresponding 			country.
    #
    # Route 53 does not perform authorization for this API because it
    # retrieves information 			that is already available to the public.
    #
    # For a list of supported geolocation codes, see the
    # [GeoLocation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_GeoLocation.html)
    # data 			type.
    def list_geo_locations(input : ListGeoLocationsRequest) : ListGeoLocationsResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/geolocations"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListGeoLocations", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListGeoLocationsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_geo_locations, ::AWS::Route53::ListGeoLocationsRequest, ::AWS::Route53::ListGeoLocationsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_geo_locations_request_parts(input : ListGeoLocationsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/geolocations"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListGeoLocations",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieve a list of the health checks that are associated with the
    # current Amazon Web Services account.
    def list_health_checks(input : ListHealthChecksRequest) : ListHealthChecksResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthcheck"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHealthChecks", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHealthChecksResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "IncompatibleVersion" then raise IncompatibleVersion.from_response(response, body)
      when "InvalidInput"        then raise InvalidInput.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_health_checks, ::AWS::Route53::ListHealthChecksRequest, ::AWS::Route53::ListHealthChecksResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_health_checks_request_parts(input : ListHealthChecksRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthcheck"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHealthChecks",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves a list of the health checks that use a specified health
    # check source.
    #
    # Results are paginated. If `IsTruncated` is `true`, specify the
    # `NextMarker` value for `marker` to get more results.
    def list_health_checks_by_source(input : ListHealthChecksBySourceRequest) : ListHealthChecksBySourceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthchecks/source/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_source_id, "ListHealthChecksBySourceRequest", "health_check_source_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHealthChecksBySource", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHealthChecksBySourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheckSource" then raise NoSuchHealthCheckSource.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_health_checks_by_source, ::AWS::Route53::ListHealthChecksBySourceRequest, ::AWS::Route53::ListHealthChecksBySourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_health_checks_by_source_request_parts(input : ListHealthChecksBySourceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthchecks/source/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_source_id, "ListHealthChecksBySourceRequest", "health_check_source_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHealthChecksBySource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves a list of the health check sources that are associated with
    # the current Amazon Web Services account.
    #
    # Results are paginated. To get more results, specify the `NextToken`
    # value from the previous response for `NextToken`.
    def list_health_check_sources(input : ListHealthCheckSourcesRequest) : ListHealthCheckSourcesResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthchecksource"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHealthCheckSources", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHealthCheckSourcesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_health_check_sources, ::AWS::Route53::ListHealthCheckSourcesRequest, ::AWS::Route53::ListHealthCheckSourcesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_health_check_sources_request_parts(input : ListHealthCheckSourcesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/healthchecksource"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHealthCheckSources",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the change batches in an Amazon Route 53 hosted zone. For each
    # change batch, the response contains its change ID, the operation that
    # submitted it, and when and by whom it was submitted. It also contains
    # the request ID, the comment if there is one, and the number of
    # changes. Use this list to review who changed the hosted zone and when.
    #
    # Each change batch records one `ChangeResourceRecordSets` or
    # `CreateHostedZone` request. A `CreateHostedZone` change batch has a
    # `ChangeCount` of 0.
    #
    # You can read a change batch for 365 days after it was submitted, but
    # not from before the `RetentionStartsAt` time that `GetHostedZone`
    # returns in `Features/ChangeHistory`. If Change History isn't turned on
    # for the hosted zone, Route 53 returns a `FeatureNotEnabled` error.
    #
    # Results are paginated. To get the next page, use the `NextToken` value
    # from the response. To get the changes in a change batch, use
    # `GetHostedZoneChangeBatch`.
    def list_hosted_zone_change_batches(input : ListHostedZoneChangeBatchesRequest) : ListHostedZoneChangeBatchesResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListHostedZoneChangeBatchesRequest", "hosted_zone_id"))), "/changebatches"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHostedZoneChangeBatches", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHostedZoneChangeBatchesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FeatureNotEnabled"      then raise FeatureNotEnabled.from_response(response, body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidPaginationToken" then raise InvalidPaginationToken.from_response(response, body)
      when "NoSuchHostedZone"       then raise NoSuchHostedZone.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_hosted_zone_change_batches, ::AWS::Route53::ListHostedZoneChangeBatchesRequest, ::AWS::Route53::ListHostedZoneChangeBatchesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_hosted_zone_change_batches_request_parts(input : ListHostedZoneChangeBatchesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListHostedZoneChangeBatchesRequest", "hosted_zone_id"))), "/changebatches"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHostedZoneChangeBatches",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves a list of the public and private hosted zones that are
    # associated with the 			current Amazon Web Services account. The
    # response includes a `HostedZones` 			child element for each hosted
    # zone.
    #
    # Amazon Route 53 returns a maximum of 100 items in each response. If
    # you have a lot of 			hosted zones, you can use the `maxitems`
    # parameter to list them in groups of 			up to 100.
    def list_hosted_zones(input : ListHostedZonesRequest) : ListHostedZonesResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzone"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHostedZones", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHostedZonesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "DelegationSetNotReusable" then raise DelegationSetNotReusable.from_response(response, body)
      when "InvalidInput"             then raise InvalidInput.from_response(response, body)
      when "NoSuchDelegationSet"      then raise NoSuchDelegationSet.from_response(response, body)
      else                                 raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_hosted_zones, ::AWS::Route53::ListHostedZonesRequest, ::AWS::Route53::ListHostedZonesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_hosted_zones_request_parts(input : ListHostedZonesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzone"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHostedZones",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves a list of your hosted zones in lexicographic order. The
    # response includes a 				`HostedZones` child element for each hosted
    # zone created by the current 				Amazon Web Services account.
    #
    # `ListHostedZonesByName` sorts hosted zones by name with the labels
    # 			reversed. For example:
    #
    # `com.example.www.`
    #
    # Note the trailing dot, which can change the sort order in some
    # circumstances.
    #
    # If the domain name includes escape characters or Punycode,
    # 				`ListHostedZonesByName` alphabetizes the domain name using the
    # escaped or 			Punycoded value, which is the format that Amazon Route
    # 53 saves in its database. For 			example, to create a hosted zone for
    # exämple.com, you specify ex\344mple.com for 			the domain name.
    # `ListHostedZonesByName` alphabetizes it as:
    #
    # `com.ex\344mple.`
    #
    # The labels are reversed and alphabetized using the escaped value. For
    # more information 			about valid domain name formats, including
    # internationalized domain names, see [DNS 				Domain Name
    # Format](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DomainNameFormat.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # Route 53 returns up to 100 items in each response. If you have a lot
    # of hosted zones, 			use the `MaxItems` parameter to list them in
    # groups of up to 100. The 			response includes values that help
    # navigate from one group of `MaxItems` 			hosted zones to the next:
    #
    # - The `DNSName` and `HostedZoneId` elements in the response contain
    #   the values, if any, specified for the `dnsname` and `hostedzoneid`
    #   parameters in the request that produced the current response.
    # - The `MaxItems` element in the response contains the value, if any,
    #   that you specified for the `maxitems` parameter in the request that
    #   produced the current response.
    # - If the value of `IsTruncated` in the response is true, there are
    #   more hosted zones associated with the current Amazon Web Services
    #   account. If `IsTruncated` is false, this response includes the last
    #   hosted zone that is associated with the current account. The
    #   `NextDNSName` element and `NextHostedZoneId` elements are omitted
    #   from the response.
    # - The `NextDNSName` and `NextHostedZoneId` elements in the response
    #   contain the domain name and the hosted zone ID of the next hosted
    #   zone that is associated with the current Amazon Web Services
    #   account. If you want to list more hosted zones, make another call to
    #   `ListHostedZonesByName`, and specify the value of `NextDNSName` and
    #   `NextHostedZoneId` in the `dnsname` and `hostedzoneid` parameters,
    #   respectively.
    def list_hosted_zones_by_name(input : ListHostedZonesByNameRequest) : ListHostedZonesByNameResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzonesbyname"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHostedZonesByName", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHostedZonesByNameResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidDomainName" then raise InvalidDomainName.from_response(response, body)
      when "InvalidInput"      then raise InvalidInput.from_response(response, body)
      else                          raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_hosted_zones_by_name, ::AWS::Route53::ListHostedZonesByNameRequest, ::AWS::Route53::ListHostedZonesByNameResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_hosted_zones_by_name_request_parts(input : ListHostedZonesByNameRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzonesbyname"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHostedZonesByName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists all the private hosted zones that a specified VPC is associated
    # with, regardless 			of which Amazon Web Services account or Amazon Web
    # Services service owns the hosted zones. 			The `HostedZoneOwner`
    # structure in the response contains one of the following 			values:
    #
    # - An `OwningAccount` element, which contains the account number of
    #   either the current Amazon Web Services account or another Amazon Web
    #   Services account. Some services, such as Cloud Map, create hosted
    #   zones using the current account.
    # - An `OwningService` element, which identifies the Amazon Web Services
    #   service that created and owns the hosted zone. For example, if a
    #   hosted zone was created by Amazon Elastic File System (Amazon EFS),
    #   the value of `Owner` is `efs.amazonaws.com`.
    #
    # `ListHostedZonesByVPC` returns the hosted zones associated with the
    # specified VPC and does not reflect the hosted zone 			associations to
    # VPCs via Route 53 Profiles. To get the associations to a Profile, call
    # the
    # [ListProfileResourceAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53profiles_ListProfileResourceAssociations.html)
    # API.
    #
    # **Note:**
    #
    # When listing private hosted zones, the hosted zone and the Amazon VPC
    # must 				belong to the same partition where the hosted zones were
    # created. A partition is a 				group of Amazon Web Services Regions.
    # Each Amazon Web Services account is scoped to 				one partition.
    #
    # The following are the supported partitions:
    #
    # - `aws` - Amazon Web Services Regions
    # - `aws-cn` - China Regions
    # - `aws-us-gov` - Amazon Web Services GovCloud (US) Region
    #
    # For more information, see [Access
    # Management](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # 				in the *Amazon Web Services General Reference*.
    def list_hosted_zones_by_vpc(input : ListHostedZonesByVPCRequest) : ListHostedZonesByVPCResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzonesbyvpc"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListHostedZonesByVPC", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListHostedZonesByVPCResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidPaginationToken" then raise InvalidPaginationToken.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_hosted_zones_by_vpc, ::AWS::Route53::ListHostedZonesByVPCRequest, ::AWS::Route53::ListHostedZonesByVPCResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_hosted_zones_by_vpc_request_parts(input : ListHostedZonesByVPCRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/hostedzonesbyvpc"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListHostedZonesByVPC",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the configurations for DNS query logging that are associated
    # with the current 				Amazon Web Services account or the configuration
    # that is associated with a specified 			hosted zone.
    #
    # For more information about DNS query logs, see
    # [CreateQueryLoggingConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_CreateQueryLoggingConfig.html).
    # Additional information, including the format of 			DNS query logs,
    # appears in [Logging DNS
    # Queries](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/query-logs.html)
    # in 			the *Amazon Route 53 Developer Guide*.
    def list_query_logging_configs(input : ListQueryLoggingConfigsRequest) : ListQueryLoggingConfigsResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/queryloggingconfig"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListQueryLoggingConfigs", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListQueryLoggingConfigsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidPaginationToken" then raise InvalidPaginationToken.from_response(response, body)
      when "NoSuchHostedZone"       then raise NoSuchHostedZone.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_query_logging_configs, ::AWS::Route53::ListQueryLoggingConfigsRequest, ::AWS::Route53::ListQueryLoggingConfigsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_query_logging_configs_request_parts(input : ListQueryLoggingConfigsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/queryloggingconfig"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListQueryLoggingConfigs",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the individual changes in the change history of a hosted zone.
    # Each entry is one change, with the full resource record set that the
    # change wrote or deleted. To list only the changes to the resource
    # record sets that have a specific name and type, specify `RecordName`
    # and `RecordType`. Weighted, latency, and other resource record sets
    # that have the same name and type appear as separate entries, each with
    # its `SetIdentifier`.
    #
    # A change can take a few seconds to appear in
    # `ListResourceRecordSetChanges` after it appears in
    # `ListHostedZoneChangeBatches`. For a complete, ordered list of
    # changes, use `ListHostedZoneChangeBatches`.
    #
    # Results are paginated. To get the next page, use the `NextToken` value
    # from the response.
    #
    # If Change History isn't turned on for the hosted zone, Route 53
    # returns a `FeatureNotEnabled` error.
    def list_resource_record_set_changes(input : ListResourceRecordSetChangesRequest) : ListResourceRecordSetChangesResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListResourceRecordSetChangesRequest", "hosted_zone_id"))), "/rrsetchanges"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListResourceRecordSetChanges", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListResourceRecordSetChangesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "FeatureNotEnabled"      then raise FeatureNotEnabled.from_response(response, body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidPaginationToken" then raise InvalidPaginationToken.from_response(response, body)
      when "NoSuchHostedZone"       then raise NoSuchHostedZone.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_resource_record_set_changes, ::AWS::Route53::ListResourceRecordSetChangesRequest, ::AWS::Route53::ListResourceRecordSetChangesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_resource_record_set_changes_request_parts(input : ListResourceRecordSetChangesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListResourceRecordSetChangesRequest", "hosted_zone_id"))), "/rrsetchanges"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListResourceRecordSetChanges",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the resource record set protections in a hosted zone. We
    # recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    #
    # If the response includes a `NextToken` element, there are more
    # protections to list. To get the next page of results, submit another
    # request and specify the value of `NextToken` in the `NextToken`
    # parameter.
    def list_resource_record_set_protections(input : ListResourceRecordSetProtectionsRequest) : ListResourceRecordSetProtectionsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListResourceRecordSetProtectionsRequest", "hosted_zone_id"))), "/rrsetprotection"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListResourceRecordSetProtections", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListResourceRecordSetProtectionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidPaginationToken" then raise InvalidPaginationToken.from_response(response, body)
      when "NoSuchHostedZone"       then raise NoSuchHostedZone.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_resource_record_set_protections, ::AWS::Route53::ListResourceRecordSetProtectionsRequest, ::AWS::Route53::ListResourceRecordSetProtectionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_resource_record_set_protections_request_parts(input : ListResourceRecordSetProtectionsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListResourceRecordSetProtectionsRequest", "hosted_zone_id"))), "/rrsetprotection"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListResourceRecordSetProtections",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists the resource record sets in a specified hosted zone.
    #
    # `ListResourceRecordSets` returns up to 300 resource record sets at a
    # time 			in ASCII order, beginning at a position specified by the
    # `name` and 				`type` elements.
    #
    # **Sort order**
    #
    # `ListResourceRecordSets` sorts results first by DNS name with the
    # labels 			reversed, for example:
    #
    # `com.example.www.`
    #
    # Note the trailing dot, which can change the sort order when the record
    # name contains 			characters that appear before `.` (decimal 46) in the
    # ASCII table. These 			characters include the following: `! " # $ % & '
    # ( ) * + , -`
    #
    # When multiple records have the same DNS name, `ListResourceRecordSets`
    # 			sorts results by the record type.
    #
    # **Specifying where to start listing records**
    #
    # You can use the name and type elements to specify the resource record
    # set that the 			list begins with:
    #
    # If you do not specify Name or Type
    #
    # The results begin with the first resource record set that the hosted
    # zone 						contains.
    #
    # If you specify Name but not Type
    #
    # The results begin with the first resource record set in the list whose
    # 						name is greater than or equal to `Name`.
    #
    # If you specify Type but not Name
    #
    # Amazon Route 53 returns the `InvalidInput` error.
    #
    # If you specify both Name and Type
    #
    # The results begin with the first resource record set in the list whose
    # 						name is greater than or equal to `Name`, and whose type is
    # 						greater than or equal to `Type`.
    #
    # **Note:**
    #
    # Type is only used to sort between records with the same record Name.
    #
    # **Resource record sets that are PENDING**
    #
    # This action returns the most current version of the records. This
    # includes records 			that are `PENDING`, and that are not yet available
    # on all Route 53 DNS 			servers.
    #
    # **Changing resource record sets**
    #
    # To ensure that you get an accurate listing of the resource record sets
    # for a hosted 			zone at a point in time, do not submit a
    # `ChangeResourceRecordSets` request 			while you're paging through the
    # results of a `ListResourceRecordSets` 			request. If you do, some
    # pages may display results without the latest changes while 			other
    # pages display results with the latest changes.
    #
    # **Displaying the next page of results**
    #
    # If a `ListResourceRecordSets` command returns more than one page of
    # 			results, the value of `IsTruncated` is `true`. To display the next
    # 			page of results, get the values of `NextRecordName`,
    # 				`NextRecordType`, and `NextRecordIdentifier` (if any) from the
    # 			response. Then submit another `ListResourceRecordSets` request, and
    # specify 			those values for `StartRecordName`, `StartRecordType`, and
    # 				`StartRecordIdentifier`.
    def list_resource_record_sets(input : ListResourceRecordSetsRequest) : ListResourceRecordSetsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListResourceRecordSetsRequest", "hosted_zone_id"))), "/rrset"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListResourceRecordSets", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListResourceRecordSetsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"     then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone" then raise NoSuchHostedZone.from_response(response, body)
      else                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_resource_record_sets, ::AWS::Route53::ListResourceRecordSetsRequest, ::AWS::Route53::ListResourceRecordSetsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_resource_record_sets_request_parts(input : ListResourceRecordSetsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListResourceRecordSetsRequest", "hosted_zone_id"))), "/rrset"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListResourceRecordSets",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Retrieves a list of the reusable delegation sets that are associated
    # with the current 				Amazon Web Services account.
    def list_reusable_delegation_sets(input : ListReusableDelegationSetsRequest) : ListReusableDelegationSetsResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/delegationset"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListReusableDelegationSets", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListReusableDelegationSetsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_reusable_delegation_sets, ::AWS::Route53::ListReusableDelegationSetsRequest, ::AWS::Route53::ListReusableDelegationSetsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_reusable_delegation_sets_request_parts(input : ListReusableDelegationSetsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/delegationset"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListReusableDelegationSets",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists tags for one health check or hosted zone.
    #
    # For information about using tags for cost allocation, see [Using Cost
    # Allocation
    # 				Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Billing and Cost Management User Guide*.
    def list_tags_for_resource(input : ListTagsForResourceRequest) : ListTagsForResourceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/tags/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_type, "ListTagsForResourceRequest", "resource_type"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_id, "ListTagsForResourceRequest", "resource_id")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTagsForResource", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTagsForResourceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck"       then raise NoSuchHealthCheck.from_response(response, body)
      when "NoSuchHealthCheckSource" then raise NoSuchHealthCheckSource.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      when "ThrottlingException"     then raise ThrottlingException.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_tags_for_resource, ::AWS::Route53::ListTagsForResourceRequest, ::AWS::Route53::ListTagsForResourceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_tags_for_resource_request_parts(input : ListTagsForResourceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/tags/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_type, "ListTagsForResourceRequest", "resource_type"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_id, "ListTagsForResourceRequest", "resource_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTagsForResource",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Lists tags for up to 10 health checks or hosted zones.
    #
    # For information about using tags for cost allocation, see [Using Cost
    # Allocation
    # 				Tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html)
    # in the *Billing and Cost Management User Guide*.
    def list_tags_for_resources(input : ListTagsForResourcesRequest) : ListTagsForResourcesResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/tags/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_type, "ListTagsForResourcesRequest", "resource_type")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "ListTagsForResources", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTagsForResourcesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck"       then raise NoSuchHealthCheck.from_response(response, body)
      when "NoSuchHealthCheckSource" then raise NoSuchHealthCheckSource.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      when "ThrottlingException"     then raise ThrottlingException.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_tags_for_resources, ::AWS::Route53::ListTagsForResourcesRequest, ::AWS::Route53::ListTagsForResourcesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_tags_for_resources_request_parts(input : ListTagsForResourcesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/tags/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.resource_type, "ListTagsForResourcesRequest", "resource_type")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ListTagsForResources",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Gets information about the latest version for every traffic policy
    # that is associated 			with the current Amazon Web Services account.
    # Policies are listed in the order that they 			were created in.
    #
    # For information about how of deleting a traffic policy affects the
    # response from 				`ListTrafficPolicies`, see
    # [DeleteTrafficPolicy](https://docs.aws.amazon.com/Route53/latest/APIReference/API_DeleteTrafficPolicy.html).
    def list_traffic_policies(input : ListTrafficPoliciesRequest) : ListTrafficPoliciesResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicies"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTrafficPolicies", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTrafficPoliciesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput" then raise InvalidInput.from_response(response, body)
      else                     raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_traffic_policies, ::AWS::Route53::ListTrafficPoliciesRequest, ::AWS::Route53::ListTrafficPoliciesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_traffic_policies_request_parts(input : ListTrafficPoliciesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicies"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTrafficPolicies",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about the traffic policy instances that you created
    # by using the 			current Amazon Web Services account.
    #
    # **Note:**
    #
    # After you submit an `UpdateTrafficPolicyInstance` request, there's a
    # 				brief delay while Amazon Route 53 creates the resource record sets
    # that are 				specified in the traffic policy definition. For more
    # information, see the 					`State` response element.
    #
    # Route 53 returns a maximum of 100 items in each response. If you have
    # a lot of traffic 			policy instances, you can use the `MaxItems`
    # parameter to list them in groups 			of up to 100.
    def list_traffic_policy_instances(input : ListTrafficPolicyInstancesRequest) : ListTrafficPolicyInstancesResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstances"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTrafficPolicyInstances", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTrafficPolicyInstancesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicyInstance" then raise NoSuchTrafficPolicyInstance.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_traffic_policy_instances, ::AWS::Route53::ListTrafficPolicyInstancesRequest, ::AWS::Route53::ListTrafficPolicyInstancesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_traffic_policy_instances_request_parts(input : ListTrafficPolicyInstancesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstances"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTrafficPolicyInstances",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about the traffic policy instances that you created
    # in a specified 			hosted zone.
    #
    # **Note:**
    #
    # After you submit a `CreateTrafficPolicyInstance` or an
    # 					`UpdateTrafficPolicyInstance` request, there's a brief delay
    # while 				Amazon Route 53 creates the resource record sets that are
    # specified in the traffic 				policy definition. For more information,
    # see the `State` response 				element.
    #
    # Route 53 returns a maximum of 100 items in each response. If you have
    # a lot of traffic 			policy instances, you can use the `MaxItems`
    # parameter to list them in groups 			of up to 100.
    def list_traffic_policy_instances_by_hosted_zone(input : ListTrafficPolicyInstancesByHostedZoneRequest) : ListTrafficPolicyInstancesByHostedZoneResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstances/hostedzone"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTrafficPolicyInstancesByHostedZone", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTrafficPolicyInstancesByHostedZoneResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone"            then raise NoSuchHostedZone.from_response(response, body)
      when "NoSuchTrafficPolicyInstance" then raise NoSuchTrafficPolicyInstance.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_traffic_policy_instances_by_hosted_zone, ::AWS::Route53::ListTrafficPolicyInstancesByHostedZoneRequest, ::AWS::Route53::ListTrafficPolicyInstancesByHostedZoneResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_traffic_policy_instances_by_hosted_zone_request_parts(input : ListTrafficPolicyInstancesByHostedZoneRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstances/hostedzone"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTrafficPolicyInstancesByHostedZone",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about the traffic policy instances that you created
    # by using a 			specify traffic policy version.
    #
    # **Note:**
    #
    # After you submit a `CreateTrafficPolicyInstance` or an
    # 					`UpdateTrafficPolicyInstance` request, there's a brief delay
    # while 				Amazon Route 53 creates the resource record sets that are
    # specified in the traffic 				policy definition. For more information,
    # see the `State` response 				element.
    #
    # Route 53 returns a maximum of 100 items in each response. If you have
    # a lot of traffic 			policy instances, you can use the `MaxItems`
    # parameter to list them in groups 			of up to 100.
    def list_traffic_policy_instances_by_policy(input : ListTrafficPolicyInstancesByPolicyRequest) : ListTrafficPolicyInstancesByPolicyResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstances/trafficpolicy"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTrafficPolicyInstancesByPolicy", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTrafficPolicyInstancesByPolicyResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"                then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicy"         then raise NoSuchTrafficPolicy.from_response(response, body)
      when "NoSuchTrafficPolicyInstance" then raise NoSuchTrafficPolicyInstance.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_traffic_policy_instances_by_policy, ::AWS::Route53::ListTrafficPolicyInstancesByPolicyRequest, ::AWS::Route53::ListTrafficPolicyInstancesByPolicyResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_traffic_policy_instances_by_policy_request_parts(input : ListTrafficPolicyInstancesByPolicyRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/trafficpolicyinstances/trafficpolicy"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTrafficPolicyInstancesByPolicy",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets information about all of the versions for a specified traffic
    # policy.
    #
    # Traffic policy versions are listed in numerical order by
    # 			`VersionNumber`.
    def list_traffic_policy_versions(input : ListTrafficPolicyVersionsRequest) : ListTrafficPolicyVersionsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicies/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "ListTrafficPolicyVersionsRequest", "id"))), "/versions"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListTrafficPolicyVersions", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListTrafficPolicyVersionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"        then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicy" then raise NoSuchTrafficPolicy.from_response(response, body)
      else                            raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_traffic_policy_versions, ::AWS::Route53::ListTrafficPolicyVersionsRequest, ::AWS::Route53::ListTrafficPolicyVersionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_traffic_policy_versions_request_parts(input : ListTrafficPolicyVersionsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicies/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "ListTrafficPolicyVersionsRequest", "id"))), "/versions"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListTrafficPolicyVersions",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets a list of the VPCs that were created by other accounts and that
    # can be associated 			with a specified hosted zone because you've
    # submitted one or more 				`CreateVPCAssociationAuthorization`
    # requests.
    #
    # The response includes a `VPCs` element with a `VPC` child 			element
    # for each VPC that can be associated with the hosted zone.
    def list_vpc_association_authorizations(input : ListVPCAssociationAuthorizationsRequest) : ListVPCAssociationAuthorizationsResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListVPCAssociationAuthorizationsRequest", "hosted_zone_id"))), "/authorizevpcassociation"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ListVPCAssociationAuthorizations", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return ListVPCAssociationAuthorizationsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "InvalidPaginationToken" then raise InvalidPaginationToken.from_response(response, body)
      when "NoSuchHostedZone"       then raise NoSuchHostedZone.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:list_vpc_association_authorizations, ::AWS::Route53::ListVPCAssociationAuthorizationsRequest, ::AWS::Route53::ListVPCAssociationAuthorizationsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _list_vpc_association_authorizations_request_parts(input : ListVPCAssociationAuthorizationsRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "ListVPCAssociationAuthorizationsRequest", "hosted_zone_id"))), "/authorizevpcassociation"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ListVPCAssociationAuthorizations",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Gets the value that Amazon Route 53 returns in response to a DNS
    # request for a 			specified record name and type. You can optionally
    # specify the IP address of a DNS 			resolver, an EDNS0 client subnet IP
    # address, and a subnet mask.
    #
    # This call only supports querying public hosted zones.
    #
    # **Note:**
    #
    # The `TestDnsAnswer` returns information similar to what you would
    # expect from the answer 			section of the `dig` command. Therefore, if
    # you query for the name 			servers of a subdomain that point to the
    # parent name servers, those will not be 			returned.
    def test_dns_answer(input : TestDNSAnswerRequest) : TestDNSAnswerResponse
      input.validate! if @config.validate_input?
      path = "/2013-04-01/testdnsanswer"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "TestDNSAnswer", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return TestDNSAnswerResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"     then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone" then raise NoSuchHostedZone.from_response(response, body)
      else                         raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:test_dns_answer, ::AWS::Route53::TestDNSAnswerRequest, ::AWS::Route53::TestDNSAnswerResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _test_dns_answer_request_parts(input : TestDNSAnswerRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/2013-04-01/testdnsanswer"
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "TestDNSAnswer",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Updates an existing health check. Note that some values can't be
    # updated.
    #
    # For more information about updating health checks, see [Creating,
    # 				Updating, and Deleting Health
    # Checks](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/health-checks-creating-deleting.html)
    # in the *Amazon Route 53 				Developer Guide*.
    def update_health_check(input : UpdateHealthCheckRequest) : UpdateHealthCheckResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "UpdateHealthCheckRequest", "health_check_id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateHealthCheck", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return UpdateHealthCheckResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "HealthCheckVersionMismatch" then raise HealthCheckVersionMismatch.from_response(response, body)
      when "InvalidInput"               then raise InvalidInput.from_response(response, body)
      when "NoSuchHealthCheck"          then raise NoSuchHealthCheck.from_response(response, body)
      else                                   raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_health_check, ::AWS::Route53::UpdateHealthCheckRequest, ::AWS::Route53::UpdateHealthCheckResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_health_check_request_parts(input : UpdateHealthCheckRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/healthcheck/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.health_check_id, "UpdateHealthCheckRequest", "health_check_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateHealthCheck",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates the comment for a specified hosted zone.
    def update_hosted_zone_comment(input : UpdateHostedZoneCommentRequest) : UpdateHostedZoneCommentResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateHostedZoneCommentRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateHostedZoneComment", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return UpdateHostedZoneCommentResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_hosted_zone_comment, ::AWS::Route53::UpdateHostedZoneCommentRequest, ::AWS::Route53::UpdateHostedZoneCommentResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_hosted_zone_comment_request_parts(input : UpdateHostedZoneCommentRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateHostedZoneCommentRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateHostedZoneComment",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates the features configuration for a hosted zone. This operation
    # allows you to enable or disable specific features for your hosted
    # zone, such as accelerated recovery and public DNS fallback.
    #
    # Accelerated recovery enables you to update DNS records in your public
    # hosted zone even when the us-east-1 region is unavailable.
    #
    # Public DNS fallback enables Route 53 to retry a query against public
    # DNS when a query for a domain name in a private hosted zone matches no
    # existing name (`NXDOMAIN`). Fallback does not occur when the name
    # exists but has no record of the requested type. Public DNS fallback is
    # supported only for private hosted zones.
    def update_hosted_zone_features(input : UpdateHostedZoneFeaturesRequest) : UpdateHostedZoneFeaturesResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "UpdateHostedZoneFeaturesRequest", "hosted_zone_id"))), "/features"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateHostedZoneFeatures", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return UpdateHostedZoneFeaturesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "LimitsExceeded"          then raise LimitsExceeded.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_hosted_zone_features, ::AWS::Route53::UpdateHostedZoneFeaturesRequest, ::AWS::Route53::UpdateHostedZoneFeaturesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_hosted_zone_features_request_parts(input : UpdateHostedZoneFeaturesRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "UpdateHostedZoneFeaturesRequest", "hosted_zone_id"))), "/features"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateHostedZoneFeatures",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Changes the tier of a hosted zone. The tier determines which features
    # the hosted zone includes and which optional features you can turn on.
    # For pricing information, see [Amazon Route 53
    # pricing](https://aws.amazon.com/route53/pricing/) on the AWS website.
    #
    # When the hosted zone moves to a new tier, Route 53 turns on the
    # features that the new tier includes. Route 53 also disables any
    # enabled features that the new tier doesn't include.
    #
    # Before you move a hosted zone to a tier that doesn't offer an optional
    # feature that you turned on, turn off that feature. You can't change
    # the tier of a hosted zone that uses a CloudFront flat-rate pricing
    # plan.
    def update_hosted_zone_tier(input : UpdateHostedZoneTierRequest) : UpdateHostedZoneTierResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "UpdateHostedZoneTierRequest", "hosted_zone_id"))), "/tier"}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateHostedZoneTier", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return UpdateHostedZoneTierResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "InvalidInput"            then raise InvalidInput.from_response(response, body)
      when "NoSuchHostedZone"        then raise NoSuchHostedZone.from_response(response, body)
      when "PriorRequestNotComplete" then raise PriorRequestNotComplete.from_response(response, body)
      else                                raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_hosted_zone_tier, ::AWS::Route53::UpdateHostedZoneTierRequest, ::AWS::Route53::UpdateHostedZoneTierResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_hosted_zone_tier_request_parts(input : UpdateHostedZoneTierRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/hostedzone/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hosted_zone_id, "UpdateHostedZoneTierRequest", "hosted_zone_id"))), "/tier"}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateHostedZoneTier",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Updates the comment for a specified traffic policy version.
    def update_traffic_policy_comment(input : UpdateTrafficPolicyCommentRequest) : UpdateTrafficPolicyCommentResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateTrafficPolicyCommentRequest", "id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.version, "UpdateTrafficPolicyCommentRequest", "version")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateTrafficPolicyComment", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return UpdateTrafficPolicyCommentResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConcurrentModification" then raise ConcurrentModification.from_response(response, body)
      when "InvalidInput"           then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicy"    then raise NoSuchTrafficPolicy.from_response(response, body)
      else                               raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_traffic_policy_comment, ::AWS::Route53::UpdateTrafficPolicyCommentRequest, ::AWS::Route53::UpdateTrafficPolicyCommentResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_traffic_policy_comment_request_parts(input : UpdateTrafficPolicyCommentRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicy/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateTrafficPolicyCommentRequest", "id"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.version, "UpdateTrafficPolicyCommentRequest", "version")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateTrafficPolicyComment",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # **Note:**
    #
    # After you submit a `UpdateTrafficPolicyInstance` request, there's a
    # brief delay while Route 53 creates the resource record sets 			that
    # are specified in the traffic policy definition. Use
    # `GetTrafficPolicyInstance` with the `id` of updated traffic policy
    # instance confirm 			that the 			`UpdateTrafficPolicyInstance` request
    # completed successfully. For more information, see the `State` response
    # element.
    #
    # Updates the resource record sets in a specified hosted zone that were
    # created based on 			the settings in a specified traffic policy
    # version.
    #
    # When you update a traffic policy instance, Amazon Route 53 continues
    # to respond to DNS 			queries for the root resource record set name
    # (such as example.com) while it replaces 			one group of resource
    # record sets with another. Route 53 performs the following
    # 			operations:
    #
    # - Route 53 creates a new group of resource record sets based on the
    #   specified traffic policy. This is true regardless of how significant
    #   the differences are between the existing resource record sets and
    #   the new resource record sets.
    # - When all of the new resource record sets have been created, Route 53
    #   starts to respond to DNS queries for the root resource record set
    #   name (such as example.com) by using the new resource record sets.
    # - Route 53 deletes the old group of resource record sets that are
    #   associated with the root resource record set name.
    def update_traffic_policy_instance(input : UpdateTrafficPolicyInstanceRequest) : UpdateTrafficPolicyInstanceResponse
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicyinstance/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateTrafficPolicyInstanceRequest", "id")))}.join("")
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "UpdateTrafficPolicyInstance", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::Route53::Client::EndpointParams.new, static_endpoint_params: ::AWS::Route53::Client::EndpointParams.new)
      body = response.body
      return UpdateTrafficPolicyInstanceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ConflictingTypes"            then raise ConflictingTypes.from_response(response, body)
      when "InvalidInput"                then raise InvalidInput.from_response(response, body)
      when "NoSuchTrafficPolicy"         then raise NoSuchTrafficPolicy.from_response(response, body)
      when "NoSuchTrafficPolicyInstance" then raise NoSuchTrafficPolicyInstance.from_response(response, body)
      when "PriorRequestNotComplete"     then raise PriorRequestNotComplete.from_response(response, body)
      else                                    raise ServiceError.from_response(response, body)
      end
    end

    define_kwargs_overload(:update_traffic_policy_instance, ::AWS::Route53::UpdateTrafficPolicyInstanceRequest, ::AWS::Route53::UpdateTrafficPolicyInstanceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _update_traffic_policy_instance_request_parts(input : UpdateTrafficPolicyInstanceRequest) : ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2013-04-01/trafficpolicyinstance/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "UpdateTrafficPolicyInstanceRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Route53::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "UpdateTrafficPolicyInstance",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Route53::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def list_cidr_blocks_pages(input : ListCidrBlocksRequest) : ::Iterator(ListCidrBlocksResponse)
      Paginators::ListCidrBlocks.new(self, input)
    end

    define_kwargs_overload(:list_cidr_blocks_pages, ListCidrBlocksRequest, ::Iterator(ListCidrBlocksResponse))

    def list_cidr_blocks_each_item(input : ListCidrBlocksRequest) : ::Iterator(CidrBlockSummary)
      list_cidr_blocks_pages(input).flat_map do |page|
        page.cidr_blocks || ::Array(CidrBlockSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cidr_blocks_each_item, ListCidrBlocksRequest, ::Iterator(CidrBlockSummary))

    def list_cidr_collections_pages(input : ListCidrCollectionsRequest) : ::Iterator(ListCidrCollectionsResponse)
      Paginators::ListCidrCollections.new(self, input)
    end

    define_kwargs_overload(:list_cidr_collections_pages, ListCidrCollectionsRequest, ::Iterator(ListCidrCollectionsResponse))

    def list_cidr_collections_each_item(input : ListCidrCollectionsRequest) : ::Iterator(CollectionSummary)
      list_cidr_collections_pages(input).flat_map do |page|
        page.cidr_collections || ::Array(CollectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cidr_collections_each_item, ListCidrCollectionsRequest, ::Iterator(CollectionSummary))

    def list_cidr_locations_pages(input : ListCidrLocationsRequest) : ::Iterator(ListCidrLocationsResponse)
      Paginators::ListCidrLocations.new(self, input)
    end

    define_kwargs_overload(:list_cidr_locations_pages, ListCidrLocationsRequest, ::Iterator(ListCidrLocationsResponse))

    def list_cidr_locations_each_item(input : ListCidrLocationsRequest) : ::Iterator(LocationSummary)
      list_cidr_locations_pages(input).flat_map do |page|
        page.cidr_locations || ::Array(LocationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cidr_locations_each_item, ListCidrLocationsRequest, ::Iterator(LocationSummary))

    def list_health_checks_pages(input : ListHealthChecksRequest) : ::Iterator(ListHealthChecksResponse)
      Paginators::ListHealthChecks.new(self, input)
    end

    define_kwargs_overload(:list_health_checks_pages, ListHealthChecksRequest, ::Iterator(ListHealthChecksResponse))

    def list_health_checks_each_item(input : ListHealthChecksRequest) : ::Iterator(HealthCheck)
      list_health_checks_pages(input).flat_map do |page|
        page.health_checks || ::Array(HealthCheck?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_health_checks_each_item, ListHealthChecksRequest, ::Iterator(HealthCheck))

    def list_health_checks_by_source_pages(input : ListHealthChecksBySourceRequest) : ::Iterator(ListHealthChecksBySourceResponse)
      Paginators::ListHealthChecksBySource.new(self, input)
    end

    define_kwargs_overload(:list_health_checks_by_source_pages, ListHealthChecksBySourceRequest, ::Iterator(ListHealthChecksBySourceResponse))

    def list_health_checks_by_source_each_item(input : ListHealthChecksBySourceRequest) : ::Iterator(HealthCheck)
      list_health_checks_by_source_pages(input).flat_map do |page|
        page.health_checks || ::Array(HealthCheck?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_health_checks_by_source_each_item, ListHealthChecksBySourceRequest, ::Iterator(HealthCheck))

    def list_health_check_sources_pages(input : ListHealthCheckSourcesRequest) : ::Iterator(ListHealthCheckSourcesResponse)
      Paginators::ListHealthCheckSources.new(self, input)
    end

    define_kwargs_overload(:list_health_check_sources_pages, ListHealthCheckSourcesRequest, ::Iterator(ListHealthCheckSourcesResponse))

    def list_health_check_sources_each_item(input : ListHealthCheckSourcesRequest) : ::Iterator(HealthCheckSource)
      list_health_check_sources_pages(input).flat_map do |page|
        page.health_check_sources || ::Array(HealthCheckSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_health_check_sources_each_item, ListHealthCheckSourcesRequest, ::Iterator(HealthCheckSource))

    def list_hosted_zone_change_batches_pages(input : ListHostedZoneChangeBatchesRequest) : ::Iterator(ListHostedZoneChangeBatchesResponse)
      Paginators::ListHostedZoneChangeBatches.new(self, input)
    end

    define_kwargs_overload(:list_hosted_zone_change_batches_pages, ListHostedZoneChangeBatchesRequest, ::Iterator(ListHostedZoneChangeBatchesResponse))

    def list_hosted_zone_change_batches_each_item(input : ListHostedZoneChangeBatchesRequest) : ::Iterator(ChangeBatchSummary)
      list_hosted_zone_change_batches_pages(input).flat_map do |page|
        page.change_batch_summaries || ::Array(ChangeBatchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hosted_zone_change_batches_each_item, ListHostedZoneChangeBatchesRequest, ::Iterator(ChangeBatchSummary))

    def list_hosted_zones_pages(input : ListHostedZonesRequest) : ::Iterator(ListHostedZonesResponse)
      Paginators::ListHostedZones.new(self, input)
    end

    define_kwargs_overload(:list_hosted_zones_pages, ListHostedZonesRequest, ::Iterator(ListHostedZonesResponse))

    def list_hosted_zones_each_item(input : ListHostedZonesRequest) : ::Iterator(HostedZone)
      list_hosted_zones_pages(input).flat_map do |page|
        page.hosted_zones || ::Array(HostedZone?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hosted_zones_each_item, ListHostedZonesRequest, ::Iterator(HostedZone))

    def list_hosted_zones_by_vpc_pages(input : ListHostedZonesByVPCRequest) : ::Iterator(ListHostedZonesByVPCResponse)
      Paginators::ListHostedZonesByVPC.new(self, input)
    end

    define_kwargs_overload(:list_hosted_zones_by_vpc_pages, ListHostedZonesByVPCRequest, ::Iterator(ListHostedZonesByVPCResponse))

    def list_hosted_zones_by_vpc_each_item(input : ListHostedZonesByVPCRequest) : ::Iterator(HostedZoneSummary)
      list_hosted_zones_by_vpc_pages(input).flat_map do |page|
        page.hosted_zone_summaries || ::Array(HostedZoneSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hosted_zones_by_vpc_each_item, ListHostedZonesByVPCRequest, ::Iterator(HostedZoneSummary))

    def list_query_logging_configs_pages(input : ListQueryLoggingConfigsRequest) : ::Iterator(ListQueryLoggingConfigsResponse)
      Paginators::ListQueryLoggingConfigs.new(self, input)
    end

    define_kwargs_overload(:list_query_logging_configs_pages, ListQueryLoggingConfigsRequest, ::Iterator(ListQueryLoggingConfigsResponse))

    def list_query_logging_configs_each_item(input : ListQueryLoggingConfigsRequest) : ::Iterator(QueryLoggingConfig)
      list_query_logging_configs_pages(input).flat_map do |page|
        page.query_logging_configs || ::Array(QueryLoggingConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_query_logging_configs_each_item, ListQueryLoggingConfigsRequest, ::Iterator(QueryLoggingConfig))

    def list_resource_record_set_changes_pages(input : ListResourceRecordSetChangesRequest) : ::Iterator(ListResourceRecordSetChangesResponse)
      Paginators::ListResourceRecordSetChanges.new(self, input)
    end

    define_kwargs_overload(:list_resource_record_set_changes_pages, ListResourceRecordSetChangesRequest, ::Iterator(ListResourceRecordSetChangesResponse))

    def list_resource_record_set_changes_each_item(input : ListResourceRecordSetChangesRequest) : ::Iterator(ResourceRecordSetChange)
      list_resource_record_set_changes_pages(input).flat_map do |page|
        page.resource_record_set_changes || ::Array(ResourceRecordSetChange?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_record_set_changes_each_item, ListResourceRecordSetChangesRequest, ::Iterator(ResourceRecordSetChange))

    def list_resource_record_set_protections_pages(input : ListResourceRecordSetProtectionsRequest) : ::Iterator(ListResourceRecordSetProtectionsResponse)
      Paginators::ListResourceRecordSetProtections.new(self, input)
    end

    define_kwargs_overload(:list_resource_record_set_protections_pages, ListResourceRecordSetProtectionsRequest, ::Iterator(ListResourceRecordSetProtectionsResponse))

    def list_resource_record_set_protections_each_item(input : ListResourceRecordSetProtectionsRequest) : ::Iterator(ResourceRecordSetProtection)
      list_resource_record_set_protections_pages(input).flat_map do |page|
        page.resource_record_set_protections || ::Array(ResourceRecordSetProtection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_record_set_protections_each_item, ListResourceRecordSetProtectionsRequest, ::Iterator(ResourceRecordSetProtection))

    def wait_until_resource_record_sets_changed(input : GetChangeRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetChangeResponse
      AWS::Waiters.poll(
        waiter_name: "ResourceRecordSetsChanged",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetChangeResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_change(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.change_info).try(&.status).try { |__v| __v.to_s == "INSYNC" }))))
          __matched_state = "success"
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
      end.as(GetChangeResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_resource_record_sets_changed, GetChangeRequest, GetChangeResponse)

    def wait_until_health_check_source_created(input : GetHealthCheckSourceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetHealthCheckSourceResponse
      AWS::Waiters.poll(
        waiter_name: "HealthCheckSourceCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetHealthCheckSourceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_health_check_source(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.health_check_source).try(&.health_check_source_status).try { |__v| __v.to_s == "CREATE_COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.health_check_source).try(&.health_check_source_status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NoSuchHealthCheckSource"))
          __matched_state = "retry"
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
      end.as(GetHealthCheckSourceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_health_check_source_created, GetHealthCheckSourceRequest, GetHealthCheckSourceResponse)

    def wait_until_health_check_source_deleted(input : GetHealthCheckSourceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetHealthCheckSourceResponse?
      AWS::Waiters.poll(
        waiter_name: "HealthCheckSourceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetHealthCheckSourceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_health_check_source(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "NoSuchHealthCheckSource"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.health_check_source).try(&.health_check_source_status).try { |__v| __v.to_s == "DELETE_COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.health_check_source).try(&.health_check_source_status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetHealthCheckSourceResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_health_check_source_deleted, GetHealthCheckSourceRequest, GetHealthCheckSourceResponse?)
    OPERATIONS = {
      {name: :activate_key_signing_key, input: ActivateKeySigningKeyRequest, output: ActivateKeySigningKeyResponse, kind: :request},
      {name: :associate_vpc_with_hosted_zone, input: AssociateVPCWithHostedZoneRequest, output: AssociateVPCWithHostedZoneResponse, kind: :request},
      {name: :change_cidr_collection, input: ChangeCidrCollectionRequest, output: ChangeCidrCollectionResponse, kind: :request},
      {name: :change_resource_record_sets, input: ChangeResourceRecordSetsRequest, output: ChangeResourceRecordSetsResponse, kind: :request},
      {name: :change_tags_for_resource, input: ChangeTagsForResourceRequest, output: ChangeTagsForResourceResponse, kind: :request},
      {name: :create_cidr_collection, input: CreateCidrCollectionRequest, output: CreateCidrCollectionResponse, kind: :request},
      {name: :create_health_check, input: CreateHealthCheckRequest, output: CreateHealthCheckResponse, kind: :request},
      {name: :create_health_check_source, input: CreateHealthCheckSourceRequest, output: CreateHealthCheckSourceResponse, kind: :request},
      {name: :create_hosted_zone, input: CreateHostedZoneRequest, output: CreateHostedZoneResponse, kind: :request},
      {name: :create_key_signing_key, input: CreateKeySigningKeyRequest, output: CreateKeySigningKeyResponse, kind: :request},
      {name: :create_query_logging_config, input: CreateQueryLoggingConfigRequest, output: CreateQueryLoggingConfigResponse, kind: :request},
      {name: :create_resource_record_set_protections, input: CreateResourceRecordSetProtectionsRequest, output: CreateResourceRecordSetProtectionsResponse, kind: :request},
      {name: :create_reusable_delegation_set, input: CreateReusableDelegationSetRequest, output: CreateReusableDelegationSetResponse, kind: :request},
      {name: :create_traffic_policy, input: CreateTrafficPolicyRequest, output: CreateTrafficPolicyResponse, kind: :request},
      {name: :create_traffic_policy_instance, input: CreateTrafficPolicyInstanceRequest, output: CreateTrafficPolicyInstanceResponse, kind: :request},
      {name: :create_traffic_policy_version, input: CreateTrafficPolicyVersionRequest, output: CreateTrafficPolicyVersionResponse, kind: :request},
      {name: :create_vpc_association_authorization, input: CreateVPCAssociationAuthorizationRequest, output: CreateVPCAssociationAuthorizationResponse, kind: :request},
      {name: :deactivate_key_signing_key, input: DeactivateKeySigningKeyRequest, output: DeactivateKeySigningKeyResponse, kind: :request},
      {name: :delete_cidr_collection, input: DeleteCidrCollectionRequest, output: DeleteCidrCollectionResponse, kind: :request},
      {name: :delete_health_check, input: DeleteHealthCheckRequest, output: DeleteHealthCheckResponse, kind: :request},
      {name: :delete_health_check_source, input: DeleteHealthCheckSourceRequest, output: DeleteHealthCheckSourceResponse, kind: :request},
      {name: :delete_hosted_zone, input: DeleteHostedZoneRequest, output: DeleteHostedZoneResponse, kind: :request},
      {name: :delete_key_signing_key, input: DeleteKeySigningKeyRequest, output: DeleteKeySigningKeyResponse, kind: :request},
      {name: :delete_query_logging_config, input: DeleteQueryLoggingConfigRequest, output: DeleteQueryLoggingConfigResponse, kind: :request},
      {name: :delete_resource_record_set_protections, input: DeleteResourceRecordSetProtectionsRequest, output: DeleteResourceRecordSetProtectionsResponse, kind: :request},
      {name: :delete_reusable_delegation_set, input: DeleteReusableDelegationSetRequest, output: DeleteReusableDelegationSetResponse, kind: :request},
      {name: :delete_traffic_policy, input: DeleteTrafficPolicyRequest, output: DeleteTrafficPolicyResponse, kind: :request},
      {name: :delete_traffic_policy_instance, input: DeleteTrafficPolicyInstanceRequest, output: DeleteTrafficPolicyInstanceResponse, kind: :request},
      {name: :delete_vpc_association_authorization, input: DeleteVPCAssociationAuthorizationRequest, output: DeleteVPCAssociationAuthorizationResponse, kind: :request},
      {name: :disable_hosted_zone_dnssec, input: DisableHostedZoneDNSSECRequest, output: DisableHostedZoneDNSSECResponse, kind: :request},
      {name: :disassociate_vpc_from_hosted_zone, input: DisassociateVPCFromHostedZoneRequest, output: DisassociateVPCFromHostedZoneResponse, kind: :request},
      {name: :enable_hosted_zone_dnssec, input: EnableHostedZoneDNSSECRequest, output: EnableHostedZoneDNSSECResponse, kind: :request},
      {name: :get_account_limit, input: GetAccountLimitRequest, output: GetAccountLimitResponse, kind: :request},
      {name: :get_change, input: GetChangeRequest, output: GetChangeResponse, kind: :request},
      {name: :get_checker_ip_ranges, input: GetCheckerIpRangesRequest, output: GetCheckerIpRangesResponse, kind: :request},
      {name: :get_dnssec, input: GetDNSSECRequest, output: GetDNSSECResponse, kind: :request},
      {name: :get_geo_location, input: GetGeoLocationRequest, output: GetGeoLocationResponse, kind: :request},
      {name: :get_health_check, input: GetHealthCheckRequest, output: GetHealthCheckResponse, kind: :request},
      {name: :get_health_check_count, input: GetHealthCheckCountRequest, output: GetHealthCheckCountResponse, kind: :request},
      {name: :get_health_check_last_failure_reason, input: GetHealthCheckLastFailureReasonRequest, output: GetHealthCheckLastFailureReasonResponse, kind: :request},
      {name: :get_health_check_source, input: GetHealthCheckSourceRequest, output: GetHealthCheckSourceResponse, kind: :request},
      {name: :get_health_check_status, input: GetHealthCheckStatusRequest, output: GetHealthCheckStatusResponse, kind: :request},
      {name: :get_hosted_zone, input: GetHostedZoneRequest, output: GetHostedZoneResponse, kind: :request},
      {name: :get_hosted_zone_change_batch, input: GetHostedZoneChangeBatchRequest, output: GetHostedZoneChangeBatchResponse, kind: :request},
      {name: :get_hosted_zone_count, input: GetHostedZoneCountRequest, output: GetHostedZoneCountResponse, kind: :request},
      {name: :get_hosted_zone_limit, input: GetHostedZoneLimitRequest, output: GetHostedZoneLimitResponse, kind: :request},
      {name: :get_query_logging_config, input: GetQueryLoggingConfigRequest, output: GetQueryLoggingConfigResponse, kind: :request},
      {name: :get_reusable_delegation_set, input: GetReusableDelegationSetRequest, output: GetReusableDelegationSetResponse, kind: :request},
      {name: :get_reusable_delegation_set_limit, input: GetReusableDelegationSetLimitRequest, output: GetReusableDelegationSetLimitResponse, kind: :request},
      {name: :get_traffic_policy, input: GetTrafficPolicyRequest, output: GetTrafficPolicyResponse, kind: :request},
      {name: :get_traffic_policy_instance, input: GetTrafficPolicyInstanceRequest, output: GetTrafficPolicyInstanceResponse, kind: :request},
      {name: :get_traffic_policy_instance_count, input: GetTrafficPolicyInstanceCountRequest, output: GetTrafficPolicyInstanceCountResponse, kind: :request},
      {name: :list_cidr_blocks, input: ListCidrBlocksRequest, output: ListCidrBlocksResponse, kind: :request},
      {name: :list_cidr_collections, input: ListCidrCollectionsRequest, output: ListCidrCollectionsResponse, kind: :request},
      {name: :list_cidr_locations, input: ListCidrLocationsRequest, output: ListCidrLocationsResponse, kind: :request},
      {name: :list_geo_locations, input: ListGeoLocationsRequest, output: ListGeoLocationsResponse, kind: :request},
      {name: :list_health_checks, input: ListHealthChecksRequest, output: ListHealthChecksResponse, kind: :request},
      {name: :list_health_checks_by_source, input: ListHealthChecksBySourceRequest, output: ListHealthChecksBySourceResponse, kind: :request},
      {name: :list_health_check_sources, input: ListHealthCheckSourcesRequest, output: ListHealthCheckSourcesResponse, kind: :request},
      {name: :list_hosted_zone_change_batches, input: ListHostedZoneChangeBatchesRequest, output: ListHostedZoneChangeBatchesResponse, kind: :request},
      {name: :list_hosted_zones, input: ListHostedZonesRequest, output: ListHostedZonesResponse, kind: :request},
      {name: :list_hosted_zones_by_name, input: ListHostedZonesByNameRequest, output: ListHostedZonesByNameResponse, kind: :request},
      {name: :list_hosted_zones_by_vpc, input: ListHostedZonesByVPCRequest, output: ListHostedZonesByVPCResponse, kind: :request},
      {name: :list_query_logging_configs, input: ListQueryLoggingConfigsRequest, output: ListQueryLoggingConfigsResponse, kind: :request},
      {name: :list_resource_record_set_changes, input: ListResourceRecordSetChangesRequest, output: ListResourceRecordSetChangesResponse, kind: :request},
      {name: :list_resource_record_set_protections, input: ListResourceRecordSetProtectionsRequest, output: ListResourceRecordSetProtectionsResponse, kind: :request},
      {name: :list_resource_record_sets, input: ListResourceRecordSetsRequest, output: ListResourceRecordSetsResponse, kind: :request},
      {name: :list_reusable_delegation_sets, input: ListReusableDelegationSetsRequest, output: ListReusableDelegationSetsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tags_for_resources, input: ListTagsForResourcesRequest, output: ListTagsForResourcesResponse, kind: :request},
      {name: :list_traffic_policies, input: ListTrafficPoliciesRequest, output: ListTrafficPoliciesResponse, kind: :request},
      {name: :list_traffic_policy_instances, input: ListTrafficPolicyInstancesRequest, output: ListTrafficPolicyInstancesResponse, kind: :request},
      {name: :list_traffic_policy_instances_by_hosted_zone, input: ListTrafficPolicyInstancesByHostedZoneRequest, output: ListTrafficPolicyInstancesByHostedZoneResponse, kind: :request},
      {name: :list_traffic_policy_instances_by_policy, input: ListTrafficPolicyInstancesByPolicyRequest, output: ListTrafficPolicyInstancesByPolicyResponse, kind: :request},
      {name: :list_traffic_policy_versions, input: ListTrafficPolicyVersionsRequest, output: ListTrafficPolicyVersionsResponse, kind: :request},
      {name: :list_vpc_association_authorizations, input: ListVPCAssociationAuthorizationsRequest, output: ListVPCAssociationAuthorizationsResponse, kind: :request},
      {name: :test_dns_answer, input: TestDNSAnswerRequest, output: TestDNSAnswerResponse, kind: :request},
      {name: :update_health_check, input: UpdateHealthCheckRequest, output: UpdateHealthCheckResponse, kind: :request},
      {name: :update_hosted_zone_comment, input: UpdateHostedZoneCommentRequest, output: UpdateHostedZoneCommentResponse, kind: :request},
      {name: :update_hosted_zone_features, input: UpdateHostedZoneFeaturesRequest, output: UpdateHostedZoneFeaturesResponse, kind: :request},
      {name: :update_hosted_zone_tier, input: UpdateHostedZoneTierRequest, output: UpdateHostedZoneTierResponse, kind: :request},
      {name: :update_traffic_policy_comment, input: UpdateTrafficPolicyCommentRequest, output: UpdateTrafficPolicyCommentResponse, kind: :request},
      {name: :update_traffic_policy_instance, input: UpdateTrafficPolicyInstanceRequest, output: UpdateTrafficPolicyInstanceResponse, kind: :request},
    }
  end
end
