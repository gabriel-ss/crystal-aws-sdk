require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::OAM
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "oam", sdk_id: "OAM")
    end

    # Creates a link between a source account and a sink that you have
    # created in a monitoring account. After the link is created, data is
    # sent from the source account to the monitoring account. When you
    # create a link, you can optionally specify filters that specify which
    # metric namespaces and which log groups are shared from the source
    # account to the monitoring account.
    #
    # Before you create a link, you must create a sink in the monitoring
    # account and create a sink policy in that account. The sink policy must
    # permit the source account to link to it. You can grant permission to
    # source accounts by granting permission to an entire organization or to
    # individual accounts.
    #
    # For more information, see
    # [CreateSink](https://docs.aws.amazon.com/OAM/latest/APIReference/API_CreateSink.html)
    # and
    # [PutSinkPolicy](https://docs.aws.amazon.com/OAM/latest/APIReference/API_PutSinkPolicy.html).
    #
    # Each monitoring account can be linked to as many as 100,000 source
    # accounts.
    #
    # Each source account can be linked to as many as five monitoring
    # accounts.
    rest_operation create_link, "CreateLink", ::AWS::OAM::CreateLinkRequest, ::AWS::OAM::CreateLinkResponse, "POST", "/CreateLink",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ServiceQuotaExceededException]

    # Use this to create a *sink* in the current account, so that it can be
    # used as a monitoring account in CloudWatch cross-account
    # observability. A sink is a resource that represents an attachment
    # point in a monitoring account. Source accounts can link to the sink to
    # send observability data.
    #
    # After you create a sink, you must create a sink policy that allows
    # source accounts to attach to it. For more information, see
    # [PutSinkPolicy](https://docs.aws.amazon.com/OAM/latest/APIReference/API_PutSinkPolicy.html).
    #
    # Each account can contain one sink per Region. If you delete a sink,
    # you can then create a new one in that Region.
    rest_operation create_sink, "CreateSink", ::AWS::OAM::CreateSinkRequest, ::AWS::OAM::CreateSinkResponse, "POST", "/CreateSink",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ServiceQuotaExceededException]

    # Deletes a link between a monitoring account sink and a source account.
    # You must run this operation in the source account.
    rest_operation delete_link, "DeleteLink", ::AWS::OAM::DeleteLinkRequest, ::AWS::OAM::DeleteLinkResponse, "POST", "/DeleteLink",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Deletes a sink. You must delete all links to a sink before you can
    # delete that sink.
    rest_operation delete_sink, "DeleteSink", ::AWS::OAM::DeleteSinkRequest, ::AWS::OAM::DeleteSinkResponse, "POST", "/DeleteSink",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Returns complete information about one link.
    #
    # To use this operation, provide the link ARN. To retrieve a list of
    # link ARNs, use
    # [ListLinks](https://docs.aws.amazon.com/OAM/latest/APIReference/API_ListLinks.html).
    rest_operation get_link, "GetLink", ::AWS::OAM::GetLinkRequest, ::AWS::OAM::GetLinkResponse, "POST", "/GetLink",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Returns complete information about one monitoring account sink.
    #
    # To use this operation, provide the sink ARN. To retrieve a list of
    # sink ARNs, use
    # [ListSinks](https://docs.aws.amazon.com/OAM/latest/APIReference/API_ListSinks.html).
    rest_operation get_sink, "GetSink", ::AWS::OAM::GetSinkRequest, ::AWS::OAM::GetSinkResponse, "POST", "/GetSink",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Returns the current sink policy attached to this sink. The sink policy
    # specifies what accounts can attach to this sink as source accounts,
    # and what types of data they can share.
    rest_operation get_sink_policy, "GetSinkPolicy", ::AWS::OAM::GetSinkPolicyRequest, ::AWS::OAM::GetSinkPolicyResponse, "POST", "/GetSinkPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Returns a list of source account links that are linked to this
    # monitoring account sink.
    #
    # To use this operation, provide the sink ARN. To retrieve a list of
    # sink ARNs, use
    # [ListSinks](https://docs.aws.amazon.com/OAM/latest/APIReference/API_ListSinks.html).
    #
    # To find a list of links for one source account, use
    # [ListLinks](https://docs.aws.amazon.com/OAM/latest/APIReference/API_ListLinks.html).
    rest_operation list_attached_links, "ListAttachedLinks", ::AWS::OAM::ListAttachedLinksRequest, ::AWS::OAM::ListAttachedLinksResponse, "POST", "/ListAttachedLinks",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Use this operation in a source account to return a list of links to
    # monitoring account sinks that this source account has.
    #
    # To find a list of links for one monitoring account sink, use
    # [ListAttachedLinks](https://docs.aws.amazon.com/OAM/latest/APIReference/API_ListAttachedLinks.html)
    # from within the monitoring account.
    rest_operation list_links, "ListLinks", ::AWS::OAM::ListLinksRequest, ::AWS::OAM::ListLinksResponse, "POST", "/ListLinks",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, ResourceNotFoundException]

    # Use this operation in a monitoring account to return the list of sinks
    # created in that account.
    rest_operation list_sinks, "ListSinks", ::AWS::OAM::ListSinksRequest, ::AWS::OAM::ListSinksResponse, "POST", "/ListSinks",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, ResourceNotFoundException]

    # Displays the tags associated with a resource. Both sinks and links
    # support tagging.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::OAM::ListTagsForResourceRequest, ::AWS::OAM::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [ResourceNotFoundException, ValidationException]

    # Creates or updates the resource policy that grants permissions to
    # source accounts to link to the monitoring account sink. When you
    # create a sink policy, you can grant permissions to all accounts in an
    # organization or to individual accounts.
    #
    # You can also use a sink policy to limit the types of data that is
    # shared. The six types of services with their respective resource types
    # that you can allow or deny are:
    #
    # - **Metrics** - Specify with `AWS::CloudWatch::Metric`
    # - **Log groups** - Specify with `AWS::Logs::LogGroup`
    # - **Traces** - Specify with `AWS::XRay::Trace`
    # - **Application Insights - Applications** - Specify with
    #   `AWS::ApplicationInsights::Application`
    # - **Internet Monitor** - Specify with `AWS::InternetMonitor::Monitor`
    # - **Application Signals** - Specify with
    #   `AWS::ApplicationSignals::Service` and
    #   `AWS::ApplicationSignals::ServiceLevelObjective`
    #
    # See the examples in this section to see how to specify permitted
    # source accounts and data types.
    rest_operation put_sink_policy, "PutSinkPolicy", ::AWS::OAM::PutSinkPolicyRequest, ::AWS::OAM::PutSinkPolicyResponse, "POST", "/PutSinkPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    # Assigns one or more tags (key-value pairs) to the specified resource.
    # Both sinks and links can be tagged.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can use the `TagResource` action with a resource that already has
    # tags. If you specify a new tag key for the alarm, this tag is appended
    # to the list of tags associated with the alarm. If you specify a tag
    # key that is already associated with the alarm, the new tag value that
    # you specify replaces the previous value for that tag.
    #
    # You can associate as many as 50 tags with a resource.
    #
    # **Important:**
    #
    # Unlike tagging permissions in other Amazon Web Services services, to
    # tag or untag links and sinks you must have the `oam:ResourceTag`
    # permission. The `iam:ResourceTag` permission does not allow you to tag
    # and untag links and sinks.
    rest_operation tag_resource, "TagResource", ::AWS::OAM::TagResourceRequest, ::AWS::OAM::TagResourceResponse, "PUT", "/tags/{ResourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, TooManyTagsException, ValidationException]

    # Removes one or more tags from the specified resource.
    #
    # **Important:**
    #
    # Unlike tagging permissions in other Amazon Web Services services, to
    # tag or untag links and sinks you must have the `oam:ResourceTag`
    # permission. The `iam:TagResource` permission does not allow you to tag
    # and untag links and sinks.
    rest_operation untag_resource, "UntagResource", ::AWS::OAM::UntagResourceRequest, ::AWS::OAM::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceInput",
      errors: [ResourceNotFoundException, ValidationException]

    # Use this operation to change what types of data are shared from a
    # source account to its linked monitoring account sink. You can't change
    # the sink or change the monitoring account with this operation.
    #
    # When you update a link, you can optionally specify filters that
    # specify which metric namespaces and which log groups are shared from
    # the source account to the monitoring account.
    #
    # To update the list of tags associated with the sink, use
    # [TagResource](https://docs.aws.amazon.com/OAM/latest/APIReference/API_TagResource.html).
    rest_operation update_link, "UpdateLink", ::AWS::OAM::UpdateLinkRequest, ::AWS::OAM::UpdateLinkResponse, "POST", "/UpdateLink",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceFault, InvalidParameterException, MissingRequiredParameterException, ResourceNotFoundException]

    def list_attached_links_pages(input : ListAttachedLinksRequest) : ::Iterator(ListAttachedLinksResponse)
      Paginators::ListAttachedLinks.new(self, input)
    end

    define_kwargs_overload(:list_attached_links_pages, ListAttachedLinksRequest, ::Iterator(ListAttachedLinksResponse))

    def list_attached_links_each_item(input : ListAttachedLinksRequest) : ::Iterator(ListAttachedLinksItem)
      list_attached_links_pages(input).flat_map do |page|
        page.items || ::Array(ListAttachedLinksItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_links_each_item, ListAttachedLinksRequest, ::Iterator(ListAttachedLinksItem))

    def list_links_pages(input : ListLinksRequest) : ::Iterator(ListLinksResponse)
      Paginators::ListLinks.new(self, input)
    end

    define_kwargs_overload(:list_links_pages, ListLinksRequest, ::Iterator(ListLinksResponse))

    def list_links_each_item(input : ListLinksRequest) : ::Iterator(ListLinksItem)
      list_links_pages(input).flat_map do |page|
        page.items || ::Array(ListLinksItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_links_each_item, ListLinksRequest, ::Iterator(ListLinksItem))

    def list_sinks_pages(input : ListSinksRequest) : ::Iterator(ListSinksResponse)
      Paginators::ListSinks.new(self, input)
    end

    define_kwargs_overload(:list_sinks_pages, ListSinksRequest, ::Iterator(ListSinksResponse))

    def list_sinks_each_item(input : ListSinksRequest) : ::Iterator(ListSinksItem)
      list_sinks_pages(input).flat_map do |page|
        page.items || ::Array(ListSinksItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sinks_each_item, ListSinksRequest, ::Iterator(ListSinksItem))
    OPERATIONS = {
      {name: :create_link, input: CreateLinkRequest, output: CreateLinkResponse, kind: :request},
      {name: :create_sink, input: CreateSinkRequest, output: CreateSinkResponse, kind: :request},
      {name: :delete_link, input: DeleteLinkRequest, output: DeleteLinkResponse, kind: :request},
      {name: :delete_sink, input: DeleteSinkRequest, output: DeleteSinkResponse, kind: :request},
      {name: :get_link, input: GetLinkRequest, output: GetLinkResponse, kind: :request},
      {name: :get_sink, input: GetSinkRequest, output: GetSinkResponse, kind: :request},
      {name: :get_sink_policy, input: GetSinkPolicyRequest, output: GetSinkPolicyResponse, kind: :request},
      {name: :list_attached_links, input: ListAttachedLinksRequest, output: ListAttachedLinksResponse, kind: :request},
      {name: :list_links, input: ListLinksRequest, output: ListLinksResponse, kind: :request},
      {name: :list_sinks, input: ListSinksRequest, output: ListSinksResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_sink_policy, input: PutSinkPolicyRequest, output: PutSinkPolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_link, input: UpdateLinkRequest, output: UpdateLinkResponse, kind: :request},
    }
  end
end
