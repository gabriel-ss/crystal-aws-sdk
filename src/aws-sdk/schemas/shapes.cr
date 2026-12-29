require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Schemas
  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Schemas::CodeGenerationStatus, CodeGenerationStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateDiscovererRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description for the discoverer.
    member description : ::String, "Description"

    # **Required.**
    # The ARN of the event bus.
    member source_arn : ::String, "SourceArn", required: true

    # Support discovery of schemas in events sent to the bus from another
    # account. (default: true).
    member cross_account : ::Bool, "CrossAccount"

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDiscovererResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the discoverer.
    member description : ::String, "Description"

    # The ARN of the discoverer.
    member discoverer_arn : ::String, "DiscovererArn"

    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId"

    # The ARN of the event bus.
    member source_arn : ::String, "SourceArn"

    # The state of the discoverer.
    member state : (AWS::Schemas::DiscovererState | ::String), "State", converter: AWS::Schemas::Converters::DiscovererState

    # The Status if the discoverer will discover schemas from events sent
    # from another account.
    member cross_account : ::Bool, "CrossAccount"

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the registry to be created.
    member description : ::String, "Description"

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # Tags to associate with the registry.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the registry.
    member description : ::String, "Description"

    # The ARN of the registry.
    member registry_arn : ::String, "RegistryArn"

    # The name of the registry.
    member registry_name : ::String, "RegistryName"

    # Tags associated with the registry.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the schema definition.
    member content : ::String, "Content", required: true

    # A description of the schema.
    member description : ::String, "Description"

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # Tags associated with the schema.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The type of schema.
    member type_ : (AWS::Schemas::Type | ::String), "Type", converter: AWS::Schemas::Converters::Type, required: true

    define_shape_methods
  end

  class CreateSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the schema.
    member description : ::String, "Description"

    # The date and time that schema was modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the schema.
    member schema_arn : ::String, "SchemaArn"

    # The name of the schema.
    member schema_name : ::String, "SchemaName"

    # The version number of the schema
    member schema_version : ::String, "SchemaVersion"

    member tags : ::Hash(::String, ::String), "tags"

    # The type of the schema.
    member type_ : ::String, "Type"

    # The date the schema version was created.
    member version_created_date : ::Time, "VersionCreatedDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class DeleteDiscovererRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId", ignore_serialize: true, required: true, http: {location: :label, wire: "DiscovererId"}

    define_shape_methods
  end

  class DeleteRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, http: {location: :query, wire: "registryName"}

    define_shape_methods
  end

  class DeleteSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    define_shape_methods
  end

  class DeleteSchemaVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # **Required.**
    # The version number of the schema
    member schema_version : ::String, "SchemaVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaVersion"}

    define_shape_methods
  end

  class DescribeCodeBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The language of the code binding.
    member language : ::String, "Language", ignore_serialize: true, required: true, http: {location: :label, wire: "Language"}

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # Specifying this limits the results to only this schema version.
    member schema_version : ::String, "SchemaVersion", ignore_serialize: true, http: {location: :query, wire: "schemaVersion"}

    define_shape_methods
  end

  class DescribeCodeBindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time and date that the code binding was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that code bindings were modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The version number of the schema.
    member schema_version : ::String, "SchemaVersion"

    # The current status of code binding generation.
    member status : (AWS::Schemas::CodeGenerationStatus | ::String), "Status", converter: AWS::Schemas::Converters::CodeGenerationStatus

    define_shape_methods
  end

  class DescribeDiscovererRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId", ignore_serialize: true, required: true, http: {location: :label, wire: "DiscovererId"}

    define_shape_methods
  end

  class DescribeDiscovererResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the discoverer.
    member description : ::String, "Description"

    # The ARN of the discoverer.
    member discoverer_arn : ::String, "DiscovererArn"

    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId"

    # The ARN of the event bus.
    member source_arn : ::String, "SourceArn"

    # The state of the discoverer.
    member state : (AWS::Schemas::DiscovererState | ::String), "State", converter: AWS::Schemas::Converters::DiscovererState

    # The Status if the discoverer will discover schemas from events sent
    # from another account.
    member cross_account : ::Bool, "CrossAccount"

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    define_shape_methods
  end

  class DescribeRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the registry.
    member description : ::String, "Description"

    # The ARN of the registry.
    member registry_arn : ::String, "RegistryArn"

    # The name of the registry.
    member registry_name : ::String, "RegistryName"

    # Tags associated with the registry.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # Specifying this limits the results to only this schema version.
    member schema_version : ::String, "SchemaVersion", ignore_serialize: true, http: {location: :query, wire: "schemaVersion"}

    define_shape_methods
  end

  class DescribeSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source of the schema definition.
    member content : ::String, "Content"

    # The description of the schema.
    member description : ::String, "Description"

    # The date and time that schema was modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the schema.
    member schema_arn : ::String, "SchemaArn"

    # The name of the schema.
    member schema_name : ::String, "SchemaName"

    # The version number of the schema
    member schema_version : ::String, "SchemaVersion"

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The type of the schema.
    member type_ : ::String, "Type"

    # The date the schema version was created.
    member version_created_date : ::Time, "VersionCreatedDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Schemas::DiscovererState, DiscovererState,
    {Started, "STARTED", ""},
    {Stopped, "STOPPED", ""},
  )

  class DiscovererSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the discoverer.
    member discoverer_arn : ::String, "DiscovererArn"

    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId"

    # The ARN of the event bus.
    member source_arn : ::String, "SourceArn"

    # The state of the discoverer.
    member state : (AWS::Schemas::DiscovererState | ::String), "State", converter: AWS::Schemas::Converters::DiscovererState

    # The Status if the discoverer will discover schemas from events sent
    # from another account.
    member cross_account : ::Bool, "CrossAccount"

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ExportSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # Specifying this limits the results to only this schema version.
    member schema_version : ::String, "SchemaVersion", ignore_serialize: true, http: {location: :query, wire: "schemaVersion"}

    # **Required.**
    member type_ : ::String, "Type", ignore_serialize: true, required: true, http: {location: :query, wire: "type"}

    define_shape_methods
  end

  class ExportSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member content : ::String, "Content"

    member schema_arn : ::String, "SchemaArn"

    member schema_name : ::String, "SchemaName"

    member schema_version : ::String, "SchemaVersion"

    member type_ : ::String, "Type"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  class GetCodeBindingSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The language of the code binding.
    member language : ::String, "Language", ignore_serialize: true, required: true, http: {location: :label, wire: "Language"}

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # Specifying this limits the results to only this schema version.
    member schema_version : ::String, "SchemaVersion", ignore_serialize: true, http: {location: :query, wire: "schemaVersion"}

    define_shape_methods
  end

  class GetCodeBindingSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member body : ::Bytes, "Body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class GetDiscoveredSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of strings where each string is a JSON event. These are the
    # events that were used to generate the schema. The array includes a
    # single type of event and has a maximum size of 10 events.
    member events : ::Array(::String), "Events", required: true

    # **Required.**
    # The type of event.
    member type_ : (AWS::Schemas::Type | ::String), "Type", converter: AWS::Schemas::Converters::Type, required: true

    define_shape_methods
  end

  class GetDiscoveredSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source of the schema definition.
    member content : ::String, "Content"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, http: {location: :query, wire: "registryName"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource-based policy.
    member policy : ::String, "Policy"

    # The revision ID.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  struct GoneExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class GoneException < ServiceError
    json_error GoneExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "Message"
  end

  class ListDiscoverersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifying this limits the results to only those discoverer IDs that
    # start with the specified prefix.
    member discoverer_id_prefix : ::String, "DiscovererIdPrefix", ignore_serialize: true, http: {location: :query, wire: "discovererIdPrefix"}

    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifying this limits the results to only those ARNs that start with
    # the specified prefix.
    member source_arn_prefix : ::String, "SourceArnPrefix", ignore_serialize: true, http: {location: :query, wire: "sourceArnPrefix"}

    define_shape_methods
  end

  class ListDiscoverersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of DiscovererSummary information.
    member discoverers : ::Array(AWS::Schemas::DiscovererSummary), "Discoverers"

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRegistriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifying this limits the results to only those registry names that
    # start with the specified prefix.
    member registry_name_prefix : ::String, "RegistryNamePrefix", ignore_serialize: true, http: {location: :query, wire: "registryNamePrefix"}

    # Can be set to Local or AWS to limit responses to your custom
    # registries, or the ones provided by AWS.
    member scope : ::String, "Scope", ignore_serialize: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  class ListRegistriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken"

    # An array of registry summaries.
    member registries : ::Array(AWS::Schemas::RegistrySummary), "Registries"

    define_shape_methods
  end

  class ListSchemaVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    define_shape_methods
  end

  class ListSchemaVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken"

    # An array of schema version summaries.
    member schema_versions : ::Array(AWS::Schemas::SchemaVersionSummary), "SchemaVersions"

    define_shape_methods
  end

  class ListSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # Specifying this limits the results to only those schema names that
    # start with the specified prefix.
    member schema_name_prefix : ::String, "SchemaNamePrefix", ignore_serialize: true, http: {location: :query, wire: "schemaNamePrefix"}

    define_shape_methods
  end

  class ListSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken"

    # An array of schema summaries.
    member schemas : ::Array(AWS::Schemas::SchemaSummary), "Schemas"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "Message"
  end

  class PutCodeBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The language of the code binding.
    member language : ::String, "Language", ignore_serialize: true, required: true, http: {location: :label, wire: "Language"}

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # Specifying this limits the results to only this schema version.
    member schema_version : ::String, "SchemaVersion", ignore_serialize: true, http: {location: :query, wire: "schemaVersion"}

    define_shape_methods
  end

  class PutCodeBindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time and date that the code binding was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that code bindings were modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The version number of the schema.
    member schema_version : ::String, "SchemaVersion"

    # The current status of code binding generation.
    member status : (AWS::Schemas::CodeGenerationStatus | ::String), "Status", converter: AWS::Schemas::Converters::CodeGenerationStatus

    define_shape_methods
  end

  # The name of the policy.
  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource-based policy.
    member policy : ::String, "Policy", required: true

    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, http: {location: :query, wire: "registryName"}

    # The revision ID of the policy.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource-based policy.
    member policy : ::String, "Policy"

    # The revision ID of the policy.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  class RegistrySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the registry.
    member registry_arn : ::String, "RegistryArn"

    # The name of the registry.
    member registry_name : ::String, "RegistryName"

    # Tags associated with the registry.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A summary of schema details.
  class SchemaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that schema was modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the schema.
    member schema_arn : ::String, "SchemaArn"

    # The name of the schema.
    member schema_name : ::String, "SchemaName"

    # Tags associated with the schema.
    member tags : ::Hash(::String, ::String), "tags"

    # The number of versions available for the schema.
    member version_count : ::Int64, "VersionCount"

    define_shape_methods
  end

  class SchemaVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the schema version.
    member schema_arn : ::String, "SchemaArn"

    # The name of the schema.
    member schema_name : ::String, "SchemaName"

    # The version number of the schema.
    member schema_version : ::String, "SchemaVersion"

    # The type of schema.
    member type_ : (AWS::Schemas::Type | ::String), "Type", converter: AWS::Schemas::Converters::Type

    define_shape_methods
  end

  class SearchSchemaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the registry.
    member registry_name : ::String, "RegistryName"

    # The ARN of the schema.
    member schema_arn : ::String, "SchemaArn"

    # The name of the schema.
    member schema_name : ::String, "SchemaName"

    # An array of schema version summaries.
    member schema_versions : ::Array(AWS::Schemas::SearchSchemaVersionSummary), "SchemaVersions"

    define_shape_methods
  end

  class SearchSchemaVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date the schema version was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter

    # The version number of the schema
    member schema_version : ::String, "SchemaVersion"

    # The type of schema.
    member type_ : (AWS::Schemas::Type | ::String), "Type", converter: AWS::Schemas::Converters::Type

    define_shape_methods
  end

  class SearchSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifying this limits the results to only schemas that include the
    # provided keywords.
    member keywords : ::String, "Keywords", ignore_serialize: true, required: true, http: {location: :query, wire: "keywords"}

    member limit : ::Int32, "Limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    define_shape_methods
  end

  class SearchSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that specifies the next page of results to return. To
    # request the first page, leave NextToken empty. The token will expire
    # in 24 hours, and cannot be shared with other accounts.
    member next_token : ::String, "NextToken"

    # An array of SearchSchemaSummary information.
    member schemas : ::Array(AWS::Schemas::SearchSchemaSummary), "Schemas"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  class StartDiscovererRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId", ignore_serialize: true, required: true, http: {location: :label, wire: "DiscovererId"}

    define_shape_methods
  end

  class StartDiscovererResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId"

    # The state of the discoverer.
    member state : (AWS::Schemas::DiscovererState | ::String), "State", converter: AWS::Schemas::Converters::DiscovererState

    define_shape_methods
  end

  class StopDiscovererRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId", ignore_serialize: true, required: true, http: {location: :label, wire: "DiscovererId"}

    define_shape_methods
  end

  class StopDiscovererResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId"

    # The state of the discoverer.
    member state : (AWS::Schemas::DiscovererState | ::String), "State", converter: AWS::Schemas::Converters::DiscovererState

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Schemas::Type, Type,
    {OpenApi3, "OpenApi3", ""},
    {JsonSchemaDraft4, "JSONSchemaDraft4", ""},
  )

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::String, "Code"

    # **Required.**
    # The message string of the error output.
    member message : ::String, "Message"

    define_shape_methods
  end

  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Keys of key-value pairs.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateDiscovererRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the discoverer to update.
    member description : ::String, "Description"

    # **Required.**
    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId", ignore_serialize: true, required: true, http: {location: :label, wire: "DiscovererId"}

    # Support discovery of schemas in events sent to the bus from another
    # account. (default: true)
    member cross_account : ::Bool, "CrossAccount"

    define_shape_methods
  end

  class UpdateDiscovererResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the discoverer.
    member description : ::String, "Description"

    # The ARN of the discoverer.
    member discoverer_arn : ::String, "DiscovererArn"

    # The ID of the discoverer.
    member discoverer_id : ::String, "DiscovererId"

    # The ARN of the event bus.
    member source_arn : ::String, "SourceArn"

    # The state of the discoverer.
    member state : (AWS::Schemas::DiscovererState | ::String), "State", converter: AWS::Schemas::Converters::DiscovererState

    # The Status if the discoverer will discover schemas from events sent
    # from another account.
    member cross_account : ::Bool, "CrossAccount"

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Updates the registry.
  class UpdateRegistryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the registry to update.
    member description : ::String, "Description"

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    define_shape_methods
  end

  class UpdateRegistryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the registry.
    member description : ::String, "Description"

    # The ARN of the registry.
    member registry_arn : ::String, "RegistryArn"

    # The name of the registry.
    member registry_name : ::String, "RegistryName"

    # Tags associated with the registry.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the client token.
    member client_token_id : ::String, "ClientTokenId"

    # The source of the schema definition.
    member content : ::String, "Content"

    # The description of the schema.
    member description : ::String, "Description"

    # **Required.**
    # The name of the registry.
    member registry_name : ::String, "RegistryName", ignore_serialize: true, required: true, http: {location: :label, wire: "RegistryName"}

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "SchemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaName"}

    # The schema type for the events schema.
    member type_ : (AWS::Schemas::Type | ::String), "Type", converter: AWS::Schemas::Converters::Type

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the schema.
    member description : ::String, "Description"

    # The date and time that schema was modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the schema.
    member schema_arn : ::String, "SchemaArn"

    # The name of the schema.
    member schema_name : ::String, "SchemaName"

    # The version number of the schema
    member schema_version : ::String, "SchemaVersion"

    member tags : ::Hash(::String, ::String), "tags"

    # The type of the schema.
    member type_ : ::String, "Type"

    # The date the schema version was created.
    member version_created_date : ::Time, "VersionCreatedDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end
end
