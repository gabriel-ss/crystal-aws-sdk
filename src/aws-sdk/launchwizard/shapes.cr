require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LaunchWizard
  # A constraint on which AWS account a deployment can be initiated from.
  # Specify one of the supported constraint types.
  module AccountConstraint
    module Readers
      define_variant_readers(
        {as_management_account, Variants::ManagementAccount, AWS::LaunchWizard::ManagementAccountConstraint},
        {as_delegated_admin, Variants::DelegatedAdmin, AWS::LaunchWizard::DelegatedAdminConstraint},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ManagementAccount
        getter value : AWS::LaunchWizard::ManagementAccountConstraint

        def initialize(@value : AWS::LaunchWizard::ManagementAccountConstraint)
        end

        include Readers
        override_variant_reader(as_management_account, AWS::LaunchWizard::ManagementAccountConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LaunchWizard::ManagementAccountConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class DelegatedAdmin
        getter value : AWS::LaunchWizard::DelegatedAdminConstraint

        def initialize(@value : AWS::LaunchWizard::DelegatedAdminConstraint)
        end

        include Readers
        override_variant_reader(as_delegated_admin, AWS::LaunchWizard::DelegatedAdminConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LaunchWizard::DelegatedAdminConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManagementAccount | Variants::DelegatedAdmin | Unknown

    define_variant_factories(
      {management_account, ManagementAccount, AWS::LaunchWizard::ManagementAccountConstraint},
      {delegated_admin, DelegatedAdmin, AWS::LaunchWizard::DelegatedAdminConstraint},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "managementAccount" then Variants::ManagementAccount.new(pull)
                 when "delegatedAdmin"    then Variants::DelegatedAdmin.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AccountConstraint",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AccountConstraint",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ManagementAccount then "managementAccount"
              in Variants::DelegatedAdmin    then "delegatedAdmin"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LaunchWizard::AccountConstraint::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::LaunchWizard::AccountConstraint.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LaunchWizard::AccountConstraint.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LaunchWizard::AccountConstraint.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LaunchWizard::AccountConstraint.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload. You can use the
    # [`ListWorkloads`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloads.html)
    # operation to discover supported values for this parameter.
    member workload_name : ::String, "workloadName", required: true

    # **Required.**
    # The name of the deployment pattern supported by a given workload. You
    # can use the
    # [`ListWorkloadDeploymentPatterns`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloadDeploymentPatterns.html)
    # operation to discover supported values for this parameter.
    member deployment_pattern_name : ::String, "deploymentPatternName", required: true

    # **Required.**
    # The name of the deployment.
    member name : ::String, "name", required: true

    # **Required.**
    # The settings specified for the deployment. These settings define how
    # to deploy and configure your resources created by the deployment. For
    # more information about the specifications required for creating a
    # deployment for a SAP workload, see [SAP deployment
    # specifications](https://docs.aws.amazon.com/launchwizard/latest/APIReference/launch-wizard-specifications-sap.html).
    # To retrieve the specifications required to create a deployment for
    # other workloads, use the
    # [`GetWorkloadDeploymentPattern`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_GetWorkloadDeploymentPattern.html)
    # operation.
    member specifications : ::Hash(::String, ::String), "specifications", required: true

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    member dry_run : ::Bool, "dryRun"

    # The tags to add to the deployment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_name="
      @workload_name.inspect(io)
      io << ", deployment_pattern_name="
      @deployment_pattern_name.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", specifications="
      io << "[REDACTED]"
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  # The deployment must be initiated from a delegated administrator account
  # for the specified service principal.
  class DelegatedAdminConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service principal for which the account must be a delegated
    # administrator. For example, `stacksets.cloudformation.amazonaws.com`.
    member service_principal : ::String, "servicePrincipal", required: true

    define_shape_methods
  end

  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    define_shape_methods
  end

  class DeleteDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the deployment.
    member status : (AWS::LaunchWizard::DeploymentStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::DeploymentStatus

    # The reason for the deployment status.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # A field that details a condition of the specifications for a deployment.
  class DeploymentConditionalField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deployment condition.
    member name : ::String, "name"

    # The value of the condition.
    member value : ::String, "value"

    # The comparator of the condition.
    #
    # Valid values: `Equal | NotEqual`
    member comparator : ::String, "comparator"

    define_shape_methods
  end

  # The data associated with a deployment.
  class DeploymentData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deployment.
    member name : ::String, "name"

    # The ID of the deployment.
    member id : ::String, "id"

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The pattern name of the deployment.
    member pattern_name : ::String, "patternName"

    # The status of the deployment.
    member status : (AWS::LaunchWizard::DeploymentStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::DeploymentStatus

    # The time the deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the deployment was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The settings specified for the deployment. These settings define how
    # to deploy and configure your resources created by the deployment. For
    # more information about the specifications required for creating a
    # deployment for a SAP workload, see [SAP deployment
    # specifications](https://docs.aws.amazon.com/launchwizard/latest/APIReference/launch-wizard-specifications-sap.html).
    # To retrieve the specifications required to create a deployment for
    # other workloads, use the
    # [`GetWorkloadDeploymentPattern`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_GetWorkloadDeploymentPattern.html)
    # operation.
    member specifications : ::Hash(::String, ::String), "specifications"

    # The resource group of the deployment.
    member resource_group : ::String, "resourceGroup"

    # The time the deployment was deleted.
    member deleted_at : ::Time, "deletedAt", converter: AWS::JSON::EpochSecondsConverter

    # Information about the tags attached to a deployment.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "deploymentArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", workload_name="
      @workload_name.inspect(io)
      io << ", pattern_name="
      @pattern_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ", specifications="
      io << "[REDACTED]"
      io << ", resource_group="
      @resource_group.inspect(io)
      io << ", deleted_at="
      @deleted_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", deployment_arn="
      @deployment_arn.inspect(io)
      io << ">"
    end
  end

  # A summary of the deployment data.
  class DeploymentDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deployment
    member name : ::String, "name"

    # The ID of the deployment.
    member id : ::String, "id"

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The name of the workload deployment pattern.
    member pattern_name : ::String, "patternName"

    # The status of the deployment.
    member status : (AWS::LaunchWizard::DeploymentStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::DeploymentStatus

    # The time the deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the deployment was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A summary of the deployment event data.
  class DeploymentEventDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deployment event.
    member name : ::String, "name"

    # The description of the deployment event.
    member description : ::String, "description"

    # The status of the deployment event.
    member status : (AWS::LaunchWizard::EventStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::EventStatus

    # The reason of the deployment event status.
    member status_reason : ::String, "statusReason"

    # The timestamp of the deployment event.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  # A filter name and value pair that is used to return more specific
  # results from a describe operation. Filters can be used to match a set of
  # resources by specific criteria.
  class DeploymentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the filter. Filter names are case-sensitive.
    member name : (AWS::LaunchWizard::DeploymentFilterKey | ::String), "name", converter: AWS::LaunchWizard::Converters::DeploymentFilterKey

    # The filter values. Filter values are case-sensitive. If you specify
    # multiple values for a filter, the values are joined with an `OR`, and
    # the request returns all results that match any of the specified
    # values.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LaunchWizard::DeploymentFilterKey, DeploymentFilterKey,
    {WorkloadName, "WORKLOAD_NAME", ""},
    {DeploymentStatus, "DEPLOYMENT_STATUS", ""},
  )

  # Describes a deployment pattern version summary.
  class DeploymentPatternVersionDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deployment pattern version.
    member deployment_pattern_version_name : ::String, "deploymentPatternVersionName"

    # The description of the deployment pattern version.
    member description : ::String, "description"

    # The URL of the documentation for the deployment pattern version.
    member documentation_url : ::String, "documentationUrl"

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The name of the deployment pattern.
    member deployment_pattern_name : ::String, "deploymentPatternName"

    define_shape_methods
  end

  # A filter for deployment pattern versions. Use this filter to specify
  # criteria for querying deployment pattern versions in Launch Wizard.
  class DeploymentPatternVersionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter attribute. Specifies which attribute to filter
    # on when querying deployment pattern versions.
    member name : (AWS::LaunchWizard::DeploymentPatternVersionFilterKey | ::String), "name", converter: AWS::LaunchWizard::Converters::DeploymentPatternVersionFilterKey, required: true

    # **Required.**
    # The values to filter by. Contains the specific values to match against
    # when filtering deployment pattern versions.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LaunchWizard::DeploymentPatternVersionFilterKey, DeploymentPatternVersionFilterKey,
    {DeploymentPatternVersionName, "updateFromVersion", ""},
  )

  # A field that details a specification of a deployment pattern.
  class DeploymentSpecificationsField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deployment specification.
    member name : ::String, "name"

    # The description of the deployment specification.
    member description : ::String, "description"

    # The allowed values of the deployment specification.
    member allowed_values : ::Array(::String), "allowedValues"

    # Indicates if the deployment specification is required.
    member required : ::String, "required"

    # The conditionals used for the deployment specification.
    member conditionals : ::Array(AWS::LaunchWizard::DeploymentConditionalField), "conditionals"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LaunchWizard::DeploymentStatus, DeploymentStatus,
    {Completed, "COMPLETED", ""},
    {Creating, "CREATING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteInitiating, "DELETE_INITIATING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Validating, "VALIDATING", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateCompleted, "UPDATE_COMPLETED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {UpdateRollbackCompleted, "UPDATE_ROLLBACK_COMPLETED", ""},
    {UpdateRollbackFailed, "UPDATE_ROLLBACK_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LaunchWizard::EventStatus, EventStatus,
    {Canceled, "CANCELED", ""},
    {Canceling, "CANCELING", ""},
    {Completed, "COMPLETED", ""},
    {Created, "CREATED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Pending, "PENDING", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that details the deployment.
    member deployment : AWS::LaunchWizard::DeploymentData, "deployment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deployment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDeploymentPatternVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload. You can use the
    # [`ListWorkloads`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloads.html)
    # operation to discover supported values for this parameter.
    member workload_name : ::String, "workloadName", required: true

    # **Required.**
    # The name of the deployment pattern. You can use the
    # [`ListWorkloadDeploymentPatterns`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloadDeploymentPatterns.html)
    # operation to discover supported values for this parameter.
    member deployment_pattern_name : ::String, "deploymentPatternName", required: true

    # **Required.**
    # The name of the deployment pattern version.
    member deployment_pattern_version_name : ::String, "deploymentPatternVersionName", required: true

    define_shape_methods
  end

  class GetDeploymentPatternVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deployment pattern version.
    member deployment_pattern_version : AWS::LaunchWizard::DeploymentPatternVersionDataSummary, "deploymentPatternVersion"

    define_shape_methods
  end

  class GetWorkloadDeploymentPatternRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload.
    member workload_name : ::String, "workloadName", required: true

    # **Required.**
    # The name of the deployment pattern.
    member deployment_pattern_name : ::String, "deploymentPatternName", required: true

    define_shape_methods
  end

  class GetWorkloadDeploymentPatternResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the workload deployment pattern.
    member workload_deployment_pattern : AWS::LaunchWizard::WorkloadDeploymentPatternData, "workloadDeploymentPattern"

    define_shape_methods
  end

  class GetWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload.
    member workload_name : ::String, "workloadName", required: true

    define_shape_methods
  end

  class GetWorkloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the workload.
    member workload : AWS::LaunchWizard::WorkloadData, "workload"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error has occurred. Retry your request, but if the problem
  # persists, contact us with details by posting a question on
  # [re:Post](https://repost.aws/).
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListDeploymentEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # The maximum number of items to return for this request. To get the
    # next page of items, make another request with the token returned in
    # the output.
    member max_results : ::Int32, "maxResults"

    # The token returned from a previous paginated request. Pagination
    # continues from the end of the items returned by the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the deployment events.
    member deployment_events : ::Array(AWS::LaunchWizard::DeploymentEventDataSummary), "deploymentEvents"

    # The token to include in another request to get the next page of items.
    # This value is `null` when there are no more items to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentPatternVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload. You can use the
    # [`ListWorkloads`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloads.html)
    # operation to discover supported values for this parameter.
    member workload_name : ::String, "workloadName", required: true

    # **Required.**
    # The name of the deployment pattern. You can use the
    # [`ListWorkloadDeploymentPatterns`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_ListWorkloadDeploymentPatterns.html)
    # operation to discover supported values for this parameter.
    member deployment_pattern_name : ::String, "deploymentPatternName", required: true

    # The maximum number of deployment pattern versions to list.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    # Filters to apply when listing deployment pattern versions.
    member filters : ::Array(AWS::LaunchWizard::DeploymentPatternVersionFilter), "filters"

    define_shape_methods
  end

  class ListDeploymentPatternVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deployment pattern versions.
    member deployment_pattern_versions : ::Array(AWS::LaunchWizard::DeploymentPatternVersionDataSummary), "deploymentPatternVersions"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters to scope the results. The following filters are supported:
    #
    # - `WORKLOAD_NAME` - The name used in deployments.
    # - `DEPLOYMENT_STATUS` - `COMPLETED` | `CREATING` |
    #   `DELETE_IN_PROGRESS` | `DELETE_INITIATING` | `DELETE_FAILED` |
    #   `DELETED` | `FAILED` | `IN_PROGRESS` | `VALIDATING`
    member filters : ::Array(AWS::LaunchWizard::DeploymentFilter), "filters"

    # The maximum number of items to return for this request. To get the
    # next page of items, make another request with the token returned in
    # the output.
    member max_results : ::Int32, "maxResults"

    # The token returned from a previous paginated request. Pagination
    # continues from the end of the items returned by the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the deployments.
    member deployments : ::Array(AWS::LaunchWizard::DeploymentDataSummary), "deployments"

    # The token to include in another request to get the next page of items.
    # This value is `null` when there are no more items to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListWorkloadDeploymentPatternsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload.
    member workload_name : ::String, "workloadName", required: true

    # The maximum number of items to return for this request. To get the
    # next page of items, make another request with the token returned in
    # the output.
    member max_results : ::Int32, "maxResults"

    # The token returned from a previous paginated request. Pagination
    # continues from the end of the items returned by the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkloadDeploymentPatternsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the workload deployment patterns.
    member workload_deployment_patterns : ::Array(AWS::LaunchWizard::WorkloadDeploymentPatternDataSummary), "workloadDeploymentPatterns"

    # The token to include in another request to get the next page of items.
    # This value is `null` when there are no more items to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkloadsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return for this request. To get the
    # next page of items, make another request with the token returned in
    # the output.
    member max_results : ::Int32, "maxResults"

    # The token returned from a previous paginated request. Pagination
    # continues from the end of the items returned by the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkloadsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the workloads.
    member workloads : ::Array(AWS::LaunchWizard::WorkloadDataSummary), "workloads"

    # The token to include in another request to get the next page of items.
    # This value is `null` when there are no more items to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The deployment must be initiated from the AWS Organizations management
  # account.
  class ManagementAccountConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceLimitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded an Launch Wizard resource limit. For example, you
  # might have too many deployments in progress.
  class ResourceLimitException < ServiceError
    json_error ResourceLimitExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified workload or deployment resource can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # One or more tags to attach to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Keys identifying the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The settings specified for the deployment. These settings define how
    # to deploy and configure your resources created by the deployment. For
    # more information about the specifications required for creating a
    # deployment for a SAP workload, see [SAP deployment
    # specifications](https://docs.aws.amazon.com/launchwizard/latest/APIReference/launch-wizard-specifications-sap.html).
    # To retrieve the specifications required to create a deployment for
    # other workloads, use the
    # [`GetWorkloadDeploymentPattern`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_GetWorkloadDeploymentPattern.html)
    # operation.
    member specifications : ::Hash(::String, ::String), "specifications", required: true

    # The name of the workload version.
    member workload_version_name : ::String, "workloadVersionName"

    # The name of the deployment pattern version.
    member deployment_pattern_version_name : ::String, "deploymentPatternVersionName"

    # Checks whether you have the required permissions for the action,
    # without actually making the request, and provides an error response.
    # If you have the required permissions, the error response is
    # `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    member dry_run : ::Bool, "dryRun"

    # Forces the update even if validation warnings are present.
    member force : ::Bool, "force"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deployment_id="
      @deployment_id.inspect(io)
      io << ", specifications="
      io << "[REDACTED]"
      io << ", workload_version_name="
      @workload_version_name.inspect(io)
      io << ", deployment_pattern_version_name="
      @deployment_pattern_version_name.inspect(io)
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ", force="
      @force.inspect(io)
      io << ">"
    end
  end

  class UpdateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deployment.
    member deployment : AWS::LaunchWizard::DeploymentDataSummary, "deployment"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a workload.
  class WorkloadData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The display name of a workload.
    member display_name : ::String, "displayName"

    # The status of a workload.
    #
    # *You can list deployments in the `DISABLED` status.*
    member status : (AWS::LaunchWizard::WorkloadStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::WorkloadStatus

    # Optional list of constraints describing what kind of AWS account is
    # allowed to deploy this workload or deployment pattern. Within a single
    # list the semantics are OR: an account satisfies the list if it
    # satisfies any entry. Workload-level and pattern-level lists combine
    # with AND at deployment time. An absent or empty list at this level
    # means no constraint at this level.
    member account_constraints : ::Array(AWS::LaunchWizard::AccountConstraint::Type), "accountConstraints", converter: AWS::LaunchWizard::AccountConstraint::JSONArrayConverter

    # The description of a workload.
    member description : ::String, "description"

    # The URL of a workload document.
    member documentation_url : ::String, "documentationUrl"

    # The URL of a workload icon.
    member icon_url : ::String, "iconUrl"

    # The message about a workload's status.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Describes workload data.
  class WorkloadDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The display name of the workload data.
    member display_name : ::String, "displayName"

    # The status of the workload.
    member status : (AWS::LaunchWizard::WorkloadStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::WorkloadStatus

    # Optional list of constraints describing what kind of AWS account is
    # allowed to deploy this workload or deployment pattern. Within a single
    # list the semantics are OR: an account satisfies the list if it
    # satisfies any entry. Workload-level and pattern-level lists combine
    # with AND at deployment time. An absent or empty list at this level
    # means no constraint at this level.
    member account_constraints : ::Array(AWS::LaunchWizard::AccountConstraint::Type), "accountConstraints", converter: AWS::LaunchWizard::AccountConstraint::JSONArrayConverter

    define_shape_methods
  end

  # The data that details a workload deployment pattern.
  class WorkloadDeploymentPatternData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The workload name of the deployment pattern.
    member workload_name : ::String, "workloadName"

    # The name of the deployment pattern.
    member deployment_pattern_name : ::String, "deploymentPatternName"

    # The workload version name of the deployment pattern.
    member workload_version_name : ::String, "workloadVersionName"

    # The version name of the deployment pattern.
    member deployment_pattern_version_name : ::String, "deploymentPatternVersionName"

    # The display name of the deployment pattern.
    member display_name : ::String, "displayName"

    # The description of the deployment pattern.
    member description : ::String, "description"

    # The status of the deployment pattern.
    member status : (AWS::LaunchWizard::WorkloadDeploymentPatternStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::WorkloadDeploymentPatternStatus

    # The status message of the deployment pattern.
    member status_message : ::String, "statusMessage"

    # Optional list of constraints describing what kind of AWS account is
    # allowed to deploy this workload or deployment pattern. Within a single
    # list the semantics are OR: an account satisfies the list if it
    # satisfies any entry. Workload-level and pattern-level lists combine
    # with AND at deployment time. An absent or empty list at this level
    # means no constraint at this level.
    member account_constraints : ::Array(AWS::LaunchWizard::AccountConstraint::Type), "accountConstraints", converter: AWS::LaunchWizard::AccountConstraint::JSONArrayConverter

    # The settings specified for the deployment. These settings define how
    # to deploy and configure your resources created by the deployment. For
    # more information about the specifications required for creating a
    # deployment for a SAP workload, see [SAP deployment
    # specifications](https://docs.aws.amazon.com/launchwizard/latest/APIReference/launch-wizard-specifications-sap.html).
    # To retrieve the specifications required to create a deployment for
    # other workloads, use the
    # [`GetWorkloadDeploymentPattern`](https://docs.aws.amazon.com/launchwizard/latest/APIReference/API_GetWorkloadDeploymentPattern.html)
    # operation.
    member specifications : ::Array(AWS::LaunchWizard::DeploymentSpecificationsField), "specifications"

    define_shape_methods
  end

  # Describes a workload deployment pattern.
  class WorkloadDeploymentPatternDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the workload.
    member workload_name : ::String, "workloadName"

    # The name of a workload deployment pattern.
    member deployment_pattern_name : ::String, "deploymentPatternName"

    # The name of the workload deployment pattern version.
    member workload_version_name : ::String, "workloadVersionName"

    # The version name of a workload deployment pattern.
    member deployment_pattern_version_name : ::String, "deploymentPatternVersionName"

    # The display name of a workload deployment pattern.
    member display_name : ::String, "displayName"

    # The description of a workload deployment pattern.
    member description : ::String, "description"

    # The status of a workload deployment pattern.
    member status : (AWS::LaunchWizard::WorkloadDeploymentPatternStatus | ::String), "status", converter: AWS::LaunchWizard::Converters::WorkloadDeploymentPatternStatus

    # A message about a workload deployment pattern's status.
    member status_message : ::String, "statusMessage"

    # Optional list of constraints describing what kind of AWS account is
    # allowed to deploy this workload or deployment pattern. Within a single
    # list the semantics are OR: an account satisfies the list if it
    # satisfies any entry. Workload-level and pattern-level lists combine
    # with AND at deployment time. An absent or empty list at this level
    # means no constraint at this level.
    member account_constraints : ::Array(AWS::LaunchWizard::AccountConstraint::Type), "accountConstraints", converter: AWS::LaunchWizard::AccountConstraint::JSONArrayConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LaunchWizard::WorkloadDeploymentPatternStatus, WorkloadDeploymentPatternStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Disabled, "DISABLED", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LaunchWizard::WorkloadStatus, WorkloadStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Disabled, "DISABLED", ""},
    {Deleted, "DELETED", ""},
  )
end
