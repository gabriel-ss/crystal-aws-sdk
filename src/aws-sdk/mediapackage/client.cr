require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaPackage
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("mediapackage", config, sdk_id: "MediaPackage")
    end

    # Changes the Channel's properities to configure log subscription
    rest_operation configure_logs, "ConfigureLogs", ::AWS::MediaPackage::ConfigureLogsRequest, ::AWS::MediaPackage::ConfigureLogsResponse, "PUT", "/channels/{Id}/configure_logs", path_shape: "ConfigureLogsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Creates a new Channel.
    rest_operation create_channel, "CreateChannel", ::AWS::MediaPackage::CreateChannelRequest, ::AWS::MediaPackage::CreateChannelResponse, "POST", "/channels",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Creates a new HarvestJob record.
    rest_operation create_harvest_job, "CreateHarvestJob", ::AWS::MediaPackage::CreateHarvestJobRequest, ::AWS::MediaPackage::CreateHarvestJobResponse, "POST", "/harvest_jobs",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Creates a new OriginEndpoint record.
    rest_operation create_origin_endpoint, "CreateOriginEndpoint", ::AWS::MediaPackage::CreateOriginEndpointRequest, ::AWS::MediaPackage::CreateOriginEndpointResponse, "POST", "/origin_endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Deletes an existing Channel.
    rest_operation delete_channel, "DeleteChannel", ::AWS::MediaPackage::DeleteChannelRequest, ::AWS::MediaPackage::DeleteChannelResponse, "DELETE", "/channels/{Id}", path_shape: "DeleteChannelRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Deletes an existing OriginEndpoint.
    rest_operation delete_origin_endpoint, "DeleteOriginEndpoint", ::AWS::MediaPackage::DeleteOriginEndpointRequest, ::AWS::MediaPackage::DeleteOriginEndpointResponse, "DELETE", "/origin_endpoints/{Id}", path_shape: "DeleteOriginEndpointRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Gets details about a Channel.
    rest_operation describe_channel, "DescribeChannel", ::AWS::MediaPackage::DescribeChannelRequest, ::AWS::MediaPackage::DescribeChannelResponse, "GET", "/channels/{Id}", path_shape: "DescribeChannelRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Gets details about an existing HarvestJob.
    rest_operation describe_harvest_job, "DescribeHarvestJob", ::AWS::MediaPackage::DescribeHarvestJobRequest, ::AWS::MediaPackage::DescribeHarvestJobResponse, "GET", "/harvest_jobs/{Id}", path_shape: "DescribeHarvestJobRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Gets details about an existing OriginEndpoint.
    rest_operation describe_origin_endpoint, "DescribeOriginEndpoint", ::AWS::MediaPackage::DescribeOriginEndpointRequest, ::AWS::MediaPackage::DescribeOriginEndpointResponse, "GET", "/origin_endpoints/{Id}", path_shape: "DescribeOriginEndpointRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a collection of Channels.
    rest_operation list_channels, "ListChannels", ::AWS::MediaPackage::ListChannelsRequest, ::AWS::MediaPackage::ListChannelsResponse, "GET", "/channels",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Returns a collection of HarvestJob records.
    rest_operation list_harvest_jobs, "ListHarvestJobs", ::AWS::MediaPackage::ListHarvestJobsRequest, ::AWS::MediaPackage::ListHarvestJobsResponse, "GET", "/harvest_jobs",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    # Returns a collection of OriginEndpoint records.
    rest_operation list_origin_endpoints, "ListOriginEndpoints", ::AWS::MediaPackage::ListOriginEndpointsRequest, ::AWS::MediaPackage::ListOriginEndpointsResponse, "GET", "/origin_endpoints",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaPackage::ListTagsForResourceRequest, ::AWS::MediaPackage::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest"

    # **Deprecated.** This API is deprecated. Please use
    # RotateIngestEndpointCredentials instead
    #
    # Changes the Channel's first IngestEndpoint's username and password.
    # WARNING - This API is deprecated. Please use
    # RotateIngestEndpointCredentials instead
    @[Deprecated("This API is deprecated. Please use RotateIngestEndpointCredentials instead")]
    rest_operation rotate_channel_credentials, "RotateChannelCredentials", ::AWS::MediaPackage::RotateChannelCredentialsRequest, ::AWS::MediaPackage::RotateChannelCredentialsResponse, "PUT", "/channels/{Id}/credentials", path_shape: "RotateChannelCredentialsRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Rotate the IngestEndpoint's username and password, as specified by the
    # IngestEndpoint's id.
    rest_operation rotate_ingest_endpoint_credentials, "RotateIngestEndpointCredentials", ::AWS::MediaPackage::RotateIngestEndpointCredentialsRequest, ::AWS::MediaPackage::RotateIngestEndpointCredentialsResponse, "PUT", "/channels/{Id}/ingest_endpoints/{IngestEndpointId}/credentials", path_shape: "RotateIngestEndpointCredentialsRequest",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    rest_operation tag_resource, "TagResource", ::AWS::MediaPackage::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json"

    rest_operation untag_resource, "UntagResource", ::AWS::MediaPackage::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest"

    # Updates an existing Channel.
    rest_operation update_channel, "UpdateChannel", ::AWS::MediaPackage::UpdateChannelRequest, ::AWS::MediaPackage::UpdateChannelResponse, "PUT", "/channels/{Id}", path_shape: "UpdateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Updates an existing OriginEndpoint.
    rest_operation update_origin_endpoint, "UpdateOriginEndpoint", ::AWS::MediaPackage::UpdateOriginEndpointRequest, ::AWS::MediaPackage::UpdateOriginEndpointResponse, "PUT", "/origin_endpoints/{Id}", path_shape: "UpdateOriginEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnprocessableEntityException]

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(Channel)
      list_channels_pages(input).flat_map do |page|
        page.channels || ::Array(Channel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(Channel))

    def list_harvest_jobs_pages(input : ListHarvestJobsRequest) : ::Iterator(ListHarvestJobsResponse)
      Paginators::ListHarvestJobs.new(self, input)
    end

    define_kwargs_overload(:list_harvest_jobs_pages, ListHarvestJobsRequest, ::Iterator(ListHarvestJobsResponse))

    def list_harvest_jobs_each_item(input : ListHarvestJobsRequest) : ::Iterator(HarvestJob)
      list_harvest_jobs_pages(input).flat_map do |page|
        page.harvest_jobs || ::Array(HarvestJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_harvest_jobs_each_item, ListHarvestJobsRequest, ::Iterator(HarvestJob))

    def list_origin_endpoints_pages(input : ListOriginEndpointsRequest) : ::Iterator(ListOriginEndpointsResponse)
      Paginators::ListOriginEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_origin_endpoints_pages, ListOriginEndpointsRequest, ::Iterator(ListOriginEndpointsResponse))

    def list_origin_endpoints_each_item(input : ListOriginEndpointsRequest) : ::Iterator(OriginEndpoint)
      list_origin_endpoints_pages(input).flat_map do |page|
        page.origin_endpoints || ::Array(OriginEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_origin_endpoints_each_item, ListOriginEndpointsRequest, ::Iterator(OriginEndpoint))
    OPERATIONS = {
      {name: :configure_logs, input: ConfigureLogsRequest, output: ConfigureLogsResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_harvest_job, input: CreateHarvestJobRequest, output: CreateHarvestJobResponse, kind: :request},
      {name: :create_origin_endpoint, input: CreateOriginEndpointRequest, output: CreateOriginEndpointResponse, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: DeleteChannelResponse, kind: :request},
      {name: :delete_origin_endpoint, input: DeleteOriginEndpointRequest, output: DeleteOriginEndpointResponse, kind: :request},
      {name: :describe_channel, input: DescribeChannelRequest, output: DescribeChannelResponse, kind: :request},
      {name: :describe_harvest_job, input: DescribeHarvestJobRequest, output: DescribeHarvestJobResponse, kind: :request},
      {name: :describe_origin_endpoint, input: DescribeOriginEndpointRequest, output: DescribeOriginEndpointResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_harvest_jobs, input: ListHarvestJobsRequest, output: ListHarvestJobsResponse, kind: :request},
      {name: :list_origin_endpoints, input: ListOriginEndpointsRequest, output: ListOriginEndpointsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :rotate_channel_credentials, input: RotateChannelCredentialsRequest, output: RotateChannelCredentialsResponse, kind: :request},
      {name: :rotate_ingest_endpoint_credentials, input: RotateIngestEndpointCredentialsRequest, output: RotateIngestEndpointCredentialsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_origin_endpoint, input: UpdateOriginEndpointRequest, output: UpdateOriginEndpointResponse, kind: :request},
    }
  end
end
