require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ControlCatalog
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # A summary of the domain that a common control or an objective belongs
  # to.
  class AssociatedDomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the related domain.
    member arn : ::String, "Arn"

    # The name of the related domain.
    member name : ::String, "Name"

    define_shape_methods
  end

  # A summary of the objective that a common control supports.
  class AssociatedObjectiveSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the related objective.
    member arn : ::String, "Arn"

    # The name of the related objective.
    member name : ::String, "Name"

    define_shape_methods
  end

  # An optional filter that narrows the results to a specific objective.
  class CommonControlFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The objective that's used as filter criteria.
    #
    # You can use this parameter to specify one objective ARN at a time.
    # Passing multiple ARNs in the `CommonControlFilter` isn’t supported.
    member objectives : ::Array(AWS::ControlCatalog::ObjectiveResourceFilter), "Objectives"

    define_shape_methods
  end

  # A structure that contains details about a common control mapping. In
  # particular, it returns the Amazon Resource Name (ARN) of the common
  # control.
  class CommonControlMappingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the common control in
    # the mapping.
    member common_control_arn : ::String, "CommonControlArn", required: true

    define_shape_methods
  end

  # A summary of metadata for a common control.
  class CommonControlSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the common control.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the common control.
    member name : ::String, "Name", required: true

    # **Required.**
    # The description of the common control.
    member description : ::String, "Description", required: true

    # **Required.**
    # The domain that the common control belongs to.
    member domain : AWS::ControlCatalog::AssociatedDomainSummary, "Domain", required: true

    # **Required.**
    # The objective that the common control belongs to.
    member objective : AWS::ControlCatalog::AssociatedObjectiveSummary, "Objective", required: true

    # **Required.**
    # The time when the common control was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the common control was most recently updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::ControlBehavior, ControlBehavior,
    {Preventive, "PREVENTIVE", ""},
    {Proactive, "PROACTIVE", ""},
    {Detective, "DETECTIVE", ""},
  )

  # A structure that defines filtering criteria for the ListControls
  # operation. You can use this filter to narrow down the list of controls
  # based on their implementation details.
  class ControlFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter that narrows the results to controls with specific
    # implementation types or identifiers. This field allows you to find
    # controls that are implemented by specific Amazon Web Services services
    # or with specific service identifiers.
    member implementations : AWS::ControlCatalog::ImplementationFilter, "Implementations"

    # A filter that narrows the results to controls that govern a specific
    # provider's resources.
    member governed_providers : ::Array(::String), "GovernedProviders"

    define_shape_methods
  end

  # A structure that contains information about a control mapping, including
  # the control ARN, mapping type, and mapping details.
  class ControlMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the control in the
    # mapping.
    member control_arn : ::String, "ControlArn", required: true

    # **Required.**
    # The type of mapping relationship between the control and other
    # entities.
    member mapping_type : (AWS::ControlCatalog::MappingType | ::String), "MappingType", converter: AWS::ControlCatalog::Converters::MappingType, required: true

    # **Required.**
    # The details of the mapping relationship, for example, containing
    # framework, common control, or related control information.
    member mapping : AWS::ControlCatalog::Mapping::Type, "Mapping", converter: AWS::ControlCatalog::Mapping, required: true

    define_shape_methods
  end

  # A structure that defines filtering criteria for the ListControlMappings
  # operation. You can use this filter to narrow down the list of control
  # mappings based on control ARNs, common control ARNs, or mapping types.
  class ControlMappingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of control ARNs to filter the mappings. When specified, only
    # mappings associated with these controls are returned.
    member control_arns : ::Array(::String), "ControlArns"

    # A list of common control ARNs to filter the mappings. When specified,
    # only mappings associated with these common controls are returned.
    member common_control_arns : ::Array(::String), "CommonControlArns"

    # A list of mapping types to filter the mappings. When specified, only
    # mappings of these types are returned.
    member mapping_types : ::Array((AWS::ControlCatalog::MappingType | ::String)), "MappingTypes", converter: ::JSON::ArrayConverter(AWS::ControlCatalog::Converters::MappingType)

    define_shape_methods
  end

  # Five types of control parameters are supported.
  #
  # - **AllowedRegions**: List of Amazon Web Services Regions exempted from
  #   the control. Each string is expected to be an Amazon Web Services
  #   Region code. This parameter is mandatory for the **OU Region deny**
  #   control, **CT.MULTISERVICE.PV.1**. Example:
  #   `["us-east-1","us-west-2"]`
  # - **ExemptedActions**: List of Amazon Web Services IAM actions exempted
  #   from the control. Each string is expected to be an IAM action.
  #   Example:
  #   `["logs:DescribeLogGroups","logs:StartQuery","logs:GetQueryResults"]`
  # - **ExemptedPrincipalArns**: List of Amazon Web Services IAM principal
  #   ARNs exempted from the control. Each string is expected to be an IAM
  #   principal that follows the format
  #   `arn:partition:service::account:resource` Example:
  #   `["arn:aws:iam::*:role/ReadOnly","arn:aws:sts::*:assumed-role/ReadOnly/*"]`
  # - **ExemptedResourceArns**: List of resource ARNs exempted from the
  #   control. Each string is expected to be a resource ARN. Example:
  #   `["arn:aws:s3:::my-bucket-name"]`
  # - **ExemptAssumeRoot**: A parameter that lets you choose whether to
  #   exempt requests made with `AssumeRoot` from this control, for this OU.
  #   For member accounts, the `AssumeRoot` property is included in requests
  #   initiated by IAM centralized root access. This parameter applies only
  #   to the `AWS-GR_RESTRICT_ROOT_USER` control. If you add the parameter
  #   when enabling the control, the `AssumeRoot` exemption is allowed. If
  #   you omit the parameter, the `AssumeRoot` exception is not permitted.
  #   The parameter does not accept `False` as a value. *Example: Enabling
  #   the control and allowing `AssumeRoot`* `{ "controlIdentifier":
  #   "arn:aws:controlcatalog:::control/5kvme4m5d2b4d7if2fs5yg2ui",
  #   "parameters": [ { "key": "ExemptAssumeRoot", "value": true } ],
  #   "targetIdentifier":
  #   "arn:aws:organizations::8633900XXXXX:ou/o-6jmn81636m/ou-qsah-jtiihcla"
  #   }`
  class ControlParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameter name. This name is the parameter `key` when you call
    # [`EnableControl`](https://docs.aws.amazon.com/controltower/latest/APIReference/API_EnableControl.html)
    # or
    # [`UpdateEnabledControl`](https://docs.aws.amazon.com/controltower/latest/APIReference/API_UpdateEnabledControl.html).
    member name : ::String, "Name", required: true

    # Indicates whether the parameter is required or optional when you
    # enable the control.
    member requirement : (AWS::ControlCatalog::ControlParameterRequirement | ::String), "Requirement", converter: AWS::ControlCatalog::Converters::ControlParameterRequirement

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::ControlParameterRequirement, ControlParameterRequirement,
    {Required, "REQUIRED", ""},
    {Optional, "OPTIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::ControlRelationType, ControlRelationType,
    {Complementary, "COMPLEMENTARY", ""},
    {Alternative, "ALTERNATIVE", ""},
    {MutuallyExclusive, "MUTUALLY_EXCLUSIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::ControlScope, ControlScope,
    {Global, "GLOBAL", ""},
    {Regional, "REGIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::ControlSeverity, ControlSeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
  )

  # Overview of information about a control.
  class ControlSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the control.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The display name of the control.
    member name : ::String, "Name", required: true

    # **Required.**
    # A description of the control, as it may appear in the console.
    # Describes the functionality of the control.
    member description : ::String, "Description", required: true

    # A list of alternative identifiers for the control. These are
    # human-readable designators, such as `SH.S3.1`. Several aliases can
    # refer to the same control across different Amazon Web Services
    # services or compliance frameworks.
    member aliases : ::Array(::String), "Aliases"

    # An enumerated type, with the following possible values:
    member behavior : (AWS::ControlCatalog::ControlBehavior | ::String), "Behavior", converter: AWS::ControlCatalog::Converters::ControlBehavior

    # An enumerated type, with the following possible values:
    member severity : (AWS::ControlCatalog::ControlSeverity | ::String), "Severity", converter: AWS::ControlCatalog::Converters::ControlSeverity

    # A summary that indicates whether the control requires parameters,
    # accepts optional parameters, or does not support parameters. Use this
    # field to determine whether you need to supply parameter values when
    # you enable the control.
    member parameter_requirement_summary : (AWS::ControlCatalog::ParameterRequirementSummary | ::String), "ParameterRequirementSummary", converter: AWS::ControlCatalog::Converters::ParameterRequirementSummary

    # An object of type `ImplementationSummary` that describes how the
    # control is implemented.
    member implementation : AWS::ControlCatalog::ImplementationSummary, "Implementation"

    # A timestamp that notes the time when the control was released (start
    # of its life) as a governance capability in Amazon Web Services.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of resource types that are governed by this control. This
    # information helps you understand which controls can govern certain
    # types of resources, and conversely, which resources are affected when
    # the control is implemented. For Amazon Web Services controls, the
    # resources are represented as CloudFormation resource types. For
    # non-Amazon Web Services controls, the resources are represented in a
    # provider-specific format. If `GovernedResources` cannot be represented
    # by available resource types, it’s returned as an empty list.
    member governed_resources : ::Array(::String), "GovernedResources"

    # A list of providers whose resources are governed by this control. For
    # example, a value of `AWS` indicates that the control governs Amazon
    # Web Services resources.
    member governed_providers : ::Array(::String), "GovernedProviders"

    define_shape_methods
  end

  # The domain resource that's being used as a filter.
  class DomainResourceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the domain.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # A summary of metadata for a domain.
  class DomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the domain.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the domain.
    member name : ::String, "Name", required: true

    # **Required.**
    # The description of the domain.
    member description : ::String, "Description", required: true

    # **Required.**
    # The time when the domain was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the domain was most recently updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A structure that contains details about a framework mapping, including
  # the framework name and specific item within the framework that the
  # control maps to.
  class FrameworkMappingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the compliance framework that the control maps to.
    member name : ::String, "Name", required: true

    # **Required.**
    # The specific item or requirement within the framework that the control
    # maps to.
    member item : ::String, "Item", required: true

    define_shape_methods
  end

  class GetControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control. It has one of the
    # following formats:
    #
    # *Global format*
    #
    # `arn:{PARTITION}:controlcatalog:::control/{CONTROL_CATALOG_OPAQUE_ID}`
    #
    # *Or Regional format*
    #
    # `arn:{PARTITION}:controltower:{REGION}::control/{CONTROL_TOWER_OPAQUE_ID}`
    #
    # Here is a more general pattern that covers Amazon Web Services Control
    # Tower and Control Catalog ARNs:
    #
    # `^arn:(aws(?:[-a-z]*)?):(controlcatalog|controltower):[a-zA-Z0-9-]*::control/[0-9a-zA-Z_\\-]+$`
    member control_arn : ::String, "ControlArn", required: true

    define_shape_methods
  end

  class GetControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the control.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The display name of the control.
    member name : ::String, "Name", required: true

    # **Required.**
    # A description of what the control does.
    member description : ::String, "Description", required: true

    # **Required.**
    # A term that identifies the control's functional behavior. One of
    # `Preventive`, `Detective`, `Proactive`
    member behavior : (AWS::ControlCatalog::ControlBehavior | ::String), "Behavior", converter: AWS::ControlCatalog::Converters::ControlBehavior, required: true

    # **Required.**
    member region_configuration : AWS::ControlCatalog::RegionConfiguration, "RegionConfiguration", required: true

    # A list of alternative identifiers for the control. These are
    # human-readable designators, such as `SH.S3.1`. Several aliases can
    # refer to the same control across different Amazon Web Services
    # services or compliance frameworks.
    member aliases : ::Array(::String), "Aliases"

    # An enumerated type, with the following possible values:
    member severity : (AWS::ControlCatalog::ControlSeverity | ::String), "Severity", converter: AWS::ControlCatalog::Converters::ControlSeverity

    # Returns information about the control, as an `ImplementationDetails`
    # object that shows the underlying implementation type for a control.
    member implementation : AWS::ControlCatalog::ImplementationDetails, "Implementation"

    # A summary that indicates whether the control requires parameters,
    # accepts optional parameters, or does not support parameters. Use this
    # field to determine whether you need to supply parameter values when
    # you enable the control.
    member parameter_requirement_summary : (AWS::ControlCatalog::ParameterRequirementSummary | ::String), "ParameterRequirementSummary", converter: AWS::ControlCatalog::Converters::ParameterRequirementSummary

    # Returns an array of `ControlParameter` objects that specify the
    # parameters a control supports. An empty list is returned for controls
    # that don’t support parameters.
    member parameters : ::Array(AWS::ControlCatalog::ControlParameter), "Parameters"

    # A timestamp that notes the time when the control was released (start
    # of its life) as a governance capability in Amazon Web Services.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of resource types that are governed by this control. This
    # information helps you understand which controls can govern certain
    # types of resources, and conversely, which resources are affected when
    # the control is implemented. For Amazon Web Services controls, the
    # resources are represented as CloudFormation resource types. For
    # non-Amazon Web Services controls, the resources are represented in a
    # provider-specific format. If `GovernedResources` cannot be represented
    # by available resource types, it’s returned as an empty list.
    member governed_resources : ::Array(::String), "GovernedResources"

    # A list of providers whose resources are governed by this control. For
    # example, a value of `AWS` indicates that the control governs Amazon
    # Web Services resources.
    member governed_providers : ::Array(::String), "GovernedProviders"

    define_shape_methods
  end

  # An object that describes the implementation type for a control.
  #
  # Our `ImplementationDetails` `Type` format has three required segments:
  #
  # - `SERVICE-PROVIDER::SERVICE-NAME::RESOURCE-NAME`
  #
  # For example, `AWS::Config::ConfigRule` **or**
  # `AWS::SecurityHub::SecurityControl` resources have the format with three
  # required segments.
  #
  # Our `ImplementationDetails` `Type` format has an optional fourth
  # segment, which is present for applicable implementation types. The
  # format is as follows:
  #
  # - `SERVICE-PROVIDER::SERVICE-NAME::RESOURCE-NAME::RESOURCE-TYPE-DESCRIPTION`
  #
  # For example, `AWS::Organizations::Policy::SERVICE_CONTROL_POLICY` **or**
  # `AWS::CloudFormation::Type::HOOK` have the format with four segments.
  #
  # Although the format is similar, the values for the `Type` field do not
  # match any Amazon Web Services CloudFormation values.
  class ImplementationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that describes a control's implementation type.
    member type_ : ::String, "Type", required: true

    # A service-specific identifier for the control, assigned by the service
    # that implemented the control. For example, this identifier could be an
    # Amazon Web Services Config Rule ID or a Security Hub Control ID.
    member identifier : ::String, "Identifier"

    define_shape_methods
  end

  # A structure that defines filtering criteria for control implementations.
  # You can use this filter to find controls that are implemented by
  # specific Amazon Web Services services or with specific service
  # identifiers.
  class ImplementationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of implementation types that can serve as filters. For example,
    # you can filter for controls implemented as Amazon Web Services Config
    # Rules by specifying AWS::Config::ConfigRule as a type.
    member types : ::Array(::String), "Types"

    # A list of service-specific identifiers that can serve as filters. For
    # example, you can filter for controls with specific Amazon Web Services
    # Config Rule IDs or Security Hub Control IDs.
    member identifiers : ::Array(::String), "Identifiers"

    define_shape_methods
  end

  # A summary of how the control is implemented, including the Amazon Web
  # Services service that enforces the control and its service-specific
  # identifier. For example, the value of this field could indicate that the
  # control is implemented as an Amazon Web Services Config Rule or an
  # Amazon Web Services Security Hub control.
  class ImplementationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string that represents the Amazon Web Services service that
    # implements this control. For example, a value of
    # `AWS::Config::ConfigRule` indicates that the control is implemented by
    # Amazon Web Services Config, and `AWS::SecurityHub::SecurityControl`
    # indicates implementation by Amazon Web Services Security Hub.
    member type_ : ::String, "Type", required: true

    # The identifier originally assigned by the Amazon Web Services service
    # that implements the control. For example,
    # `CODEPIPELINE_DEPLOYMENT_COUNT_CHECK`.
    member identifier : ::String, "Identifier"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal service error occurred during the processing of your
  # request. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListCommonControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results on a page or for an API request call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # An optional filter that narrows the results to a specific objective.
    #
    # This filter allows you to specify one objective ARN at a time. Passing
    # multiple ARNs in the `CommonControlFilter` isn’t supported.
    member common_control_filter : AWS::ControlCatalog::CommonControlFilter, "CommonControlFilter"

    define_shape_methods
  end

  class ListCommonControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of common controls that the `ListCommonControls` API returns.
    member common_controls : ::Array(AWS::ControlCatalog::CommonControlSummary), "CommonControls", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListControlMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results on a page or for an API request call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An optional filter that narrows the results to specific control
    # mappings based on control ARNs, common control ARNs, or mapping types.
    member filter : AWS::ControlCatalog::ControlMappingFilter, "Filter"

    define_shape_methods
  end

  class ListControlMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of control mappings that the ListControlMappings API returns.
    member control_mappings : ::Array(AWS::ControlCatalog::ControlMapping), "ControlMappings", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results on a page or for an API request call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An optional filter that narrows the results to controls with specific
    # implementation types or identifiers. If you don't provide a filter,
    # the operation returns all available controls.
    member filter : AWS::ControlCatalog::ControlFilter, "Filter"

    define_shape_methods
  end

  class ListControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of controls, given as structures of type
    # *controlSummary*.
    member controls : ::Array(AWS::ControlCatalog::ControlSummary), "Controls", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results on a page or for an API request call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of domains that the `ListDomains` API returns.
    member domains : ::Array(AWS::ControlCatalog::DomainSummary), "Domains", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListObjectivesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results on a page or for an API request call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # An optional filter that narrows the results to a specific domain.
    #
    # This filter allows you to specify one domain ARN at a time. Passing
    # multiple ARNs in the `ObjectiveFilter` isn’t supported.
    member objective_filter : AWS::ControlCatalog::ObjectiveFilter, "ObjectiveFilter"

    define_shape_methods
  end

  class ListObjectivesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of objectives that the `ListObjectives` API returns.
    member objectives : ::Array(AWS::ControlCatalog::ObjectiveSummary), "Objectives", required: true

    # The pagination token that's used to fetch the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure that contains the details of a mapping relationship, which can
  # be either to a framework or to a common control.
  module Mapping
    module Readers
      define_variant_readers(
        {as_framework, Variants::Framework, AWS::ControlCatalog::FrameworkMappingDetails},
        {as_common_control, Variants::CommonControl, AWS::ControlCatalog::CommonControlMappingDetails},
        {as_related_control, Variants::RelatedControl, AWS::ControlCatalog::RelatedControlMappingDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The framework mapping details when the mapping type relates to a
      # compliance framework.
      class Framework
        getter value : AWS::ControlCatalog::FrameworkMappingDetails

        def initialize(@value : AWS::ControlCatalog::FrameworkMappingDetails)
        end

        include Readers
        override_variant_reader(as_framework, AWS::ControlCatalog::FrameworkMappingDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ControlCatalog::FrameworkMappingDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The common control mapping details when the mapping type relates to a
      # common control.
      class CommonControl
        getter value : AWS::ControlCatalog::CommonControlMappingDetails

        def initialize(@value : AWS::ControlCatalog::CommonControlMappingDetails)
        end

        include Readers
        override_variant_reader(as_common_control, AWS::ControlCatalog::CommonControlMappingDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ControlCatalog::CommonControlMappingDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Returns information about controls that are related to the specified
      # control.
      class RelatedControl
        getter value : AWS::ControlCatalog::RelatedControlMappingDetails

        def initialize(@value : AWS::ControlCatalog::RelatedControlMappingDetails)
        end

        include Readers
        override_variant_reader(as_related_control, AWS::ControlCatalog::RelatedControlMappingDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ControlCatalog::RelatedControlMappingDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Framework | Variants::CommonControl | Variants::RelatedControl | Unknown

    define_variant_factories(
      {framework, Framework, AWS::ControlCatalog::FrameworkMappingDetails},
      {common_control, CommonControl, AWS::ControlCatalog::CommonControlMappingDetails},
      {related_control, RelatedControl, AWS::ControlCatalog::RelatedControlMappingDetails},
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
                 when "Framework"      then Variants::Framework.new(pull)
                 when "CommonControl"  then Variants::CommonControl.new(pull)
                 when "RelatedControl" then Variants::RelatedControl.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Mapping",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Mapping",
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
              in Variants::Framework      then "Framework"
              in Variants::CommonControl  then "CommonControl"
              in Variants::RelatedControl then "RelatedControl"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ControlCatalog::Mapping::Unknown"))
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
        pull.read_array { arr << ::AWS::ControlCatalog::Mapping.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ControlCatalog::Mapping.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ControlCatalog::Mapping.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ControlCatalog::Mapping.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::MappingType, MappingType,
    {Framework, "FRAMEWORK", ""},
    {CommonControl, "COMMON_CONTROL", ""},
    {RelatedControl, "RELATED_CONTROL", ""},
  )

  # An optional filter that narrows the list of objectives to a specific
  # domain.
  class ObjectiveFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain that's used as filter criteria.
    #
    # You can use this parameter to specify one domain ARN at a time.
    # Passing multiple ARNs in the `ObjectiveFilter` isn’t supported.
    member domains : ::Array(AWS::ControlCatalog::DomainResourceFilter), "Domains"

    define_shape_methods
  end

  # The objective resource that's being used as a filter.
  class ObjectiveResourceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the objective.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # A summary of metadata for an objective.
  class ObjectiveSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the objective.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the objective.
    member name : ::String, "Name", required: true

    # **Required.**
    # The description of the objective.
    member description : ::String, "Description", required: true

    # **Required.**
    # The domain that the objective belongs to.
    member domain : AWS::ControlCatalog::AssociatedDomainSummary, "Domain", required: true

    # **Required.**
    # The time when the objective was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the objective was most recently updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlCatalog::ParameterRequirementSummary, ParameterRequirementSummary,
    {Required, "REQUIRED", ""},
    {Optional, "OPTIONAL", ""},
    {None, "NONE", ""},
  )

  # Returns information about the control, including the scope of the
  # control, if enabled, and the Regions in which the control is available
  # for deployment. For more information about scope, see [Global
  # services](https://docs.aws.amazon.com/whitepapers/latest/aws-fault-isolation-boundaries/global-services.html).
  #
  # If you are applying controls through an Amazon Web Services Control
  # Tower landing zone environment, remember that the values returned in the
  # `RegionConfiguration` API operation are not related to the governed
  # Regions in your landing zone. For example, if you are governing Regions
  # `A`,`B`,and `C` while the control is available in Regions `A`, `B`, C`,`
  # and `D`, you'd see a response with `DeployableRegions` of `A`, `B`, `C`,
  # and `D` for a control with `REGIONAL` scope, even though you may not
  # intend to deploy the control in Region `D`, because you do not govern it
  # through your landing zone.
  class RegionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The coverage of the control, if deployed. Scope is an enumerated type,
    # with value `Regional`, or `Global`. A control with Global scope is
    # effective in all Amazon Web Services Regions, regardless of the Region
    # from which it is enabled, or to which it is deployed. A control
    # implemented by an SCP is usually Global in scope. A control with
    # Regional scope has operations that are restricted specifically to the
    # Region from which it is enabled and to which it is deployed. Controls
    # implemented by Config rules and CloudFormation hooks usually are
    # Regional in scope. Security Hub controls usually are Regional in
    # scope.
    member scope : (AWS::ControlCatalog::ControlScope | ::String), "Scope", converter: AWS::ControlCatalog::Converters::ControlScope, required: true

    # Regions in which the control is available to be deployed.
    member deployable_regions : ::Array(::String), "DeployableRegions"

    define_shape_methods
  end

  # A structure that describes a control's relationship status with other
  # controls.
  class RelatedControlMappingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an enumerated value that represents the relationship between
    # two or more controls.
    member relation_type : (AWS::ControlCatalog::ControlRelationType | ::String), "RelationType", converter: AWS::ControlCatalog::Converters::ControlRelationType, required: true

    # The unique identifier of a control.
    member control_arn : ::String, "ControlArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request has invalid or missing parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
