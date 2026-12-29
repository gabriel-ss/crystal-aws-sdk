require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AgentRegistry
  # Descriptor that defines the content of an A2A (Agent-to-Agent) agent
  # card registry record. The content is validated against the A2A protocol
  # schema.
  class A2aAgentCardDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The A2A agent card content, serialized as descriptor payload data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # The source location from which the A2A (Agent-to-Agent) agent card
    # descriptor content was retrieved.
    member source : AWS::AgentRegistry::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The caller is not authorized to perform the requested action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A descriptor for a registry record that exposes an AG-UI protocol
  # endpoint. This descriptor is source-only: it identifies where the
  # endpoint is located and carries no descriptor payload data or schema
  # version.
  class AgUiDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source location of the AG-UI protocol endpoint.
    member source : AWS::AgentRegistry::DescriptorSource, "source"

    define_shape_methods
  end

  # Additional data for an agent skills definition descriptor.
  class AgentSkillsAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The agent skills markdown descriptor associated with the agent skills
    # definition.
    member skill_md : AWS::AgentRegistry::AgentSkillsMdDescriptor, "skillMd"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " skill_md="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Descriptor that defines an agent skills registry record and its
  # associated content.
  class AgentSkillsDefinitionDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The agent skills definition content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # Additional data for the agent skills definition, such as the skills
    # markdown descriptor.
    member additional_data : AWS::AgentRegistry::AgentSkillsAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", additional_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Markdown-format descriptor containing an agent skills document.
  class AgentSkillsMdDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The agent skills markdown content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # The source location from which the agent skills markdown content was
    # retrieved.
    member source : AWS::AgentRegistry::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ">"
    end
  end

  # Describes why a requested record could not be retrieved.
  class BatchGetDiscoverableRegistryRecordError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the registry the record was requested from, echoed
    # from the request.
    member registry_id : ::String, "registryId", required: true

    # **Required.**
    # The identifier of the record that could not be retrieved, echoed from
    # the request in the same format that you supplied (ARN or record ID).
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The machine-readable reason that the record could not be retrieved.
    member error_code : (AWS::AgentRegistry::BatchGetDiscoverableRegistryRecordErrorCode | ::String), "errorCode", converter: AWS::AgentRegistry::Converters::BatchGetDiscoverableRegistryRecordErrorCode, required: true

    # An optional human-readable detail about the error. Do not parse this
    # value programmatically.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::BatchGetDiscoverableRegistryRecordErrorCode, BatchGetDiscoverableRegistryRecordErrorCode,
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  class BatchGetDiscoverableRegistryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The registry-scoped groups of record IDs to retrieve. Currently, you
    # can specify exactly one entry.
    member entries : ::Array(AWS::AgentRegistry::RegistryRecordsEntry), "entries", required: true

    define_shape_methods
  end

  class BatchGetDiscoverableRegistryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records that were successfully retrieved. Each record correlates
    # to the request by its `recordId`.
    member registry_records : ::Array(AWS::AgentRegistry::RegistryRecordSummary), "registryRecords", required: true

    # **Required.**
    # The per-record errors for records that could not be retrieved. This
    # list is empty when all requested records were returned.
    member errors : ::Array(AWS::AgentRegistry::BatchGetDiscoverableRegistryRecordError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_records="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The category that describes a web bot's purpose. The categories follow
  # AWS WAF Bot Control bot categories. Valid values:
  #
  # - `advertising` - Bots used for advertising, such as third-party ad
  #   services that access a website programmatically.
  # - `archiver` - Bots that crawl the web and capture content to create
  #   archives.
  # - `content_fetcher` - Bots that visit a website on behalf of a user to
  #   fetch content, such as RSS feeds, or to verify content.
  # - `email_client` - Bots that check links in emails, such as those run by
  #   email providers to flag suspicious emails.
  # - `http_library` - Requests generated by the HTTP libraries of
  #   programming languages, such as API clients.
  # - `link_checker` - Bots that check for broken links.
  # - `miscellaneous` - Bots that don't match another category.
  # - `monitoring` - Bots that periodically access a website to monitor
  #   performance and uptime.
  # - `page_preview` - Bots that generate page and link previews when
  #   content is shared on messaging, social media, or collaboration tools.
  # - `scraping_framework` - Bots from web scraping frameworks that automate
  #   crawling and extracting website content.
  # - `search_engine` - Bots that crawl websites to index content for search
  #   engine results.
  # - `security` - Bots that scan web applications for vulnerabilities or
  #   perform security audits.
  # - `seo` - Bots that crawl a website to help improve its search engine
  #   rankings.
  # - `social_media` - Bots that social media platforms use to provide
  #   content summaries when users share content.
  # - `ai_training` - AI bots that collect content to train AI models.
  # - `ai_search` - AI bots that retrieve content to answer AI search
  #   queries.
  # - `ai_assistant` - AI bots that access content on behalf of a user's AI
  #   assistant or agent.
  # - `ai_content_optimization` - AI bots that analyze content to optimize
  #   it for AI-generated results.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::BotCategory, BotCategory,
    {Advertising, "advertising", ""},
    {Archiver, "archiver", ""},
    {ContentFetcher, "content_fetcher", ""},
    {EmailClient, "email_client", ""},
    {HttpLibrary, "http_library", ""},
    {LinkChecker, "link_checker", ""},
    {Miscellaneous, "miscellaneous", ""},
    {Monitoring, "monitoring", ""},
    {PagePreview, "page_preview", ""},
    {ScrapingFramework, "scraping_framework", ""},
    {SearchEngine, "search_engine", ""},
    {Security, "security", ""},
    {Seo, "seo", ""},
    {SocialMedia, "social_media", ""},
    {AiTraining, "ai_training", ""},
    {AiSearch, "ai_search", ""},
    {AiAssistant, "ai_assistant", ""},
    {AiContentOptimization, "ai_content_optimization", ""},
  )

  # Custom descriptor for user-defined content
  class CustomDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom descriptor content, serialized as descriptor payload data.
    member data : ::String, "data"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source location from which a descriptor's content was retrieved.
  class DescriptorSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL-based descriptor source, populated when descriptor content is
    # synchronized from a URL.
    member from_url : AWS::AgentRegistry::DescriptorSourceFromUrl, "fromUrl"

    define_shape_methods
  end

  # A URL-based descriptor source that identifies where descriptor content
  # is retrieved from.
  class DescriptorSourceFromUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL from which the descriptor content is retrieved. For an agent
    # skill that synchronizes its SKILL.md from GitHub, this is the GitHub
    # folder URL. The data plane doesn't return Amazon S3 (`s3://`) source
    # URLs.
    member url : ::String, "url", required: true

    define_shape_methods
  end

  # The protocol-specific descriptors that describe how to connect to and
  # use the registry record.
  class Descriptors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MCP server descriptor, populated when the record type is MCP.
    member mcp_server : AWS::AgentRegistry::McpServerDescriptor, "mcpServer"

    # The A2A agent card descriptor, populated when the record type is
    # AGENT.
    member a2a_agent_card : AWS::AgentRegistry::A2aAgentCardDescriptor, "a2aAgentCard"

    # The agent skills definition descriptor, populated when the record type
    # is SKILL.
    member agent_skills_definition : AWS::AgentRegistry::AgentSkillsDefinitionDescriptor, "agentSkillsDefinition"

    # The custom descriptor, populated when the record type is CUSTOM.
    member custom : AWS::AgentRegistry::CustomDescriptor, "custom"

    # The HTTP descriptor, populated when the record exposes an HTTP
    # endpoint.
    member http : AWS::AgentRegistry::HttpDescriptor, "http"

    # The AG-UI descriptor, populated when the record exposes an AG-UI
    # protocol endpoint.
    member agui : AWS::AgentRegistry::AgUiDescriptor, "agui"

    # The signature agent card descriptor, populated when the record
    # represents a web bot. It identifies the JSON Web Key Set (JWKS) used
    # to verify the bot's HTTP message signatures.
    member signature_agent_card : AWS::AgentRegistry::SignatureAgentCardDescriptor, "signatureAgentCard"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mcp_server="
      io << "[REDACTED]"
      io << ", a2a_agent_card="
      io << "[REDACTED]"
      io << ", agent_skills_definition="
      io << "[REDACTED]"
      io << ", custom="
      io << "[REDACTED]"
      io << ", http="
      @http.inspect(io)
      io << ", agui="
      @agui.inspect(io)
      io << ", signature_agent_card="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary information about a discoverable registry record returned by
  # `ListDiscoverableRegistryRecords`. This summary does not include
  # descriptors.
  class DiscoverableRegistryRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the parent registry that owns the
    # record.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The unique identifier of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The name of the registry record. Names are unique within a registry.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the registry record. `MCP` is a Model Context Protocol
    # server record, `AGENT` is an Agent-to-Agent (A2A) agent card record,
    # `SKILL` is an agent skills definition record, and `CUSTOM` is a record
    # with a custom descriptor.
    member record_type : (AWS::AgentRegistry::RecordType | ::String), "recordType", converter: AWS::AgentRegistry::Converters::RecordType, required: true

    # **Required.**
    # The version identifier of the registry record.
    member record_version : ::String, "recordVersion", required: true

    # **Required.**
    # The lifecycle status of the registry record. A record is `DRAFT`
    # before it is submitted, `PENDING_APPROVAL` while awaiting curator
    # review, and `APPROVED` once it is approved and discoverable.
    # `REJECTED` and `DEPRECATED` records are not discoverable. The
    # `CREATING`, `UPDATING`, `CREATE_FAILED`, and `UPDATE_FAILED` values
    # reflect the state of an in-progress or failed asynchronous change.
    member status : (AWS::AgentRegistry::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistry::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The timestamp when the registry record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A human-readable description of the registry record. Use this field to
    # explain the record's purpose or content to consumers discovering it in
    # the registry.
    member description : ::String, "description"

    # The human-readable display name of the registry record.
    member display_name : ::String, "displayName"

    # The descriptor types that are present on this registry record. Each
    # value corresponds to a descriptor entry key on the approved record.
    member descriptor_types : ::Array(::String), "descriptorTypes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", record_type="
      @record_type.inspect(io)
      io << ", record_version="
      @record_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", descriptor_types="
      @descriptor_types.inspect(io)
      io << ">"
    end
  end

  # A descriptor for a registry record that exposes an HTTP endpoint. This
  # descriptor is source-only: it identifies where the endpoint is located
  # and carries no descriptor payload data or schema version.
  class HttpDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source location of the HTTP endpoint.
    member source : AWS::AgentRegistry::DescriptorSource, "source"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed due to an unexpected internal error; the caller may
  # retry.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListDiscoverableRegistryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry whose discoverable records are listed.
    # You can provide either the full Amazon Resource Name (ARN) or the
    # registry ID.
    member registry_id : ::String, "registryId", ignore_serialize: true, required: true, http: {location: :label, wire: "registryId"}

    # The maximum number of records to return in a single page. Valid values
    # are 1 through 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use this value to
    # retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The filters to apply to the discoverable registry record list.
    member filters : ::Array(AWS::AgentRegistry::RegistryRecordFilter), "filters"

    define_shape_methods
  end

  class ListDiscoverableRegistryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The page of discoverable registry record summaries.
    member registry_records : ::Array(AWS::AgentRegistry::DiscoverableRegistryRecordSummary), "registryRecords", required: true

    # The pagination token to pass to a subsequent request to retrieve the
    # next page of results. This field is absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_records="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Additional data for an MCP server descriptor
  class McpServerAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MCP tools descriptor that defines the tools exposed by the MCP
    # server.
    member tools : AWS::AgentRegistry::McpToolsDescriptor, "tools"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tools="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Descriptor that defines the content of an MCP (Model Context Protocol)
  # server registry record, including the server definition and its tool
  # definitions. The content is validated against the MCP protocol schema.
  class McpServerDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MCP server descriptor content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # Additional data associated with the MCP server descriptor, such as
    # tool definitions.
    member additional_data : AWS::AgentRegistry::McpServerAdditionalData, "additionalData"

    # The source location from which the MCP (Model Context Protocol) server
    # descriptor content was retrieved.
    member source : AWS::AgentRegistry::DescriptorSource, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", additional_data="
      io << "[REDACTED]"
      io << ", source="
      @source.inspect(io)
      io << ">"
    end
  end

  # MCP tools descriptor containing tool definitions
  class McpToolsDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MCP tools descriptor content, serialized as descriptor payload
    # data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ">"
    end
  end

  # Record type enum for registry record classification
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::RecordType, RecordType,
    {Mcp, "MCP", ""},
    {Agent, "AGENT", ""},
    {Custom, "CUSTOM", ""},
    {Skill, "SKILL", ""},
    {Gateway, "GATEWAY", ""},
    {WebBot, "WEB_BOT", ""},
  )

  # The skill package of a registry record, as a short-lived download URL
  # and the package's SHA-256 checksum. Responses never include the package
  # bytes.
  class RegistryRecordArtifactDownload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SHA-256 checksum of the package, as 64 lowercase hexadecimal
    # characters. The download response carries no signature that you can
    # check, so compare the checksum of the file that you download with this
    # value before you use the package.
    member sha256 : ::String, "sha256"

    # A presigned Amazon S3 URL that downloads the package. The URL is valid
    # for up to 5 minutes, and the response doesn't include its expiry time.
    # To get a new URL, call the operation again. Anyone who has the URL can
    # download the package until it expires, so don't log, store, or share
    # it.
    member download_url : ::String, "downloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sha256="
      @sha256.inspect(io)
      io << ", download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A single filter applied to a `ListDiscoverableRegistryRecords` request.
  class RegistryRecordFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to filter on.
    member name : (AWS::AgentRegistry::RegistryRecordFilterName | ::String), "name", converter: AWS::AgentRegistry::Converters::RegistryRecordFilterName, required: true

    # **Required.**
    # The values to match for the attribute.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # The attribute to filter registry records on.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::RegistryRecordFilterName, RegistryRecordFilterName,
    {RecordType, "recordType", "Filters records by record type, such as `MCP` or `AGENT`."},
    {DescriptorType, "descriptorType", ""},
  )

  # The lifecycle status of a registry record. A record is `DRAFT` before it
  # is submitted, `PENDING_APPROVAL` while it awaits curator review, and
  # `APPROVED` after it is approved and discoverable. Rejecting a newer
  # revision keeps the last approved revision discoverable. A `DEPRECATED`
  # record isn't discoverable. `CREATING`, `UPDATING`, `CREATE_FAILED`, and
  # `UPDATE_FAILED` reflect an asynchronous change that is in progress or
  # has failed. `CREATE_PENDING_AUTH` and `UPDATE_PENDING_AUTH` mean that
  # the record waits for a GitHub user to authorize access before it
  # synchronizes from its GitHub source.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::RegistryRecordStatus, RegistryRecordStatus,
    {Draft, "DRAFT", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Deprecated, "DEPRECATED", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {CreatePendingAuth, "CREATE_PENDING_AUTH", ""},
    {UpdatePendingAuth, "UPDATE_PENDING_AUTH", ""},
  )

  # Summary information about a registry record, including its descriptors.
  class RegistryRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the parent registry that owns the
    # record.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The unique identifier of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The name of the registry record. Names are unique within a registry.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the registry record. `MCP` is a Model Context Protocol
    # server record, `AGENT` is an Agent-to-Agent (A2A) agent card record,
    # `SKILL` is an agent skills definition record, and `CUSTOM` is a record
    # with a custom descriptor.
    member record_type : (AWS::AgentRegistry::RecordType | ::String), "recordType", converter: AWS::AgentRegistry::Converters::RecordType, required: true

    # **Required.**
    # The protocol-specific descriptors that describe how to connect to and
    # use the record.
    member descriptors : AWS::AgentRegistry::Descriptors, "descriptors", required: true

    # **Required.**
    # The version identifier of the registry record.
    member record_version : ::String, "recordVersion", required: true

    # **Required.**
    # The lifecycle status of the registry record. A record is `DRAFT`
    # before it is submitted, `PENDING_APPROVAL` while awaiting curator
    # review, and `APPROVED` once it is approved and discoverable.
    # `REJECTED` and `DEPRECATED` records are not discoverable. The
    # `CREATING`, `UPDATING`, `CREATE_FAILED`, and `UPDATE_FAILED` values
    # reflect the state of an in-progress or failed asynchronous change.
    member status : (AWS::AgentRegistry::RegistryRecordStatus | ::String), "status", converter: AWS::AgentRegistry::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The timestamp when the registry record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the registry record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A human-readable description of the registry record. Use this field to
    # explain the record's purpose or content to consumers discovering it in
    # the registry.
    member description : ::String, "description"

    # The human-readable display name of the registry record.
    member display_name : ::String, "displayName"

    # The custom metadata attached to this registry record. Values are
    # strings (maximum 128 characters) or booleans. This field is only
    # present if the registry has a custom metadata schema configured.
    member custom_metadata : ::AWS::Document, "customMetadata"

    # The skill package of the record's latest approved revision, as the
    # package's SHA-256 checksum and a download URL that is valid for up to
    # 5 minutes. Only `BatchGetDiscoverableRegistryRecord` returns this
    # member, not `SearchDiscoverableRegistryRecords`. Absent when the
    # record has no skill package.
    member artifact : AWS::AgentRegistry::RegistryRecordArtifactDownload, "artifact"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", record_type="
      @record_type.inspect(io)
      io << ", descriptors="
      io << "[REDACTED]"
      io << ", record_version="
      @record_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", display_name="
      @display_name.inspect(io)
      io << ", custom_metadata="
      io << "[REDACTED]"
      io << ", artifact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Binds one registry to the record IDs requested from it.
  class RegistryRecordsEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the registry to retrieve the records from. You can
    # provide either the full Amazon Resource Name (ARN) or the registry ID.
    member registry_id : ::String, "registryId", required: true

    # **Required.**
    # The record IDs to retrieve from the registry. You can specify 1
    # through 100 record IDs.
    member record_ids : ::Array(::String), "recordIds", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class SearchDiscoverableRegistryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The natural language query to search for matching registry records. If
    # you specify an empty string, the operation returns the records that
    # match the `filters`, most recently updated first, up to the result
    # limit for the `searchType`.
    member search_query : ::String, "searchQuery", required: true

    # **Required.**
    # The registry identifiers to search within. Currently, you must specify
    # exactly one registry identifier. You can provide either the full
    # Amazon Web Services Resource Name (ARN) or the registry ID.
    member registry_ids : ::Array(::String), "registryIds", required: true

    # The maximum number of results to return in one page. Valid values are
    # 1 through 50 when `searchType` is `KEYWORD`, and 1 through 20 when it
    # is `HYBRID` or `SEMANTIC`. The default value is 10.
    member max_results : ::Int32, "maxResults"

    # An optional structured JSON metadata filter that narrows the search
    # results. Supports the field-level operators `$eq`, `$ne`, and `$in`,
    # and the logical operators `$and` and `$or` on filterable fields.
    #
    # Specifies additional filtering on custom metadata fields using the
    # `customMetadata.{key}` prefix. For example, to filter by a custom
    # metadata field: `{"customMetadata.environment": {"$eq":
    # "production"}}`. For a Boolean field, you can also use a native JSON
    # boolean value, for example: `{"customMetadata.requiresApproval":
    # {"$eq": true}}`.
    member filters : ::AWS::Document, "filters"

    # Specifies how the service ranks registry records against the search
    # query. If you omit this parameter, the service uses `HYBRID` in Amazon
    # Web Services Regions that support semantic search and `KEYWORD` in
    # Regions that do not. The response reports the search type that the
    # service used. Valid values are the following:
    #
    # - `KEYWORD` – Ranks records by keyword match between the query terms
    #   and the record name, description, descriptors, and custom metadata
    #   text values. Available in every Amazon Web Services Region.
    # - `SEMANTIC` – Ranks records by semantic similarity to the query and
    #   returns the most similar records, up to `maxResults`, even when none
    #   of them closely matches the query.
    # - `HYBRID` – Combines keyword ranking and semantic ranking.
    #
    # `HYBRID` and `SEMANTIC` are available in a limited number of Regions.
    # If you specify either one in a Region that does not support semantic
    # search, the request fails with a `ValidationException` that has the
    # reason `UnsupportedInRegion`.
    member search_type : (AWS::AgentRegistry::SearchType | ::String), "searchType", converter: AWS::AgentRegistry::Converters::SearchType

    # The pagination token from a previous response. Use it to retrieve the
    # next page of results, and send the same `searchQuery`, `registryIds`,
    # `filters`, and `searchType` that you used for the first page. If any
    # of them differ, the request fails with a `ValidationException`. A
    # pagination token expires 15 minutes after the service returns the
    # first page.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " search_query="
      io << "[REDACTED]"
      io << ", registry_ids="
      @registry_ids.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ", search_type="
      @search_type.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchDiscoverableRegistryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The registry records that match the search query, ordered by
    # relevance. A page can contain fewer than `maxResults` records, or
    # none, even when the response includes a `nextToken`. To retrieve every
    # result, continue until the response has no `nextToken`.
    member registry_records : ::Array(AWS::AgentRegistry::RegistryRecordSummary), "registryRecords", required: true

    # Specifies the search type that the service used to rank the returned
    # records. If you omitted `searchType` in the request, this is the
    # default for the Amazon Web Services Region: `HYBRID` where semantic
    # search is supported, and `KEYWORD` elsewhere.
    member search_type : (AWS::AgentRegistry::SearchType | ::String), "searchType", converter: AWS::AgentRegistry::Converters::SearchType

    # The pagination token to pass to a subsequent request to retrieve the
    # next page of results. This field is absent when there are no more
    # results, or when the search has returned the maximum number of results
    # for its search type.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_records="
      io << "[REDACTED]"
      io << ", search_type="
      @search_type.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Specifies the ranking method for a search request.
  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::SearchType, SearchType,
    {Hybrid, "HYBRID", "Combines keyword ranking and semantic ranking. Use this type when a query\nmixes specific terms with a natural language description."},
    {Semantic, "SEMANTIC", "Ranks records by semantic similarity to the query. Use this type for\nnatural language descriptions of a task. Returns the most similar records\neven when none of them closely matches the query."},
    {Keyword, "KEYWORD", "Ranks records by keyword match between the query terms and the record\nname, description, descriptors, and custom metadata text values. Use this\ntype for queries built from specific terms, such as tool names or API\nnames."},
  )

  # The additional data for a signature agent card descriptor, such as the
  # bot category of the web bot.
  class SignatureAgentCardAdditionalData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot category that describes the purpose of the web bot identified
    # by the signature agent card descriptor.
    member category : (AWS::AgentRegistry::BotCategory | ::String), "category", converter: AWS::AgentRegistry::Converters::BotCategory

    define_shape_methods
  end

  # Descriptor that defines the content of a signature agent card, which
  # identifies a web bot and references the JSON Web Key Set (JWKS) used to
  # verify its HTTP message signatures.
  class SignatureAgentCardDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The signature agent card descriptor content, serialized as descriptor
    # payload data.
    member data : ::String, "data"

    # The schema version of the descriptor payload.
    member data_schema_version : ::String, "dataSchemaVersion"

    # The source location from which the signature agent card descriptor
    # content was retrieved.
    member source : AWS::AgentRegistry::DescriptorSource, "source"

    # Additional data for the signature agent card, such as its AWS WAF bot
    # category.
    member additional_data : AWS::AgentRegistry::SignatureAgentCardAdditionalData, "additionalData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ", data_schema_version="
      @data_schema_version.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", additional_data="
      @additional_data.inspect(io)
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling; the caller may retry
  # after a delay.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be authenticated.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason the request failed validation.
    member reason : (AWS::AgentRegistry::ValidationExceptionReason | ::String), "reason", converter: AWS::AgentRegistry::Converters::ValidationExceptionReason

    # The list of input fields that failed validation.
    member field_list : ::Array(AWS::AgentRegistry::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request failed validation of one or more input fields.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a single input field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentRegistry::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {IdempotentParameterMismatchException, "IdempotentParameterMismatchException", ""},
    {RootEventInOtherSession, "EventInOtherSession", ""},
    {ResourceConflict, "ResourceConflict", ""},
    {UnsupportedInRegion, "UnsupportedInRegion", ""},
  )
end
