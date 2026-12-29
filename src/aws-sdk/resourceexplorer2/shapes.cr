require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ResourceExplorer2
  ::AWS::Core.define_aws_enum(::AWS::ResourceExplorer2::AWSServiceAccessStatus, AWSServiceAccessStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The credentials that you used to call this operation don't have the
  # minimum required permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AssociateDefaultViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view to set as the default for the Amazon Web Services Region
    # and Amazon Web Services account in which you call this operation. The
    # specified view must already exist in the called Region.
    member view_arn : ::String, "ViewArn", required: true

    define_shape_methods
  end

  class AssociateDefaultViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that the operation set as the default for queries made in
    # the Amazon Web Services Region and Amazon Web Services account in
    # which you called this operation.
    member view_arn : ::String, "ViewArn"

    define_shape_methods
  end

  # A collection of error messages for any views that Amazon Web Services
  # Resource Explorer couldn't retrieve details.
  class BatchGetViewError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view for which Resource Explorer failed to retrieve details.
    member view_arn : ::String, "ViewArn", required: true

    # **Required.**
    # The description of the error for the specified view.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  class BatchGetViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of [Amazon resource names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # that identify the views you want details for.
    member view_arns : ::Array(::String), "ViewArns"

    define_shape_methods
  end

  class BatchGetViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure with a list of objects with details for each of the
    # specified views.
    member views : ::Array(AWS::ResourceExplorer2::View), "Views"

    # If any of the specified ARNs result in an error, then this structure
    # describes the error.
    member errors : ::Array(AWS::ResourceExplorer2::BatchGetViewError), "Errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " views="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # If you attempted to create a view, then the request failed because
  # either you specified parameters that didn’t match the original
  # request, or you attempted to create a view with a name that already
  # exists in this Amazon Web Services Region.
  #
  # If you attempted to create an index, then the request failed because
  # either you specified parameters that didn't match the original request,
  # or an index already exists in the current Amazon Web Services Region.
  #
  # If you attempted to update an index type to `AGGREGATOR`, then the
  # request failed because you already have an `AGGREGATOR` index in a
  # different Amazon Web Services Region.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This value helps ensure idempotency. Resource Explorer uses this value
    # to prevent the accidental creation of duplicate versions. We recommend
    # that you generate a [UUID-type
    # value](https://wikipedia.org/wiki/Universally_unique_identifier) to
    # ensure the uniqueness of your index.
    member client_token : ::String, "ClientToken"

    # The specified tags are attached only to the index created in this
    # Amazon Web Services Region. The tags aren't attached to any of the
    # resources listed in the index.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the new local index for the Region. You can reference this
    # ARN in IAM permission policies to authorize the following operations:
    # DeleteIndex | GetIndex | UpdateIndexType | CreateView
    member arn : ::String, "Arn"

    # Indicates the current state of the index. You can check for changes to
    # the state for asynchronous operations by calling the GetIndex
    # operation.
    #
    # **Note:**
    #
    # The state can remain in the `CREATING` or `UPDATING` state for several
    # hours as Resource Explorer discovers the information about your
    # resources and populates the index.
    member state : (AWS::ResourceExplorer2::IndexState | ::String), "State", converter: AWS::ResourceExplorer2::Converters::IndexState

    # The date and timestamp when the index was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateResourceExplorerSetupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of Amazon Web Services Regions where Resource Explorer should
    # be configured. Each Region in the list will have a user-owned index
    # created.
    member region_list : ::Array(::String), "RegionList", required: true

    # A list of Amazon Web Services Regions that should be configured as
    # aggregator Regions. Aggregator Regions receive replicated index
    # information from all other Regions where there is a user-owned index.
    member aggregator_regions : ::Array(::String), "AggregatorRegions"

    # **Required.**
    # The name for the view to be created as part of the Resource Explorer
    # setup. The view name must be unique within the Amazon Web Services
    # account and Region.
    member view_name : ::String, "ViewName", required: true

    define_shape_methods
  end

  class CreateResourceExplorerSetupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the setup task. Use this ID with
    # `GetResourceExplorerSetup` to monitor the progress of the
    # configuration operation.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class CreateViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new view. This name appears in the list of views in
    # Resource Explorer.
    #
    # The name must be no more than 64 characters long, and can include
    # letters, digits, and the dash (-) character. The name must be unique
    # within its Amazon Web Services Region.
    member view_name : ::String, "ViewName", required: true

    # This value helps ensure idempotency. Resource Explorer uses this value
    # to prevent the accidental creation of duplicate versions. We recommend
    # that you generate a [UUID-type
    # value](https://wikipedia.org/wiki/Universally_unique_identifier) to
    # ensure the uniqueness of your views.
    member client_token : ::String, "ClientToken"

    # Specifies optional fields that you want included in search results
    # from this view. It is a list of objects that each describe a field to
    # include.
    #
    # The default is an empty list, with no optional fields included in the
    # results.
    member included_properties : ::Array(AWS::ResourceExplorer2::IncludedProperty), "IncludedProperties"

    # The root ARN of the account, an organizational unit (OU), or an
    # organization ARN. If left empty, the default is account.
    member scope : ::String, "Scope"

    # An array of strings that specify which resources are included in the
    # results of queries made using this view. When you use this view in a
    # Search operation, the filter string is combined with the search's
    # `QueryString` parameter using a logical `AND` operator.
    #
    # For information about the supported syntax, see [Search query
    # reference for Resource
    # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # **Important:**
    #
    # This query string in the context of this operation supports only
    # [filter
    # prefixes](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html#query-syntax-filters)
    # with optional
    # [operators](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html#query-syntax-operators).
    # It doesn't support free-form text. For example, the string `region:us*
    # service:ec2 -tag:stage=prod` includes all Amazon EC2 resources in any
    # Amazon Web Services Region that begins with the letters `us` and is
    # *not* tagged with a key `Stage` that has the value `prod`.
    member filters : AWS::ResourceExplorer2::SearchFilter, "Filters"

    # Tag key and value pairs that are attached to the view.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view_name="
      @view_name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", included_properties="
      @included_properties.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the details about the new view.
    member view : AWS::ResourceExplorer2::View, "View"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index that you want to delete.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index that you successfully started the deletion process.
    #
    # **Note:**
    #
    # This operation is asynchronous. To check its status, call the GetIndex
    # operation.
    member arn : ::String, "Arn"

    # Indicates the current state of the index.
    member state : (AWS::ResourceExplorer2::IndexState | ::String), "State", converter: AWS::ResourceExplorer2::Converters::IndexState

    # The date and time when you last updated this index.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class DeleteResourceExplorerSetupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of Amazon Web Services Regions from which to delete the
    # Resource Explorer configuration. If not specified, the operation uses
    # the `DeleteInAllRegions` parameter to determine scope.
    member region_list : ::Array(::String), "RegionList"

    # Specifies whether to delete Resource Explorer configuration from all
    # Regions where it is currently enabled. If this parameter is set to
    # `true`, a value for `RegionList` must not be provided. Otherwise, the
    # operation fails with a `ValidationException` error.
    member delete_in_all_regions : ::Bool, "DeleteInAllRegions"

    define_shape_methods
  end

  class DeleteResourceExplorerSetupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the deletion task. Use this ID with
    # `GetResourceExplorerSetup` to monitor the progress of the deletion
    # operation.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class DeleteViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that you want to delete.
    member view_arn : ::String, "ViewArn", required: true

    define_shape_methods
  end

  class DeleteViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that you successfully deleted.
    member view_arn : ::String, "ViewArn"

    define_shape_methods
  end

  # Contains information about an error that occurred during a Resource
  # Explorer setup operation.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that identifies the type of error that occurred.
    member code : ::String, "Code"

    # A human-readable description of the error that occurred.
    member message : ::String, "Message"

    define_shape_methods
  end

  class GetAccountLevelServiceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the organization, and whether configuration is `ENABLED`
    # or `DISABLED`.
    member org_configuration : AWS::ResourceExplorer2::OrgConfiguration, "OrgConfiguration"

    define_shape_methods
  end

  class GetDefaultViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that is the current default for the Amazon Web Services
    # Region in which you called this operation.
    member view_arn : ::String, "ViewArn"

    define_shape_methods
  end

  class GetIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index.
    member arn : ::String, "Arn"

    # The type of the index in this Region. For information about the
    # aggregator index and how it differs from a local index, see [Turning
    # on cross-Region search by creating an aggregator
    # index](https://docs.aws.amazon.com/resource-explorer/latest/userguide/manage-aggregator-region.html).
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType

    # The current state of the index in this Amazon Web Services Region.
    member state : (AWS::ResourceExplorer2::IndexState | ::String), "State", converter: AWS::ResourceExplorer2::Converters::IndexState

    # This response value is present only if this index is
    # `Type=AGGREGATOR`.
    #
    # A list of the Amazon Web Services Regions that replicate their content
    # to the index in this Region.
    member replicating_from : ::Array(::String), "ReplicatingFrom"

    # This response value is present only if this index is `Type=LOCAL`.
    #
    # The Amazon Web Services Region that contains the aggregator index, if
    # one exists. If an aggregator index does exist then the Region in which
    # you called this operation replicates its index information to the
    # Region specified in this response value.
    member replicating_to : ::Array(::String), "ReplicatingTo"

    # The date and time when the index was originally created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time when the index was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Tag key and value pairs that are attached to the index.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", replicating_from="
      @replicating_from.inspect(io)
      io << ", replicating_to="
      @replicating_to.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetManagedViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) of the managed view.
    member managed_view_arn : ::String, "ManagedViewArn", required: true

    define_shape_methods
  end

  class GetManagedViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the specified managed view.
    member managed_view : AWS::ResourceExplorer2::ManagedView, "ManagedView"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " managed_view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourceExplorerSetupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the setup task to retrieve status information
    # for. This ID is returned by `CreateResourceExplorerSetup` or
    # `DeleteResourceExplorerSetup` operations.
    member task_id : ::String, "TaskId", required: true

    # The maximum number of Region status results to return in a single
    # response. Valid values are between `1` and `100`.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous `GetResourceExplorerSetup`
    # response. Use this token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetResourceExplorerSetupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Region status objects that describe the current state of
    # Resource Explorer configuration in each Region.
    member regions : ::Array(AWS::ResourceExplorer2::RegionStatus), "Regions"

    # The pagination token to use in a subsequent `GetResourceExplorerSetup`
    # request to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " regions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetServiceIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Resource Explorer index in the
    # current Region.
    member arn : ::String, "Arn"

    # The type of the index. Valid values are `LOCAL` (contains resources
    # from the current Region only) or `AGGREGATOR` (contains replicated
    # resource information from all Regions).
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType

    define_shape_methods
  end

  class GetServiceViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the service view to retrieve details
    # for.
    member service_view_arn : ::String, "ServiceViewArn", required: true

    define_shape_methods
  end

  class GetServiceViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `ServiceView` object that contains the details and configuration of
    # the requested service view.
    member view : AWS::ResourceExplorer2::ServiceView, "View", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that you want information about.
    member view_arn : ::String, "ViewArn", required: true

    define_shape_methods
  end

  class GetViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the details for the requested view.
    member view : AWS::ResourceExplorer2::View, "View"

    # Tag key and value pairs that are attached to the view.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about an additional property that describes a resource, that
  # you can optionally include in the view. This lets you view that property
  # in search results, and filter your search results based on the value of
  # the property.
  class IncludedProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the property that is included in this view.
    #
    # You can specify the following property names for this field:
    #
    # - `tags`
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # An index is the data store used by Amazon Web Services Resource Explorer
  # to hold information about your Amazon Web Services resources that the
  # service discovers. Creating an index in an Amazon Web Services Region
  # turns on Resource Explorer and lets it discover your resources.
  #
  # By default, an index is *local*, meaning that it contains information
  # about resources in only the same Region as the index. However, you can
  # promote the index of one Region in the account by calling
  # UpdateIndexType to convert it into an aggregator index. The aggregator
  # index receives a replicated copy of the index information from all other
  # Regions where Resource Explorer is turned on. This allows search
  # operations in that Region to return results from all Regions in the
  # account.
  class Index
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region in which the index exists.
    member region : ::String, "Region"

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index.
    member arn : ::String, "Arn"

    # The type of index. It can be one of the following values:
    #
    # - `LOCAL` – The index contains information about resources from only
    #   the same Amazon Web Services Region.
    # - `AGGREGATOR` – Resource Explorer replicates copies of the indexed
    #   information about resources in all other Amazon Web Services Regions
    #   to the aggregator index. This lets search results in the Region with
    #   the aggregator index to include resources from all Regions in the
    #   account where Resource Explorer is turned on.
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceExplorer2::IndexState, IndexState,
    {Creating, "CREATING", "Resource Explorer is creating the index."},
    {Active, "ACTIVE", "Index is active."},
    {Deleting, "DELETING", "Resource Explorer is deleting the index."},
    {Deleted, "DELETED", "Resource Explorer successfully deleted the index."},
    {Updating, "UPDATING", "Resource Explorer is switching the index type between local and\naggregator."},
  )

  # Contains information about the status of a Resource Explorer index
  # operation in a specific Region.
  class IndexStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the index operation. Valid values are
    # `SUCCEEDED`, `FAILED`, `IN_PROGRESS`, or `SKIPPED`.
    member status : (AWS::ResourceExplorer2::OperationStatus | ::String), "Status", converter: AWS::ResourceExplorer2::Converters::OperationStatus

    member index : AWS::ResourceExplorer2::Index, "Index"

    # Details about any error that occurred during the index operation.
    member error_details : AWS::ResourceExplorer2::ErrorDetails, "ErrorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceExplorer2::IndexType, IndexType,
    {Local, "LOCAL", "local index"},
    {Aggregator, "AGGREGATOR", "aggregator index"},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of internal service error. Try your request
  # again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListIndexesForMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account IDs will limit the output to only indexes from these
    # accounts.
    member account_id_list : ::Array(::String), "AccountIdList", required: true

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndexesForMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the details and status of each index.
    member indexes : ::Array(AWS::ResourceExplorer2::MemberIndex), "Indexes"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndexesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If specified, limits the output to only indexes of the specified Type,
    # either `LOCAL` or `AGGREGATOR`.
    #
    # Use this option to discover the aggregator index for your account.
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType

    # If specified, limits the response to only information about the index
    # in the specified list of Amazon Web Services Regions.
    member regions : ::Array(::String), "Regions"

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndexesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the details and status of each index.
    member indexes : ::Array(AWS::ResourceExplorer2::Index), "Indexes"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    # Specifies a service principal name. If specified, then the operation
    # only returns the managed views that are managed by the input service.
    member service_principal : ::String, "ServicePrincipal"

    define_shape_methods
  end

  class ListManagedViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    # The list of managed views available in the Amazon Web Services Region
    # in which you called this operation.
    member managed_views : ::Array(::String), "ManagedViews"

    define_shape_methods
  end

  class ListResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of strings that specify which resources are included in the
    # results of queries made using this view. When you use this view in a
    # Search operation, the filter string is combined with the search's
    # `QueryString` parameter using a logical `AND` operator.
    #
    # For information about the supported syntax, see [Search query
    # reference for Resource
    # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # **Important:**
    #
    # This query string in the context of this operation supports only
    # [filter
    # prefixes](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html#query-syntax-filters)
    # with optional
    # [operators](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html#query-syntax-operators).
    # It doesn't support free-form text. For example, the string `region:us*
    # service:ec2 -tag:stage=prod` includes all Amazon EC2 resources in any
    # Amazon Web Services Region that begins with the letters `us` and is
    # *not* tagged with a key `Stage` that has the value `prod`.
    member filters : AWS::ResourceExplorer2::SearchFilter, "Filters"

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies the Amazon resource name (ARN) of the view to use for the
    # query. If you don't specify a value for this parameter, then the
    # operation automatically uses the default view for the Amazon Web
    # Services Region in which you called this operation. If the Region
    # either doesn't have a default view or if you don't have permission to
    # use the default view, then the operation fails with a 401 Unauthorized
    # exception.
    member view_arn : ::String, "ViewArn"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    #
    # **Note:**
    #
    # The `ListResources` operation does not generate a `NextToken` if you
    # set `MaxResults` to 1000.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", view_arn="
      @view_arn.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of structures that describe the resources that match the
    # query.
    member resources : ::Array(AWS::ResourceExplorer2::Resource), "Resources"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    # The Amazon resource name (ARN) of the view that this operation used to
    # perform the search.
    member view_arn : ::String, "ViewArn"

    define_shape_methods
  end

  class ListServiceIndexesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of Amazon Web Services Regions to include in the search for
    # indexes. If not specified, indexes from all Regions are returned.
    member regions : ::Array(::String), "Regions"

    # The maximum number of index results to return in a single response.
    # Valid values are between `1` and `100`.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous `ListServiceIndexes` response.
    # Use this token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceIndexesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `Index` objects that describe the Resource Explorer indexes
    # found in the specified Regions.
    member indexes : ::Array(AWS::ResourceExplorer2::Index), "Indexes"

    # The pagination token to use in a subsequent `ListServiceIndexes`
    # request to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of service view results to return in a single
    # response. Valid values are between `1` and `50`.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous `ListServiceViews` response. Use
    # this token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServiceViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to use in a subsequent `ListServiceViews` request
    # to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # A list of Amazon Resource Names (ARNs) for the service views available
    # in the current Amazon Web Services account.
    member service_views : ::Array(::String), "ServiceViews"

    define_shape_methods
  end

  class ListStreamingAccessForServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of streaming access entries to return in the
    # response. If there are more results available, the response includes a
    # NextToken value that you can use in a subsequent call to get the next
    # set of results. The value must be between 1 and 50. If you don't
    # specify a value, the default is 50.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStreamingAccessForServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Amazon Web Services services that have streaming access to
    # your Resource Explorer data, including details about when the access
    # was granted.
    member streaming_access_for_services : ::Array(AWS::ResourceExplorer2::StreamingAccessDetails), "StreamingAccessForServices", required: true

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSupportedResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListSupportedResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of resource types supported by Resource Explorer.
    member resource_types : ::Array(AWS::ResourceExplorer2::SupportedResourceType), "ResourceTypes"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view or index that you want to attach tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag key and value pairs that you want to attach to the specified
    # view or index.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of views available in the Amazon Web Services Region in which
    # you called this operation.
    member views : ::Array(::String), "Views"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # An Amazon Web Services-managed view is how other Amazon Web Services
  # services can access resource information indexed by Resource Explorer
  # for your Amazon Web Services account or organization with your consent.
  # For more information, see [Managed
  # views](https://docs.aws.amazon.com/resource-explorer/latest/userguide/aws-managed-views.html).
  class ManagedView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the managed view.
    member managed_view_arn : ::String, "ManagedViewArn"

    # The name of the managed view.
    member managed_view_name : ::String, "ManagedViewName"

    # The service principal of the Amazon Web Services service that created
    # and manages the managed view.
    member trusted_service : ::String, "TrustedService"

    # The date and time when this managed view was last modified.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Web Services account that owns this managed view.
    member owner : ::String, "Owner"

    # An [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of an Amazon Web Services account or organization that specifies
    # whether this managed view includes resources from only the specified
    # Amazon Web Services account or all accounts in the specified
    # organization.
    member scope : ::String, "Scope"

    # A structure that contains additional information about the managed
    # view.
    member included_properties : ::Array(AWS::ResourceExplorer2::IncludedProperty), "IncludedProperties"

    member filters : AWS::ResourceExplorer2::SearchFilter, "Filters"

    # The resource policy that defines access to the managed view. To learn
    # more about this policy, review [Managed
    # views](https://docs.aws.amazon.com/resource-explorer/latest/userguide/aws-managed-views.html).
    member resource_policy : ::String, "ResourcePolicy"

    # The version of the managed view.
    member version : ::String, "Version"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " managed_view_arn="
      @managed_view_arn.inspect(io)
      io << ", managed_view_name="
      @managed_view_name.inspect(io)
      io << ", trusted_service="
      @trusted_service.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", owner="
      @owner.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ", included_properties="
      @included_properties.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", resource_policy="
      @resource_policy.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ">"
    end
  end

  # An index is the data store used by Amazon Web Services Resource Explorer
  # to hold information about your Amazon Web Services resources that the
  # service discovers.
  class MemberIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID for the index.
    member account_id : ::String, "AccountId"

    # The Amazon Web Services Region in which the index exists.
    member region : ::String, "Region"

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index.
    member arn : ::String, "Arn"

    # The type of index. It can be one of the following values:
    #
    # - `LOCAL` – The index contains information about resources from only
    #   the same Amazon Web Services Region.
    # - `AGGREGATOR` – Resource Explorer replicates copies of the indexed
    #   information about resources in all other Amazon Web Services Regions
    #   to the aggregator index. This lets search results in the Region with
    #   the aggregator index to include resources from all Regions in the
    #   account where Resource Explorer is turned on.
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceExplorer2::OperationStatus, OperationStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Skipped, "SKIPPED", ""},
  )

  # This is a structure that contains the status of Amazon Web Services
  # service access, and whether you have a valid service-linked role to
  # enable multi-account search for your organization.
  class OrgConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This value displays whether your Amazon Web Services service access is
    # `ENABLED` or `DISABLED`.
    member aws_service_access_status : (AWS::ResourceExplorer2::AWSServiceAccessStatus | ::String), "AWSServiceAccessStatus", converter: AWS::ResourceExplorer2::Converters::AWSServiceAccessStatus, required: true

    # This value shows whether or not you have a valid a service-linked role
    # required to start the multi-account search feature.
    member service_linked_role : ::String, "ServiceLinkedRole"

    define_shape_methods
  end

  # The type of a service-linked recorder.
  #
  # - `AWS` – Managed by an Amazon Web Services service.
  # - `THIRD_PARTY` – Managed by a third-party service.
  ::AWS::Core.define_aws_enum(::AWS::ResourceExplorer2::RecorderType, RecorderType,
    {Aws, "AWS", ""},
    {ThirdParty, "THIRD_PARTY", ""},
  )

  # Contains information about the status of Resource Explorer configuration
  # in a specific Amazon Web Services Region.
  class RegionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region for which this status information
    # applies.
    member region : ::String, "Region"

    # The status information for the Resource Explorer index in this Region.
    member index : AWS::ResourceExplorer2::IndexStatus, "Index"

    # The status information for the Resource Explorer view in this Region.
    member view : AWS::ResourceExplorer2::ViewStatus, "View"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " region="
      @region.inspect(io)
      io << ", index="
      @index.inspect(io)
      io << ", view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A resource in Amazon Web Services that Amazon Web Services Resource
  # Explorer has discovered, and for which it has stored information in the
  # index of the Amazon Web Services Region that contains the resource.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource.
    member arn : ::String, "Arn"

    # The Amazon Web Services account that owns the resource.
    member owning_account_id : ::String, "OwningAccountId"

    # The Amazon Web Services Region in which the resource was created and
    # exists.
    member region : ::String, "Region"

    # The type of the resource.
    member resource_type : ::String, "ResourceType"

    # The Amazon Web Services service that owns the resource and is
    # responsible for creating and updating it.
    member service : ::String, "Service"

    # The CloudFormation resource type identifier for the resource, such as
    # `AWS::EC2::Instance` or `AWS::S3::Bucket`.
    member cfn_resource_type : ::String, "CfnResourceType"

    # The date and time that Resource Explorer last queried this resource
    # and updated the index with the latest information about the resource.
    member last_reported_at : ::Time, "LastReportedAt", converter: AWS::JSON::DateTimeStringConverter

    # A structure with additional type-specific details about the resource.
    # These properties can be added by turning on integration between
    # Resource Explorer and other Amazon Web Services services.
    member properties : ::Array(AWS::ResourceExplorer2::ResourceProperty), "Properties"

    define_shape_methods
  end

  # Information about the number of results that match the query. At this
  # time, Amazon Web Services Resource Explorer doesn't count more than
  # 1,000 matches for any query. This structure provides information about
  # whether the query exceeded this limit.
  #
  # This field is included in every page when you paginate the results.
  class ResourceCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resources that match the search query. This value can't
    # exceed 1,000. If there are more than 1,000 resources that match the
    # query, then only 1,000 are counted and the `Complete` field is set to
    # false. We recommend that you refine your query to return a smaller
    # number of results.
    member total_resources : ::Int64, "TotalResources"

    # Indicates whether the `TotalResources` value represents an exhaustive
    # count of search results.
    #
    # - If `True`, it indicates that the search was exhaustive. Every
    #   resource that matches the query was counted.
    # - If `False`, then the search reached the limit of 1,000 matching
    #   results, and stopped counting.
    member complete : ::Bool, "Complete"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You specified a resource that doesn't exist. Check the ID or ARN that
  # you used to identity the resource, and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that describes a property of a resource.
  class ResourceProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of this property of the resource.
    member name : ::String, "Name"

    # The date and time that the information about this resource property
    # was last updated.
    member last_reported_at : ::Time, "LastReportedAt", converter: AWS::JSON::DateTimeStringConverter

    # Details about this property. The content of this field is a JSON
    # object that varies based on the resource type.
    member data : ::AWS::Document, "Data"

    define_shape_methods
  end

  # A search filter defines which resources can be part of a search query
  # result set.
  class SearchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string that contains the search keywords, prefixes, and operators
    # to control the results that can be returned by a Search operation. For
    # more details, see [Search query
    # syntax](https://docs.aws.amazon.com/resource-explorer/latest/APIReference/about-query-syntax.html).
    member filter_string : ::String, "FilterString", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter_string="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string that includes keywords and filters that specify the resources
    # that you want to include in the results.
    #
    # For the complete syntax supported by the `QueryString` parameter, see
    # [Search query syntax reference for Resource
    # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html).
    #
    # The search is completely case insensitive. You can specify an empty
    # string to return all results up to the limit of 1,000 total results.
    #
    # **Note:**
    #
    # The operation can return only the first 1,000 results. If the resource
    # you want is not included, then use a different value for `QueryString`
    # to refine the results.
    member query_string : ::String, "QueryString", required: true

    # The maximum number of results that you want included on each page of
    # the response. If you do not include this parameter, it defaults to a
    # value appropriate to the operation. If additional items exist beyond
    # those included in the current response, the `NextToken` response
    # element is present and has a value (is not null). Include that value
    # as the `NextToken` request parameter in the next call to the operation
    # to get the next part of the results.
    #
    # **Note:**
    #
    # An API operation can return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies the [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view to use for the query. If you don't specify a value for
    # this parameter, then the operation automatically uses the default view
    # for the Amazon Web Services Region in which you called this operation.
    # If the Region either doesn't have a default view or if you don't have
    # permission to use the default view, then the operation fails with a
    # `401 Unauthorized` exception.
    member view_arn : ::String, "ViewArn"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", view_arn="
      @view_arn.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of structures that describe the resources that match the
    # query.
    member resources : ::Array(AWS::ResourceExplorer2::Resource), "Resources"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`. The pagination tokens expire after 24
    # hours.
    member next_token : ::String, "NextToken"

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that this operation used to perform the search.
    member view_arn : ::String, "ViewArn"

    # The number of resources that match the query.
    member count : AWS::ResourceExplorer2::ResourceCount, "Count"

    define_shape_methods
  end

  # Contains information about the service-linked recorder paired with a
  # service view.
  class ServiceLinkedRecorderInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service principal of the Amazon Web Services service that owns the
    # service-linked recorder, such as `observabilityadmin.amazonaws.com`.
    member service_principal : ::String, "ServicePrincipal"

    # The name of the service-linked recorder, such as
    # `AWSConfigurationRecorderForObservabilityAdmin`.
    member recorder_name : ::String, "RecorderName"

    # The type of the recorder. Valid values are `AWS` and `THIRD_PARTY`.
    member recorder_type : (AWS::ResourceExplorer2::RecorderType | ::String), "RecorderType", converter: AWS::ResourceExplorer2::Converters::RecorderType

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The name of the service quota that was exceeded by the request.
    member name : ::String, "Name"

    # **Required.**
    # The current value for the quota that the request tried to exceed.
    member value : ::String, "Value"

    define_shape_methods
  end

  # The request failed because it exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Contains the configuration and properties of a Resource Explorer service
  # view.
  class ServiceView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the service view.
    member service_view_arn : ::String, "ServiceViewArn", required: true

    # The name of the service view.
    member service_view_name : ::String, "ServiceViewName"

    member filters : AWS::ResourceExplorer2::SearchFilter, "Filters"

    # A list of additional resource properties that are included in this
    # view for search and filtering purposes.
    member included_properties : ::Array(AWS::ResourceExplorer2::IncludedProperty), "IncludedProperties"

    # The Amazon Web Services service that has streaming access to this
    # view's data.
    member streaming_access_for_service : ::String, "StreamingAccessForService"

    # The scope type of the service view, which determines what resources
    # are included.
    member scope_type : ::String, "ScopeType"

    # Information about the service-linked recorder associated with this
    # service view. When a service view is paired with a service-linked
    # recorder, Resource Explorer uses the recorder's resource type list to
    # filter search results and streaming data.
    member service_linked_recorder : AWS::ResourceExplorer2::ServiceLinkedRecorderInfo, "ServiceLinkedRecorder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_view_arn="
      @service_view_arn.inspect(io)
      io << ", service_view_name="
      @service_view_name.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", included_properties="
      @included_properties.inspect(io)
      io << ", streaming_access_for_service="
      @streaming_access_for_service.inspect(io)
      io << ", scope_type="
      @scope_type.inspect(io)
      io << ", service_linked_recorder="
      @service_linked_recorder.inspect(io)
      io << ">"
    end
  end

  # Contains information about an Amazon Web Services service that has been
  # granted streaming access to your Resource Explorer data.
  class StreamingAccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service principal of the Amazon Web Services service that has
    # streaming access to your Resource Explorer data. A service principal
    # is a unique identifier for an Amazon Web Services service.
    member service_principal : ::String, "ServicePrincipal", required: true

    # **Required.**
    # The date and time when streaming access was granted to the Amazon Web
    # Services service, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # A structure that describes a resource type supported by Amazon Web
  # Services Resource Explorer.
  class SupportedResourceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services service that is associated with the resource
    # type. This is the primary service that lets you create and interact
    # with resources of this type.
    member service : ::String, "Service"

    # The unique identifier of the resource type.
    member resource_type : ::String, "ResourceType"

    # The CloudFormation resource type identifiers for this resource type,
    # such as `AWS::EC2::Instance`.
    member cfn_resource_types : ::Array(::String), "CFNResourceTypes"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the view or index that you want to
    # attach tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # A list of tag key and value pairs that you want to attach to the
    # specified view or index.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because you exceeded a rate limit for this operation.
  # For more information, see [Quotas for Resource
  # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/userguide/quotas.html).
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The principal making the request isn't permitted to perform the
  # operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the view or index that you want to
    # remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of the keys for the tags that you want to remove from the
    # specified view or index.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIndexTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index that you want to update.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of the index. To understand the difference between `LOCAL`
    # and `AGGREGATOR`, see [Turning on cross-Region
    # search](https://docs.aws.amazon.com/resource-explorer/latest/userguide/manage-aggregator-region.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType, required: true

    define_shape_methods
  end

  class UpdateIndexTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the index that you updated.
    member arn : ::String, "Arn"

    # Specifies the type of the specified index after the operation
    # completes.
    member type_ : (AWS::ResourceExplorer2::IndexType | ::String), "Type", converter: AWS::ResourceExplorer2::Converters::IndexType

    # Indicates the state of the request to update the index. This operation
    # is asynchronous. Call the GetIndex operation to check for changes.
    member state : (AWS::ResourceExplorer2::IndexState | ::String), "State", converter: AWS::ResourceExplorer2::Converters::IndexState

    # The date and timestamp when the index was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view that you want to modify.
    member view_arn : ::String, "ViewArn", required: true

    # Specifies optional fields that you want included in search results
    # from this view. It is a list of objects that each describe a field to
    # include.
    #
    # The default is an empty list, with no optional fields included in the
    # results.
    member included_properties : ::Array(AWS::ResourceExplorer2::IncludedProperty), "IncludedProperties"

    # An array of strings that specify which resources are included in the
    # results of queries made using this view. When you use this view in a
    # Search operation, the filter string is combined with the search's
    # `QueryString` parameter using a logical `AND` operator.
    #
    # For information about the supported syntax, see [Search query
    # reference for Resource
    # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # **Important:**
    #
    # This query string in the context of this operation supports only
    # [filter
    # prefixes](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html#query-syntax-filters)
    # with optional
    # [operators](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html#query-syntax-operators).
    # It doesn't support free-form text. For example, the string `region:us*
    # service:ec2 -tag:stage=prod` includes all Amazon EC2 resources in any
    # Amazon Web Services Region that begins with the letters `us` and is
    # *not* tagged with a key `Stage` that has the value `prod`.
    member filters : AWS::ResourceExplorer2::SearchFilter, "Filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view_arn="
      @view_arn.inspect(io)
      io << ", included_properties="
      @included_properties.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the view that you changed with this operation.
    member view : AWS::ResourceExplorer2::View, "View"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # An array of the request fields that had validation errors.
    member field_list : ::Array(AWS::ResourceExplorer2::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # You provided an invalid value for one of the operation's parameters.
  # Check the syntax for the operation, and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that describes a request field with a validation error.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the request field that had a validation error.
    member name : ::String, "Name", required: true

    # **Required.**
    # The validation error caused by the request field.
    member validation_issue : ::String, "ValidationIssue", required: true

    define_shape_methods
  end

  # A view is a structure that defines a set of filters that provide a view
  # into the information in the Amazon Web Services Resource Explorer index.
  # The filters specify which information from the index is visible to the
  # users of the view. For example, you can specify filters that include
  # only resources that are tagged with the key "ENV" and the value
  # "DEVELOPMENT" in the results returned by this view. You could also
  # create a second view that includes only resources that are tagged with
  # "ENV" and "PRODUCTION".
  class View
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the view.
    member view_arn : ::String, "ViewArn"

    # The name of the view.
    member view_name : ::String, "ViewName"

    # The Amazon Web Services account that owns this view.
    member owner : ::String, "Owner"

    # The date and time when this view was last modified.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # An [Amazon resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of an Amazon Web Services account, an organization, or an
    # organizational unit (OU) that specifies whether this view includes
    # resources from only the specified Amazon Web Services account, all
    # accounts in the specified organization, or all accounts in the
    # specified OU.
    #
    # If not specified, the value defaults to the Amazon Web Services
    # account used to call this operation.
    member scope : ::String, "Scope"

    # A structure that contains additional information about the view.
    member included_properties : ::Array(AWS::ResourceExplorer2::IncludedProperty), "IncludedProperties"

    # An array of SearchFilter objects that specify which resources can be
    # included in the results of queries made using this view.
    member filters : AWS::ResourceExplorer2::SearchFilter, "Filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view_arn="
      @view_arn.inspect(io)
      io << ", view_name="
      @view_name.inspect(io)
      io << ", owner="
      @owner.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ", included_properties="
      @included_properties.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the status of a Resource Explorer view
  # operation in a specific Region.
  class ViewStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the view operation. Valid values are
    # `SUCCEEDED`, `FAILED`, `IN_PROGRESS`, or `SKIPPED`.
    member status : (AWS::ResourceExplorer2::OperationStatus | ::String), "Status", converter: AWS::ResourceExplorer2::Converters::OperationStatus

    member view : AWS::ResourceExplorer2::View, "View"

    # Details about any error that occurred during the view operation.
    member error_details : AWS::ResourceExplorer2::ErrorDetails, "ErrorDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", view="
      io << "[REDACTED]"
      io << ", error_details="
      @error_details.inspect(io)
      io << ">"
    end
  end
end
