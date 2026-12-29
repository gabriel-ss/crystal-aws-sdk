require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::S3Outposts
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("s3-outposts", config, sdk_id: "S3Outposts")
    end

    # Creates an endpoint and associates it with the specified Outpost.
    #
    # **Note:**
    #
    # It can take up to 5 minutes for this action to finish.
    #
    # Related actions include:
    #
    # - [DeleteEndpoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_DeleteEndpoint.html)
    # - [ListEndpoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_ListEndpoints.html)
    rest_operation create_endpoint, "CreateEndpoint", ::AWS::S3Outposts::CreateEndpointRequest, ::AWS::S3Outposts::CreateEndpointResponse, "POST", "/S3Outposts/CreateEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OutpostOfflineException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an endpoint.
    #
    # **Note:**
    #
    # It can take up to 5 minutes for this action to finish.
    #
    # Related actions include:
    #
    # - [CreateEndpoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_CreateEndpoint.html)
    # - [ListEndpoints](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_ListEndpoints.html)
    rest_operation delete_endpoint, "DeleteEndpoint", ::AWS::S3Outposts::DeleteEndpointRequest, nil, "DELETE", "/S3Outposts/DeleteEndpoint", return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, OutpostOfflineException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists endpoints associated with the specified Outpost.
    #
    # Related actions include:
    #
    # - [CreateEndpoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_CreateEndpoint.html)
    # - [DeleteEndpoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_DeleteEndpoint.html)
    rest_operation list_endpoints, "ListEndpoints", ::AWS::S3Outposts::ListEndpointsRequest, ::AWS::S3Outposts::ListEndpointsResponse, "GET", "/S3Outposts/ListEndpoints",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Outposts with S3 on Outposts capacity for your Amazon Web
    # Services account. Includes S3 on Outposts that you have access to as
    # the Outposts owner, or as a shared user from Resource Access Manager
    # (RAM).
    rest_operation list_outposts_with_s3, "ListOutpostsWithS3", ::AWS::S3Outposts::ListOutpostsWithS3Request, ::AWS::S3Outposts::ListOutpostsWithS3Response, "GET", "/S3Outposts/ListOutpostsWithS3",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all endpoints associated with an Outpost that has been shared by
    # Amazon Web Services Resource Access Manager (RAM).
    #
    # Related actions include:
    #
    # - [CreateEndpoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_CreateEndpoint.html)
    # - [DeleteEndpoint](https://docs.aws.amazon.com/AmazonS3/latest/API/API_s3outposts_DeleteEndpoint.html)
    rest_operation list_shared_endpoints, "ListSharedEndpoints", ::AWS::S3Outposts::ListSharedEndpointsRequest, ::AWS::S3Outposts::ListSharedEndpointsResponse, "GET", "/S3Outposts/ListSharedEndpoints",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_endpoints_pages(input : ListEndpointsRequest) : ::Iterator(ListEndpointsResponse)
      Paginators::ListEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_endpoints_pages, ListEndpointsRequest, ::Iterator(ListEndpointsResponse))

    def list_endpoints_each_item(input : ListEndpointsRequest) : ::Iterator(Endpoint)
      list_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(Endpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoints_each_item, ListEndpointsRequest, ::Iterator(Endpoint))

    def list_outposts_with_s3_pages(input : ListOutpostsWithS3Request) : ::Iterator(ListOutpostsWithS3Response)
      Paginators::ListOutpostsWithS3.new(self, input)
    end

    define_kwargs_overload(:list_outposts_with_s3_pages, ListOutpostsWithS3Request, ::Iterator(ListOutpostsWithS3Response))

    def list_outposts_with_s3_each_item(input : ListOutpostsWithS3Request) : ::Iterator(Outpost)
      list_outposts_with_s3_pages(input).flat_map do |page|
        page.outposts || ::Array(Outpost?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_outposts_with_s3_each_item, ListOutpostsWithS3Request, ::Iterator(Outpost))

    def list_shared_endpoints_pages(input : ListSharedEndpointsRequest) : ::Iterator(ListSharedEndpointsResponse)
      Paginators::ListSharedEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_shared_endpoints_pages, ListSharedEndpointsRequest, ::Iterator(ListSharedEndpointsResponse))

    def list_shared_endpoints_each_item(input : ListSharedEndpointsRequest) : ::Iterator(Endpoint)
      list_shared_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(Endpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_shared_endpoints_each_item, ListSharedEndpointsRequest, ::Iterator(Endpoint))
    OPERATIONS = {
      {name: :create_endpoint, input: CreateEndpointRequest, output: CreateEndpointResponse, kind: :request},
      {name: :delete_endpoint, input: DeleteEndpointRequest, output: Nil, kind: :request},
      {name: :list_endpoints, input: ListEndpointsRequest, output: ListEndpointsResponse, kind: :request},
      {name: :list_outposts_with_s3, input: ListOutpostsWithS3Request, output: ListOutpostsWithS3Response, kind: :request},
      {name: :list_shared_endpoints, input: ListSharedEndpointsRequest, output: ListSharedEndpointsResponse, kind: :request},
    }
  end
end
