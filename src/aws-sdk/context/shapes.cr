require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Context
  class AcceptCurationProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the proposal to accept.
    member curation_proposal_id : ::String, "curationProposalId", required: true

    # **Required.**
    # The agent context that the proposal belongs to, by its ID or ARN. If
    # the proposal belongs to another agent context, the request fails with
    # `ResourceNotFoundException`.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The revisionId the curator observed. A mismatch means a stale view.
    member revision_id : ::String, "revisionId", required: true

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. For 8 hours, a retry with the same token returns
    # the proposal's current state, and the same token used with another
    # proposal returns a `ValidationException`.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The proposal after this call, in its new status.
  class AcceptCurationProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set this proposal reviews. UpdateChangeSet edits that
    # change set in place, so this ID never changes.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # An opaque revision token. Pass it back as `revisionId` when you accept
    # or reject the proposal.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The status of the curation proposal, such as `PENDING_REVIEW` while it
    # waits for a decision, `APPROVED` or `REJECTED` once it is decided, or
    # `ARCHIVED` when the connection that produced it was removed from the
    # agent context. New values can be added, so handle a status that you
    # don't recognize.
    #
    # Valid values:
    #
    # - `PENDING_REVIEW` - Waiting for a curator's decision. The only status
    #   Accept and Reject act on.
    # - `APPROVED` - A curator accepted it. Its change set is published or
    #   publishing.
    # - `REJECTED` - Closed without applying its change set: a curator
    #   rejected it, or the service did when a holding policy's review
    #   window passed with no decision (`statusReasonCode` REQUEST_EXPIRED).
    # - `SUPERSEDED` - A newer proposal for the same document replaced it.
    # - `FAILED` - The proposal was accepted, but publishing its change set
    #   failed. This status is final. To apply the change, submit it again.
    # - `PUBLISHING` - Accepted and publishing asynchronously (an
    #   ontology-schema publish). The status then changes to APPROVED or
    #   FAILED.
    # - `ARCHIVED` - The connection that produced it was removed from the
    #   agent context. `statusReason.code` is CONNECTION_REMOVED.
    member status : (AWS::Context::CurationProposalStatus | ::String), "status", converter: AWS::Context::Converters::CurationProposalStatus, required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The date and time when the curation proposal was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the curation proposal was last updated, such as
    # when its change set was edited or the proposal was decided. Equal to
    # `createdAt` until the first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The proposal's opaque instance ID. Requests take it as
    # `curationProposalId`.
    member id : ::String, "id", required: true

    # A one-line English title that AWS Context composes for the proposal,
    # at most 1,024 characters. For example, `Add 'orders' and 2 more
    # entities, and 20 relationships`, `Add 'orders → customers' and 2
    # more relationships`, or `Associate ontology 'my-ontology' version 2`.
    # The title names the lead node (the node that starts the most edges,
    # otherwise the first node) by its name, or by its ID if it has no name.
    # For an edge-only change, it names the lead relationship's two node
    # IDs. For an ontology load, it names the ontology ID and version. The
    # title is for display only. It is not translated and is not meant to be
    # parsed.
    #
    # For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    # contains only the verb and the counts, with no node, edge, type, or
    # ontology. The title is absent when the change set is unreadable or has
    # nothing to describe, such as a change set that records a connection's
    # removal. A node name or ID, ontology ID, or ontology version longer
    # than 128 characters is truncated to 128 characters, ending in `…`.
    member title : ::String, "title"

    # The activity that generated the change set (see `Activity`). This
    # member can be absent, so handle a proposal that has no activity. For
    # example, it's absent when the change set is unreadable, when AWS
    # Context wrote the change set to load an ontology's schema, when the
    # change set records a connection's removal, and when this API version
    # doesn't recognize the activity.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why the service decided the proposal, when it did: REQUEST_EXPIRED
    # when a holding policy's auto-reject window passed with no decision.
    # Absent when a curator decided it.
    #
    # Valid values:
    #
    # - `REQUEST_EXPIRED` - The auto-reject window of a policy that held the
    #   proposal passed with no decision, so the service rejected it.
    # - `CONNECTION_REMOVED` - The connection was removed from the agent
    #   context. AWS Context removes the data that only that connection
    #   produced, and archives the connection's pending proposals.
    member status_reason_code : (AWS::Context::StatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::StatusReasonCode

    # Who can read the authorizing change set's content. See
    # `AccessControl`. If the value is `ACL_RESTRICTED`,
    # `ListChangeSetOperations` on `changeSetId` returns the operations only
    # to an allowed end user. Any other caller gets `AccessDeniedException`,
    # and `GetChangeSet` returns only metadata, and the proposal's title has
    # no node names or edge endpoints. The service returns `accessControl`
    # on every proposal.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The date and time when the review window closes, which is when a
    # holding policy's `autoRejectAfterSeconds` elapses. If no curator has
    # decided the proposal by then, AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    # `PENDING_REVIEW` and a holding policy set a window. Absent on every
    # other status.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    # Absent otherwise.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    # The policies that routed this change set to review (the
    # `HOLD_FOR_REVIEW` entries in the change set's evaluation). Absent if
    # none held it.
    member triggering_policies : ::Array(AWS::Context::TriggeringPolicy), "triggeringPolicies"

    define_shape_methods
  end

  # The authorization that AWS Context uses to read a connection's data source
  # at search time. Specify at most one member. For a third-party connection,
  # configure Credential Broker settings on its AWS Glue connection, not in
  # this structure.
  module AccessConfig
    module Readers
      define_variant_readers(
        {as_iam_role, Variants::IamRole, AWS::Context::IamRoleAccess},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Assume-role access. The service assumes `roleArn` to read the
      # connection's data source.
      class IamRole
        getter value : AWS::Context::IamRoleAccess

        def initialize(@value : AWS::Context::IamRoleAccess)
        end

        include Readers
        override_variant_reader(as_iam_role, AWS::Context::IamRoleAccess)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("iamRole")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::IamRole | Unknown

    define_variant_factories(
      {iam_role, IamRole, AWS::Context::IamRoleAccess},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "iamRole" then Variants::IamRole.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::IamRoleAccess))
                 else                (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AccessConfig", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AccessConfig", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Indicates who can read a change set's content. You also use these values
  # to filter `ListChangeSets` and `ListCurationProposals`. Valid values:
  #
  # - `ACL_RESTRICTED` - Some callers can't read the content. The
  #   restriction comes from one of the following: the access control of one
  #   of the change set's operations, the change set's
  #   `accessControlConfig`, or the current access control of a node that
  #   one of its operations deletes, mentions without its own access
  #   control, or connects to through an edge operation (an endpoint outside
  #   the change set, or either endpoint of a deleted edge). A node whose
  #   current access control AWS Context can't read also makes the change
  #   set `ACL_RESTRICTED`.
  # - `NO_ACL` - None of these restrictions applies.
  #
  # A change set that loads an ontology schema is never `ACL_RESTRICTED`. If
  # you specify any other value as a filter, the request fails with
  # `ValidationException`.
  ::AWS::Core.define_aws_enum(::AWS::Context::AccessControl, AccessControl,
    {AclRestricted, "ACL_RESTRICTED", "The content (its operations) is readable only by an allowed end user, and\nthe ChangeSet cannot be edited; its metadata is readable by every caller,\nand its proposal's `title` names no nodes or edges."},
    {NoAcl, "NO_ACL", "Every caller may read the content."},
  )

  # Who can see information a caller writes into AWS Context: an access
  # control list whose entries each allow or deny one end user or group, or
  # every reader (`*`). Deny wins: a reader matched by a `DENY` entry, by
  # ID, through a group or by `*`, is denied even when an `ALLOW` entry also
  # matches. Otherwise a reader matched by an `ALLOW` entry is allowed.
  # Every other reader is denied. What an absent `AccessControlConfig`, or
  # an absent or empty list, means is stated by the operation member that
  # takes it.
  class AccessControlConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Entries, each allowing or denying one principal.
    member access_control_list : ::Array(AWS::Context::AccessControlEntry), "accessControlList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_control_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Allows or denies one end user or group, or every reader (`*`).
  class AccessControlEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether the principal can see the information.
    #
    # Valid values:
    #
    # - `ALLOW` - Access is allowed.
    # - `DENY` - Access is denied.
    member access : (AWS::Context::AccessEffect | ::String), "access", converter: AWS::Context::Converters::AccessEffect, required: true

    # **Required.**
    # The principal's opaque user or group ID, or `*` for every reader
    # authorized on the resource.
    member principal_id : ::String, "principalId", required: true

    # Specifies whether `principalId` names a user or a group. Required
    # unless `principalId` is `*`, where it is ignored.
    #
    # Valid values:
    #
    # - `USER` - An end user.
    # - `GROUP` - A group of end users.
    member principal_type : (AWS::Context::PrincipalType | ::String), "principalType", converter: AWS::Context::Converters::PrincipalType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access="
      @access.inspect(io)
      io << ", principal_id="
      io << "[REDACTED]"
      io << ", principal_type="
      @principal_type.inspect(io)
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this operation. Verify that
  # you have permission to perform the operation on the resource.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Specifies whether access is allowed or denied.
  ::AWS::Core.define_aws_enum(::AWS::Context::AccessEffect, AccessEffect,
    {Allow, "ALLOW", "Access is allowed."},
    {Deny, "DENY", "Access is denied."},
  )

  # The activity that generated a change set. Valid values:
  #
  # - `DATA_SOURCE_EXTRACTION` - AWS Context extracted the content from a
  #   connected data source with a model, for example from the documents of
  #   an Amazon Bedrock knowledge base.
  # - `DATA_SOURCE_INGESTION` - AWS Context ingested content from a
  #   connected data source as a repeatable projection of the source, such
  #   as an AWS Glue Data Catalog sync.
  # - `ENTITY_RESOLUTION` - AWS Context merged duplicate entities into one
  #   canonical entity.
  # - `ONTOLOGY_GROUNDING` - AWS Context linked an ontology class to the
  #   data entities that instantiate it.
  # - `TRACE_ANALYSIS` - AWS Context derived skills and instructions from
  #   recorded agent sessions.
  # - `IMPORT_DATA_DICTIONARY_TASK` - An `IMPORT_DATA_DICTIONARY` task wrote
  #   the content. Change sets from earlier `IMPORT_VERIFIED_QUERIES` tasks
  #   can also carry this value.
  # - `IMPORT_VERIFIED_QUERIES_TASK` - An `IMPORT_VERIFIED_QUERIES` task
  #   wrote the content.
  # - `IMPORT_ONTOLOGY_TASK` - An `IMPORT_ONTOLOGY` task imported an
  #   ontology.
  # - `DIRECT_MODIFICATION` - A person, an agent, or an application called
  #   `CreateChangeSet` directly.
  #
  # If you pass any other value as the `ListChangeSets` filter, the request
  # fails with `ValidationException`. A change set can have no activity, so
  # handle an absent `generatedBy`.
  ::AWS::Core.define_aws_enum(::AWS::Context::Activity, Activity,
    {DataSourceExtraction, "DATA_SOURCE_EXTRACTION", "Context extracted the content from a connected data source with a model,\nfor example from the documents of an Amazon Bedrock knowledge base."},
    {DataSourceIngestion, "DATA_SOURCE_INGESTION", "Context ingested content from a connected data source as a repeatable\nprojection of the source, such as an AWS Glue Data Catalog sync."},
    {EntityResolution, "ENTITY_RESOLUTION", "Context merged duplicate entities into one canonical entity."},
    {OntologyGrounding, "ONTOLOGY_GROUNDING", "Context linked an ontology class to the data entities that instantiate it."},
    {TraceAnalysis, "TRACE_ANALYSIS", "Context derived skills and instructions from recorded agent sessions."},
    {ImportDataDictionaryTask, "IMPORT_DATA_DICTIONARY_TASK", "A data-dictionary or verified-queries import task wrote the content."},
    {ImportVerifiedQueriesTask, "IMPORT_VERIFIED_QUERIES_TASK", "Reserved for a verified-queries import task; no ChangeSet carries it yet."},
    {ImportOntologyTask, "IMPORT_ONTOLOGY_TASK", "An ontology was imported by an `IMPORT_ONTOLOGY` task."},
    {DirectModification, "DIRECT_MODIFICATION", "A change made directly through the `CreateChangeSet` API: by a person, an\nagent or an application calling it."},
  )

  # An agent context's lifecycle status.
  ::AWS::Core.define_aws_enum(::AWS::Context::AgentContextStatus, AgentContextStatus,
    {Creating, "CREATING", "The agent context is being created."},
    {Active, "ACTIVE", "The agent context is ready to use."},
    {Updating, "UPDATING", "The agent context is being updated."},
    {Deleting, "DELETING", "The agent context is being deleted."},
    {Failed, "FAILED", "The agent context failed."},
  )

  # Condensed representation of an agent context for ListAgentContexts.
  class AgentContextSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's opaque ID.
    member id : ::String, "id", required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The agent context's ARN.
    member arn : ::String, "arn"

    # The agent context's friendly name.
    member name : ::String, "name"

    # A human-readable description. Absent when none was set.
    member description : ::String, "description"

    # The agent context's lifecycle status.
    #
    # Valid values:
    #
    # - `CREATING` - The agent context is being created.
    # - `ACTIVE` - The agent context is ready to use.
    # - `UPDATING` - The agent context is being updated.
    # - `DELETING` - The agent context is being deleted.
    # - `FAILED` - The agent context failed.
    member status : (AWS::Context::AgentContextStatus | ::String), "status", converter: AWS::Context::Converters::AgentContextStatus

    # The date and time when the agent context was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # How your employees sign in to this agent context's MCP server through
    # your identity provider (workforce sign-in). `status` reads ENABLED
    # while a sign-in URL is stored, DISABLED otherwise.
    member workforce_sign_in_config : AWS::Context::WorkforceSignInConfig, "workforceSignInConfig"

    define_shape_methods
  end

  # A retrieval the agent decided to run.
  class AgenticRetrieveAction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The query the agent composed.
    member input_query : ::String, "inputQuery"

    # The sources that the retrieval targets: an agent context, a knowledge
    # base, or a data source.
    member source_retrievers : ::Array(AWS::Context::AgenticRetrieveSourceRetriever), "sourceRetrievers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_query="
      io << "[REDACTED]"
      io << ", source_retrievers="
      @source_retrievers.inspect(io)
      io << ">"
    end
  end

  # A problem that failed the step.
  class AgenticRetrieveFailure
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the problem that caused the step to fail.
    member message : ::String, "message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A question to answer against an agent context, and optional settings for
  # how the answer is retrieved and returned.
  class AgenticRetrieveRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context to retrieve from, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The conversation, as an ordered list of turns. A single-question
    # caller sends one user message. The list carries multi-turn history so
    # a follow-up resolves against earlier turns.
    member messages : ::Array(AWS::Context::Message), "messages", required: true

    # Optional. A key that you supply to group related calls, for example
    # the turns of one conversation, for trace storage and analysis.
    # Grouping is per account, across agent contexts, so use a value that is
    # unique to each conversation.
    member session_id : ::String, "sessionId"

    # Optional controls for post-call analysis of the retrieval: whether its
    # trace is stored for analysis.
    member analysis_configuration : AWS::Context::AnalysisConfiguration, "analysisConfiguration"

    # Optional bounds and configuration for the agent loop.
    member retrieval_configuration : AWS::Context::RetrievalConfiguration, "retrievalConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_context_id="
      @agent_context_id.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", analysis_configuration="
      @analysis_configuration.inspect(io)
      io << ", retrieval_configuration="
      @retrieval_configuration.inspect(io)
      io << ">"
    end
  end

  # The result of a retrieval. `retrievedContext` is always present. A
  # response that only asks for authorization carries
  # `authorizationRequired` beside an empty `retrievedContext`.
  class AgenticRetrieveResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ranked, structured context that the agent assembled across all
    # iterations, without duplicates. Always present. Each entry is a graph
    # node, a graph edge, or a document.
    member retrieved_context : ::Array(AWS::Context::RetrievedContext), "retrievedContext", required: true

    # The synthesized natural-language answer, when one was generated.
    member answer : ::String, "answer"

    # Maps spans of answer to the supporting entities, when an answer was
    # generated.
    member citations : ::Array(AWS::Context::Citation), "citations"

    # Present when you must authorize access to a third-party resource. If
    # `retrievedContext` is empty, no result was retrieved. Otherwise, the
    # result leaves out one or more resources that you have not authorized.
    # Show `authorizationUrl` to the user and retry after they consent.
    member authorization_required : AWS::Context::AuthorizationRequired, "authorizationRequired"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieved_context="
      io << "[REDACTED]"
      io << ", answer="
      io << "[REDACTED]"
      io << ", citations="
      @citations.inspect(io)
      io << ", authorization_required="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A chunk of the generated answer text.
  class AgenticRetrieveResponseEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The next chunk of the generated answer. Concatenate the `text` of
    # every response event, in the order received, to get the complete
    # answer, which the final `result` event also returns.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The final event of a successful stream: the answer and the ranked
  # retrieved context.
  class AgenticRetrieveResultEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ranked, structured context that the agent assembled across all
    # iterations, without duplicates. Always present. Each entry is a graph
    # node, a graph edge, or a document.
    member retrieved_context : ::Array(AWS::Context::RetrievedContext), "retrievedContext", required: true

    # The synthesized natural-language answer, when one was generated.
    member answer : ::String, "answer"

    # Maps spans of answer to the supporting entities, when an answer was
    # generated.
    member citations : ::Array(AWS::Context::Citation), "citations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieved_context="
      io << "[REDACTED]"
      io << ", answer="
      io << "[REDACTED]"
      io << ", citations="
      @citations.inspect(io)
      io << ">"
    end
  end

  # A source a retrieval targets.
  class AgenticRetrieveSourceRetriever
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The source's identifier: an agent context ARN, a knowledge base ID, or
    # a data source ARN.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::AgenticRetrieveStep, AgenticRetrieveStep,
    {Planning, "Planning", ""},
    {Retrieval, "Retrieval", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Context::AgenticRetrieveStepStatus, AgenticRetrieveStepStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Events produced during a streaming retrieval.
  module AgenticRetrieveStreamOutput
    module Readers
      define_variant_readers(
        {as_trace_event, Variants::TraceEvent, AWS::Context::AgenticRetrieveTraceEvent},
        {as_response_event, Variants::ResponseEvent, AWS::Context::AgenticRetrieveResponseEvent},
        {as_result, Variants::Result, AWS::Context::AgenticRetrieveResultEvent},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::Context::AccessDeniedException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::Context::ResourceNotFoundException},
        {as_internal_server_exception, Variants::InternalServerException, AWS::Context::InternalServerException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A progress event: a planning or retrieval step started, succeeded, or
      # failed.
      class TraceEvent
        getter value : AWS::Context::AgenticRetrieveTraceEvent

        def initialize(@value : AWS::Context::AgenticRetrieveTraceEvent)
        end

        include Readers
        override_variant_reader(as_trace_event, AWS::Context::AgenticRetrieveTraceEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("traceEvent")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A chunk of the generated answer. Concatenate the chunks, in the order
      # received, to get the complete answer.
      class ResponseEvent
        getter value : AWS::Context::AgenticRetrieveResponseEvent

        def initialize(@value : AWS::Context::AgenticRetrieveResponseEvent)
        end

        include Readers
        override_variant_reader(as_response_event, AWS::Context::AgenticRetrieveResponseEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("responseEvent")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The final event of a successful stream: the complete answer and the
      # context retrieved for it.
      class Result
        getter value : AWS::Context::AgenticRetrieveResultEvent

        def initialize(@value : AWS::Context::AgenticRetrieveResultEvent)
        end

        include Readers
        override_variant_reader(as_result, AWS::Context::AgenticRetrieveResultEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("result")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # You don't have sufficient access to perform this operation. The stream
      # ends after this event.
      class AccessDeniedException
        getter value : AWS::Context::AccessDeniedException

        def initialize(@value : AWS::Context::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::Context::AccessDeniedException)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("accessDeniedException")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A resource that the retrieval needs was not found. The stream ends
      # after this event.
      class ResourceNotFoundException
        getter value : AWS::Context::ResourceNotFoundException

        def initialize(@value : AWS::Context::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::Context::ResourceNotFoundException)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("resourceNotFoundException")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The retrieval failed because of an internal error. The stream ends
      # after this event.
      class InternalServerException
        getter value : AWS::Context::InternalServerException

        def initialize(@value : AWS::Context::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::Context::InternalServerException)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("internalServerException")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::TraceEvent | Variants::ResponseEvent | Variants::Result | Variants::AccessDeniedException | Variants::ResourceNotFoundException | Variants::InternalServerException | Unknown

    define_variant_factories(
      {trace_event, TraceEvent, AWS::Context::AgenticRetrieveTraceEvent},
      {response_event, ResponseEvent, AWS::Context::AgenticRetrieveResponseEvent},
      {result, Result, AWS::Context::AgenticRetrieveResultEvent},
      {access_denied_exception, AccessDeniedException, AWS::Context::AccessDeniedException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::Context::ResourceNotFoundException},
      {internal_server_exception, InternalServerException, AWS::Context::InternalServerException},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "traceEvent"                then Variants::TraceEvent.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::AgenticRetrieveTraceEvent))
                 when "responseEvent"             then Variants::ResponseEvent.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::AgenticRetrieveResponseEvent))
                 when "result"                    then Variants::Result.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::AgenticRetrieveResultEvent))
                 when "accessDeniedException"     then Variants::AccessDeniedException.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::AccessDeniedException))
                 when "resourceNotFoundException" then Variants::ResourceNotFoundException.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ResourceNotFoundException))
                 when "internalServerException"   then Variants::InternalServerException.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::InternalServerException))
                 else                                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgenticRetrieveStreamOutput", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgenticRetrieveStreamOutput", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A question to answer against an agent context, and optional settings for
  # how the answer is retrieved.
  class AgenticRetrieveStreamRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context to retrieve from, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The conversation, as an ordered list of turns. A single-question
    # caller sends one user message. The list carries multi-turn history so
    # a follow-up resolves against earlier turns.
    member messages : ::Array(AWS::Context::Message), "messages", required: true

    # Optional. A key that you supply to group related calls, for example
    # the turns of one conversation, for trace storage and analysis.
    # Grouping is per account, across agent contexts, so use a value that is
    # unique to each conversation.
    member session_id : ::String, "sessionId"

    # Optional controls for post-call analysis of the retrieval: whether its
    # trace is stored for analysis. Trace events are streamed either way.
    member analysis_configuration : AWS::Context::AnalysisConfiguration, "analysisConfiguration"

    # Optional bounds and configuration for the agent loop.
    member retrieval_configuration : AWS::Context::StreamRetrievalConfiguration, "retrievalConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_context_id="
      @agent_context_id.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", analysis_configuration="
      @analysis_configuration.inspect(io)
      io << ", retrieval_configuration="
      @retrieval_configuration.inspect(io)
      io << ">"
    end
  end

  # AgenticRetrieveStreamResponse left out: event streams over RPC v2 CBOR aren't supported yet.

  # A progress event in an AgenticRetrieveStream response. It reports that a
  # planning or retrieval step of the retrieval started, succeeded, or
  # failed.
  class AgenticRetrieveTraceEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier for the event.
    member id : ::String, "id", required: true

    # **Required.**
    # When the event occurred.
    member occurred_at : ::Time, "occurredAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The step that the event reports on, the status of the step, and what
    # happened in it.
    member attributes : AWS::Context::AgenticRetrieveTraceEventAttributes, "attributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", occurred_at="
      @occurred_at.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of a trace event: the step it reports on, the status of the
  # step, and the retrievals, warnings, and failures that the step produced.
  class AgenticRetrieveTraceEventAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The step of the agent loop that this event reports on. Valid values:
    #
    # - `Planning` - The agent is planning which retrievals to run.
    # - `Retrieval` - The agent is running a retrieval.
    member step : (AWS::Context::AgenticRetrieveStep | ::String), "step", converter: AWS::Context::Converters::AgenticRetrieveStep, required: true

    # **Required.**
    # The status of the step. Valid values:
    #
    # - `IN_PROGRESS` - The step started.
    # - `SUCCEEDED` - The step finished successfully.
    # - `FAILED` - The step failed. `failures` describes why.
    member status : (AWS::Context::AgenticRetrieveStepStatus | ::String), "status", converter: AWS::Context::Converters::AgenticRetrieveStepStatus, required: true

    # **Required.**
    # Human-readable description of the step's state.
    member message : ::String, "message", required: true

    # The retrievals the agent planned. Present on Planning events only.
    member actions : ::Array(AWS::Context::AgenticRetrieveAction), "actions"

    # Problems that did not stop the step.
    member warnings : ::Array(AWS::Context::AgenticRetrieveWarning), "warnings"

    # Problems that failed the step.
    member failures : ::Array(AWS::Context::AgenticRetrieveFailure), "failures"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " step="
      @step.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ", warnings="
      io << "[REDACTED]"
      io << ", failures="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A problem that did not stop the step.
  class AgenticRetrieveWarning
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of the problem. The step continued despite it.
    member message : ::String, "message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Controls post-call analysis of the agent run.
  class AnalysisConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether AWS Context stores this call's agent trace for
    # asynchronous analysis. Absent means ENABLED. A trace is stored only
    # when the agent context's traceAnalysisConfig also has status and
    # includeContextAgentTraces ENABLED.
    member emit_trace : (AWS::Context::EmitTrace | ::String), "emitTrace", converter: AWS::Context::Converters::EmitTrace

    define_shape_methods
  end

  # The value of a property on a node or an edge in an agent context. Exactly
  # one member is set, and the member that is set determines the value's type.
  module AnyValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_int_value, Variants::IntValue, ::Int32},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_bool_value, Variants::BoolValue, ::Bool},
        {as_float_value, Variants::FloatValue, ::Float32},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
        {as_int_list_value, Variants::IntListValue, ::Array(::Int32)},
        {as_long_list_value, Variants::LongListValue, ::Array(::Int64)},
        {as_float_list_value, Variants::FloatListValue, ::Array(::Float32)},
        {as_double_list_value, Variants::DoubleListValue, ::Array(::Float64)},
        {as_bool_list_value, Variants::BoolListValue, ::Array(::Bool)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A string value, up to 2,048 characters.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("stringValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A 32-bit signed integer value.
      class IntValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_int_value, ::Int32)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("intValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A 64-bit signed integer value.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("longValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A Boolean value.
      class BoolValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_bool_value, ::Bool)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("boolValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A single-precision (32-bit) floating-point value.
      class FloatValue
        getter value : ::Float32

        def initialize(@value : ::Float32)
        end

        include Readers
        override_variant_reader(as_float_value, ::Float32)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("floatValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A double-precision (64-bit) floating-point value.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("doubleValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of up to 1,000 string values, each up to 2,048 characters.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("stringListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of up to 1,000 32-bit signed integer values.
      class IntListValue
        getter value : ::Array(::Int32)

        def initialize(@value : ::Array(::Int32))
        end

        include Readers
        override_variant_reader(as_int_list_value, ::Array(::Int32))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("intListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of up to 1,000 64-bit signed integer values.
      class LongListValue
        getter value : ::Array(::Int64)

        def initialize(@value : ::Array(::Int64))
        end

        include Readers
        override_variant_reader(as_long_list_value, ::Array(::Int64))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("longListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of up to 1,000 single-precision (32-bit) floating-point values.
      class FloatListValue
        getter value : ::Array(::Float32)

        def initialize(@value : ::Array(::Float32))
        end

        include Readers
        override_variant_reader(as_float_list_value, ::Array(::Float32))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("floatListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of up to 1,000 double-precision (64-bit) floating-point values.
      class DoubleListValue
        getter value : ::Array(::Float64)

        def initialize(@value : ::Array(::Float64))
        end

        include Readers
        override_variant_reader(as_double_list_value, ::Array(::Float64))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("doubleListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of up to 1,000 Boolean values.
      class BoolListValue
        getter value : ::Array(::Bool)

        def initialize(@value : ::Array(::Bool))
        end

        include Readers
        override_variant_reader(as_bool_list_value, ::Array(::Bool))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("boolListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::IntValue | Variants::LongValue | Variants::BoolValue | Variants::FloatValue | Variants::DoubleValue | Variants::StringListValue | Variants::IntListValue | Variants::LongListValue | Variants::FloatListValue | Variants::DoubleListValue | Variants::BoolListValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {int_value, IntValue, ::Int32},
      {long_value, LongValue, ::Int64},
      {bool_value, BoolValue, ::Bool},
      {float_value, FloatValue, ::Float32},
      {double_value, DoubleValue, ::Float64},
      {string_list_value, StringListValue, ::Array(::String)},
      {int_list_value, IntListValue, ::Array(::Int32)},
      {long_list_value, LongListValue, ::Array(::Int64)},
      {float_list_value, FloatListValue, ::Array(::Float32)},
      {double_list_value, DoubleListValue, ::Array(::Float64)},
      {bool_list_value, BoolListValue, ::Array(::Bool)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "stringValue"     then Variants::StringValue.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "intValue"        then Variants::IntValue.new(::AWS::Core::CBOR.read_value(decoder, ::Int32))
                 when "longValue"       then Variants::LongValue.new(::AWS::Core::CBOR.read_value(decoder, ::Int64))
                 when "boolValue"       then Variants::BoolValue.new(::AWS::Core::CBOR.read_value(decoder, ::Bool))
                 when "floatValue"      then Variants::FloatValue.new(::AWS::Core::CBOR.read_value(decoder, ::Float32))
                 when "doubleValue"     then Variants::DoubleValue.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "stringListValue" then Variants::StringListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::String)))
                 when "intListValue"    then Variants::IntListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::Int32)))
                 when "longListValue"   then Variants::LongListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::Int64)))
                 when "floatListValue"  then Variants::FloatListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::Float32)))
                 when "doubleListValue" then Variants::DoubleListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::Float64)))
                 when "boolListValue"   then Variants::BoolListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::Bool)))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AnyValue", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AnyValue", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class AssociateCurationPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The ID of the curation policy to associate with the agent context. If
    # the policy doesn't exist in your account, the request fails with
    # `ResourceNotFoundException`. If it was deleted, the request fails with
    # `ConflictException`.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    define_shape_methods
  end

  # The association between an agent context and a curation policy. The
  # agent context enforces the policy's latest published version.
  class AssociateCurationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The ID of the curation policy that is associated with the agent
    # context.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    define_shape_methods
  end

  # The end user must open `authorizationUrl` and consent to third-party
  # access before you retry the request.
  class AuthorizationRequired
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The URL the end user opens to consent. Single-use and bound to the
    # caller's identity.
    member authorization_url : ::String, "authorizationUrl", required: true

    # A short, user-facing explanation of what is being authorized.
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_url="
      io << "[REDACTED]"
      io << ", message="
      @message.inspect(io)
      io << ">"
    end
  end

  class CancelOntologyInductionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the ontology induction to
    # cancel.
    member ontology_induction_id : ::String, "ontologyInductionId", required: true

    define_shape_methods
  end

  class CancelOntologyInductionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the induction, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ontology induction.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the induction after the cancel request. Always
    # CANCELLED.
    member status : (AWS::Context::OntologyInductionStatus | ::String), "status", converter: AWS::Context::Converters::OntologyInductionStatus, required: true

    define_shape_methods
  end

  class CancelTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context, as an ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The ID of the task to cancel.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class CancelTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The type of the task. It is set by the `inputConfiguration` member
    # that the task was started with: `IMPORT_DATA_DICTIONARY`,
    # `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    member type_ : (AWS::Context::TaskType | ::String), "type", converter: AWS::Context::Converters::TaskType, required: true

    # **Required.**
    # The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    # and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    # is `CANCELLING` until it stops.
    member status : (AWS::Context::TaskStatus | ::String), "status", converter: AWS::Context::Converters::TaskStatus, required: true

    # **Required.**
    # The date and time when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the task was last updated, such as when its
    # status changed. Equal to `createdAt` until the task first changes.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A summary of the input that the task was started with. Each document
    # is returned as its name, size, and content type, not its content, and
    # each ontology is returned as its ARN and, if set, its version.
    member input_configuration : AWS::Context::TaskInputConfigurationSummary::Type, "inputConfiguration", converter: AWS::Context::TaskInputConfigurationSummary, required: true

    # The description of the task, as given to StartTask.
    member description : ::String, "description"

    # The code for why the task failed. Present only when `status` is
    # `FAILED`.
    #
    # Valid values:
    #
    # - `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #   available, while the task ran.
    # - `ONTOLOGY_INVALID` - An ontology is missing, has no loadable source,
    #   or its source is unsafe or too large.
    # - `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #   because of a temporary problem. Start a new task.
    # - `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #   imported into the agent context.
    member status_reason_code : (AWS::Context::TaskStatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::TaskStatusReasonCode

    # The reason the task failed. Present only when status is FAILED.
    member status_message : ::String, "statusMessage"

    # Counts of the documents that the task analyzed and the change sets
    # that it created. The counts are final once the task is `COMPLETED`,
    # `FAILED`, or `CANCELLED`.
    member statistics : AWS::Context::TaskStatistics, "statistics"

    # What the task created, in creation order. Set when it finishes.
    member outputs : ::Array(AWS::Context::TaskOutput::Type), "outputs", converter: AWS::Context::TaskOutput::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", input_configuration="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", statistics="
      @statistics.inspect(io)
      io << ", outputs="
      @outputs.inspect(io)
      io << ">"
    end
  end

  # One operation of a change set. Exactly one member is set.
  # `CreateChangeSet` takes it as the operation to write,
  # `ListChangeSetOperations` returns it, and `UpdateChangeSet` takes it to
  # name an operation to remove. Operation values are customer content. A
  # member set beside an unknown one is used and the unknown one is ignored,
  # as an `authorization` member is ignored. An item with no member set, or
  # two, is refused with `ValidationException`. A client built from an older
  # model receives a member it does not know as an unknown member.
  module ChangeSetOperation
    module Readers
      define_variant_readers(
        {as_put, Variants::Put, AWS::Context::PutOperation},
        {as_update, Variants::Update, AWS::Context::UpdateOperation},
        {as_delete, Variants::Delete, AWS::Context::DeleteOperation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Writes a node or edge in full. Creates it if it does not exist.
      class Put
        getter value : AWS::Context::PutOperation

        def initialize(@value : AWS::Context::PutOperation)
        end

        include Readers
        override_variant_reader(as_put, AWS::Context::PutOperation)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("put")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Changes the properties of a node or edge. Like `put`, it creates a
      # node that doesn't exist, and every reader of the agent context can
      # read the node unless the request specifies `accessControlConfig`.
      class Update
        getter value : AWS::Context::UpdateOperation

        def initialize(@value : AWS::Context::UpdateOperation)
        end

        include Readers
        override_variant_reader(as_update, AWS::Context::UpdateOperation)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("update")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Removes a node or edge. A deleted node takes its unowned edges.
      class Delete
        getter value : AWS::Context::DeleteOperation

        def initialize(@value : AWS::Context::DeleteOperation)
        end

        include Readers
        override_variant_reader(as_delete, AWS::Context::DeleteOperation)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("delete")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Put | Variants::Update | Variants::Delete | Unknown

    define_variant_factories(
      {put, Put, AWS::Context::PutOperation},
      {update, Update, AWS::Context::UpdateOperation},
      {delete, Delete, AWS::Context::DeleteOperation},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "put"    then Variants::Put.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::PutOperation))
                 when "update" then Variants::Update.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::UpdateOperation))
                 when "delete" then Variants::Delete.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::DeleteOperation))
                 else               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ChangeSetOperation", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ChangeSetOperation", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A reference to a change set that the task created. Read it with
  # GetChangeSet.
  class ChangeSetReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of a change set that the task created. Pass it to GetChangeSet
    # to read the change set.
    member change_set_id : ::String, "changeSetId", required: true

    define_shape_methods
  end

  # The lifecycle status of a change set. Valid values:
  #
  # - `DRAFT` - AWS Context is evaluating the change set against the agent
  #   context's curation policies. It moves to `SUPPRESSED` if a policy
  #   denies it, to `PENDING` if a policy holds it for review, or to
  #   `AUTHORIZED` if the policies permit it.
  # - `PENDING` - Held for review as a curation proposal. It moves to
  #   `AUTHORIZED` or `SUPPRESSED` when the proposal is decided, or to
  #   `FAILED` if applying the accepted change set fails. While the change
  #   set is `PENDING`, you can remove operations from it with
  #   `UpdateChangeSet`.
  # - `AUTHORIZED` - The change set is approved, and AWS Context is applying
  #   it. It moves to `PUBLISHED` or `FAILED`, or back to `PENDING` if it
  #   must be reviewed again.
  # - `SUPPRESSED` - AWS Context won't apply the change set. This status is
  #   final.
  # - `PUBLISHED` - AWS Context applied the change set. This status is
  #   final.
  # - `FAILED` - AWS Context couldn't apply the change set. If AWS Context
  #   retries the apply, the status can change to `PUBLISHED` or `PENDING`.
  #
  # `changeSetVersion` increases on each edit and each status change.
  ::AWS::Core.define_aws_enum(::AWS::Context::ChangeSetStatus, ChangeSetStatus,
    {Draft, "DRAFT", ""},
    {Pending, "PENDING", ""},
    {Authorized, "AUTHORIZED", ""},
    {Suppressed, "SUPPRESSED", ""},
    {Published, "PUBLISHED", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of a change set's latest version, as returned by
  # ListChangeSets.
  class ChangeSetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The status of the change set. Valid values:
    #
    # - `DRAFT` - AWS Context is evaluating the change set against the agent
    #   context's curation policies.
    # - `PENDING` - Held for review as a curation proposal. While the change
    #   set is `PENDING`, you can remove operations from it with
    #   `UpdateChangeSet`.
    # - `AUTHORIZED` - The change set is approved, and AWS Context is
    #   applying it.
    # - `SUPPRESSED` - AWS Context won't apply the change set, because a
    #   curation policy denied it or its curation proposal was closed
    #   without approval.
    # - `PUBLISHED` - AWS Context applied the change set to the agent
    #   context.
    # - `FAILED` - AWS Context couldn't apply the change set.
    #
    # `SUPPRESSED` and `PUBLISHED` are final. A `FAILED` change set can
    # still change to `PUBLISHED` or `PENDING` if AWS Context retries
    # applying it. New values can be added, so handle a status that you
    # don't recognize.
    member status : (AWS::Context::ChangeSetStatus | ::String), "status", converter: AWS::Context::Converters::ChangeSetStatus, required: true

    # **Required.**
    # The date and time when the change set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the change set was last updated, such as when
    # its status changed or its operations were edited.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The change set's opaque instance ID. Requests take it as
    # `changeSetId`.
    member id : ::String, "id", required: true

    # See `AccessControl`. The service returns it on every item.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The activity that generated the change set. A change set that an
    # `IMPORT_ONTOLOGY` task writes carries `IMPORT_ONTOLOGY_TASK`, and one
    # that a `CreateChangeSet` call makes carries `DIRECT_MODIFICATION`. A
    # sync of a connected data source's own metadata, such as an AWS Glue
    # Data Catalog sync, carries `DATA_SOURCE_INGESTION`. To list the change
    # sets that carry a value, filter `ListChangeSets` on it.
    #
    # This member can be absent, so handle a change set that has no
    # activity. For example, it's absent on a change set that records a
    # connection's removal, on a change set that AWS Context wrote when it
    # loaded an ontology's schema, and on a change set whose activity this
    # API version doesn't recognize.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why AWS Context created or closed the change set, for example because
    # a connection was removed from the agent context. AWS Context keeps it
    # across later status changes, including a curator's decision. Absent
    # when AWS Context gave no reason.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    define_shape_methods
  end

  # Maps a span of the answer to the entities that support it. The span is
  # answer[startIndex:endIndex].
  class Citation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The character offset in `answer` where the cited span begins.
    member start_index : ::Int32, "startIndex", required: true

    # **Required.**
    # The character offset in `answer` where the cited span ends
    # (exclusive).
    member end_index : ::Int32, "endIndex", required: true

    # **Required.**
    # The entities in retrievedContext that support the span, referenced by
    # identity.
    member references : ::Array(AWS::Context::Reference), "references", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The ID of the resource that caused the conflict. When several
    # resources caused it, a comma-separated list of their IDs.
    member resource_id : ::String, "resourceId"

    # The type of the resource that caused the conflict.
    #
    # Valid values:
    #
    # - `agent-context` - An agent context.
    # - `connection` - A connection.
    # - `curation-policy` - A curation policy.
    # - `evaluation` - Reserved for future use.
    # - `ontology` - An ontology.
    # - `ontology-induction` - An ontology induction.
    # - `resource-policy` - A resource-based policy.
    member resource_type : (AWS::Context::ResourceType | ::String), "resourceType", converter: AWS::Context::Converters::ResourceType

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. Check the
  # resource's current state before you retry the request.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Details of why a connection is `FAILED`. Use `code` to decide how to
  # respond. `message` is a human-readable description that you shouldn't
  # parse. Both members are always present together.
  class ConnectionFailure
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A code that identifies why the connection failed. Codes include the
    # following:
    #
    # - `GLUE_CONNECTION_UNAVAILABLE` - The AWS Glue connection failed AWS
    #   Glue validation or no longer exists, or AWS Context couldn't
    #   provision catalog synchronization. Check the AWS Glue connection in
    #   the AWS Glue console, and then create the connection again.
    #
    # New codes can be added, so handle a code that you don't recognize. Use
    # `code`, not `message`, to decide how to respond.
    member code : (AWS::Context::ConnectionFailureCode | ::String), "code", converter: AWS::Context::Converters::ConnectionFailureCode, required: true

    # **Required.**
    # The failure message. For an AWS Glue connection that failed
    # validation, this is the StatusReason from AWS Glue. Otherwise, it is a
    # message from AWS Context.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The reason a connection failed.
  ::AWS::Core.define_aws_enum(::AWS::Context::ConnectionFailureCode, ConnectionFailureCode,
    {GlueConnectionUnavailable, "GLUE_CONNECTION_UNAVAILABLE", "The Glue Connection failed Glue validation or no longer exists, or catalog\nsynchronization could not be provisioned. Customer action: check the Glue\nConnection in the Glue console and recreate."},
  )

  # A connection mapping entry on CreateAgentContext and UpdateAgentContext.
  # Each entry binds a connection to one or more ontologies within the agent
  # context, optionally scoped by a data filter, extraction depth, and path
  # segments.
  class ConnectionMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connection, by its ID (which starts with `conn-`) or its full ARN.
    # Required. AWS Context resolves an ID to an ARN in your account and the
    # current Region.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The ontology mappings for this connection mapping. Each entry
    # identifies an ontology that this mapping targets.
    # `BEDROCK_KNOWLEDGE_BASE` rejects the AWS managed Data ontology.
    # `GLUE_DATA_CATALOG` rejects the AWS managed Enterprise and Business
    # Process ontologies. AWS Context accepts a new or changed mapping to a
    # customer-owned ontology only on `BEDROCK_KNOWLEDGE_BASE`. An
    # incompatible mapping, or an ontology that isn't `PUBLISHED`, fails
    # with `ValidationException`.
    member ontology_mappings : ::Array(AWS::Context::OntologyMapping), "ontologyMappings", required: true

    # Optional. The data filter for this connection mapping. A document
    # matches if it matches any filter in the list. Within a filter, all
    # conditions must match. If you omit it, every document matches.
    member data_filter : AWS::Context::DataFilter, "dataFilter"

    # Optional extraction depth override for BEDROCK_KNOWLEDGE_BASE
    # connections.
    member extraction_depth : ::String, "extractionDepth"

    # The path segments that scope ingestion within the data source, 0–100
    # segments. Optional. An empty list is the same as omitting the field
    # and matches everything. The segments name levels from one branch of
    # the connection type's level hierarchy. The container levels form a
    # contiguous prefix of that branch that starts at its root, and a link
    # can also name the table level. AWS Context rejects a link that mixes
    # branches. The branches are the following:
    #
    # - `GLUE_DATA_CATALOG` - The native branch (`glueDatabase, glueTable`)
    #   and one branch for each federated AWS data source:
    #   `redshiftNamespace, redshiftDatabase, redshiftSchema,
    #   redshiftTable`, `rdsInstance, rdsDatabase, rdsSchema, rdsTable`,
    #   `s3TableBucket, s3Namespace, s3Table`, and `sagemakerModelGroup`.
    # - `SNOWFLAKE` - `snowflakeDatabase, snowflakeSchema, snowflakeTable`.
    # - `DATABRICKS` - `databricksCatalog, databricksSchema,
    #   databricksTable`.
    #
    # The connection holds the source's identity, such as the account
    # locator or metastore ID, so it isn't a segment. AWS Context matches
    # IDs as opaque strings against the source's coordinate values.
    member path_segments : ::Array(AWS::Context::PathSegment), "pathSegments"

    # The connection's data source type. AWS Context sets it from the
    # referenced connection's data source type when you create or update the
    # mapping. Read-only.
    #
    # Valid values:
    #
    # - `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
    #   connection that fronts a federated AWS data source.
    # - `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
    # - `DATABRICKS` - A Databricks third-party catalog.
    # - `SNOWFLAKE` - A Snowflake third-party catalog.
    member type_ : (AWS::Context::ConnectionType | ::String), "type", converter: AWS::Context::Converters::ConnectionType

    define_shape_methods
  end

  # A connection's lifecycle status. Valid values:
  #
  # - `CREATING` - Validation or provisioning is still in progress.
  # - `ACTIVE` - The data source is reachable and, for a third-party
  #   connection, AWS Glue has provisioned catalog synchronization and
  #   returned its crawler ARN. This does not mean a crawl has started or
  #   completed.
  # - `UPDATING` - The connection is being updated.
  # - `DELETING` - The connection is being deleted.
  # - `FAILED` - Validation or provisioning failed terminally.
  ::AWS::Core.define_aws_enum(::AWS::Context::ConnectionStatus, ConnectionStatus,
    {Creating, "CREATING", "Validation or provisioning is in progress."},
    {Active, "ACTIVE", "The data source is reachable and, for a third-party connection, Glue has\nprovisioned catalog synchronization. This does not mean a crawl has\nstarted or completed."},
    {Updating, "UPDATING", "The connection is being updated."},
    {Deleting, "DELETING", "The connection is being deleted."},
    {Failed, "FAILED", "Validation or provisioning failed terminally."},
  )

  # A summary of a connection, as returned by ListConnections. It includes
  # `name`, so you can find connections by name without calling
  # GetConnection for each one.
  class ConnectionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member id : ::String, "id", required: true

    # The ARN of the connection.
    member arn : ::String, "arn"

    # The name of the connection.
    member name : ::String, "name"

    # The kind of external data source.
    #
    # Valid values:
    #
    # - `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
    #   connection that fronts a federated AWS data source.
    # - `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
    # - `DATABRICKS` - A Databricks third-party catalog.
    # - `SNOWFLAKE` - A Snowflake third-party catalog.
    member type_ : (AWS::Context::ConnectionType | ::String), "type", converter: AWS::Context::Converters::ConnectionType

    # The status of the connection.
    #
    # Valid values:
    #
    # - `CREATING` - Validation or provisioning is in progress.
    # - `ACTIVE` - The data source is reachable and, for a third-party
    #   connection, AWS Glue has provisioned catalog synchronization. This
    #   does not mean a crawl has started or completed.
    # - `UPDATING` - The connection is being updated.
    # - `DELETING` - The connection is being deleted.
    # - `FAILED` - Validation or provisioning failed terminally.
    member status : (AWS::Context::ConnectionStatus | ::String), "status", converter: AWS::Context::Converters::ConnectionStatus

    # The date and time when the connection was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the connection was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The connection's data source: its type and location ARN, in the same
    # form as the `dataSource` that GetConnection returns.
    member data_source : AWS::Context::DataSourceReference, "dataSource"

    # The part of the data source that the connection ingests, in the same
    # form as the `scope` that GetConnection returns. Absent or empty if the
    # connection ingests the whole source.
    member scope : AWS::Context::DataSourceScope, "scope"

    define_shape_methods
  end

  # The kind of external data source a connection binds to. Valid values:
  #
  # - `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
  #   connection to a federated AWS data source such as Amazon Redshift or
  #   Amazon RDS.
  # - `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
  # - `DATABRICKS` - A Databricks third-party catalog, through an AWS Glue
  #   connection.
  # - `SNOWFLAKE` - A Snowflake third-party catalog, through an AWS Glue
  #   connection.
  ::AWS::Core.define_aws_enum(::AWS::Context::ConnectionType, ConnectionType,
    {GlueDataCatalog, "GLUE_DATA_CATALOG", "An AWS Glue Data Catalog, or a Glue Connection that fronts a federated\nfirst-party source."},
    {BedrockKnowledgeBase, "BEDROCK_KNOWLEDGE_BASE", "An Amazon Bedrock Knowledge Base."},
    {Databricks, "DATABRICKS", "A Databricks third-party catalog."},
    {Snowflake, "SNOWFLAKE", "A Snowflake third-party catalog."},
  )

  ::AWS::Core.define_aws_enum(::AWS::Context::ContextAgentTracesStatus, ContextAgentTracesStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class CreateAgentContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Client idempotency token. The AWS SDKs generate one when it is absent.
    # An identical request with the same token returns the existing agent
    # context. The same token with a different request returns
    # ValidationException. `trustedIdentitySources` with the same entries in
    # another order is the same request.
    member client_token : ::String, "clientToken"

    # Optional. The name of the agent context. If you omit it, the name is
    # `default`. You can change it later with UpdateAgentContext.
    member name : ::String, "name"

    # Optional human-readable description of the agent context. An empty
    # string is the same as none.
    member description : ::String, "description"

    # **Required.**
    # The connection mappings for this agent context, up to 20.
    # CreateAgentContext requires at least one: an empty list returns
    # `ValidationException`. Each entry binds a connection to one or more
    # ontologies, optionally scoped by a data filter, extraction depth, and
    # path segments. Each referenced connection must exist, be owned by your
    # account, and be `ACTIVE`. Order is significant. When several
    # connections reach the same AWS Glue Data Catalog table, AWS Context
    # tries the connection mapped first, with its own access, and then the
    # next.
    member connection_mappings : ::Array(AWS::Context::ConnectionMapping), "connectionMappings", required: true

    # The agent context's trace analysis settings. Optional. You can change
    # it with UpdateAgentContext.
    member trace_analysis_config : AWS::Context::TraceAnalysisConfig, "traceAnalysisConfig"

    # Optional workforce sign-in settings. A config with `signInUrl` turns
    # sign-in on (`status` defaults to ENABLED). `status` ENABLED without
    # `signInUrl` is a ValidationException. You can change it with
    # UpdateAgentContext.
    member workforce_sign_in_config : AWS::Context::WorkforceSignInConfig, "workforceSignInConfig"

    # Optional entity resolution settings. When the config or its `status`
    # is absent, `status` reads ENABLED. You can change it with
    # UpdateAgentContext.
    member entity_resolution_config : AWS::Context::EntityResolutionConfig, "entityResolutionConfig"

    # Optional identity sources to trust in addition to your account. At
    # most 100 unique entries, each with exactly one member. Order is not
    # significant. An empty list and an absent member are the same value:
    # only your account is trusted. You can change it with
    # UpdateAgentContext.
    member trusted_identity_sources : ::Array(AWS::Context::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::Context::TrustedIdentitySource::JSONArrayConverter

    # Tags to add to the agent context when you create it: up to 200 in the
    # request, of which at most 50 can be user tags. Keys can't start with
    # `aws:`. To add tags, you also need `context:TagResource` permission on
    # the new agent context. If you specify more than 50 user tags, the
    # request fails with `ServiceQuotaExceededException`, as on TagResource.
    # If an AWS Organizations tag policy refuses a tag, the request fails
    # with `ValidationException`.
    member tags : ::Hash(::String, ::String), "tags"

    # Curation policies to associate with the new agent context, as IDs or
    # ARNs, instead of the default curation policies. If you omit it or the
    # list is empty, AWS Context associates the default curation policies.
    # Each policy must be `ACTIVE` and owned by your account, and you need
    # `context:AssociateCurationPolicy` permission on each. AWS Context
    # checks both again on a `clientToken` retry. If a policy doesn't exist,
    # the request fails with `ResourceNotFoundException`. If one has been
    # deleted, it fails with `ConflictException`. Change the policies later
    # with AssociateCurationPolicy and DisassociateCurationPolicy.
    member curation_policy_ids : ::Array(::String), "curationPolicyIds"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # An agent context, as returned by CreateAgentContext, GetAgentContext,
  # and UpdateAgentContext.
  class CreateAgentContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's opaque ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the agent context, in the form
    # `arn::context:::agent-context/`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the agent context. If you didn't specify a name when you
    # created it, the name is `default`.
    member name : ::String, "name", required: true

    # **Required.**
    # The agent context's lifecycle status.
    #
    # Valid values:
    #
    # - `CREATING` - The agent context is being created.
    # - `ACTIVE` - The agent context is ready to use.
    # - `UPDATING` - The agent context is being updated.
    # - `DELETING` - The agent context is being deleted.
    # - `FAILED` - The agent context failed.
    member status : (AWS::Context::AgentContextStatus | ::String), "status", converter: AWS::Context::Converters::AgentContextStatus, required: true

    # **Required.**
    # The date and time when the agent context was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The agent context's encryption settings.
    member encryption_config : AWS::Context::EncryptionConfig, "encryptionConfig", required: true

    # A human-readable description, if one was set.
    member description : ::String, "description"

    # The agent context's connection mappings.
    member connection_mappings : ::Array(AWS::Context::ConnectionMapping), "connectionMappings"

    # The agent context's trace analysis settings.
    member trace_analysis_config : AWS::Context::TraceAnalysisConfig, "traceAnalysisConfig"

    # How your employees sign in to this agent context's MCP server through
    # your identity provider (workforce sign-in). `status` reads ENABLED
    # while a sign-in URL is stored, DISABLED otherwise.
    member workforce_sign_in_config : AWS::Context::WorkforceSignInConfig, "workforceSignInConfig"

    # The agent context's entity resolution settings. Populated on every
    # response path that returns the resource.
    member entity_resolution_config : AWS::Context::EntityResolutionConfig, "entityResolutionConfig"

    # The Model Context Protocol (MCP) server URL to give your employees
    # while workforce sign-in is `ENABLED`. The URL is the agent context's
    # MCP endpoint, with `workforceSignInConfig.signInUrl` as its
    # `login_hint` query parameter and the ID that AWS Context assigns to
    # that sign-in URL as its `tenantId` query parameter. Absent while
    # workforce sign-in is `DISABLED`.
    member mcp_server_url : ::String, "mcpServerUrl"

    # Identity sources this agent context trusts in addition to its owner's
    # account. Absent or empty: only the owner's account is trusted.
    member trusted_identity_sources : ::Array(AWS::Context::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::Context::TrustedIdentitySource::JSONArrayConverter

    define_shape_methods
  end

  # The members that CreateChangeSet takes.
  class CreateChangeSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. A retry with the same token returns the same
    # change set.
    member client_token : ::String, "clientToken"

    # Who can read the nodes that this change set writes. AWS Context
    # refuses it on a change set that only deletes. If you omit it, every
    # reader of the agent context can read a node that the change creates,
    # and every other node keeps its access control. If you specify it, it
    # replaces the access control of every node that the change set writes,
    # and an absent or empty `accessControlList` lets nobody read them.
    member access_control_config : AWS::Context::AccessControlConfig, "accessControlConfig"

    # **Required.**
    # The agent context to change, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The operations to write, each a `ChangeSetOperation`, from 1 to 1,000.
    # If the list is empty or names the same entity twice, the request fails
    # with `ValidationException`.
    member operations : ::Array(AWS::Context::ChangeSetOperation::Type), "operations", converter: AWS::Context::ChangeSetOperation::JSONArrayConverter, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", access_control_config="
      io << "[REDACTED]"
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", operations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response of CreateChangeSet.
  class CreateChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # PENDING (held for curator review) or PUBLISHED (applied). A replay
    # reports the change set's current one.
    member status : (AWS::Context::ChangeSetStatus | ::String), "status", converter: AWS::Context::Converters::ChangeSetStatus, required: true

    # **Required.**
    # The ID of the change set, which AWS Context assigns. The create is
    # idempotent on `clientToken`: a retry with the same token returns the
    # same change set. Treat this ID as opaque, and don't assume any
    # relationship to `clientToken`.
    member id : ::String, "id", required: true

    # See `AccessControl`. The service returns it on every response.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    define_shape_methods
  end

  class CreateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A client idempotency token. It is optional, so the AWS SDKs can
    # generate it automatically and reuse it on retries. A retry with an
    # identical request returns the original connection. A different request
    # returns `ValidationException`. `acknowledgements`, `tags` and, once
    # the connection is `ACTIVE`, `publish` are not compared with the
    # original request. A create refused for a missing acknowledgement
    # records no token.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the connection. Required. You can change it later with
    # UpdateConnection. Starts with a letter and contains 3–63 ASCII
    # letters, digits, and hyphens.
    member name : ::String, "name", required: true

    # **Required.**
    # The external data source that this connection binds to: its `type` and
    # `location.arn`. The ARN must be in your account, except for
    # `GLUE_DATA_CATALOG`, where it can name a catalog or an AWS Glue
    # connection in another account.
    #
    # - `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog ARN (`:catalog` or
    #   `:catalog/`), or the ARN of an existing AWS Glue connection
    #   (`:connection/`) for a federated AWS data source such as Amazon
    #   Redshift or Amazon RDS. The AWS Glue connection must be a unified
    #   connection (ConnectionSchemaVersion 2) in your partition and Region
    #   that you can read. You can't specify `scope` with an AWS Glue
    #   connection ARN. While AWS Glue is still validating the connection,
    #   the request fails with `ConflictException`. If its validation
    #   failed, the request fails with `AccessDeniedException`.
    # - `DATABRICKS` or `SNOWFLAKE` - The ARN of an existing AWS Glue
    #   connection whose AWS Glue ConnectionType matches `type`. AWS Context
    #   validates its Credential Broker settings, if present, and doesn't
    #   store them.
    member data_source : AWS::Context::DataSourceReference, "dataSource", required: true

    # Optional hierarchical subset of the data source to ingest. Absent
    # means the whole source. A DATABRICKS scope names at most one
    # `databricksCatalog`, and a SNOWFLAKE scope one `snowflakeDatabase`. A
    # GLUE_DATA_CATALOG scope can select by service with a `glueService`
    # segment (see `DataSourceScope`). An unknown service name, a repeated
    # or misplaced `glueService` segment, a later level of another service,
    # or `glueService` on another connection type returns
    # ValidationException.
    member scope : AWS::Context::DataSourceScope, "scope"

    # The access configuration for the data source, which names the AWS
    # Identity and Access Management (IAM) role for data access. Optional.
    #
    # For `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`, `iamRole` is the
    # IAM role that AWS Context assumes to read the source and the AWS Glue
    # connections in `glueConnectionMappings`. If you omit `accessConfig` or
    # set no variant, AWS Context reads them with your own credentials. This
    # applies whether the source is in your account or another account. For
    # a source in another account, AWS Context checks when it creates the
    # connection that `iamRole` can read the source, and the request fails
    # if it can't. A source in another account with no `iamRole` isn't
    # checked when the connection is created. An `accessConfig` with no
    # variant is stored as absent and is not returned on the connection.
    #
    # For `DATABRICKS` and `SNOWFLAKE`, AWS Glue reads the source with the
    # `ROLE_ARN` of the AWS Glue connection in `dataSource`, not with
    # `accessConfig`. For these types, `accessConfig` is reserved for other
    # roles.
    member access_config : AWS::Context::AccessConfig::Type, "accessConfig", converter: AWS::Context::AccessConfig

    # How often AWS Context re-syncs a `DATABRICKS` or `SNOWFLAKE` source.
    # If you omit it, the default is `DAILY`. Not accepted for
    # `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections. You can
    # change it with UpdateConnection.
    member sync_schedule : AWS::Context::SyncSchedule::Type, "syncSchedule", converter: AWS::Context::SyncSchedule

    # **Required.**
    # The ingestion configuration: the IAM role that a data producer (AWS
    # Glue Data Catalog or Amazon Bedrock knowledge base) assumes to push
    # data into this connection's agent contexts. It is separate from
    # `accessConfig`, which names the role that AWS Context assumes to read
    # the source. Required, because a connection can't ingest data without a
    # role that its data producer can assume. You must have `iam:PassRole`
    # permission to pass this role to the data producer, and the role must
    # be in your account.
    member ingestion_config : AWS::Context::IngestionConfig, "ingestionConfig", required: true

    # The AWS Glue connection to use for each `redshiftNamespace`, each
    # `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    # `scope`, keyed by `path`. Optional. You can specify 0–20 entries.
    # The following rules apply:
    #
    # - Once an entry names a level, every resource of that level in `scope`
    #   needs an entry. While an entry names `rdsInstance`, every selector
    #   that names an `rdsInstance` must also name its `rdsDatabase`.
    # - `redshiftNamespace` and `rdsInstance` entries require `dataSource`
    #   to be an AWS Glue Data Catalog ARN. `accessConfig.iamRole` is
    #   optional.
    # - `snowflakeDatabase` entries require `dataSource` to be an AWS Glue
    #   connection ARN.
    # - While any entry is present, `scope` cannot contain a selector that
    #   names only a catalog or a `glueService`, because such a selector
    #   covers every resource of the catalog or service. Otherwise, a
    #   selector with a `glueService` segment follows these rules as it
    #   would without that segment. An entry's `path` never names
    #   `glueService`.
    # - A selector that names only `glueService` `REDSHIFT` or `RDS`, with
    #   no namespace or instance, cannot be combined with any entry. Such a
    #   connection reads only the service's metadata, and you cannot query
    #   its data.
    member glue_connection_mappings : ::Array(AWS::Context::GlueConnectionMapping), "glueConnectionMappings"

    # Specifies whether to configure catalog synchronization and wait for it
    # to be provisioned during this call. If you omit it, the default is
    # `true`. For a `DATABRICKS` or `SNOWFLAKE` connection, `false`
    # validates only the AWS Glue connection. The connection is returned as
    # `CREATING` with `subStatus` `GLUE_CONNECTION_VALIDATED`, and you
    # publish it later by calling UpdateConnection with `publish` set to
    # `true`. Ignored for `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`
    # connections, which have no sync job.
    member publish : ::Bool, "publish"

    # The conditions that you acknowledge AWS Context can't honor. Specify
    # `CUSTOMER_MANAGED_KEY` when the knowledge base is encrypted with an
    # AWS KMS customer managed key and you accept that AWS Context stores
    # the ingested data under AWS owned keys. If you omit it, creating a
    # connection to such a knowledge base fails with `ValidationException`.
    # An unknown or repeated value also fails with `ValidationException`.
    member acknowledgements : ::Array(::String), "acknowledgements"

    # Tags to add to the connection when you create it: up to 200 in the
    # request, of which at most 50 can be user tags. Keys can't start with
    # `aws:`. To add tags, you also need `context:TagResource` permission on
    # the new connection. If you specify more than 50 user tags, the request
    # fails with `ServiceQuotaExceededException`, as on TagResource. If an
    # AWS Organizations tag policy refuses a tag, the request fails with
    # `ValidationException`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # A connection, as returned by CreateConnection, GetConnection, and
  # UpdateConnection. `id`, `arn`, `name`, `dataSource`, `status`,
  # `createdAt`, and `updatedAt` are always present. Every other member is
  # optional.
  class CreateConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the connection.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the connection. You set it when you create the connection
    # and can change it with UpdateConnection. Uses the same constraints as
    # an agent context name. Always present.
    member name : ::String, "name", required: true

    # **Required.**
    # The typed reference to the external data source that this connection
    # binds to. Its `type`, the authoritative kind of data source, is in
    # `dataSource.type`.
    member data_source : AWS::Context::DataSourceReference, "dataSource", required: true

    # **Required.**
    # The connection's status. Valid values:
    #
    # - `CREATING` - Validation or provisioning is still in progress.
    # - `ACTIVE` - The data source is reachable and, for a `DATABRICKS` or
    #   `SNOWFLAKE` connection, AWS Glue has provisioned catalog
    #   synchronization and returned its crawler ARN. This doesn't mean that
    #   a crawl has started or completed.
    # - `UPDATING` - The connection is being updated.
    # - `DELETING` - The connection is being deleted.
    # - `FAILED` - Validation or provisioning failed, and the connection
    #   can't recover.
    member status : (AWS::Context::ConnectionStatus | ::String), "status", converter: AWS::Context::Converters::ConnectionStatus, required: true

    # **Required.**
    # The date and time when the connection was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The hierarchical subset of the data source this connection ingests.
    member scope : AWS::Context::DataSourceScope, "scope"

    # Per-connection access configuration: the IAM role used for data
    # access.
    member access_config : AWS::Context::AccessConfig::Type, "accessConfig", converter: AWS::Context::AccessConfig

    # The effective sync schedule. Present for `DATABRICKS` and `SNOWFLAKE`
    # connections (`DAILY` if you didn't specify one). Absent for
    # `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections, which
    # are event-driven.
    member sync_schedule : AWS::Context::SyncSchedule::Type, "syncSchedule", converter: AWS::Context::SyncSchedule

    # The connection's ingestion configuration (the IAM role a data producer
    # assumes to push into this connection). Absent when no ingestion role
    # is configured.
    member ingestion_config : AWS::Context::IngestionConfig, "ingestionConfig"

    # The AWS Glue connection for each `redshiftNamespace`, each
    # `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    # `scope`. Absent when none is configured.
    member glue_connection_mappings : ::Array(AWS::Context::GlueConnectionMapping), "glueConnectionMappings"

    # The reason the connection is FAILED. Absent in every other status.
    member failure : AWS::Context::ConnectionFailure, "failure"

    # The last milestone a third-party connection's lifecycle reached.
    # Present in two statuses: CREATING, where it shows the resources
    # provisioned so far, and DELETING, where it shows the resources removed
    # so far. Absent in every other status and while nothing has been done
    # yet in the current direction. CREATING at GLUE_CONNECTION_VALIDATED on
    # a connection created with `publish: false` means it is waiting for
    # UpdateConnection `publish: true`.
    member sub_status : (AWS::Context::ResourceSubStatus | ::String), "subStatus", converter: AWS::Context::Converters::ResourceSubStatus

    define_shape_methods
  end

  class CreateCurationPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. A retry with the same token and the same
    # parameters returns the curation policy that the first request created.
    # If you don't specify one, the AWS SDKs generate one.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the curation policy. 3 to 63 characters: it must start
    # with a letter and can contain only ASCII letters, digits, and hyphens.
    member name : ::String, "name", required: true

    # A description of the curation policy. Up to 1,024 characters, with no
    # control characters.
    member description : ::String, "description"

    # **Required.**
    # The policy's rules, as a Cedar policy document.
    member policy_document : ::String, "policyDocument", required: true

    # The number of seconds that a curation proposal held for review under
    # this policy can wait for a decision before it is rejected
    # automatically. Valid range: 86,400 (1 day) to 15,552,000 (180 days).
    # If you omit it, proposals held under this policy are never rejected
    # automatically.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    # Tags to add to the curation policy when you create it: up to 200 in
    # the request, of which at most 50 can be user tags. Keys can't start
    # with `aws:`. To add tags, you also need `context:TagResource`
    # permission on the new curation policy. If you specify more than 50
    # user tags, the request fails with `ServiceQuotaExceededException`, as
    # on TagResource. If an AWS Organizations tag policy refuses a tag, the
    # request fails with `ValidationException`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCurationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy. Requests take it as `curationPolicyId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the curation policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the curation policy.
    member name : ::String, "name", required: true

    # **Required.**
    # An opaque revision token for the working copy. Pass it as `revisionId`
    # on `UpdateCurationPolicy`. The update applies only if the token still
    # matches the current working copy.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The date and time when the curation policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The policy's rules, as a Cedar policy document: the rule the engine
    # evaluates. Always present on the resource.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The policy's status.
    #
    # Valid values:
    #
    # - `DRAFT` - The policy has never been published, so no agent context
    #   enforces it.
    # - `ACTIVE` - The policy has a published version, which the agent
    #   contexts associated with it enforce.
    # - `DELETED` - The policy is deleted. Nothing enforces it, and only
    #   GetCurationPolicy still returns it.
    member status : (AWS::Context::CurationPolicyStatus | ::String), "status", converter: AWS::Context::Converters::CurationPolicyStatus, required: true

    # Newest published version. Absent until the policy's first version is
    # created (a DRAFT that has never been published has no version).
    member last_published_version : ::String, "lastPublishedVersion"

    # The number of seconds that a proposal held for review under this
    # policy can wait for a decision before AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    # 15,552,000 seconds (180 days). Absent if proposals held under this
    # policy are never rejected automatically.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    # The description of the curation policy.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateCurationPolicyVersionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token that makes a retry safe. A retry with the same token and the
    # same parameters returns the current policy instead of creating another
    # version. A token used with different parameters is a
    # ValidationException, checked first, and a retry with the same
    # parameters after the policy was deleted is a ConflictException.
    # Required at run time. The AWS SDKs generate one.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the curation policy to publish a new version of.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    # **Required.**
    # The `revisionId` of the working copy to publish, as last read. A
    # working copy whose revision has since advanced is a ConflictException.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCurationPolicyVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy. Requests take it as `curationPolicyId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the curation policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the curation policy.
    member name : ::String, "name", required: true

    # **Required.**
    # An opaque revision token for the working copy. Pass it as `revisionId`
    # on `UpdateCurationPolicy`. The update applies only if the token still
    # matches the current working copy.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The date and time when the curation policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The policy's rules, as a Cedar policy document: the rule the engine
    # evaluates. Always present on the resource.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The policy's status.
    #
    # Valid values:
    #
    # - `DRAFT` - The policy has never been published, so no agent context
    #   enforces it.
    # - `ACTIVE` - The policy has a published version, which the agent
    #   contexts associated with it enforce.
    # - `DELETED` - The policy is deleted. Nothing enforces it, and only
    #   GetCurationPolicy still returns it.
    member status : (AWS::Context::CurationPolicyStatus | ::String), "status", converter: AWS::Context::Converters::CurationPolicyStatus, required: true

    # Newest published version. Absent until the policy's first version is
    # created (a DRAFT that has never been published has no version).
    member last_published_version : ::String, "lastPublishedVersion"

    # The number of seconds that a proposal held for review under this
    # policy can wait for a decision before AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    # 15,552,000 seconds (180 days). Absent if proposals held under this
    # policy are never rejected automatically.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    # The description of the curation policy.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateOntologyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Client idempotency token. A reused token with an identical request
    # returns the existing ontology with no second write. A reused token
    # with a different request (any member differs, for example `name`,
    # `description`, `sourceFormat`, or `source`) is a ValidationException
    # naming `clientToken`, never a ConflictException. The AWS SDKs generate
    # the token automatically. A request that arrives without a token is a
    # ValidationException.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Friendly display name for the ontology (for example, "Sales Org"). AWS
    # Context assigns the ontology its opaque ID. This name is a non-unique
    # label. You can rename the ontology in the AWS Context console.
    member name : ::String, "name", required: true

    # Optional description of the ontology. Part of the idempotency
    # comparison on a replay.
    member description : ::String, "description"

    # **Required.**
    # The format of `source`. The only supported value is `TURTLE`.
    member source_format : (AWS::Context::OntologySourceFormat | ::String), "sourceFormat", converter: AWS::Context::Converters::OntologySourceFormat, required: true

    # **Required.**
    # An OWL ontology to derive the template from, in `sourceFormat`.
    member source : ::String, "source", required: true

    # Tags to add to the ontology when you create it: up to 200 in the
    # request, of which at most 50 can be user tags. Keys can't start with
    # `aws:`. To add tags, you also need `context:TagResource` permission on
    # the new ontology. If you specify more than 50 user tags, the request
    # fails with `ServiceQuotaExceededException`, as on TagResource. If an
    # AWS Organizations tag policy refuses a tag, the request fails with
    # `ValidationException`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", source_format="
      @source_format.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The created ontology's identity, and any derivation warnings.
  # GetOntology returns the version's details, and ListOntologies
  # (`OntologySummary`) returns its node and edge type counts.
  class CreateOntologyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the ontology, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the created ontology.
    member arn : ::String, "arn", required: true

    # **Required.**
    # When the ontology last changed. On create, the creation time. On a
    # replay, the current value.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The display name as stored. On a replay, the current one.
    member name : ::String, "name"

    # The description as stored. Absent when there is none. On a replay, the
    # current one.
    member description : ::String, "description"

    # The initial version that CreateOntology created, in MAJOR.MINOR.PATCH
    # form, for example `1.0.0`.
    member version : ::String, "version"

    # Non-fatal warnings from the derivation, such as `SYNTHESIZED_NODE_ID`
    # or a widened datatype. AWS Context also stores them on the version,
    # and GetOntology returns them in `validationIssues`. Absent or empty if
    # the derivation produced no warnings.
    member validation_issues : ::Array(AWS::Context::OntologyValidationIssue), "validationIssues"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", validation_issues="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A curation policy's status.
  ::AWS::Core.define_aws_enum(::AWS::Context::CurationPolicyStatus, CurationPolicyStatus,
    {Draft, "DRAFT", "The policy has never been published, so no agent context enforces it."},
    {Active, "ACTIVE", "The policy has a published version, which the agent contexts associated\nwith it enforce."},
    {Deleted, "DELETED", "The policy is deleted. Nothing enforces it, and only GetCurationPolicy\nstill returns it."},
  )

  # The statuses ListCurationPolicies can filter on. Deleted policies are
  # never listed.
  ::AWS::Core.define_aws_enum(::AWS::Context::CurationPolicyStatusFilter, CurationPolicyStatusFilter,
    {Draft, "DRAFT", "Policies that have never been published."},
    {Active, "ACTIVE", "Policies with a published version."},
  )

  # A summary of a curation policy, as returned by ListCurationPolicies. It
  # omits the full resource's `description` and `policyDocument`. Get those
  # with GetCurationPolicy.
  class CurationPolicySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy. Requests take it as `curationPolicyId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the curation policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the curation policy.
    member name : ::String, "name", required: true

    # **Required.**
    # An opaque revision token for the working copy. Pass it as `revisionId`
    # on `UpdateCurationPolicy`. The update applies only if the token still
    # matches the current working copy.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The date and time when the curation policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The policy's status.
    #
    # Valid values:
    #
    # - `DRAFT` - The policy has never been published, so no agent context
    #   enforces it.
    # - `ACTIVE` - The policy has a published version, which the agent
    #   contexts associated with it enforce.
    # - `DELETED` - The policy is deleted. Nothing enforces it, and only
    #   GetCurationPolicy still returns it.
    member status : (AWS::Context::CurationPolicyStatus | ::String), "status", converter: AWS::Context::Converters::CurationPolicyStatus, required: true

    # Newest published version. Absent until the policy's first version is
    # created (a DRAFT that has never been published has no version).
    member last_published_version : ::String, "lastPublishedVersion"

    # The number of seconds that a proposal held for review under this
    # policy can wait for a decision before AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    # 15,552,000 seconds (180 days). Absent if proposals held under this
    # policy are never rejected automatically.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    define_shape_methods
  end

  # The review status of a curation proposal. Valid values:
  #
  # - `PENDING_REVIEW` - Waiting for a curator's decision. This is the
  #   initial status, and the only status that AcceptCurationProposal and
  #   RejectCurationProposal act on.
  # - `APPROVED` - A curator accepted the proposal. Its change set is
  #   published or publishing.
  # - `REJECTED` - The proposal was closed without applying its change set.
  #   A curator rejected it, or AWS Context rejected it when the review
  #   window of a policy that held it passed with no decision
  #   (`statusReasonCode` `REQUEST_EXPIRED`). This status is final.
  # - `SUPERSEDED` - A newer proposal for the same document replaced this
  #   one. This status is final.
  # - `PUBLISHING` - The proposal was accepted, and AWS Context is
  #   publishing a change set that loads an ontology schema asynchronously.
  #   The status then changes to `APPROVED` or `FAILED`. A change set from
  #   an `IMPORT_ONTOLOGY` task publishes synchronously when accepted, so
  #   its proposal never has this status.
  # - `FAILED` - The proposal was accepted, but publishing its change set
  #   failed. This status is final. To apply the change, submit it again.
  # - `ARCHIVED` - The connection that produced the proposal was removed
  #   from the agent context, and `statusReason.code` is
  #   `CONNECTION_REMOVED`. AWS Context moves a proposal from
  #   `PENDING_REVIEW` to `ARCHIVED` without any curator action. This status
  #   is final.
  #
  # Accepting or rejecting a proposal that isn't `PENDING_REVIEW` fails with
  # `ConflictException`, unless it's a retry with the same `clientToken`.
  # AWS Context can add values to this set, so handle a status that you
  # don't recognize.
  ::AWS::Core.define_aws_enum(::AWS::Context::CurationProposalStatus, CurationProposalStatus,
    {PendingReview, "PENDING_REVIEW", "Waiting for a curator's decision. The only status Accept and Reject act\non."},
    {Approved, "APPROVED", "A curator accepted it; its ChangeSet is published or publishing."},
    {Rejected, "REJECTED", "Closed without applying its ChangeSet: a curator rejected it, or the\nservice did when a holding policy's review window passed with no decision\n(`statusReasonCode` REQUEST_EXPIRED)."},
    {Superseded, "SUPERSEDED", "A newer proposal for the same document replaced it."},
    {Failed, "FAILED", "Accepted, but publishing its ChangeSet failed; returns to APPROVED once\nthe publish succeeds."},
    {Publishing, "PUBLISHING", "Accepted and publishing asynchronously (an ontology-schema publish);\nadvances to APPROVED or FAILED."},
    {Archived, "ARCHIVED", "The connection that produced it was removed from the agent context;\n`statusReason.code` is CONNECTION_REMOVED."},
  )

  # A summary of a curation proposal, as returned by ListCurationProposals.
  class CurationProposalSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set this proposal reviews. UpdateChangeSet edits that
    # change set in place, so this ID never changes.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # An opaque revision token. Pass it back as `revisionId` when you accept
    # or reject the proposal.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The status of the curation proposal, such as `PENDING_REVIEW` while it
    # waits for a decision, `APPROVED` or `REJECTED` once it is decided, or
    # `ARCHIVED` when the connection that produced it was removed from the
    # agent context. New values can be added, so handle a status that you
    # don't recognize.
    #
    # Valid values:
    #
    # - `PENDING_REVIEW` - Waiting for a curator's decision. The only status
    #   Accept and Reject act on.
    # - `APPROVED` - A curator accepted it. Its change set is published or
    #   publishing.
    # - `REJECTED` - Closed without applying its change set: a curator
    #   rejected it, or the service did when a holding policy's review
    #   window passed with no decision (`statusReasonCode` REQUEST_EXPIRED).
    # - `SUPERSEDED` - A newer proposal for the same document replaced it.
    # - `FAILED` - The proposal was accepted, but publishing its change set
    #   failed. This status is final. To apply the change, submit it again.
    # - `PUBLISHING` - Accepted and publishing asynchronously (an
    #   ontology-schema publish). The status then changes to APPROVED or
    #   FAILED.
    # - `ARCHIVED` - The connection that produced it was removed from the
    #   agent context. `statusReason.code` is CONNECTION_REMOVED.
    member status : (AWS::Context::CurationProposalStatus | ::String), "status", converter: AWS::Context::Converters::CurationProposalStatus, required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The date and time when the curation proposal was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the curation proposal was last updated, such as
    # when its change set was edited or the proposal was decided. Equal to
    # `createdAt` until the first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The proposal's opaque instance ID. Requests take it as
    # `curationProposalId`.
    member id : ::String, "id", required: true

    # A one-line English title that AWS Context composes for the proposal,
    # at most 1,024 characters. For example, `Add 'orders' and 2 more
    # entities, and 20 relationships`, `Add 'orders → customers' and 2
    # more relationships`, or `Associate ontology 'my-ontology' version 2`.
    # The title names the lead node (the node that starts the most edges,
    # otherwise the first node) by its name, or by its ID if it has no name.
    # For an edge-only change, it names the lead relationship's two node
    # IDs. For an ontology load, it names the ontology ID and version. The
    # title is for display only. It is not translated and is not meant to be
    # parsed.
    #
    # For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    # contains only the verb and the counts, with no node, edge, type, or
    # ontology. The title is absent when the change set is unreadable or has
    # nothing to describe, such as a change set that records a connection's
    # removal. A node name or ID, ontology ID, or ontology version longer
    # than 128 characters is truncated to 128 characters, ending in `…`.
    member title : ::String, "title"

    # The activity that generated the change set (see `Activity`). This
    # member can be absent, so handle a proposal that has no activity. For
    # example, it's absent when the change set is unreadable, when AWS
    # Context wrote the change set to load an ontology's schema, when the
    # change set records a connection's removal, and when this API version
    # doesn't recognize the activity.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why the service decided the proposal, when it did: REQUEST_EXPIRED
    # when a holding policy's auto-reject window passed with no decision.
    # Absent when a curator decided it.
    #
    # Valid values:
    #
    # - `REQUEST_EXPIRED` - The auto-reject window of a policy that held the
    #   proposal passed with no decision, so the service rejected it.
    # - `CONNECTION_REMOVED` - The connection was removed from the agent
    #   context. AWS Context removes the data that only that connection
    #   produced, and archives the connection's pending proposals.
    member status_reason_code : (AWS::Context::StatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::StatusReasonCode

    # Who can read the authorizing change set's content. See
    # `AccessControl`. If the value is `ACL_RESTRICTED`,
    # `ListChangeSetOperations` on `changeSetId` returns the operations only
    # to an allowed end user. Any other caller gets `AccessDeniedException`,
    # and `GetChangeSet` returns only metadata, and the proposal's title has
    # no node names or edge endpoints. The service returns `accessControl`
    # on every proposal.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The date and time when the review window closes, which is when a
    # holding policy's `autoRejectAfterSeconds` elapses. If no curator has
    # decided the proposal by then, AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    # `PENDING_REVIEW` and a holding policy set a window. Absent on every
    # other status.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    # Absent otherwise.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    define_shape_methods
  end

  # The filters for a connection mapping. An asset matches if it matches any
  # filter in the list.
  class DataFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filters. An asset matches if it matches at least one filter in the
    # list. If the list is absent or empty, every asset matches.
    member filters : ::Array(AWS::Context::Filter), "filters"

    define_shape_methods
  end

  # Physical location of the data source, given by its `arn`.
  class DataSourceLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the data source. Its account segment must be your account
    # when you create the connection.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Typed reference to the external data source a connection binds to: its
  # `type` and its `location`.
  class DataSourceReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The kind of data source.
    #
    # Valid values:
    #
    # - `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
    #   connection that fronts a federated AWS data source.
    # - `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
    # - `DATABRICKS` - A Databricks third-party catalog.
    # - `SNOWFLAKE` - A Snowflake third-party catalog.
    member type_ : (AWS::Context::ConnectionType | ::String), "type", converter: AWS::Context::Converters::ConnectionType, required: true

    # **Required.**
    # Where the data source lives. For this scope, an AWS ARN only.
    member location : AWS::Context::DataSourceLocation, "location", required: true

    define_shape_methods
  end

  # The part of the data source that a connection ingests, as a list of
  # resource selectors. If you omit it or the list is empty, the connection
  # ingests the whole data source.
  #
  # For a `GLUE_DATA_CATALOG` connection, a selector can name the service
  # whose resources it selects with a `glueService` segment, placed directly
  # after the `glueCatalog` segment, or first if the selector names no
  # `glueCatalog`. For example, `[{glueCatalog: C}, {glueService:
  # SAGEMAKER_AI}]` selects every SageMaker AI resource in catalog `C`,
  # including resources created later, and `[{glueCatalog: C}, {glueService:
  # REDSHIFT}, {redshiftNamespace: N}]` selects only namespace `N`. A
  # selector without `glueService` keeps its usual meaning, and one scope
  # can combine selectors for different services. For the segment values,
  # see `PathSegment`.
  class DataSourceScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The selectors describing which parts of the data source are in scope.
    member selectors : ::Array(AWS::Context::ResourceSelector), "selectors"

    define_shape_methods
  end

  class DeleteAgentContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context to delete, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    define_shape_methods
  end

  class DeleteAgentContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connection to delete, by its ID (which starts with `conn-`) or its
    # ARN.
    member connection_id : ::String, "connectionId", required: true

    # Specifies what happens to the connectivity resources behind the
    # connection: the AWS Glue connection, whether AWS Context created it or
    # you specified an existing one. AWS Context keeps the AWS Glue
    # connections named in `glueConnectionMappings`. This member doesn't
    # affect agent context content. To remove the connection's content from
    # an agent context, remove the connection from the agent context with
    # UpdateAgentContext. AWS Context never changes your source data. If you
    # omit it, the default is `RETAIN`. It has no effect on
    # `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections.
    member deletion_mode : (AWS::Context::DeletionMode | ::String), "deletionMode", converter: AWS::Context::Converters::DeletionMode

    define_shape_methods
  end

  class DeleteConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteCurationPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy to delete.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    define_shape_methods
  end

  class DeleteCurationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteOntologyInductionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the ontology induction to
    # delete.
    member ontology_induction_id : ::String, "ontologyInductionId", required: true

    define_shape_methods
  end

  class DeleteOntologyInductionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteOntologyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ontology to delete, by its ID or ARN. ListOntologies and
    # GetOntology return its ARN.
    member ontology_id : ::String, "ontologyId", required: true

    define_shape_methods
  end

  class DeleteOntologyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The operation `delete` of a `ChangeSetOperation`.
  class DeleteOperation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The node or edge to remove.
    member entity : AWS::Context::Entity::Type, "entity", converter: AWS::Context::Entity, required: true

    # An edge delete requires `edgeType`, which with the two node IDs names
    # the edge. A node delete ignores `properties` on input, so a listed
    # delete can be sent back. A property value over the `Metadata` input
    # limit (a long list property of the deleted node) is refused before it
    # is ignored. `ListChangeSetOperations` returns the properties the
    # entity had when the change was made: a node's `nodeType` and
    # `nodeName`, an edge's `edgeType`.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity="
      @entity.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of the agent context.
    member resource_arn : ::String, "resourceArn", required: true

    # The revision that you last read. The delete succeeds only if it
    # matches the stored revision.
    member expected_revision_id : ::String, "expectedRevisionId"

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # What happens to the connectivity resources behind a connection when you
  # delete it. Agent context content and source data are never affected.
  ::AWS::Core.define_aws_enum(::AWS::Context::DeletionMode, DeletionMode,
    {Retain, "RETAIN", ""},
    {Delete, "DELETE", ""},
  )

  class DisassociateCurationPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context to unlink the policy from, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The ID of the curation policy to disassociate from the agent context.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    define_shape_methods
  end

  class DisassociateCurationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # A document's content type, as you declare it. `YAML` covers `.yaml` and
  # `.yml` files.
  ::AWS::Core.define_aws_enum(::AWS::Context::DocumentContentType, DocumentContentType,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
    {Markdown, "MARKDOWN", ""},
    {Sql, "SQL", ""},
    {Txt, "TXT", ""},
  )

  # Identifies an edge by its endpoint nodes (edges have no standalone ID).
  # The accompanying properties include the edgeType, so it is not repeated
  # here.
  class EdgeIdentifier
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the node where the edge starts.
    member from : ::String, "from", required: true

    # **Required.**
    # The ID of the node where the edge ends.
    member to : ::String, "to", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::EmitTrace, EmitTrace,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The encryption settings for the data that an agent context stores.
  class EncryptionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # How the agent context's stored data is encrypted. Always present on
    # the resource.
    #
    # Valid values:
    #
    # - `AWS_OWNED` - Encrypted with an AWS owned key.
    # - `CUSTOMER_MANAGED` - Encrypted with the AWS KMS customer managed key
    #   that `keyArn` specifies.
    member encryption_mode : (AWS::Context::EncryptionMode | ::String), "encryptionMode", converter: AWS::Context::Converters::EncryptionMode, required: true

    # The ARN of the AWS KMS customer managed key that encrypts the agent
    # context when `encryptionMode` is `CUSTOMER_MANAGED`. Absent for
    # `AWS_OWNED`.
    member key_arn : ::String, "keyArn"

    define_shape_methods
  end

  # How an agent context's stored data is encrypted.
  ::AWS::Core.define_aws_enum(::AWS::Context::EncryptionMode, EncryptionMode,
    {AwsOwned, "AWS_OWNED", "Encrypted with an AWS owned key."},
    {CustomerManaged, "CUSTOMER_MANAGED", "Encrypted with the customer managed KMS key given by `keyArn`."},
  )

  # The node or edge a change set operation acts on: exactly one of `nodeId`
  # or `edgeId`.
  module Entity
    module Readers
      define_variant_readers(
        {as_node_id, Variants::NodeId, ::String},
        {as_edge_id, Variants::EdgeId, AWS::Context::EdgeIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The ID of the node. For an ontology schema node, use its `iri:`
      # reference, which every write accepts.
      class NodeId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_node_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("nodeId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The edge, identified by the IDs of its start and end nodes. The edge
      # type is in `properties.edgeType`.
      class EdgeId
        getter value : AWS::Context::EdgeIdentifier

        def initialize(@value : AWS::Context::EdgeIdentifier)
        end

        include Readers
        override_variant_reader(as_edge_id, AWS::Context::EdgeIdentifier)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("edgeId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::NodeId | Variants::EdgeId | Unknown

    define_variant_factories(
      {node_id, NodeId, ::String},
      {edge_id, EdgeId, AWS::Context::EdgeIdentifier},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "nodeId" then Variants::NodeId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "edgeId" then Variants::EdgeId.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::EdgeIdentifier))
                 else               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Entity", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Entity", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Specifies whether AWS Context resolves duplicate entities in an agent
  # context after ingestion (offline entity resolution), which produces
  # merge suggestions in the curation queue. Also controls grounding the
  # resource's AWS Glue Data Catalog tables in its ontologies. Merged
  # member-wise on Update.
  class EntityResolutionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether entity resolution and AWS Glue Data Catalog
    # grounding run. A resource that has never set it reads ENABLED.
    # DISABLED stops new runs. A run already started finishes its current
    # step, and a grounding pass that spans several steps stops at the next
    # one.
    member status : (AWS::Context::EntityResolutionStatus | ::String), "status", converter: AWS::Context::Converters::EntityResolutionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::EntityResolutionStatus, EntityResolutionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Context::EntityType, EntityType,
    {Node, "NODE", ""},
    {Edge, "EDGE", ""},
  )

  class ExecuteSqlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context that owns the connection, by ID or full ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The connection to run against. Must be a GLUE_DATA_CATALOG connection
    # linked to the agent context. Its access configuration (`accessConfig`)
    # determines how AWS Context reads the tables.
    member connection_id : ::String, "connectionId", required: true

    # **Required.**
    # The query to run: a SQL statement and the AWS Glue tables that it
    # reads. For the SQL rules and limits, see `SqlQuery`.
    member query : AWS::Context::SqlDataQuery::Type, "query", converter: AWS::Context::SqlDataQuery, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_context_id="
      @agent_context_id.inspect(io)
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ExecuteSqlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One entry per result column, in result order. `rows[i].values[j]` is
    # the value of `columnMetadata[j]`.
    member column_metadata : ::Array(AWS::Context::SqlColumnMetadata), "columnMetadata", required: true

    # **Required.**
    # The result rows, in result order. Each row holds a positional list of
    # typed values, one per column.
    member rows : ::Array(AWS::Context::SqlRow), "rows", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " column_metadata="
      io << "[REDACTED]"
      io << ", rows="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A filter that selects documents in a connection mapping. All members are
  # optional, and a document must match every condition in the filter. When
  # a mapping has more than one filter, a document that matches any of them
  # is selected. `updatedAfter`, `includeTags`, and `excludeTags` apply to
  # all connection types. `createdAfter` applies only to
  # `BEDROCK_KNOWLEDGE_BASE` connections; for other connection types it
  # doesn't exclude any document. `fileType` and `maxDocumentSizeBytes`
  # apply only to `BEDROCK_KNOWLEDGE_BASE` connections, and specifying
  # either for another connection type fails with `ValidationException`. You
  # can't specify both `includeTags` and `excludeTags` in one filter.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The file type to match, for example PDF or DOCX. Applies only to
    # BEDROCK_KNOWLEDGE_BASE connections.
    member file_type : ::String, "fileType"

    # The tags to exclude: 1–25 strings, each 1–256 characters. Applies
    # to all connection types. You can't specify both `excludeTags` and
    # `includeTags` in one filter.
    member exclude_tags : ::Array(::String), "excludeTags"

    # The tags to include: 1–25 strings, each 1–256 characters. Applies
    # to all connection types. You can't specify both `includeTags` and
    # `excludeTags` in one filter.
    member include_tags : ::Array(::String), "includeTags"

    # Documents updated after this time match. Applies to all connection
    # types.
    member updated_after : ::Time, "updatedAfter", converter: AWS::JSON::EpochSecondsConverter

    # Documents created after this time match. Applies only to
    # `BEDROCK_KNOWLEDGE_BASE` connections. For other connection types, it
    # doesn't exclude any document.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::EpochSecondsConverter

    # The maximum document size, in bytes. Applies only to
    # BEDROCK_KNOWLEDGE_BASE connections. Documents larger than this are
    # filtered out. If you omit it, there is no size limit. Range: 1 to
    # 52,428,800 bytes (50 MiB).
    member max_document_size_bytes : ::Int64, "maxDocumentSizeBytes"

    define_shape_methods
  end

  # An attribute key and the value to compare it with.
  class FilterAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the attribute to compare. 1 to 128 characters, with no
    # whitespace or backtick characters.
    member key : ::String, "key", required: true

    # **Required.**
    # The value to compare the attribute with. Use `stringListValue` for an
    # `in` condition, and `stringValue`, `numberValue`, or `booleanValue`
    # for any other condition.
    member value : AWS::Context::FilterValue::Type, "value", converter: AWS::Context::FilterValue, required: true

    define_shape_methods
  end

  # The value a condition compares with: a list for `in`, a single value
  # otherwise.
  module FilterValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_number_value, Variants::NumberValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A string, 1 to 2,048 characters.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("stringValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A number. It must be finite.
      class NumberValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_number_value, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("numberValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A Boolean value.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("booleanValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A list of 1 to 50 strings, each 1 to 2,048 characters. Valid only for
      # an `in` condition.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("stringListValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::NumberValue | Variants::BooleanValue | Variants::StringListValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {number_value, NumberValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
      {string_list_value, StringListValue, ::Array(::String)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "stringValue"     then Variants::StringValue.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "numberValue"     then Variants::NumberValue.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "booleanValue"    then Variants::BooleanValue.new(::AWS::Core::CBOR.read_value(decoder, ::Bool))
                 when "stringListValue" then Variants::StringListValue.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::String)))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("FilterValue", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("FilterValue", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class GetAgentContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context to return, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    define_shape_methods
  end

  # An agent context, as returned by CreateAgentContext, GetAgentContext,
  # and UpdateAgentContext.
  class GetAgentContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's opaque ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the agent context, in the form
    # `arn::context:::agent-context/`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the agent context. If you didn't specify a name when you
    # created it, the name is `default`.
    member name : ::String, "name", required: true

    # **Required.**
    # The agent context's lifecycle status.
    #
    # Valid values:
    #
    # - `CREATING` - The agent context is being created.
    # - `ACTIVE` - The agent context is ready to use.
    # - `UPDATING` - The agent context is being updated.
    # - `DELETING` - The agent context is being deleted.
    # - `FAILED` - The agent context failed.
    member status : (AWS::Context::AgentContextStatus | ::String), "status", converter: AWS::Context::Converters::AgentContextStatus, required: true

    # **Required.**
    # The date and time when the agent context was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The agent context's encryption settings.
    member encryption_config : AWS::Context::EncryptionConfig, "encryptionConfig", required: true

    # A human-readable description, if one was set.
    member description : ::String, "description"

    # The agent context's connection mappings.
    member connection_mappings : ::Array(AWS::Context::ConnectionMapping), "connectionMappings"

    # The agent context's trace analysis settings.
    member trace_analysis_config : AWS::Context::TraceAnalysisConfig, "traceAnalysisConfig"

    # How your employees sign in to this agent context's MCP server through
    # your identity provider (workforce sign-in). `status` reads ENABLED
    # while a sign-in URL is stored, DISABLED otherwise.
    member workforce_sign_in_config : AWS::Context::WorkforceSignInConfig, "workforceSignInConfig"

    # The agent context's entity resolution settings. Populated on every
    # response path that returns the resource.
    member entity_resolution_config : AWS::Context::EntityResolutionConfig, "entityResolutionConfig"

    # The Model Context Protocol (MCP) server URL to give your employees
    # while workforce sign-in is `ENABLED`. The URL is the agent context's
    # MCP endpoint, with `workforceSignInConfig.signInUrl` as its
    # `login_hint` query parameter and the ID that AWS Context assigns to
    # that sign-in URL as its `tenantId` query parameter. Absent while
    # workforce sign-in is `DISABLED`.
    member mcp_server_url : ::String, "mcpServerUrl"

    # Identity sources this agent context trusts in addition to its owner's
    # account. Absent or empty: only the owner's account is trusted.
    member trusted_identity_sources : ::Array(AWS::Context::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::Context::TrustedIdentitySource::JSONArrayConverter

    define_shape_methods
  end

  class GetChangeSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set to fetch, by its opaque instance ID.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # The agent context that owns the change set, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    define_shape_methods
  end

  # The metadata of a change set, which is a proposed set of operations on
  # an agent context. To read its operations, call
  # `ListChangeSetOperations`.
  class GetChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The status of the change set. Valid values:
    #
    # - `DRAFT` - AWS Context is evaluating the change set against the agent
    #   context's curation policies.
    # - `PENDING` - Held for review as a curation proposal. While the change
    #   set is `PENDING`, you can remove operations from it with
    #   `UpdateChangeSet`.
    # - `AUTHORIZED` - The change set is approved, and AWS Context is
    #   applying it.
    # - `SUPPRESSED` - AWS Context won't apply the change set, because a
    #   curation policy denied it or its curation proposal was closed
    #   without approval.
    # - `PUBLISHED` - AWS Context applied the change set to the agent
    #   context.
    # - `FAILED` - AWS Context couldn't apply the change set.
    #
    # `SUPPRESSED` and `PUBLISHED` are final. A `FAILED` change set can
    # still change to `PUBLISHED` or `PENDING` if AWS Context retries
    # applying it. New values can be added, so handle a status that you
    # don't recognize.
    member status : (AWS::Context::ChangeSetStatus | ::String), "status", converter: AWS::Context::Converters::ChangeSetStatus, required: true

    # **Required.**
    # The date and time when the change set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the change set was last updated, such as when
    # its status changed or its operations were edited.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The change set's opaque instance ID. Requests take it as
    # `changeSetId`.
    member id : ::String, "id", required: true

    # See `AccessControl`. The service returns it on every item.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The activity that generated the change set. A change set that an
    # `IMPORT_ONTOLOGY` task writes carries `IMPORT_ONTOLOGY_TASK`, and one
    # that a `CreateChangeSet` call makes carries `DIRECT_MODIFICATION`. A
    # sync of a connected data source's own metadata, such as an AWS Glue
    # Data Catalog sync, carries `DATA_SOURCE_INGESTION`. To list the change
    # sets that carry a value, filter `ListChangeSets` on it.
    #
    # This member can be absent, so handle a change set that has no
    # activity. For example, it's absent on a change set that records a
    # connection's removal, on a change set that AWS Context wrote when it
    # loaded an ontology's schema, and on a change set whose activity this
    # API version doesn't recognize.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why AWS Context created or closed the change set, for example because
    # a connection was removed from the agent context. AWS Context keeps it
    # across later status changes, including a curator's decision. Absent
    # when AWS Context gave no reason.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    # **Required.**
    # The change set's latest version. Pass it to `UpdateChangeSet`. Each
    # version is immutable. The number increases by one on each edit and
    # each status change.
    member change_set_version : ::Int32, "changeSetVersion", required: true

    # The ARN of the connection that produced this change set. Absent for a
    # change that no connection produced, such as a direct `CreateChangeSet`
    # call, and for every `ACL_RESTRICTED` change set, because the
    # connection would identify the source of the restricted content.
    member connection_arn : ::String, "connectionArn"

    define_shape_methods
  end

  class GetConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connection to return, by its ID (which starts with `conn-`) or its
    # ARN.
    member connection_id : ::String, "connectionId", required: true

    define_shape_methods
  end

  # A connection, as returned by CreateConnection, GetConnection, and
  # UpdateConnection. `id`, `arn`, `name`, `dataSource`, `status`,
  # `createdAt`, and `updatedAt` are always present. Every other member is
  # optional.
  class GetConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the connection.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the connection. You set it when you create the connection
    # and can change it with UpdateConnection. Uses the same constraints as
    # an agent context name. Always present.
    member name : ::String, "name", required: true

    # **Required.**
    # The typed reference to the external data source that this connection
    # binds to. Its `type`, the authoritative kind of data source, is in
    # `dataSource.type`.
    member data_source : AWS::Context::DataSourceReference, "dataSource", required: true

    # **Required.**
    # The connection's status. Valid values:
    #
    # - `CREATING` - Validation or provisioning is still in progress.
    # - `ACTIVE` - The data source is reachable and, for a `DATABRICKS` or
    #   `SNOWFLAKE` connection, AWS Glue has provisioned catalog
    #   synchronization and returned its crawler ARN. This doesn't mean that
    #   a crawl has started or completed.
    # - `UPDATING` - The connection is being updated.
    # - `DELETING` - The connection is being deleted.
    # - `FAILED` - Validation or provisioning failed, and the connection
    #   can't recover.
    member status : (AWS::Context::ConnectionStatus | ::String), "status", converter: AWS::Context::Converters::ConnectionStatus, required: true

    # **Required.**
    # The date and time when the connection was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The hierarchical subset of the data source this connection ingests.
    member scope : AWS::Context::DataSourceScope, "scope"

    # Per-connection access configuration: the IAM role used for data
    # access.
    member access_config : AWS::Context::AccessConfig::Type, "accessConfig", converter: AWS::Context::AccessConfig

    # The effective sync schedule. Present for `DATABRICKS` and `SNOWFLAKE`
    # connections (`DAILY` if you didn't specify one). Absent for
    # `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections, which
    # are event-driven.
    member sync_schedule : AWS::Context::SyncSchedule::Type, "syncSchedule", converter: AWS::Context::SyncSchedule

    # The connection's ingestion configuration (the IAM role a data producer
    # assumes to push into this connection). Absent when no ingestion role
    # is configured.
    member ingestion_config : AWS::Context::IngestionConfig, "ingestionConfig"

    # The AWS Glue connection for each `redshiftNamespace`, each
    # `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    # `scope`. Absent when none is configured.
    member glue_connection_mappings : ::Array(AWS::Context::GlueConnectionMapping), "glueConnectionMappings"

    # The reason the connection is FAILED. Absent in every other status.
    member failure : AWS::Context::ConnectionFailure, "failure"

    # The last milestone a third-party connection's lifecycle reached.
    # Present in two statuses: CREATING, where it shows the resources
    # provisioned so far, and DELETING, where it shows the resources removed
    # so far. Absent in every other status and while nothing has been done
    # yet in the current direction. CREATING at GLUE_CONNECTION_VALIDATED on
    # a connection created with `publish: false` means it is waiting for
    # UpdateConnection `publish: true`.
    member sub_status : (AWS::Context::ResourceSubStatus | ::String), "subStatus", converter: AWS::Context::Converters::ResourceSubStatus

    define_shape_methods
  end

  class GetCurationPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy to return.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    # The version to return: `DRAFT` for the working copy, or a published
    # version number. If you omit it, AWS Context returns the working copy.
    member version : ::String, "version"

    define_shape_methods
  end

  class GetCurationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy. Requests take it as `curationPolicyId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the curation policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the curation policy.
    member name : ::String, "name", required: true

    # **Required.**
    # An opaque revision token for the working copy. Pass it as `revisionId`
    # on `UpdateCurationPolicy`. The update applies only if the token still
    # matches the current working copy.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The date and time when the curation policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The policy's rules, as a Cedar policy document: the rule the engine
    # evaluates. Always present on the resource.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The policy's status.
    #
    # Valid values:
    #
    # - `DRAFT` - The policy has never been published, so no agent context
    #   enforces it.
    # - `ACTIVE` - The policy has a published version, which the agent
    #   contexts associated with it enforce.
    # - `DELETED` - The policy is deleted. Nothing enforces it, and only
    #   GetCurationPolicy still returns it.
    member status : (AWS::Context::CurationPolicyStatus | ::String), "status", converter: AWS::Context::Converters::CurationPolicyStatus, required: true

    # Newest published version. Absent until the policy's first version is
    # created (a DRAFT that has never been published has no version).
    member last_published_version : ::String, "lastPublishedVersion"

    # The number of seconds that a proposal held for review under this
    # policy can wait for a decision before AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    # 15,552,000 seconds (180 days). Absent if proposals held under this
    # policy are never rejected automatically.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    # The description of the curation policy.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetCurationProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context that the proposal belongs to, by its ID or ARN. If
    # the proposal belongs to another agent context, the request fails with
    # `ResourceNotFoundException`.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The proposal to fetch, by its opaque instance ID.
    member curation_proposal_id : ::String, "curationProposalId", required: true

    define_shape_methods
  end

  # A curation proposal, with the provenance of its change set.
  class GetCurationProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set this proposal reviews. UpdateChangeSet edits that
    # change set in place, so this ID never changes.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # An opaque revision token. Pass it back as `revisionId` when you accept
    # or reject the proposal.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The status of the curation proposal, such as `PENDING_REVIEW` while it
    # waits for a decision, `APPROVED` or `REJECTED` once it is decided, or
    # `ARCHIVED` when the connection that produced it was removed from the
    # agent context. New values can be added, so handle a status that you
    # don't recognize.
    #
    # Valid values:
    #
    # - `PENDING_REVIEW` - Waiting for a curator's decision. The only status
    #   Accept and Reject act on.
    # - `APPROVED` - A curator accepted it. Its change set is published or
    #   publishing.
    # - `REJECTED` - Closed without applying its change set: a curator
    #   rejected it, or the service did when a holding policy's review
    #   window passed with no decision (`statusReasonCode` REQUEST_EXPIRED).
    # - `SUPERSEDED` - A newer proposal for the same document replaced it.
    # - `FAILED` - The proposal was accepted, but publishing its change set
    #   failed. This status is final. To apply the change, submit it again.
    # - `PUBLISHING` - Accepted and publishing asynchronously (an
    #   ontology-schema publish). The status then changes to APPROVED or
    #   FAILED.
    # - `ARCHIVED` - The connection that produced it was removed from the
    #   agent context. `statusReason.code` is CONNECTION_REMOVED.
    member status : (AWS::Context::CurationProposalStatus | ::String), "status", converter: AWS::Context::Converters::CurationProposalStatus, required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The date and time when the curation proposal was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the curation proposal was last updated, such as
    # when its change set was edited or the proposal was decided. Equal to
    # `createdAt` until the first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The proposal's opaque instance ID. Requests take it as
    # `curationProposalId`.
    member id : ::String, "id", required: true

    # A one-line English title that AWS Context composes for the proposal,
    # at most 1,024 characters. For example, `Add 'orders' and 2 more
    # entities, and 20 relationships`, `Add 'orders → customers' and 2
    # more relationships`, or `Associate ontology 'my-ontology' version 2`.
    # The title names the lead node (the node that starts the most edges,
    # otherwise the first node) by its name, or by its ID if it has no name.
    # For an edge-only change, it names the lead relationship's two node
    # IDs. For an ontology load, it names the ontology ID and version. The
    # title is for display only. It is not translated and is not meant to be
    # parsed.
    #
    # For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    # contains only the verb and the counts, with no node, edge, type, or
    # ontology. The title is absent when the change set is unreadable or has
    # nothing to describe, such as a change set that records a connection's
    # removal. A node name or ID, ontology ID, or ontology version longer
    # than 128 characters is truncated to 128 characters, ending in `…`.
    member title : ::String, "title"

    # The activity that generated the change set (see `Activity`). This
    # member can be absent, so handle a proposal that has no activity. For
    # example, it's absent when the change set is unreadable, when AWS
    # Context wrote the change set to load an ontology's schema, when the
    # change set records a connection's removal, and when this API version
    # doesn't recognize the activity.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why the service decided the proposal, when it did: REQUEST_EXPIRED
    # when a holding policy's auto-reject window passed with no decision.
    # Absent when a curator decided it.
    #
    # Valid values:
    #
    # - `REQUEST_EXPIRED` - The auto-reject window of a policy that held the
    #   proposal passed with no decision, so the service rejected it.
    # - `CONNECTION_REMOVED` - The connection was removed from the agent
    #   context. AWS Context removes the data that only that connection
    #   produced, and archives the connection's pending proposals.
    member status_reason_code : (AWS::Context::StatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::StatusReasonCode

    # Who can read the authorizing change set's content. See
    # `AccessControl`. If the value is `ACL_RESTRICTED`,
    # `ListChangeSetOperations` on `changeSetId` returns the operations only
    # to an allowed end user. Any other caller gets `AccessDeniedException`,
    # and `GetChangeSet` returns only metadata, and the proposal's title has
    # no node names or edge endpoints. The service returns `accessControl`
    # on every proposal.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The date and time when the review window closes, which is when a
    # holding policy's `autoRejectAfterSeconds` elapses. If no curator has
    # decided the proposal by then, AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    # `PENDING_REVIEW` and a holding policy set a window. Absent on every
    # other status.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    # Absent otherwise.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    # The policies that routed this change set to review (the
    # `HOLD_FOR_REVIEW` entries in the change set's evaluation). Absent if
    # none held it.
    member triggering_policies : ::Array(AWS::Context::TriggeringPolicy), "triggeringPolicies"

    define_shape_methods
  end

  class GetOntologyInductionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the ontology induction to
    # return.
    member ontology_induction_id : ::String, "ontologyInductionId", required: true

    define_shape_methods
  end

  class GetOntologyInductionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the induction, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ontology induction.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the ontology induction: `INDUCING` while it runs, then
    # `DRAFT` once it has created a draft ontology, or `FAILED`. An
    # induction that CancelOntologyInduction stops is `CANCELLED`. `DRAFT`,
    # `FAILED`, and `CANCELLED` are final.
    member status : (AWS::Context::OntologyInductionStatus | ::String), "status", converter: AWS::Context::Converters::OntologyInductionStatus, required: true

    # **Required.**
    # The date and time when the ontology induction was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the ontology induction was last updated. Set
    # when the induction is created, and updated on every change, such as a
    # change of status.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Why the induction is FAILED. Absent in every other status.
    member failure : AWS::Context::OntologyInductionFailure, "failure"

    # The name the induction's ontology gets, as StartOntologyInduction took
    # it (`ontologyName`). Once the ontology exists, its current name is
    # GetOntology's.
    member ontology_name : ::String, "ontologyName"

    # The description the induction's ontology gets (`ontologyDescription`).
    # Absent when there is none.
    member ontology_description : ::String, "ontologyDescription"

    # The ontology the induction created. Present exactly when the status is
    # DRAFT: the ontology is created as DRAFT, in the same step that makes
    # the induction DRAFT. Absent while INDUCING, and on a FAILED or
    # CANCELLED induction, which never has an ontology. Returned even after
    # the ontology is deleted.
    member ontology_id : ::String, "ontologyId"

    # The ARN of `ontologyId`. Present when it is.
    member ontology_arn : ::String, "ontologyArn"

    # The seed ontology the induction started from. Absent when started
    # without a seed. Returned in every status.
    member seed_ontology_id : ::String, "seedOntologyId"

    # The prompt that the induction was started with. Absent if the
    # induction was started without a prompt.
    member prompt : ::String, "prompt"

    # What the induction was started from, without the document content.
    member input_config : AWS::Context::OntologyInductionInputConfigSummary::Type, "inputConfig", converter: AWS::Context::OntologyInductionInputConfigSummary

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", failure="
      io << "[REDACTED]"
      io << ", ontology_name="
      @ontology_name.inspect(io)
      io << ", ontology_description="
      @ontology_description.inspect(io)
      io << ", ontology_id="
      @ontology_id.inspect(io)
      io << ", ontology_arn="
      @ontology_arn.inspect(io)
      io << ", seed_ontology_id="
      @seed_ontology_id.inspect(io)
      io << ", prompt="
      io << "[REDACTED]"
      io << ", input_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies the ontology to return and, optionally, the version.
  class GetOntologyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ontology to return, by its ID or ARN (see `OntologyIdentifier`).
    member ontology_id : ::String, "ontologyId", required: true

    # The version to return, in MAJOR.MINOR.PATCH form, for example `1.0.0`.
    # If you omit it, GetOntology returns the current default version.
    member version : ::String, "version"

    # Return the version's source document in `source`, in this format, in
    # place of the template. The response then has no `template`. The format
    # must be the version's `sourceFormat`. On a `DRAFT` ontology,
    # GetOntology returns the draft, with or without `version` (its only
    # version is 1.0.0). If the ontology is AWS managed, whose source is
    # never returned, or the version has no source document, the request
    # fails with `ValidationException`. If you omit it, the response has the
    # template and no source.
    member source_format : (AWS::Context::OntologySourceFormat | ::String), "sourceFormat", converter: AWS::Context::Converters::OntologySourceFormat

    define_shape_methods
  end

  # The resolved ontology version's metadata and template, and the
  # ontology's status. With `sourceFormat`, the response carries no
  # template, and `source` carries the version's source document, or the
  # draft on a DRAFT, with or without `version`. A DRAFT also returns
  # `revisionId`, and the draft's warnings in `validationIssues`.
  class GetOntologyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the ontology. It has no account for an AWS managed
    # ontology, and includes the account for a customer-owned one. Use it to
    # address the same ontology again.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the ontology, in MAJOR.MINOR.PATCH form, for example
    # `1.0.0`.
    member version : ::String, "version", required: true

    # **Required.**
    # The ID of the ontology, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The ontology's status. PUBLISHED for every ontology CreateOntology
    # made. Check it before using the template: a DRAFT ontology stays a
    # draft until you publish it in the AWS Context console, and until then
    # its template is the empty template of version 1.0.0 and GetOntology
    # returns the draft.
    member status : (AWS::Context::OntologyStatus | ::String), "status", converter: AWS::Context::Converters::OntologyStatus, required: true

    # **Required.**
    # When the ontology itself last changed. Equal to the ontology's
    # creation time until the first update. The top-level `createdAt` (from
    # the version fields) is the returned version's creation time, not the
    # ontology's.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The serialized template JSON for this version (see OntologyTemplate).
    member template : ::String, "template"

    # When this version was created. Absent when the stored version carries
    # no creation time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Publish time of the DEFAULT version. Absent for non-default versions,
    # and while the ontology is DRAFT: a DRAFT ontology stays a draft until
    # you publish it in the AWS Context console.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ontology's current display name. The same for every version.
    # Absent for an AWS managed ontology, which has no name, and for a
    # customer-owned ontology that was created without a name and hasn't
    # been named since.
    member name : ::String, "name"

    # The ontology's description. The same for every version. Absent when
    # the ontology has none.
    member description : ::String, "description"

    # Identifies the derivation rules that produced this template. Node ID
    # formulas don't change after a version is published.
    member derivation_version : ::String, "derivationVersion"

    # The induction that made the ontology. Absent for an ontology
    # CreateOntology made.
    member ontology_induction_id : ::String, "ontologyInductionId"

    # The source document of the returned version, or the draft of a `DRAFT`
    # ontology, with or without `version`. Set only when the request set
    # `sourceFormat`. Absent otherwise.
    member source : ::String, "source"

    # The format of the version's source document. On a `DRAFT`, `TURTLE`,
    # the format of the draft. Set whether or not the request asked for
    # `source`, and a `source` in the response is in this format. On an AWS
    # managed ontology, it names the format that its template was derived
    # from, but its source is never returned (see `sourceFormat` on the
    # request).
    member source_format : (AWS::Context::OntologySourceFormat | ::String), "sourceFormat", converter: AWS::Context::Converters::OntologySourceFormat

    # The revision of the draft. Set only for a DRAFT ontology.
    member revision_id : ::String, "revisionId"

    # Non-fatal warnings raised while deriving the returned version. On a
    # DRAFT, the warnings from deriving the draft.
    member validation_issues : ::Array(AWS::Context::OntologyValidationIssue), "validationIssues"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", template="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", published_at="
      @published_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", derivation_version="
      @derivation_version.inspect(io)
      io << ", ontology_induction_id="
      @ontology_induction_id.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", source_format="
      @source_format.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", validation_issues="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of the agent context.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of the agent context.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The resource-based policy document.
    member policy : ::String, "policy", required: true

    # **Required.**
    # Current revision. Pass it to PutResourcePolicy or DeleteResourcePolicy
    # as `expectedRevisionId`.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  class GetTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context, as an ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The ID of the task to return.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class GetTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The type of the task. It is set by the `inputConfiguration` member
    # that the task was started with: `IMPORT_DATA_DICTIONARY`,
    # `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    member type_ : (AWS::Context::TaskType | ::String), "type", converter: AWS::Context::Converters::TaskType, required: true

    # **Required.**
    # The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    # and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    # is `CANCELLING` until it stops.
    member status : (AWS::Context::TaskStatus | ::String), "status", converter: AWS::Context::Converters::TaskStatus, required: true

    # **Required.**
    # The date and time when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the task was last updated, such as when its
    # status changed. Equal to `createdAt` until the task first changes.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A summary of the input that the task was started with. Each document
    # is returned as its name, size, and content type, not its content, and
    # each ontology is returned as its ARN and, if set, its version.
    member input_configuration : AWS::Context::TaskInputConfigurationSummary::Type, "inputConfiguration", converter: AWS::Context::TaskInputConfigurationSummary, required: true

    # The description of the task, as given to StartTask.
    member description : ::String, "description"

    # The code for why the task failed. Present only when `status` is
    # `FAILED`.
    #
    # Valid values:
    #
    # - `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #   available, while the task ran.
    # - `ONTOLOGY_INVALID` - An ontology is missing, has no loadable source,
    #   or its source is unsafe or too large.
    # - `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #   because of a temporary problem. Start a new task.
    # - `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #   imported into the agent context.
    member status_reason_code : (AWS::Context::TaskStatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::TaskStatusReasonCode

    # The reason the task failed. Present only when status is FAILED.
    member status_message : ::String, "statusMessage"

    # Counts of the documents that the task analyzed and the change sets
    # that it created. The counts are final once the task is `COMPLETED`,
    # `FAILED`, or `CANCELLED`.
    member statistics : AWS::Context::TaskStatistics, "statistics"

    # What the task created, in creation order. Set when it finishes.
    member outputs : ::Array(AWS::Context::TaskOutput::Type), "outputs", converter: AWS::Context::TaskOutput::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", input_configuration="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", statistics="
      @statistics.inspect(io)
      io << ", outputs="
      @outputs.inspect(io)
      io << ">"
    end
  end

  # A GlueConnectionMapping binds one resource in the connection's `scope`
  # to an existing AWS Glue connection that you specify for it. The mapping
  # covers every scope selector that names that resource. For a
  # `redshiftNamespace`, AWS Context does not check which resource your AWS
  # Glue connection targets. AWS Context does not revalidate an update that
  # resends the stored list unchanged. A response does not return a status
  # for each mapping.
  class GlueConnectionMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource that this mapping binds, root first, in the same form as
    # `scope.selectors[].path`. Required. Contains 1–2 segments:
    #
    # - On a `GLUE_DATA_CATALOG` connection, either a `redshiftNamespace`
    #   segment whose ID is an Amazon Redshift namespace ARN (`namespace:`,
    #   or `namespace/` for Amazon Redshift Serverless), or an `rdsInstance`
    #   segment whose ID is an Amazon RDS DB cluster or DB instance ARN
    #   (`cluster:` or `db:`) followed by an `rdsDatabase` segment whose ID
    #   is the database name. The ARN must be in your account and Region.
    # - On a `SNOWFLAKE` connection whose `dataSource` is an AWS Glue
    #   connection, a `snowflakeDatabase` segment whose ID is the database
    #   name, at most 255 characters.
    member path : ::Array(AWS::Context::PathSegment), "path", required: true

    # **Required.**
    # The ARN of your AWS Glue connection for `path`, in your account and
    # Region. Required. The connection type must be one that `path` accepts:
    #
    # - `redshiftNamespace` - A `REDSHIFT` unified connection
    #   (ConnectionSchemaVersion 2).
    # - `rdsInstance` and `rdsDatabase` - A `POSTGRESQL` unified connection,
    #   or, for an RDS DB instance, also `ORACLE`, with its `DATABASE`
    #   property set to that `rdsDatabase`.
    # - `snowflakeDatabase` - A `SNOWFLAKE` connection with a `ROLE_ARN` and
    #   its `DATABASE` property set to that database. The `ROLE_ARN` must
    #   allow `glue:GetConnection` on that connection.
    #
    # AWS Context synchronizes the database through this connection. It
    # doesn't change `DATABASE` on a connection that it didn't create. If
    # AWS Glue is still validating the connection, the request fails with
    # `ConflictException`. If its validation failed, the request fails with
    # `AccessDeniedException`.
    member glue_connection_arn : ::String, "glueConnectionArn", required: true

    define_shape_methods
  end

  # The IAM role in your account that AWS Context assumes to read the
  # connection's data source.
  class IamRoleAccess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IAM role that AWS Context assumes to read this connection's data
    # source. The role must be in your account. AWS Context rejects a role
    # in another account. It has the same format as
    # `ingestionConfig.roleArn`. You must have `iam:PassRole` permission on
    # the role to pass it to AWS Context. Otherwise, CreateConnection and
    # UpdateConnection fail with `AccessDeniedException`.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Documents of type CSV, JSON, YAML, or MARKDOWN.
  class ImportDataDictionaryTaskConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The documents to import the data dictionary from, sent inline: 1–10
    # documents of type `CSV`, `JSON`, `YAML`, or `MARKDOWN`, with at most
    # 10,485,760 bytes (10 MiB) of content in total.
    member documents : ::Array(AWS::Context::InputDocument), "documents", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " documents="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input of an `IMPORT_DATA_DICTIONARY` task: the name, size, and
  # content type of each document that the task was started with. The
  # content of the documents isn't returned.
  class ImportDataDictionaryTaskSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The names and sizes of the documents, in request order.
    member documents : ::Array(AWS::Context::TaskDocument), "documents", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " documents="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input of a task that imports ontologies into the agent context: 1 to
  # 10 ontologies, imported in the order given.
  class ImportOntologyTaskConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ontologies to import, in import order. Each ARN can appear only
    # once.
    member ontologies : ::Array(AWS::Context::OntologyReference), "ontologies", required: true

    define_shape_methods
  end

  # The input of an `IMPORT_ONTOLOGY` task: the ontologies that the task was
  # started with.
  class ImportOntologyTaskSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ontologies that the task imports, in import order.
    member ontologies : ::Array(AWS::Context::OntologyReferenceSummary), "ontologies", required: true

    define_shape_methods
  end

  # Documents of type SQL, CSV, JSON, or TXT.
  class ImportVerifiedQueriesTaskConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The documents to import the verified queries from, sent inline: 1–10
    # documents of type `SQL`, `CSV`, `JSON`, or `TXT`, with at most
    # 10,485,760 bytes (10 MiB) of content in total.
    member documents : ::Array(AWS::Context::InputDocument), "documents", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " documents="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input of an `IMPORT_VERIFIED_QUERIES` task: the name, size, and
  # content type of each document that the task was started with. The
  # content of the documents isn't returned.
  class ImportVerifiedQueriesTaskSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Names and sizes, in request order.
    member documents : ::Array(AWS::Context::TaskDocument), "documents", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " documents="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Ingestion configuration a data producer uses to push data into this
  # connection's agent contexts.
  class IngestionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IAM role in your account that a data producer assumes to push data
    # into this connection's agent contexts. Your account must own the role.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # A document for a task to read, sent inline in the StartTask request.
  class InputDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the document. The name must be unique within the request.
    member name : ::String, "name", required: true

    # **Required.**
    # You must specify a content type that the task configuration accepts.
    # Otherwise, the request fails with ValidationException.
    member content_type : (AWS::Context::DocumentContentType | ::String), "contentType", converter: AWS::Context::Converters::DocumentContentType, required: true

    # **Required.**
    # The content of the document. All the documents in one request can
    # total at most 10,485,760 bytes (10 MiB).
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because of an internal error. Retry the request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListAgentContextsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum number of results per page (upper bound, not a target).
    # Defaults to 50 when absent. The service might return fewer items.
    member max_results : ::Int32, "maxResults"

    # Opaque pagination cursor from a prior response. Omit for the first
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentContextsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent contexts in your account, as summaries, most recently
    # updated first.
    member items : ::Array(AWS::Context::AgentContextSummary), "items", required: true

    # Pagination cursor for the next page. Absent when no more results
    # exist.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChangeSetOperationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set whose operations to page through, by its opaque
    # instance ID.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # The agent context that owns the change set, as an ID or ARN.
    # Authorization is on this agent context's ARN, and a change set of
    # another agent context is a ResourceNotFoundException.
    member agent_context_id : ::String, "agentContextId", required: true

    # Maximum number of operations per page (upper bound, not a target).
    # Defaults to 50. A value outside 1–100 fails with
    # `ValidationException`.
    member max_results : ::Int32, "maxResults"

    # The pagination token from a previous response. Omit it for the first
    # page.
    #
    # The request fails with `ValidationException`, and you must start again
    # without a token, in these cases:
    #
    # - The token was issued before an `UpdateChangeSet` edit, and the
    #   change set is still `PENDING`.
    # - The token was issued while an edited change set was `PENDING`, and
    #   the change set's status has since changed.
    # - The token was issued to another end user or for another change set.
    #
    # On an `ACL_RESTRICTED` change set, AWS Context checks access before it
    # reads the token, so a caller without access gets
    # `AccessDeniedException` whatever token it sends. For an allowed end
    # user, the token also carries the access decision, which expires after
    # a few minutes. AWS Context then checks access again before it returns
    # the page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChangeSetOperationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # This page of the change set's operations.
    member items : ::Array(AWS::Context::ChangeSetOperation::Type), "items", converter: AWS::Context::ChangeSetOperation::JSONArrayConverter, required: true

    # Pagination cursor for the next page. Absent when no more operations
    # remain.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListChangeSetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context whose change sets you want to list, by its ID or
    # ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The status of the change sets to list, for example `PUBLISHED`.
    # Required. A request lists one status, so to list several statuses,
    # make one request for each. If you specify a value that isn't listed,
    # the request fails with `ValidationException`.
    member status : (AWS::Context::ChangeSetStatus | ::String), "status", converter: AWS::Context::Converters::ChangeSetStatus, required: true

    # The `accessControl` value to list change sets for. If you omit it,
    # every change set in the status is listed, each with its
    # `accessControl`. If you specify a value that isn't listed, the request
    # fails with `ValidationException`.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The activity that generated the change sets to list, for example
    # `ENTITY_RESOLUTION`. If you omit it, change sets from every activity
    # are listed. If you specify a value that isn't listed, the request
    # fails with `ValidationException`. A change set without a
    # `generatedBy`, for example one that AWS Context wrote when it loaded
    # an ontology's schema, matches no value.
    #
    # Valid values:
    #
    # - `DATA_SOURCE_EXTRACTION` - AWS Context extracted the content from a
    #   connected data source with a model, for example from the documents
    #   of an Amazon Bedrock knowledge base.
    # - `DATA_SOURCE_INGESTION` - AWS Context ingested content from a
    #   connected data source as a repeatable projection of the source, such
    #   as an AWS Glue Data Catalog sync.
    # - `ENTITY_RESOLUTION` - AWS Context merged duplicate entities into one
    #   canonical entity.
    # - `ONTOLOGY_GROUNDING` - AWS Context linked an ontology class to the
    #   data entities that instantiate it.
    # - `TRACE_ANALYSIS` - AWS Context derived skills and instructions from
    #   recorded agent sessions.
    # - `IMPORT_DATA_DICTIONARY_TASK` - An `IMPORT_DATA_DICTIONARY` task
    #   wrote the content. Change sets from earlier
    #   `IMPORT_VERIFIED_QUERIES` tasks can also carry this value.
    # - `IMPORT_VERIFIED_QUERIES_TASK` - An `IMPORT_VERIFIED_QUERIES` task
    #   wrote the content.
    # - `IMPORT_ONTOLOGY_TASK` - An `IMPORT_ONTOLOGY` task imported an
    #   ontology.
    # - `DIRECT_MODIFICATION` - A person, an agent, or an application called
    #   `CreateChangeSet` directly.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Maximum number of results per page (upper bound, not a target). The
    # service might return fewer.
    member max_results : ::Int32, "maxResults"

    # Opaque pagination cursor from a prior response. Omit for the first
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChangeSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set summaries. Always present, and empty when there are
    # none. Stop paging when `nextToken` is absent, not when a page is
    # short.
    member items : ::Array(AWS::Context::ChangeSetSummary), "items", required: true

    # Pagination cursor for the next page. Absent when no more results
    # exist.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum number of results per page (upper bound, not a target).
    # Defaults to 50 when absent. The service might return fewer items.
    member max_results : ::Int32, "maxResults"

    # Opaque pagination cursor from a prior response. Omit for the first
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connections in your account, as summaries. Always present, and
    # empty when the account has no connections.
    member items : ::Array(AWS::Context::ConnectionSummary), "items", required: true

    # Pagination cursor for the next page. Absent when no more results
    # exist.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCurationPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The agent context whose associated policies you want to list, by its
    # ID or ARN. If you omit it, every policy in your account is listed.
    member agent_context_id : ::String, "agentContextId"

    # Return only policies with this status. If you omit it, policies in
    # both statuses are returned.
    #
    # Valid values:
    #
    # - `DRAFT` - Policies that have never been published.
    # - `ACTIVE` - Policies with a published version.
    member status : (AWS::Context::CurationPolicyStatusFilter | ::String), "status", converter: AWS::Context::Converters::CurationPolicyStatusFilter

    # Maximum number of results per page (upper bound, not a target). The
    # service might return fewer. Defaults to 50. A value outside 1–100
    # fails with `ValidationException`.
    member max_results : ::Int32, "maxResults"

    # Opaque pagination cursor from a prior response. Omit for the first
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCurationPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The matching policies, as summaries: the agent context's associated
    # policies, or every policy in your account when `agentContextId` is
    # omitted, in no particular order. The account-wide list is eventually
    # consistent, so a policy created moments ago might be missing. Always
    # present, and empty when there are none.
    member items : ::Array(AWS::Context::CurationPolicySummary), "items", required: true

    # Pagination cursor for the next page. Absent when no more results
    # exist.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCurationProposalsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context whose proposals you want to list, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The status to scope the queue to, for example, PENDING_REVIEW for the
    # review queue. Required: a request lists one status, so list each
    # status you want in its own request.
    #
    # Valid values:
    #
    # - `PENDING_REVIEW` - Waiting for a curator's decision. The only status
    #   Accept and Reject act on.
    # - `APPROVED` - A curator accepted it. Its change set is published or
    #   publishing.
    # - `REJECTED` - Closed without applying its change set: a curator
    #   rejected it, or the service did when a holding policy's review
    #   window passed with no decision (`statusReasonCode` REQUEST_EXPIRED).
    # - `SUPERSEDED` - A newer proposal for the same document replaced it.
    # - `FAILED` - The proposal was accepted, but publishing its change set
    #   failed. This status is final. To apply the change, submit it again.
    # - `PUBLISHING` - Accepted and publishing asynchronously (an
    #   ontology-schema publish). The status then changes to APPROVED or
    #   FAILED.
    # - `ARCHIVED` - The connection that produced it was removed from the
    #   agent context. `statusReason.code` is CONNECTION_REMOVED.
    member status : (AWS::Context::CurationProposalStatus | ::String), "status", converter: AWS::Context::Converters::CurationProposalStatus, required: true

    # The `accessControl` value to list proposals for. If you omit it, every
    # proposal in the status is listed, each with its `accessControl`. If
    # you specify a value that isn't listed, the request fails with
    # `ValidationException`.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # Maximum number of results per page (upper bound, not a target). The
    # service might return fewer. Defaults to 50. A value outside 1–100
    # fails with `ValidationException`.
    member max_results : ::Int32, "maxResults"

    # Opaque pagination cursor from a prior response. Omit for the first
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCurationProposalsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The curation proposals, as summaries. Always present, and empty when
    # there are none.
    member items : ::Array(AWS::Context::CurationProposalSummary), "items", required: true

    # Pagination cursor for the next page. Absent when no more results
    # exist.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOntologiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of ontology summaries to return in one page,
    # 1–100. Defaults to 50. A value outside this range fails with
    # ValidationException. AWS Context doesn't clamp it.
    member max_results : ::Int32, "maxResults"

    # Opaque continuation token from a prior response's nextToken. Omit on
    # the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOntologiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One entry for each ontology that you own. Always present, and empty
    # when you have none.
    member items : ::Array(AWS::Context::OntologySummary), "items", required: true

    # The token for the next page of results. Pass it as `nextToken` in your
    # next request. Absent on the last page. Treat the token as opaque.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOntologyInductionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of inductions to return in one page, from 1 to 100.
    # Defaults to 50.
    member max_results : ::Int32, "maxResults"

    # Opaque continuation token from a prior response's nextToken. Omit on
    # the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOntologyInductionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ontology inductions in your account. Always present, and empty
    # when there are none.
    member items : ::Array(AWS::Context::OntologyInductionSummary), "items", required: true

    # The token for the next page of results. Absent on the last page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource whose tags you want to list.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource's tags, including any `aws:` system tags. Empty when the
    # resource has no tags.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class ListTasksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context, as an ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # Specify a status to list only the tasks with that status.
    member status : (AWS::Context::TaskStatus | ::String), "status", converter: AWS::Context::Converters::TaskStatus

    # Specify a type to list only the tasks of that type.
    member type_ : (AWS::Context::TaskType | ::String), "type", converter: AWS::Context::Converters::TaskType

    # The maximum number of tasks to return in one page, from 1–100. The
    # service can return fewer. Defaults to 20. A value outside 1–100
    # fails with `ValidationException`.
    member max_results : ::Int32, "maxResults"

    # The pagination token from a previous ListTasks response. Omit it for
    # the first page, and keep the `status` and `type` filters the same on
    # every page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTasksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tasks. Always present, and empty when there are none.
    member items : ::Array(AWS::Context::TaskSummary), "items", required: true

    # The token for the next page of results. Absent on the last page.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A single conversation turn.
  class Message
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The role of the participant that produced this turn. Valid values:
    #
    # - `USER` - The user asked or said this turn.
    # - `ASSISTANT` - The assistant answered in this turn.
    member role : (AWS::Context::MessageRole | ::String), "role", converter: AWS::Context::Converters::MessageRole, required: true

    # **Required.**
    # The turn's text content.
    member content : ::String, "content", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role="
      @role.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::MessageRole, MessageRole,
    {User, "USER", ""},
    {Assistant, "ASSISTANT", ""},
  )

  # A node that the traversal reached from the seed node, with its
  # properties, its depth, and the edges on the path to it from the seed
  # node.
  class NeighborNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier of the neighbor node.
    member node_id : ::String, "nodeId", required: true

    # **Required.**
    # The depth at which the traversal found this neighbor (1 = directly
    # connected to seed, 2 = two edges away, and so on).
    member depth : ::Int32, "depth", required: true

    # Arbitrary key-value properties stored on this neighbor node.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter

    # The edges along the path from the seed node to this neighbor,
    # preserving traversal order.
    member path_edges : ::Array(AWS::Context::PathEdge), "pathEdges"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_id="
      @node_id.inspect(io)
      io << ", depth="
      @depth.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ", path_edges="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One input document, uploaded in the request. The documents are the
  # material that the ontology is induced from, not an ontology, so they
  # don't use OntologySourceFormat. Only the seed and the induced result are
  # Turtle.
  class OntologyInductionDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the document. Each document in the request needs its own
    # name, and the name only labels the document, whose type `contentType`
    # sets.
    member name : ::String, "name", required: true

    # **Required.**
    # The document's type. Its bytes must be a real document of this type.
    # Otherwise the request fails with ValidationException.
    member content_type : (AWS::Context::OntologyInductionDocumentContentType | ::String), "contentType", converter: AWS::Context::Converters::OntologyInductionDocumentContentType, required: true

    # **Required.**
    # The content of the document, of the type that `contentType` specifies.
    # Each document can be up to 10,485,760 bytes (10 MiB), and all the
    # documents in the request together up to 10 MiB.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A document's content type, as you declare it. Valid values:
  #
  # - `PDF` - A PDF document.
  # - `TXT` - Plain text.
  # - `MARKDOWN` - Markdown. A connection's `fileType` filter calls this
  #   type `MD`.
  # - `CSV` - Comma-separated values.
  # - `JSON` - A JSON document.
  # - `YAML` - A YAML document.
  # - `DOC` - A Word 97-2003 document or template (.doc or .dot), with or
  #   without macros.
  # - `DOCX` - A Word document saved as .docx, without macros. A Word
  #   template (.dotx) and a Word document or template with macros enabled
  #   (.docm or .dotm) are refused as `DOCX`.
  # - `HTML` - An HTML document. Send an XHTML document as `HTML`.
  #
  # There is no RTF type. Save an RTF document as DOCX or PDF first.
  ::AWS::Core.define_aws_enum(::AWS::Context::OntologyInductionDocumentContentType, OntologyInductionDocumentContentType,
    {Pdf, "PDF", ""},
    {Txt, "TXT", ""},
    {Markdown, "MARKDOWN", ""},
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
    {Doc, "DOC", ""},
    {Docx, "DOCX", ""},
    {Html, "HTML", ""},
  )

  # An uploaded document as recorded.
  class OntologyInductionDocumentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The document's name, as uploaded.
    member name : ::String, "name", required: true

    # The document's size in bytes.
    member size_bytes : ::Int64, "sizeBytes"

    # The document's content type, as declared in the StartOntologyInduction
    # request. Absent only for an induction started before
    # StartOntologyInduction required a content type.
    member content_type : (AWS::Context::OntologyInductionDocumentContentType | ::String), "contentType", converter: AWS::Context::Converters::OntologyInductionDocumentContentType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", size_bytes="
      @size_bytes.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  # Details of why an ontology induction is `FAILED`. Use `code` to decide
  # how to respond. `message` is a human-readable description that you
  # shouldn't parse. Both members are always present together.
  class OntologyInductionFailure
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A code that identifies why the induction failed. Codes include the
    # following:
    #
    # - `INPUT_UNREADABLE` - AWS Context couldn't read an uploaded document.
    # - `TOO_MANY_DOCUMENTS` - The request has more documents than one
    #   induction accepts.
    # - `SEED_INVALID` - The seed ontology's source document was deleted, is
    #   larger than 400,000 bytes, or doesn't parse.
    # - `FRAGMENT_EMPTY` - The induction found nothing to induce in the
    #   documents, and there is no seed to start from.
    # - `FRAGMENT_FAILED` - Inducing from a document failed after retries.
    # - `DOCUMENT_FILTERED` - The model that drafts the ontology refused to
    #   process a document.
    # - `MERGE_FAILED` - Merging the results from the documents failed after
    #   retries.
    # - `INDUCED_TOO_LARGE` - The draft is larger than the maximum size of
    #   an ontology.
    # - `DRAFT_WRITE_FAILED` - AWS Context couldn't save the draft.
    # - `TIMED_OUT` - The induction didn't finish within its time limit.
    # - `RUN_STOPPED` - The run stopped before it finished.
    #
    # If AWS Context rejects the induced draft, `code` is the code that
    # CreateOntology reports for the same problem (see `OntologyIssueCode`),
    # for example `RDF_PARSE_ERROR` or `NO_CLASSES`.
    #
    # For `INPUT_UNREADABLE`, `TOO_MANY_DOCUMENTS`, `SEED_INVALID`,
    # `FRAGMENT_EMPTY`, `DOCUMENT_FILTERED`, and `INDUCED_TOO_LARGE`, fix
    # the input, and then start a new induction. For the other codes, start
    # a new induction with the same input. New codes can be added, so handle
    # a code that you don't recognize. Use `code`, not `message`, to decide
    # how to respond.
    member code : ::String, "code", required: true

    # **Required.**
    # A human-readable description of why the induction failed. Use `code`,
    # not `message`, to decide how to respond.
    member message : ::String, "message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      @code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input to induce an ontology from. Set exactly one member. Currently,
  # the only member is `documents`, the documents that you upload in the
  # request.
  module OntologyInductionInputConfig
    module Readers
      define_variant_readers(
        {as_documents, Variants::Documents, ::Array(AWS::Context::OntologyInductionDocument)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Documents uploaded in the request.
      class Documents
        getter value : ::Array(AWS::Context::OntologyInductionDocument)

        def initialize(@value : ::Array(AWS::Context::OntologyInductionDocument))
        end

        include Readers
        override_variant_reader(as_documents, ::Array(AWS::Context::OntologyInductionDocument))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("documents")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Documents | Unknown

    define_variant_factories(
      {documents, Documents, ::Array(AWS::Context::OntologyInductionDocument)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "documents" then Variants::Documents.new(::AWS::Core::CBOR.read_value(decoder, ::Array(AWS::Context::OntologyInductionDocument)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OntologyInductionInputConfig", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OntologyInductionInputConfig", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # What an induction was started from, as recorded, for starting the same
  # induction again. Never carries document content.
  module OntologyInductionInputConfigSummary
    module Readers
      define_variant_readers(
        {as_documents, Variants::Documents, ::Array(AWS::Context::OntologyInductionDocumentSummary)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The documents uploaded in the request, in the order given.
      class Documents
        getter value : ::Array(AWS::Context::OntologyInductionDocumentSummary)

        def initialize(@value : ::Array(AWS::Context::OntologyInductionDocumentSummary))
        end

        include Readers
        override_variant_reader(as_documents, ::Array(AWS::Context::OntologyInductionDocumentSummary))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("documents")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Documents | Unknown

    define_variant_factories(
      {documents, Documents, ::Array(AWS::Context::OntologyInductionDocumentSummary)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "documents" then Variants::Documents.new(::AWS::Core::CBOR.read_value(decoder, ::Array(AWS::Context::OntologyInductionDocumentSummary)))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OntologyInductionInputConfigSummary", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OntologyInductionInputConfigSummary", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The lifecycle status of an ontology induction. Valid values:
  #
  # - `INDUCING` - The induction is running. This is the initial status.
  # - `DRAFT` - The induction succeeded and created its ontology as `DRAFT`,
  #   which stays a draft until you publish it in the AWS Context console.
  #   The induction stays `DRAFT` after the ontology is `PUBLISHED`.
  # - `FAILED` - The induction failed. `GetOntologyInduction` returns the
  #   reason in `failure`. A run that stops in any way other than
  #   `CancelOntologyInduction` ends `FAILED` with the reason `RUN_STOPPED`.
  # - `CANCELLED` - `CancelOntologyInduction` canceled the induction while
  #   it was `INDUCING`.
  #
  # The status only moves forward. `DRAFT`, `FAILED`, and `CANCELLED` are
  # final. A `FAILED` or `CANCELLED` induction has no ontology.
  ::AWS::Core.define_aws_enum(::AWS::Context::OntologyInductionStatus, OntologyInductionStatus,
    {Inducing, "INDUCING", ""},
    {Draft, "DRAFT", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # One induction in a ListOntologyInductions page. Never carries the
  # induced document.
  class OntologyInductionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the induction, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ontology induction.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the ontology induction: `INDUCING` while it runs, then
    # `DRAFT` once it has created a draft ontology, or `FAILED`. An
    # induction that CancelOntologyInduction stops is `CANCELLED`. `DRAFT`,
    # `FAILED`, and `CANCELLED` are final.
    member status : (AWS::Context::OntologyInductionStatus | ::String), "status", converter: AWS::Context::Converters::OntologyInductionStatus, required: true

    # **Required.**
    # The date and time when the ontology induction was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the ontology induction was last updated. Set
    # when the induction is created, and updated on every change, such as a
    # change of status.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name the induction's ontology gets, as StartOntologyInduction took
    # it (`ontologyName`). Renaming the ontology in the AWS Context console
    # does not change this value: GetOntology and ListOntologies return its
    # current name.
    member ontology_name : ::String, "ontologyName"

    # The description the induction's ontology gets (`ontologyDescription`).
    # Absent when there is none.
    member ontology_description : ::String, "ontologyDescription"

    # The ontology the induction created. Present exactly when the status is
    # DRAFT: the ontology is created as DRAFT, in the same step that makes
    # the induction DRAFT. Absent while INDUCING, and on a FAILED or
    # CANCELLED induction, which never has an ontology.
    member ontology_id : ::String, "ontologyId"

    # The ARN of `ontologyId`. Present when it is.
    member ontology_arn : ::String, "ontologyArn"

    define_shape_methods
  end

  # A single ontology mapping entry within a ConnectionMapping. Contains the
  # ontology identifier.
  class OntologyMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ontology that this mapping targets, by its ID or ARN.
    member ontology_id : ::String, "ontologyId", required: true

    define_shape_methods
  end

  # An ontology to import into the agent context, and optionally the version
  # of it to import.
  class OntologyReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An ontology ID or ARN, in the account that owns the agent context.
    member ontology_id : ::String, "ontologyId", required: true

    # The ontology version to import. If you omit it, the task imports the
    # ontology's default version at the time the import runs.
    member ontology_version : ::String, "ontologyVersion"

    define_shape_methods
  end

  # An ontology that an `IMPORT_ONTOLOGY` task was started with, and the
  # version that was requested.
  class OntologyReferenceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the ontology to import.
    member ontology_arn : ::String, "ontologyArn", required: true

    # The ontology version, as requested. Absent if the request omitted it,
    # in which case the task imported the default version at the time the
    # import ran.
    member ontology_version : ::String, "ontologyVersion"

    define_shape_methods
  end

  # The format of an uploaded ontology source document. Turtle (`TURTLE`) is
  # the only supported value.
  ::AWS::Core.define_aws_enum(::AWS::Context::OntologySourceFormat, OntologySourceFormat,
    {Turtle, "TURTLE", ""},
  )

  # Lifecycle state of an ontology. Every ontology that CreateOntology makes
  # is PUBLISHED. An ontology that an induction makes is created DRAFT, when
  # the induction becomes DRAFT. A DRAFT ontology stays a draft until you
  # publish it in the AWS Context console, and GetOntology returns its draft
  # until then. PUBLISHED never changes again. The induction's own run
  # states are on OntologyInductionStatus. Only a PUBLISHED ontology can be
  # used: mapped in an agent context, used as a seed, or given new versions.
  ::AWS::Core.define_aws_enum(::AWS::Context::OntologyStatus, OntologyStatus,
    {Draft, "DRAFT", ""},
    {Published, "PUBLISHED", ""},
  )

  # Identity, status, DEFAULT-version summary and type counts for one
  # ontology, ordered by ontology ID. Doesn't include the template, which
  # can be up to 2,000,000 characters. Call GetOntology for one ontology's
  # detail.
  class OntologySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the ontology, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the ontology. Always present: every listed ontology is
    # customer-owned, so its ARN includes the account.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ontology's status. PUBLISHED for every ontology CreateOntology
    # made.
    member status : (AWS::Context::OntologyStatus | ::String), "status", converter: AWS::Context::Converters::OntologyStatus, required: true

    # **Required.**
    # When the ontology last changed. Equal to its creation time until the
    # first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ontology's current display name. Present on every summary: only
    # customer-owned ontologies are listed, and each has a name.
    member name : ::String, "name"

    # The description. Absent when the ontology has none.
    member description : ::String, "description"

    # The induction that made the ontology. Absent for an ontology
    # CreateOntology made.
    member ontology_induction_id : ::String, "ontologyInductionId"

    # The current DEFAULT version. While an induced ontology is DRAFT, its
    # version 1.0.0, which has an empty template and no source until you
    # publish the ontology in the AWS Context console.
    member default_version : ::String, "defaultVersion"

    # When that version was published as the DEFAULT. Absent while the
    # ontology is DRAFT: a DRAFT ontology stays a draft until you publish it
    # in the AWS Context console.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::EpochSecondsConverter

    # Number of node types in the DEFAULT version's template. Absent for an
    # ontology created before counts were stored.
    member node_type_count : ::Int64, "nodeTypeCount"

    # Number of edge types in the DEFAULT version's template. Absent for an
    # ontology created before counts were stored.
    member edge_type_count : ::Int64, "edgeTypeCount"

    define_shape_methods
  end

  # One reason an uploaded ontology was rejected, or a non-fatal warning
  # about a construct that could not be fully represented in the derived
  # template, also in the draft of an induced ontology.
  class OntologyValidationIssue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A code that identifies the issue, such as `RDF_PARSE_ERROR` or
    # `UNMAPPABLE_CLASS`. New codes can be added, so handle a code that you
    # don't recognize.
    member code : ::String, "code", required: true

    # **Required.**
    # A human-readable description of the issue.
    member message : ::String, "message", required: true

    # 1-based line in the uploaded source, when the failure is attributable
    # to a specific triple.
    member line : ::Int32, "line"

    # What the issue is about, when attributable. From an ontology
    # operation, such as GetOntology: the offending subject/predicate IRI.
    # In the draft of an induced ontology, the IRI of a term.
    member subject : ::String, "subject"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      @code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", line="
      @line.inspect(io)
      io << ", subject="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An edge on the path from the seed node to a neighbor node, with the
  # edge's properties.
  class PathEdge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Edge identity: the (from, to) node pair. Edges have no standalone ID.
    # The edge type, `edgeType`, is carried in properties.
    member edge_id : AWS::Context::EdgeIdentifier, "edgeId", required: true

    # Arbitrary key-value properties stored on this edge.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " edge_id="
      @edge_id.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One segment of a resource hierarchy path: the hierarchy `level`, such as
  # `database` or `table`, and the `id` of the resource at that level. Both
  # are required.
  #
  # In a `GLUE_DATA_CATALOG` connection's scope, the level `glueService`
  # names a service instead of a resource. Its `id` is one of the following:
  #
  # - `GLUE` - AWS Glue databases and tables.
  # - `SAGEMAKER_AI` - Amazon SageMaker AI resources.
  # - `REDSHIFT` - Amazon Redshift resources.
  # - `RDS` - Amazon RDS resources.
  # - `MSK` - Amazon Managed Streaming for Apache Kafka (Amazon MSK)
  #   resources.
  # - `KINESIS` - Amazon Kinesis Data Streams resources.
  # - `FIREHOSE` - Amazon Data Firehose resources.
  # - `DYNAMODB` - Amazon DynamoDB resources.
  # - `KEYSPACES` - Amazon Keyspaces (for Apache Cassandra) resources.
  # - `ELASTICACHE` - Amazon ElastiCache resources.
  # - `OPENSEARCH` - Amazon OpenSearch Service resources.
  # - `NEPTUNE` - Amazon Neptune resources.
  # - `TIMESTREAM` - Amazon Timestream resources.
  # - `ATHENA` - Amazon Athena resources.
  # - `GLUE_SCHEMA_REGISTRY` - AWS Glue Schema Registry resources.
  # - `S3` - Amazon S3 resources.
  # - `S3_VECTORS` - Amazon S3 Vectors resources.
  #
  # Every later segment of the selector must name a level of that service.
  # Any other value, a second `glueService` segment, or a `glueService`
  # segment in any other position returns `ValidationException`. A resource
  # path never contains `glueService`.
  class PathSegment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The hierarchy level name for this segment (for example, "database",
    # "table"). Non-blank, no whitespace.
    member level : ::String, "level", required: true

    # **Required.**
    # The ID of the resource at this level. Non-blank. Can contain spaces,
    # backticks, and `%` (it is a resource name), but no control characters.
    # AWS Context matches it exactly.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # The kind of principal a `PrincipalId` names.
  ::AWS::Core.define_aws_enum(::AWS::Context::PrincipalType, PrincipalType,
    {User, "USER", "An end user."},
    {Group, "GROUP", "A group of end users."},
  )

  # The `put` operation of a `ChangeSetOperation`, which writes a node or an
  # edge. A put of a node replaces the stored node: properties that you
  # don't include are removed. To change only some properties, use
  # `UpdateOperation`. On `CreateChangeSet`, the reserved `properties` keys
  # work as follows:
  #
  # - An edge names its endpoints in `entity.edgeId` and its type in
  #   `properties.edgeType`, which is required and isn't stored as a
  #   property. The type is up to 128 characters in one or more segments
  #   separated by `::`. Each segment starts with an uppercase letter and
  #   contains only uppercase letters, digits, and underscores, for example
  #   `HAS_COLUMN`. AWS Context refuses `nodeType` and `nodeName` on an
  #   edge.
  # - An edge carries at most 49 customer properties, because `edgeType`
  #   counts toward the limit of 50 `properties` entries.
  # - `edgeType` can't be `MAPPED_TO`, which is reserved for the ontology
  #   links that AWS Context writes. `CreateChangeSet` refuses it with
  #   `ValidationException`.
  # - A node needs no `entity`, and AWS Context refuses `edgeType` on a
  #   node. AWS Context builds a node's ID from its `nodeType` and identity
  #   properties, using the ID rules of the node type's ontology, and
  #   ignores any `entity.nodeId` that you send. An edge names its endpoints
  #   by these built IDs.
  # - An `authorization` member in the item is unknown and ignored, so no
  #   access control is applied from it.
  class PutOperation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Up to 50 properties. `{}` when there are none. A node requires
    # `nodeType`. An edge requires `edgeType`. `ListChangeSetOperations`
    # returns the operation's properties as stored, plus `edgeType` on an
    # edge and the recorded `nodeType` / `nodeName` on a node (a written
    # `nodeType`, or a name under `nodeName`, `name`, `title` or
    # `displayName`, wins), in key order after those. AWS Context doesn't
    # list stored keys that aren't customer content (`aws:*`, `~*`, and an
    # edge's identity keys), or a property cut by the 50-entry cap.
    # `UpdateChangeSet` cannot remove such an item.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter, required: true

    # Names the edge to write in `entity.edgeId`. Required for an edge. Omit
    # it to write a node: a node's ID comes from its properties, so AWS
    # Context ignores `entity.nodeId`. `ListChangeSetOperations` returns a
    # node put's `entity.nodeId` as a placeholder of the form
    # `~operations/`, which isn't the node's ID in the agent context.
    member entity : AWS::Context::Entity::Type, "entity", converter: AWS::Context::Entity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " properties="
      io << "[REDACTED]"
      io << ", entity="
      @entity.inspect(io)
      io << ">"
    end
  end

  class PutResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of the agent context to attach the policy to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The resource-based policy document.
    member policy : ::String, "policy", required: true

    # The revision that you last read. The write succeeds only if it matches
    # the stored revision.
    member expected_revision_id : ::String, "expectedRevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # ARN of the agent context.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Revision of the stored policy after this call.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  class PutTraceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The agent session this trace belongs to and the grouping key: multiple
    # PutTrace calls with the same `sessionId` are one session. Optional. If
    # you omit it, the service generates one and returns it in the response.
    # It is not the `traceId`: an OTLP batch carries many trace_ids under
    # one session.
    member session_id : ::String, "sessionId"

    # Makes the call idempotent. A retry with the same token and the same
    # request returns the same `sessionId` and does not write the traces
    # again. Reusing the token fails with `ValidationException` if the
    # request is different, or if another caller reuses it when
    # `accessControlConfig` names no entries. A token is honored for 8 hours
    # after its first use. When `accessControlConfig` names no entries and
    # the caller's end user cannot be resolved at the time of the retry, the
    # retry fails with `ValidationException` even if the first attempt
    # stored traces. To complete them, resend with explicit entries under a
    # new token.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The format of the documents in `traceDocuments`. Valid values:
    #
    # - `OTEL` - OpenTelemetry traces in OTLP/JSON.
    # - `ANTHROPIC` - Claude Code session logs, one log line per document.
    # - `BEDROCK_CONVERSE` - Amazon Bedrock Converse messages, one message
    #   (`role` and `content`) per document, in conversation order.
    # - `KIRO` - Kiro IDE or Kiro CLI session logs.
    member format : (AWS::Context::TraceFormat | ::String), "format", converter: AWS::Context::Converters::TraceFormat, required: true

    # **Required.**
    # The raw trace documents, in the trace schema that `format` selects.
    # You can send 1–100 documents per call, and each document can be up
    # to 5 MiB (5,242,880 bytes) before encoding. If you use an AWS SDK,
    # pass each document's raw bytes. If you call PutTrace through the agent
    # context's MCP server or another JSON client, send each document as a
    # base64-encoded string.
    member trace_documents : ::Array(::Bytes), "traceDocuments", converter: ::JSON::ArrayConverter(AWS::JSON::Base64Converter), required: true

    # **Required.**
    # The ARNs of the agent contexts that the traces are about: 1–10
    # `agent-context/` ARNs that name at most 5 distinct agent contexts, in
    # this Region and partition, all in your account. If you name more, the
    # request fails with `ValidationException`. AWS Context authorizes
    # `context:PutTrace` once for each agent context. If any authorization
    # is denied, the whole call fails with `AccessDeniedException`, and
    # nothing is stored. After authorization, if trace analysis is disabled
    # for an agent context, the call fails with `ValidationException`, and
    # nothing is stored.
    member agent_context_arns : ::Array(::String), "agentContextArns", required: true

    # Client-supplied key-value pairs, stored with the traces as-is. The key
    # `analysisMode` is reserved. A request that sets it fails with
    # `AccessDeniedException`.
    member trace_metadata : ::Hash(::String, ::String), "traceMetadata"

    # The principals who can see the insights that AWS Context generates
    # from the traces. If you provide entries, the caller is not included
    # unless an entry names it.
    #
    # If you provide no entries (`accessControlConfig` absent, or
    # `accessControlList` absent or empty), only the end user that the
    # caller's trusted identity propagation session names can see the
    # insights. If the session names no end user, or there is no session,
    # the call fails with `ValidationException` and stores nothing. In that
    # case, name the principals, or send `ALLOW` for `*` so that every
    # reader of the agent contexts can see the insights.
    #
    # An entry other than `*` without `principalType`, a `principalId` that
    # is not valid Unicode, or entries that total more than 65,536 bytes of
    # UTF-8 are rejected with `ValidationException`. AWS Context stores
    # principal IDs as given and does not verify them against a directory. A
    # session's access control is the union of its traces' entries. A call
    # that would take that union over 100 entries, or over 65,536 bytes of
    # UTF-8, fails with `ValidationException` and stores nothing.
    member access_control_config : AWS::Context::AccessControlConfig, "accessControlConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", trace_documents="
      io << "[REDACTED]"
      io << ", agent_context_arns="
      @agent_context_arns.inspect(io)
      io << ", trace_metadata="
      io << "[REDACTED]"
      io << ", access_control_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutTraceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The session ID for the traces: the `sessionId` that you specified, or
    # one that AWS Context generated if you omitted it. A successful
    # response means that AWS Context stored every document. A failed call
    # might leave some documents stored. To store the rest without
    # duplicates, retry with the same `clientToken`.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # A reference by entity identity into retrievedContext (one of nodeId,
  # edgeId, or documentId).
  class Reference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifier of the referenced node. Set when the reference is a node.
    member node_id : ::String, "nodeId"

    # Identifier of the referenced edge. Set when the reference is an edge.
    member edge_id : AWS::Context::EdgeIdentifier, "edgeId"

    # Identifier of the referenced document. Set when the reference is a
    # document.
    member document_id : ::String, "documentId"

    define_shape_methods
  end

  class RejectCurationProposalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the proposal to reject.
    member curation_proposal_id : ::String, "curationProposalId", required: true

    # **Required.**
    # The agent context that the proposal belongs to, by its ID or ARN. If
    # the proposal belongs to another agent context, the request fails with
    # `ResourceNotFoundException`.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The revisionId the curator observed. A mismatch means a stale view.
    member revision_id : ::String, "revisionId", required: true

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. For 8 hours, a retry with the same token returns
    # the rejected proposal, and the same token used with another proposal
    # returns a `ValidationException`.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The proposal after this call, in its new status.
  class RejectCurationProposalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set this proposal reviews. UpdateChangeSet edits that
    # change set in place, so this ID never changes.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # An opaque revision token. Pass it back as `revisionId` when you accept
    # or reject the proposal.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The status of the curation proposal, such as `PENDING_REVIEW` while it
    # waits for a decision, `APPROVED` or `REJECTED` once it is decided, or
    # `ARCHIVED` when the connection that produced it was removed from the
    # agent context. New values can be added, so handle a status that you
    # don't recognize.
    #
    # Valid values:
    #
    # - `PENDING_REVIEW` - Waiting for a curator's decision. The only status
    #   Accept and Reject act on.
    # - `APPROVED` - A curator accepted it. Its change set is published or
    #   publishing.
    # - `REJECTED` - Closed without applying its change set: a curator
    #   rejected it, or the service did when a holding policy's review
    #   window passed with no decision (`statusReasonCode` REQUEST_EXPIRED).
    # - `SUPERSEDED` - A newer proposal for the same document replaced it.
    # - `FAILED` - The proposal was accepted, but publishing its change set
    #   failed. This status is final. To apply the change, submit it again.
    # - `PUBLISHING` - Accepted and publishing asynchronously (an
    #   ontology-schema publish). The status then changes to APPROVED or
    #   FAILED.
    # - `ARCHIVED` - The connection that produced it was removed from the
    #   agent context. `statusReason.code` is CONNECTION_REMOVED.
    member status : (AWS::Context::CurationProposalStatus | ::String), "status", converter: AWS::Context::Converters::CurationProposalStatus, required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The date and time when the curation proposal was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the curation proposal was last updated, such as
    # when its change set was edited or the proposal was decided. Equal to
    # `createdAt` until the first update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The proposal's opaque instance ID. Requests take it as
    # `curationProposalId`.
    member id : ::String, "id", required: true

    # A one-line English title that AWS Context composes for the proposal,
    # at most 1,024 characters. For example, `Add 'orders' and 2 more
    # entities, and 20 relationships`, `Add 'orders → customers' and 2
    # more relationships`, or `Associate ontology 'my-ontology' version 2`.
    # The title names the lead node (the node that starts the most edges,
    # otherwise the first node) by its name, or by its ID if it has no name.
    # For an edge-only change, it names the lead relationship's two node
    # IDs. For an ontology load, it names the ontology ID and version. The
    # title is for display only. It is not translated and is not meant to be
    # parsed.
    #
    # For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    # contains only the verb and the counts, with no node, edge, type, or
    # ontology. The title is absent when the change set is unreadable or has
    # nothing to describe, such as a change set that records a connection's
    # removal. A node name or ID, ontology ID, or ontology version longer
    # than 128 characters is truncated to 128 characters, ending in `…`.
    member title : ::String, "title"

    # The activity that generated the change set (see `Activity`). This
    # member can be absent, so handle a proposal that has no activity. For
    # example, it's absent when the change set is unreadable, when AWS
    # Context wrote the change set to load an ontology's schema, when the
    # change set records a connection's removal, and when this API version
    # doesn't recognize the activity.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why the service decided the proposal, when it did: REQUEST_EXPIRED
    # when a holding policy's auto-reject window passed with no decision.
    # Absent when a curator decided it.
    #
    # Valid values:
    #
    # - `REQUEST_EXPIRED` - The auto-reject window of a policy that held the
    #   proposal passed with no decision, so the service rejected it.
    # - `CONNECTION_REMOVED` - The connection was removed from the agent
    #   context. AWS Context removes the data that only that connection
    #   produced, and archives the connection's pending proposals.
    member status_reason_code : (AWS::Context::StatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::StatusReasonCode

    # Who can read the authorizing change set's content. See
    # `AccessControl`. If the value is `ACL_RESTRICTED`,
    # `ListChangeSetOperations` on `changeSetId` returns the operations only
    # to an allowed end user. Any other caller gets `AccessDeniedException`,
    # and `GetChangeSet` returns only metadata, and the proposal's title has
    # no node names or edge endpoints. The service returns `accessControl`
    # on every proposal.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The date and time when the review window closes, which is when a
    # holding policy's `autoRejectAfterSeconds` elapses. If no curator has
    # decided the proposal by then, AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    # `PENDING_REVIEW` and a holding policy set a window. Absent on every
    # other status.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    # Absent otherwise.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    # The policies that routed this change set to review (the
    # `HOLD_FOR_REVIEW` entries in the change set's evaluation). Absent if
    # none held it.
    member triggering_policies : ::Array(AWS::Context::TriggeringPolicy), "triggeringPolicies"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The ID of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that wasn't found.
    #
    # Valid values:
    #
    # - `agent-context` - An agent context.
    # - `connection` - A connection.
    # - `curation-policy` - A curation policy.
    # - `evaluation` - Reserved for future use.
    # - `ontology` - An ontology.
    # - `ontology-induction` - An ontology induction.
    # - `resource-policy` - A resource-based policy.
    member resource_type : (AWS::Context::ResourceType | ::String), "resourceType", converter: AWS::Context::Converters::ResourceType

    define_shape_methods
  end

  # The specified resource was not found. Check that the ID is correct and
  # that the resource exists in your account and Region.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # A single selector: an ordered path of `{level, id}` segments identifying
  # a node in the data source's resource hierarchy. On a GLUE_DATA_CATALOG
  # connection the path can also name at most one `glueService` segment,
  # which selects a service rather than a node (see `DataSourceScope`).
  class ResourceSelector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Ordered hierarchy path from the root to the selected resource. Must be
    # non-empty.
    member path : ::Array(AWS::Context::PathSegment), "path", required: true

    define_shape_methods
  end

  # Create milestones of a `DATABRICKS` or `SNOWFLAKE` connection, read
  # together with `status`:
  #
  # - `GLUE_CONNECTION_CREATED` - AWS Glue is validating the AWS Glue
  #   connection.
  # - `GLUE_CONNECTION_VALIDATED` - AWS Glue validated the AWS Glue
  #   connection, and its AWS Glue status is `READY`. A connection created
  #   with `publish` set to `false` waits here.
  # - `SYNC_JOB_CREATED` - The sync catalog exists. AWS Glue is provisioning
  #   the catalog's managed crawler.
  #
  # A `DELETING` connection keeps the milestone it had reached. Deletion has
  # no milestones of its own.
  ::AWS::Core.define_aws_enum(::AWS::Context::ResourceSubStatus, ResourceSubStatus,
    {GlueConnectionCreated, "GLUE_CONNECTION_CREATED", ""},
    {GlueConnectionValidated, "GLUE_CONNECTION_VALIDATED", ""},
    {SyncJobCreated, "SYNC_JOB_CREATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Context::ResourceType, ResourceType,
    {AgentContext, "agent-context", ""},
    {Connection, "connection", ""},
    {CurationPolicy, "curation-policy", ""},
    {Evaluation, "evaluation", ""},
    {Ontology, "ontology", ""},
    {OntologyInduction, "ontology-induction", ""},
    {ResourcePolicy, "resource-policy", ""},
  )

  # Bounds and configures the agent loop. The loop stops once maxIterations
  # is reached (or the service's wall-clock ceiling elapses), or earlier
  # once the agent judges the answer complete.
  class RetrievalConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of agent turns, from 2 to 50. One turn is roughly
    # one round of tool calls and their results. If you omit it, AWS Context
    # uses 30. The minimum is 2, because the agent needs at least one
    # planning turn and one acting turn.
    member max_iterations : ::Int32, "maxIterations"

    define_shape_methods
  end

  # One entity in the context that AgenticRetrieveStream returns: a graph
  # node, a graph edge, or a document.
  class RetrievedContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether this result is a node, an edge, or a document. Valid
    # values:
    #
    # - `NODE` - The result is a node.
    # - `EDGE` - The result is an edge.
    # - `DOCUMENT` - The result is a document.
    member entity_type : (AWS::Context::RetrievedContextEntityType | ::String), "entityType", converter: AWS::Context::Converters::RetrievedContextEntityType, required: true

    # Identifier of the node. Set when this result is a node (one of nodeId,
    # edgeId, or documentId).
    member node_id : ::String, "nodeId"

    # Identifier of the edge. Set when this result is an edge (one of
    # nodeId, edgeId, or documentId).
    member edge_id : AWS::Context::EdgeIdentifier, "edgeId"

    # Identifier of the document. Set when this result is a document (one of
    # nodeId, edgeId, or documentId).
    member document_id : ::String, "documentId"

    # Human-readable description or summary of the entity.
    member summary : ::String, "summary"

    # The retrieved content of the entity.
    member content : AWS::Context::RetrievedContextContent, "content"

    # Arbitrary key-value properties stored on the entity.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_type="
      @entity_type.inspect(io)
      io << ", node_id="
      @node_id.inspect(io)
      io << ", edge_id="
      @edge_id.inspect(io)
      io << ", document_id="
      @document_id.inspect(io)
      io << ", summary="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content retrieved for an entity.
  class RetrievedContextContent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The binary content of the retrieved entity.
    member byte_content : ::Bytes, "byteContent", converter: AWS::JSON::Base64Converter

    # The text content of the retrieved entity.
    member text : ::String, "text"

    # The Multipurpose Internet Mail Extensions (MIME) type of the retrieved
    # content.
    member mime_type : ::String, "mimeType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " byte_content="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ", mime_type="
      @mime_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::RetrievedContextEntityType, RetrievedContextEntityType,
    {Node, "NODE", ""},
    {Edge, "EDGE", ""},
    {Document, "DOCUMENT", ""},
  )

  # The request for SearchAgentContext.
  class SearchAgentContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # Opaque continuation token from a prior response. Omit on the first
    # page.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The agent context to search, by ID or full Amazon Resource Name (ARN).
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The natural-language query or keywords to search for in the agent
    # context. AWS Context interprets it based on `searchType`: as literal
    # text for `KEYWORD`, as a semantic concept for `SEMANTIC`, or as both
    # for `AUTO`.
    member query : ::String, "query", required: true

    # Optional filter on node attributes: a single comparison, or `andAll`
    # of comparisons that must all match.
    member filter : AWS::Context::SearchFilter::Type, "filter", converter: AWS::Context::SearchFilter

    # **Required.**
    # The search strategy to use. Valid values:
    #
    # - `KEYWORD` - Full-text keyword matching (BM25).
    # - `SEMANTIC` - Vector similarity of embeddings.
    # - `AUTO` - Keyword matches first, then semantic matches for the
    #   remaining results.
    member search_type : (AWS::Context::SearchAgentContextType | ::String), "searchType", converter: AWS::Context::Converters::SearchAgentContextType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", query="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", search_type="
      @search_type.inspect(io)
      io << ">"
    end
  end

  # The response of SearchAgentContext.
  class SearchAgentContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The matching entities, ranked by relevance.
    member items : ::Array(AWS::Context::SearchAgentContextResultEntity), "items", required: true

    # Pagination cursor for the next page. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    # Present when the end user must authorize access to a third-party
    # resource before the search can run. In that case, `items` is empty.
    # Show `authorizationUrl` to the end user, and retry after the user
    # consents. Through the agent context's MCP server, you receive this as
    # an MCP elicitation request that contains the URL.
    member authorization_required : AWS::Context::AuthorizationRequired, "authorizationRequired"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", authorization_required="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One SearchAgentContext result.
  class SearchAgentContextResultEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether this result is a node or an edge. Valid values:
    #
    # - `NODE` - The result is a node. This is the only value that AWS
    #   Context returns.
    # - `EDGE` - The result is an edge.
    member entity_type : (AWS::Context::EntityType | ::String), "entityType", converter: AWS::Context::Converters::EntityType, required: true

    # **Required.**
    # Relevance score indicating how well this entity matches the query.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter, required: true

    # Identifier of the matched node. Set when this result is a node (at
    # most one of nodeId or edgeId).
    member node_id : ::String, "nodeId"

    # Identifier of the matched edge, set when this result is an edge (at
    # most one of nodeId or edgeId). Edge search isn't supported, so AWS
    # Context doesn't set this member. An edge document indexed by a custom
    # ontology is returned with neither nodeId nor edgeId set.
    member edge_id : AWS::Context::EdgeIdentifier, "edgeId"

    # Human-readable description or summary of the entity.
    member summary : ::String, "summary"

    # Arbitrary key-value properties stored on the entity.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_type="
      @entity_type.inspect(io)
      io << ", score="
      @score.inspect(io)
      io << ", node_id="
      @node_id.inspect(io)
      io << ", edge_id="
      @edge_id.inspect(io)
      io << ", summary="
      io << "[REDACTED]"
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The SearchAgentContext search strategy.
  ::AWS::Core.define_aws_enum(::AWS::Context::SearchAgentContextType, SearchAgentContextType,
    {Keyword, "KEYWORD", "BM25/full-text keyword search only. No embedding call."},
    {Semantic, "SEMANTIC", "Embedding-based vector similarity search."},
    {Auto, "AUTO", "Server-side blend of keyword (BM25) and semantic results; keyword matches\ntake priority."},
  )

  # Filter on entity attributes: a single comparison, or `andAll` of
  # comparisons that must all match.
  module SearchFilter
    module Readers
      define_variant_readers(
        {as_equal_to, Variants::EqualTo, AWS::Context::FilterAttribute},
        {as_not_equal_to, Variants::NotEqualTo, AWS::Context::FilterAttribute},
        {as_greater_than, Variants::GreaterThan, AWS::Context::FilterAttribute},
        {as_greater_than_or_equal_to, Variants::GreaterThanOrEqualTo, AWS::Context::FilterAttribute},
        {as_less_than, Variants::LessThan, AWS::Context::FilterAttribute},
        {as_less_than_or_equal_to, Variants::LessThanOrEqualTo, AWS::Context::FilterAttribute},
        {as_in_v, Variants::In, AWS::Context::FilterAttribute},
        {as_and_all, Variants::AndAll, ::Array(AWS::Context::SearchFilter::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Matches entities whose attribute equals the value. The value must be a
      # `stringValue`, `numberValue`, or `booleanValue`.
      class EqualTo
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_equal_to, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("equalTo")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities whose attribute does not equal the value. The value
      # must be a `stringValue`, `numberValue`, or `booleanValue`.
      class NotEqualTo
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_equal_to, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("notEqualTo")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities whose attribute is greater than the value. The value
      # must be a `stringValue`, `numberValue`, or `booleanValue`.
      class GreaterThan
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("greaterThan")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities whose attribute is greater than or equal to the
      # value. The value must be a `stringValue`, `numberValue`, or
      # `booleanValue`.
      class GreaterThanOrEqualTo
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than_or_equal_to, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("greaterThanOrEqualTo")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities whose attribute is less than the value. The value
      # must be a `stringValue`, `numberValue`, or `booleanValue`.
      class LessThan
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("lessThan")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities whose attribute is less than or equal to the value.
      # The value must be a `stringValue`, `numberValue`, or `booleanValue`.
      class LessThanOrEqualTo
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than_or_equal_to, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("lessThanOrEqualTo")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities whose attribute equals any of the values. The value
      # must be a `stringListValue`.
      class In
        getter value : AWS::Context::FilterAttribute

        def initialize(@value : AWS::Context::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_in_v, AWS::Context::FilterAttribute)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("in")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Matches entities that match every condition in the list. Specify 2 to
      # 5 conditions. A condition in the list can't itself be an `andAll`.
      class AndAll
        getter value : ::Array(AWS::Context::SearchFilter::Type)

        def initialize(@value : ::Array(AWS::Context::SearchFilter::Type))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::Context::SearchFilter::Type))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("andAll")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::EqualTo | Variants::NotEqualTo | Variants::GreaterThan | Variants::GreaterThanOrEqualTo | Variants::LessThan | Variants::LessThanOrEqualTo | Variants::In | Variants::AndAll | Unknown

    define_variant_factories(
      {equal_to, EqualTo, AWS::Context::FilterAttribute},
      {not_equal_to, NotEqualTo, AWS::Context::FilterAttribute},
      {greater_than, GreaterThan, AWS::Context::FilterAttribute},
      {greater_than_or_equal_to, GreaterThanOrEqualTo, AWS::Context::FilterAttribute},
      {less_than, LessThan, AWS::Context::FilterAttribute},
      {less_than_or_equal_to, LessThanOrEqualTo, AWS::Context::FilterAttribute},
      {in_v, In, AWS::Context::FilterAttribute},
      {and_all, AndAll, ::Array(AWS::Context::SearchFilter::Type)},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "equalTo"              then Variants::EqualTo.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "notEqualTo"           then Variants::NotEqualTo.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "greaterThan"          then Variants::GreaterThan.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "greaterThanOrEqualTo" then Variants::GreaterThanOrEqualTo.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "lessThan"             then Variants::LessThan.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "lessThanOrEqualTo"    then Variants::LessThanOrEqualTo.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "in"                   then Variants::In.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::FilterAttribute))
                 when "andAll"               then Variants::AndAll.new(::AWS::Core::CBOR.read_value(decoder, ::Array(AWS::Context::SearchFilter::Type)))
                 else                             (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SearchFilter", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SearchFilter", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The code of the quota that the request would exceed.
    member quota_code : ::String, "quotaCode"

    # The code of the service that owns the quota.
    member service_code : ::String, "serviceCode"

    # The ID of the resource that the quota applies to.
    member resource_id : ::String, "resourceId"

    # The type of the resource that the quota applies to.
    #
    # Valid values:
    #
    # - `agent-context` - An agent context.
    # - `connection` - A connection.
    # - `curation-policy` - A curation policy.
    # - `evaluation` - Reserved for future use.
    # - `ontology` - An ontology.
    # - `ontology-induction` - An ontology induction.
    # - `resource-policy` - A resource-based policy.
    member resource_type : (AWS::Context::ResourceType | ::String), "resourceType", converter: AWS::Context::Converters::ResourceType

    define_shape_methods
  end

  # The request would exceed a service quota. Check the quota that
  # `quotaCode` names, reduce your usage, and then retry the request.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # A result column.
  class SqlColumnMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The column name or alias as the engine reports it. Not unique: `SELECT
    # a.id, b.id` returns two `id` columns.
    member name : ::String, "name", required: true

    # **Required.**
    # The column's portable SQL type. It fixes which `SqlValue` member the
    # column's values use.
    member type_ : (AWS::Context::SqlType | ::String), "type", converter: AWS::Context::Converters::SqlType, required: true

    # **Required.**
    # The engine's own type, for example `Timestamp(MICROSECOND, UTC)` or
    # `Decimal(12, 2, 128)`.
    member type_name : ::String, "typeName", required: true

    # **Required.**
    # Specifies whether the column can hold NULL.
    member nullable : ::Bool, "nullable", required: true

    # DECIMAL: total digits. TIME and TIMESTAMP: fractional-second digits.
    member precision : ::Int32, "precision"

    # DECIMAL: digits after the decimal point.
    member scale : ::Int32, "scale"

    # TIMESTAMP only: set when the engine stores an instant, for example
    # `UTC`.
    member time_zone : ::String, "timeZone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", type_name="
      @type_name.inspect(io)
      io << ", nullable="
      @nullable.inspect(io)
      io << ", precision="
      @precision.inspect(io)
      io << ", scale="
      @scale.inspect(io)
      io << ", time_zone="
      @time_zone.inspect(io)
      io << ">"
    end
  end

  # The query for ExecuteSql to run. Set exactly one member.
  module SqlDataQuery
    module Readers
      define_variant_readers(
        {as_sql, Variants::Sql, AWS::Context::SqlQuery},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A SQL statement and the tables it reads.
      class Sql
        getter value : AWS::Context::SqlQuery

        def initialize(@value : AWS::Context::SqlQuery)
        end

        include Readers
        override_variant_reader(as_sql, AWS::Context::SqlQuery)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("sql")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Sql | Unknown

    define_variant_factories(
      {sql, Sql, AWS::Context::SqlQuery},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "sql" then Variants::Sql.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::SqlQuery))
                 else            (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SqlDataQuery", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SqlDataQuery", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A SQL statement for ExecuteSql to run, and the AWS Glue tables that the
  # statement reads.
  class SqlQuery
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One read-only SELECT or WITH statement, without a trailing `;`, in
    # PostgreSQL-compatible SQL as the query engine parses it. Double-quote
    # every identifier: unquoted identifiers are upper-cased and matching is
    # case-sensitive. Reference each table by its quoted, fully qualified
    # AWS Glue table ARN, for example `SELECT "order_id" FROM
    # "arn:aws:glue:us-east-1:111122223333:table/db/orders" LIMIT 10`. At
    # most 50,000 rows are returned whatever the statement's own LIMIT.
    member statement : ::String, "statement", required: true

    # **Required.**
    # Every table the statement reads. The service does not parse the SQL to
    # find tables, and the engine resolves only the tables listed here.
    member tables : ::Array(AWS::Context::SqlTableReference::Type), "tables", converter: AWS::Context::SqlTableReference::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " statement="
      io << "[REDACTED]"
      io << ", tables="
      @tables.inspect(io)
      io << ">"
    end
  end

  # One result row.
  class SqlRow
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The row's values, one per column, in column order.
    member values : ::Array(AWS::Context::SqlValue::Type), "values", converter: AWS::Context::SqlValue::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One table the statement reads. Exactly one member is set. Every table must
  # belong to the requested connection in this agent context.
  module SqlTableReference
    module Readers
      define_variant_readers(
        {as_glue_table_arn, Variants::GlueTableArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An AWS Glue table, by its fully qualified AWS Glue table ARN, in your
      # account and the current Region.
      class GlueTableArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_glue_table_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("glueTableArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::GlueTableArn | Unknown

    define_variant_factories(
      {glue_table_arn, GlueTableArn, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "glueTableArn" then Variants::GlueTableArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                     (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SqlTableReference", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SqlTableReference", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The portable SQL type of a result column. It determines which `SqlValue`
  # member holds the column's values.
  ::AWS::Core.define_aws_enum(::AWS::Context::SqlType, SqlType,
    {Boolean, "BOOLEAN", ""},
    {Tinyint, "TINYINT", ""},
    {Smallint, "SMALLINT", ""},
    {Integer, "INTEGER", ""},
    {Bigint, "BIGINT", ""},
    {Real, "REAL", ""},
    {Double, "DOUBLE", ""},
    {Decimal, "DECIMAL", ""},
    {Varchar, "VARCHAR", ""},
    {Varbinary, "VARBINARY", ""},
    {Date, "DATE", ""},
    {Time, "TIME", ""},
    {Timestamp, "TIMESTAMP", ""},
    {Interval, "INTERVAL", ""},
    {Array, "ARRAY", ""},
    {Struct, "STRUCT", ""},
    {Map, "MAP", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # One value. Exactly one member is set, and the column's `type` determines
  # which member.
  module SqlValue
    module Readers
      define_variant_readers(
        {as_null_value, Variants::NullValue, ::Bool},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_string_value, Variants::StringValue, ::String},
        {as_blob_value, Variants::BlobValue, ::Bytes},
        {as_json_value, Variants::JsonValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Specifies whether the value is a SQL NULL. Always `true` when present.
      class NullValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_null_value, ::Bool)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("nullValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A BOOLEAN column value.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("booleanValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A TINYINT, SMALLINT, INTEGER, or BIGINT column value.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("longValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # REAL and DOUBLE, except NaN and infinities, which are `stringValue`
      # (`NaN`, `Infinity`, `-Infinity`).
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("doubleValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # VARCHAR, and the types whose exact form is text: DECIMAL and unsigned
      # 64-bit integers in plain notation, DATE (`yyyy-MM-dd`), TIME and
      # TIMESTAMP (ISO-8601 at the column's precision; `Z` when `timeZone` is
      # set), and INTERVAL (ISO-8601 duration). An UNKNOWN column's values are
      # NULL. A non-null value of a type the service cannot return fails the
      # request with ValidationException (cast the column to VARCHAR).
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("stringValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A VARBINARY column value, as binary data.
      class BlobValue
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob_value, ::Bytes)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("blobValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An ARRAY, STRUCT, or MAP column value, as JSON text: an array, an
      # object, and an array of `{"key": ..., "value": ...}` entries. Nested
      # values follow the same rules, with NULL as `null`.
      class JsonValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_json_value, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("jsonValue")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::NullValue | Variants::BooleanValue | Variants::LongValue | Variants::DoubleValue | Variants::StringValue | Variants::BlobValue | Variants::JsonValue | Unknown

    define_variant_factories(
      {null_value, NullValue, ::Bool},
      {boolean_value, BooleanValue, ::Bool},
      {long_value, LongValue, ::Int64},
      {double_value, DoubleValue, ::Float64},
      {string_value, StringValue, ::String},
      {blob_value, BlobValue, ::Bytes},
      {json_value, JsonValue, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "nullValue"    then Variants::NullValue.new(::AWS::Core::CBOR.read_value(decoder, ::Bool))
                 when "booleanValue" then Variants::BooleanValue.new(::AWS::Core::CBOR.read_value(decoder, ::Bool))
                 when "longValue"    then Variants::LongValue.new(::AWS::Core::CBOR.read_value(decoder, ::Int64))
                 when "doubleValue"  then Variants::DoubleValue.new(::AWS::Core::CBOR.read_value(decoder, ::Float64))
                 when "stringValue"  then Variants::StringValue.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "blobValue"    then Variants::BlobValue.new(::AWS::Core::CBOR.read_value(decoder, ::Bytes))
                 when "jsonValue"    then Variants::JsonValue.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                     (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SqlValue", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SqlValue", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class StartOntologyInductionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. A retry of the same request with the same token
    # returns the induction that the first request created, and the same
    # token used with a different request returns a `ValidationException`.
    # If that induction, or the ontology it created, was deleted since, a
    # retry with the token fails with `ConflictException`.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The new ontology's display name.
    member ontology_name : ::String, "ontologyName", required: true

    # Optional. The new ontology's description. An empty string is the same
    # as none.
    member ontology_description : ::String, "ontologyDescription"

    # **Required.**
    # The input to induce the ontology from. Set exactly one member.
    member input_config : AWS::Context::OntologyInductionInputConfig::Type, "inputConfig", converter: AWS::Context::OntologyInductionInputConfig, required: true

    # Optional. An existing ontology to start from, by ID or ARN. If you
    # omit it, AWS Context induces the ontology from the documents alone.
    # The seed must be an ontology that you own, it must be `PUBLISHED`, and
    # its current version must be derived from a Turtle source document. You
    # also need `context:GetOntology` permission on the seed. If the seed
    # doesn't exist, the request fails with `ResourceNotFoundException`. If
    # it can't be used, the request fails with `ValidationException`. If the
    # seed's source document is deleted while the induction runs, is larger
    # than 400,000 bytes, or doesn't parse, the induction fails with
    # `SEED_INVALID`.
    member seed_ontology_id : ::String, "seedOntologyId"

    # Optional. Instructions for the induction.
    member prompt : ::String, "prompt"

    # Tags to add to the induction when you create it: up to 200 in the
    # request, of which at most 50 can be user tags. Keys can't start with
    # `aws:`. To add tags, you also need `context:TagResource` permission on
    # the new induction. If you specify more than 50 user tags, the request
    # fails with `ServiceQuotaExceededException`, as on TagResource. If an
    # AWS Organizations tag policy refuses a tag, the request fails with
    # `ValidationException`. These tags go on the induction only.
    # `ontologyTags` go on the ontology.
    member tags : ::Hash(::String, ::String), "tags"

    # Tags to add to the ontology the induction creates at DRAFT, with the
    # same limits and rules as `tags`. They are checked here, and supplying
    # them also requires `context:TagResource` on the new ontology. These
    # tags go on the ontology only. `tags` go on the induction.
    member ontology_tags : ::Hash(::String, ::String), "ontologyTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", ontology_name="
      @ontology_name.inspect(io)
      io << ", ontology_description="
      @ontology_description.inspect(io)
      io << ", input_config="
      io << "[REDACTED]"
      io << ", seed_ontology_id="
      @seed_ontology_id.inspect(io)
      io << ", prompt="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", ontology_tags="
      @ontology_tags.inspect(io)
      io << ">"
    end
  end

  class StartOntologyInductionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the induction, assigned by AWS Context.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ontology induction.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Always INDUCING on a fresh start. The stored status on an idempotent
    # replay. The ontology is created at DRAFT: GetOntologyInduction returns
    # its ID from then on. It stays a draft until you publish it in the AWS
    # Context console.
    member status : (AWS::Context::OntologyInductionStatus | ::String), "status", converter: AWS::Context::Converters::OntologyInductionStatus, required: true

    define_shape_methods
  end

  class StartTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context, as an ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request completes no more than one time. The token is scoped to
    # your account and the agent context. If you reuse a token on the same
    # agent context with different parameters, the request fails with
    # `ValidationException`.
    member client_token : ::String, "clientToken"

    # A description of the task. Up to 1,024 characters, with no control
    # characters.
    member description : ::String, "description"

    # **Required.**
    # What the task imports. Set exactly one member. The member that you set
    # determines the task's `type`.
    member input_configuration : AWS::Context::TaskInputConfiguration::Type, "inputConfiguration", converter: AWS::Context::TaskInputConfiguration, required: true

    # Who can see the content that the task adds to the agent context. AWS
    # Context supports only one entry: `ALLOW` with `principalId` `*`, so
    # that every reader of the agent context can see it. If you omit it or
    # send no entries, AWS Context uses that entry. If you name any other
    # principal, include a `DENY` entry, or send more than one entry, the
    # request fails with `ValidationException`, and no task is started.
    member access_control_config : AWS::Context::AccessControlConfig, "accessControlConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_context_id="
      @agent_context_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", input_configuration="
      io << "[REDACTED]"
      io << ", access_control_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The type of the task. It is set by the `inputConfiguration` member
    # that the task was started with: `IMPORT_DATA_DICTIONARY`,
    # `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    member type_ : (AWS::Context::TaskType | ::String), "type", converter: AWS::Context::Converters::TaskType, required: true

    # **Required.**
    # The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    # and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    # is `CANCELLING` until it stops.
    member status : (AWS::Context::TaskStatus | ::String), "status", converter: AWS::Context::Converters::TaskStatus, required: true

    # **Required.**
    # The date and time when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the task was last updated, such as when its
    # status changed. Equal to `createdAt` until the task first changes.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A summary of the input that the task was started with. Each document
    # is returned as its name, size, and content type, not its content, and
    # each ontology is returned as its ARN and, if set, its version.
    member input_configuration : AWS::Context::TaskInputConfigurationSummary::Type, "inputConfiguration", converter: AWS::Context::TaskInputConfigurationSummary, required: true

    # The description of the task, as given to StartTask.
    member description : ::String, "description"

    # The code for why the task failed. Present only when `status` is
    # `FAILED`.
    #
    # Valid values:
    #
    # - `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #   available, while the task ran.
    # - `ONTOLOGY_INVALID` - An ontology is missing, has no loadable source,
    #   or its source is unsafe or too large.
    # - `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #   because of a temporary problem. Start a new task.
    # - `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #   imported into the agent context.
    member status_reason_code : (AWS::Context::TaskStatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::TaskStatusReasonCode

    # The reason the task failed. Present only when status is FAILED.
    member status_message : ::String, "statusMessage"

    # Counts of the documents that the task analyzed and the change sets
    # that it created. The counts are final once the task is `COMPLETED`,
    # `FAILED`, or `CANCELLED`.
    member statistics : AWS::Context::TaskStatistics, "statistics"

    # What the task created, in creation order. Set when it finishes.
    member outputs : ::Array(AWS::Context::TaskOutput::Type), "outputs", converter: AWS::Context::TaskOutput::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", input_configuration="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", statistics="
      @statistics.inspect(io)
      io << ", outputs="
      @outputs.inspect(io)
      io << ">"
    end
  end

  # Why AWS Context created or closed a change set or curation proposal. For
  # example, when a connection is removed from an agent context, the change
  # sets that record and remove its data and the proposals AWS Context
  # archives carry `CONNECTION_REMOVED`, and `message` names the connection.
  class StatusReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Why the change happened. AWS Context currently sets
    # `CONNECTION_REMOVED`. Handle a value you don't recognize.
    member code : (AWS::Context::StatusReasonCode | ::String), "code", converter: AWS::Context::Converters::StatusReasonCode, required: true

    # **Required.**
    # A human-readable description. Don't parse it.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Why the service put a proposal or change set in its current status.
  ::AWS::Core.define_aws_enum(::AWS::Context::StatusReasonCode, StatusReasonCode,
    {RequestExpired, "REQUEST_EXPIRED", "The auto-reject window of a policy that held the proposal passed with no\ndecision, so the service rejected it."},
    {ConnectionRemoved, "CONNECTION_REMOVED", "The connection's link to the agent context was removed. Context removes\nthe data only that connection produced, and archives the connection's\npending proposals."},
  )

  # Settings for how the answer is retrieved.
  class StreamRetrievalConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of agent turns, from 2 to 50. One turn is roughly
    # one round of tool calls and their results. If you omit it, AWS Context
    # uses 30. The minimum is 2, because the agent needs at least one
    # planning turn and one acting turn.
    member max_iterations : ::Int32, "maxIterations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::SyncFrequency, SyncFrequency,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
  )

  # How often AWS Context re-syncs metadata from a third-party source. Applies
  # to DATABRICKS and SNOWFLAKE. For GLUE_DATA_CATALOG and
  # BEDROCK_KNOWLEDGE_BASE, which are event-driven, it fails with
  # ValidationException. Specify exactly one member: a fixed cadence or an
  # exact cron expression.
  module SyncSchedule
    module Readers
      define_variant_readers(
        {as_frequency, Variants::Frequency, (AWS::Context::SyncFrequency | ::String)},
        {as_cron_expression, Variants::CronExpression, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # How often catalog synchronization runs. AWS Glue determines the
      # schedule's start time. Valid values:
      #
      # - `HOURLY` - Every 60 minutes.
      # - `DAILY` - Every 1,440 minutes.
      # - `WEEKLY` - Not supported. You can save this value on a connection
      #   created with `publish` set to `false`, but publishing the connection
      #   with this value returns `ValidationException`.
      # - `MONTHLY` - Not supported. You can save this value on a connection
      #   created with `publish` set to `false`, but publishing the connection
      #   with this value returns `ValidationException`.
      class Frequency
        getter value : (AWS::Context::SyncFrequency | ::String)

        def initialize(@value : (AWS::Context::SyncFrequency | ::String))
        end

        include Readers
        override_variant_reader(as_frequency, (AWS::Context::SyncFrequency | ::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("frequency")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Not supported. Catalog synchronization doesn't support cron schedules,
      # so publishing a connection with this member returns
      # `ValidationException`. Use `frequency` instead.
      class CronExpression
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cron_expression, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("cronExpression")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Frequency | Variants::CronExpression | Unknown

    define_variant_factories(
      {frequency, Frequency, (AWS::Context::SyncFrequency | ::String)},
      {cron_expression, CronExpression, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "frequency"      then Variants::Frequency.new(::AWS::Core::CBOR.read_value(decoder, (AWS::Context::SyncFrequency | ::String)))
                 when "cronExpression" then Variants::CronExpression.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SyncSchedule", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SyncSchedule", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add, 1–200 per request. Keys must not start with `aws:`.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The name, size, and content type of a document that a task was started
  # with. The document's content isn't returned.
  class TaskDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the document, as given in the StartTask request.
    member name : ::String, "name", required: true

    # **Required.**
    # The size of the document's content, in bytes.
    member size_bytes : ::Int64, "sizeBytes", required: true

    # **Required.**
    # The content type of the document, as declared in the StartTask
    # request.
    member content_type : (AWS::Context::DocumentContentType | ::String), "contentType", converter: AWS::Context::Converters::DocumentContentType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", size_bytes="
      @size_bytes.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  # What a task does and what it reads: exactly one member, which sets the
  # task's type.
  module TaskInputConfiguration
    module Readers
      define_variant_readers(
        {as_import_data_dictionary, Variants::ImportDataDictionary, AWS::Context::ImportDataDictionaryTaskConfiguration},
        {as_import_verified_queries, Variants::ImportVerifiedQueries, AWS::Context::ImportVerifiedQueriesTaskConfiguration},
        {as_import_ontology, Variants::ImportOntology, AWS::Context::ImportOntologyTaskConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Imports a data dictionary into the agent context from documents of
      # type `CSV`, `JSON`, `YAML`, or `MARKDOWN`. The task's type is
      # `IMPORT_DATA_DICTIONARY`.
      class ImportDataDictionary
        getter value : AWS::Context::ImportDataDictionaryTaskConfiguration

        def initialize(@value : AWS::Context::ImportDataDictionaryTaskConfiguration)
        end

        include Readers
        override_variant_reader(as_import_data_dictionary, AWS::Context::ImportDataDictionaryTaskConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("importDataDictionary")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Imports verified queries into the agent context from documents of type
      # `SQL`, `CSV`, `JSON`, or `TXT`. The task's type is
      # `IMPORT_VERIFIED_QUERIES`.
      class ImportVerifiedQueries
        getter value : AWS::Context::ImportVerifiedQueriesTaskConfiguration

        def initialize(@value : AWS::Context::ImportVerifiedQueriesTaskConfiguration)
        end

        include Readers
        override_variant_reader(as_import_verified_queries, AWS::Context::ImportVerifiedQueriesTaskConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("importVerifiedQueries")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Imports one or more ontologies into the agent context. The task's type
      # is `IMPORT_ONTOLOGY`.
      class ImportOntology
        getter value : AWS::Context::ImportOntologyTaskConfiguration

        def initialize(@value : AWS::Context::ImportOntologyTaskConfiguration)
        end

        include Readers
        override_variant_reader(as_import_ontology, AWS::Context::ImportOntologyTaskConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("importOntology")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::ImportDataDictionary | Variants::ImportVerifiedQueries | Variants::ImportOntology | Unknown

    define_variant_factories(
      {import_data_dictionary, ImportDataDictionary, AWS::Context::ImportDataDictionaryTaskConfiguration},
      {import_verified_queries, ImportVerifiedQueries, AWS::Context::ImportVerifiedQueriesTaskConfiguration},
      {import_ontology, ImportOntology, AWS::Context::ImportOntologyTaskConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "importDataDictionary"  then Variants::ImportDataDictionary.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ImportDataDictionaryTaskConfiguration))
                 when "importVerifiedQueries" then Variants::ImportVerifiedQueries.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ImportVerifiedQueriesTaskConfiguration))
                 when "importOntology"        then Variants::ImportOntology.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ImportOntologyTaskConfiguration))
                 else                              (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TaskInputConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TaskInputConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The task's input as StartTask received it, except that document content is
  # never returned.
  module TaskInputConfigurationSummary
    module Readers
      define_variant_readers(
        {as_import_data_dictionary, Variants::ImportDataDictionary, AWS::Context::ImportDataDictionaryTaskSummary},
        {as_import_verified_queries, Variants::ImportVerifiedQueries, AWS::Context::ImportVerifiedQueriesTaskSummary},
        {as_import_ontology, Variants::ImportOntology, AWS::Context::ImportOntologyTaskSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The data dictionary documents that an `IMPORT_DATA_DICTIONARY` task
      # was started with.
      class ImportDataDictionary
        getter value : AWS::Context::ImportDataDictionaryTaskSummary

        def initialize(@value : AWS::Context::ImportDataDictionaryTaskSummary)
        end

        include Readers
        override_variant_reader(as_import_data_dictionary, AWS::Context::ImportDataDictionaryTaskSummary)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("importDataDictionary")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The verified query documents that an `IMPORT_VERIFIED_QUERIES` task
      # was started with.
      class ImportVerifiedQueries
        getter value : AWS::Context::ImportVerifiedQueriesTaskSummary

        def initialize(@value : AWS::Context::ImportVerifiedQueriesTaskSummary)
        end

        include Readers
        override_variant_reader(as_import_verified_queries, AWS::Context::ImportVerifiedQueriesTaskSummary)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("importVerifiedQueries")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The ontologies that an `IMPORT_ONTOLOGY` task was started with.
      class ImportOntology
        getter value : AWS::Context::ImportOntologyTaskSummary

        def initialize(@value : AWS::Context::ImportOntologyTaskSummary)
        end

        include Readers
        override_variant_reader(as_import_ontology, AWS::Context::ImportOntologyTaskSummary)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("importOntology")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::ImportDataDictionary | Variants::ImportVerifiedQueries | Variants::ImportOntology | Unknown

    define_variant_factories(
      {import_data_dictionary, ImportDataDictionary, AWS::Context::ImportDataDictionaryTaskSummary},
      {import_verified_queries, ImportVerifiedQueries, AWS::Context::ImportVerifiedQueriesTaskSummary},
      {import_ontology, ImportOntology, AWS::Context::ImportOntologyTaskSummary},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "importDataDictionary"  then Variants::ImportDataDictionary.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ImportDataDictionaryTaskSummary))
                 when "importVerifiedQueries" then Variants::ImportVerifiedQueries.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ImportVerifiedQueriesTaskSummary))
                 when "importOntology"        then Variants::ImportOntology.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ImportOntologyTaskSummary))
                 else                              (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TaskInputConfigurationSummary", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TaskInputConfigurationSummary", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # One thing a task created: exactly one member.
  module TaskOutput
    module Readers
      define_variant_readers(
        {as_change_set, Variants::ChangeSet, AWS::Context::ChangeSetReference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A change set that the task created. Pass its `changeSetId` to
      # GetChangeSet to read it.
      class ChangeSet
        getter value : AWS::Context::ChangeSetReference

        def initialize(@value : AWS::Context::ChangeSetReference)
        end

        include Readers
        override_variant_reader(as_change_set, AWS::Context::ChangeSetReference)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("changeSet")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::ChangeSet | Unknown

    define_variant_factories(
      {change_set, ChangeSet, AWS::Context::ChangeSetReference},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "changeSet" then Variants::ChangeSet.new(::AWS::Core::CBOR.read_value(decoder, AWS::Context::ChangeSetReference))
                 else                  (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TaskOutput", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TaskOutput", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Counts for the task. The counts are final once the task reaches a
  # terminal status.
  class TaskStatistics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of input documents that the task has analyzed.
    member number_of_documents_analyzed : ::Int64, "numberOfDocumentsAnalyzed"

    # The number of change sets that the task has created.
    member number_of_change_sets_created : ::Int64, "numberOfChangeSetsCreated"

    # The number of change sets that the agent context's curation policies
    # published without review.
    member number_of_change_sets_auto_approved : ::Int64, "numberOfChangeSetsAutoApproved"

    define_shape_methods
  end

  # The status of a task. Valid values:
  #
  # - `PENDING` - The task hasn't started.
  # - `IN_PROGRESS` - The task is running.
  # - `COMPLETED` - The task finished. This status is final.
  # - `FAILED` - The task failed. This status is final.
  # - `CANCELLED` - The task was canceled. This status is final.
  # - `CANCELLING` - You called `CancelTask`, and the task hasn't stopped
  #   yet.
  #
  # A task moves from `PENDING` to `IN_PROGRESS`, and then to `COMPLETED`,
  # `FAILED`, or `CANCELLED`.
  ::AWS::Core.define_aws_enum(::AWS::Context::TaskStatus, TaskStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Why a task is FAILED.
  ::AWS::Core.define_aws_enum(::AWS::Context::TaskStatusReasonCode, TaskStatusReasonCode,
    {GraphNotActive, "GRAPH_NOT_ACTIVE", "The graph was deleted or suspended after the Task started."},
    {OntologyInvalid, "ONTOLOGY_INVALID", "An ontology is missing, has no loadable source, or its source is unsafe or\ntoo large."},
    {OntologyImportUnavailable, "ONTOLOGY_IMPORT_UNAVAILABLE", "An ontology could not be imported for a transient reason; start a new\nTask."},
    {OntologyAlreadyImported, "ONTOLOGY_ALREADY_IMPORTED", "This ontology version is already imported into the graph."},
  )

  # Summary information about a task, as returned by ListTasks: its ID, ARN,
  # agent context, type, status, description, timestamps, status reason code
  # and message, and statistics. It omits the task's input configuration and
  # outputs, which GetTask returns.
  class TaskSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The type of the task. It is set by the `inputConfiguration` member
    # that the task was started with: `IMPORT_DATA_DICTIONARY`,
    # `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    member type_ : (AWS::Context::TaskType | ::String), "type", converter: AWS::Context::Converters::TaskType, required: true

    # **Required.**
    # The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    # and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    # is `CANCELLING` until it stops.
    member status : (AWS::Context::TaskStatus | ::String), "status", converter: AWS::Context::Converters::TaskStatus, required: true

    # **Required.**
    # The date and time when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the task was last updated, such as when its
    # status changed. Equal to `createdAt` until the task first changes.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the task, as given to StartTask.
    member description : ::String, "description"

    # The code for why the task failed. Present only when `status` is
    # `FAILED`.
    #
    # Valid values:
    #
    # - `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #   available, while the task ran.
    # - `ONTOLOGY_INVALID` - An ontology is missing, has no loadable source,
    #   or its source is unsafe or too large.
    # - `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #   because of a temporary problem. Start a new task.
    # - `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #   imported into the agent context.
    member status_reason_code : (AWS::Context::TaskStatusReasonCode | ::String), "statusReasonCode", converter: AWS::Context::Converters::TaskStatusReasonCode

    # The reason the task failed. Present only when status is FAILED.
    member status_message : ::String, "statusMessage"

    # Counts of the documents that the task analyzed and the change sets
    # that it created. The counts are final once the task is `COMPLETED`,
    # `FAILED`, or `CANCELLED`.
    member statistics : AWS::Context::TaskStatistics, "statistics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", statistics="
      @statistics.inspect(io)
      io << ">"
    end
  end

  # What a task does. Set by the `TaskInputConfiguration` member it is
  # started with.
  ::AWS::Core.define_aws_enum(::AWS::Context::TaskType, TaskType,
    {ImportDataDictionary, "IMPORT_DATA_DICTIONARY", ""},
    {ImportVerifiedQueries, "IMPORT_VERIFIED_QUERIES", ""},
    {ImportOntology, "IMPORT_ONTOLOGY", ""},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The code of the service whose quota throttled the request.
    member service_code : ::String, "serviceCode"

    # The code of the quota that throttled the request.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before you retry the request, if AWS
    # Context provides one.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied because it exceeded a request rate quota. Wait,
  # then retry the request.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # An agent context's agentic trace analysis settings.
  class TraceAnalysisConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether you allow AWS Context to use `traceAnalysisRole` to
    # analyze this agent context's agent traces, and to capture its own
    # agents' traces as `includeContextAgentTraces` specifies. Defaults to
    # `ENABLED` when you set `traceAnalysisConfig` on CreateAgentContext.
    # Setting it to `ENABLED` requires `traceAnalysisRole`. Setting it to
    # `DISABLED` removes the role. An agent context that has never set it
    # reads `ENABLED` when it has a `traceAnalysisRole`, and `DISABLED`
    # otherwise.
    member status : (AWS::Context::TraceAnalysisStatus | ::String), "status", converter: AWS::Context::Converters::TraceAnalysisStatus

    # The IAM role that AWS Context assumes to access the agent context's
    # connected source data when it analyzes agent traces. The role must be
    # in the same account as the agent context. Its trust policy must allow
    # the AWS Context service principal, with `aws:SourceArn` set to the
    # agent context's ARN and `aws:SourceAccount` set to its account. You
    # must have `iam:PassRole` permission on the role to pass it to AWS
    # Context. Otherwise, the request fails with `AccessDeniedException`.
    # Required to set `status` to `ENABLED`. You can't set it while `status`
    # is `DISABLED`.
    member trace_analysis_role : ::String, "traceAnalysisRole"

    # Specifies whether trace analysis includes traces from the agents built
    # into AWS Context, such as the retrieval agent. Uses
    # `traceAnalysisRole` and takes effect only while `status` is `ENABLED`.
    # An agent context that has never set it reads `ENABLED`.
    member include_context_agent_traces : (AWS::Context::ContextAgentTracesStatus | ::String), "includeContextAgentTraces", converter: AWS::Context::Converters::ContextAgentTracesStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::TraceAnalysisStatus, TraceAnalysisStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The trace schema of the documents in a PutTrace request.
  ::AWS::Core.define_aws_enum(::AWS::Context::TraceFormat, TraceFormat,
    {Otel, "OTEL", ""},
    {Anthropic, "ANTHROPIC", ""},
    {BedrockConverse, "BEDROCK_CONVERSE", ""},
    {Kiro, "KIRO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Context::TraversalDirection, TraversalDirection,
    {Outgoing, "OUTGOING", "Follow edges pointing away from the current node (source -> target)."},
    {Incoming, "INCOMING", "Follow edges pointing toward the current node (target -> source)."},
    {Both, "BOTH", "Follow edges in both directions."},
  )

  # The traversal settings for TraverseAgentContext: which edge types to
  # follow, in which direction, and how deep.
  class TraversalStrategy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Direction of edge traversal.
    #
    # Valid values:
    #
    # - `OUTGOING` - Follow edges pointing away from the current node
    #   (source -> target).
    # - `INCOMING` - Follow edges pointing toward the current node (target
    #   -> source).
    # - `BOTH` - Follow edges in both directions.
    member direction : (AWS::Context::TraversalDirection | ::String), "direction", converter: AWS::Context::Converters::TraversalDirection, required: true

    # **Required.**
    # The maximum traversal depth from the seed node, from 1 to 3.
    member max_depth : ::Int32, "maxDepth", required: true

    # Edge types to follow. When omitted, all edge types are traversed.
    member edge_types : ::Array(::String), "edgeTypes"

    define_shape_methods
  end

  # The request for TraverseAgentContext.
  class TraverseAgentContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Maximum total neighbors to return per page.
    member max_results : ::Int32, "maxResults"

    # Opaque continuation token from a prior response. Omit on the first
    # page.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The agent context to traverse, by ID or full Amazon Resource Name
    # (ARN).
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The ID of the seed node to start traversal from.
    member node_id : ::String, "nodeId", required: true

    # **Required.**
    # Traversal directives: which edge types to follow, direction, and max
    # depth.
    member traversal_strategy : AWS::Context::TraversalStrategy, "traversalStrategy", required: true

    define_shape_methods
  end

  # The response of TraverseAgentContext.
  class TraverseAgentContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The neighbors reached from the seed node.
    member items : ::Array(AWS::Context::NeighborNode), "items", required: true

    # Pagination cursor for the next page. Absent when there are no more
    # results.
    member next_token : ::String, "nextToken"

    # Present when the end user must authorize access to a third-party
    # resource before the traversal can run. In that case, `items` is empty.
    # Show `authorizationUrl` to the end user, and retry after the user
    # consents. Through the agent context's MCP server, you receive this as
    # an MCP elicitation request that contains the URL.
    member authorization_required : AWS::Context::AuthorizationRequired, "authorizationRequired"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", authorization_required="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A policy that routed the change set to review.
  class TriggeringPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy that routed the change set to review.
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  # An identity source to trust. Set exactly one member. An ARN of any other
  # resource type is a ValidationException.
  module TrustedIdentitySource
    module Readers
      define_variant_readers(
        {as_identity_store_arn, Variants::IdentityStoreArn, ::String},
        {as_identity_provider_arn, Variants::IdentityProviderArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An IAM Identity Center identity store ARN, for example
      # `arn:aws:identitystore::111122223333:identitystore/d-1234567890`. IAM
      # Identity Center DescribeInstance returns it as `IdentityStoreArn`.
      class IdentityStoreArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identity_store_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("identityStoreArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An IAM OIDC or SAML identity provider ARN, for example
      # `arn:aws:iam::111122223333:oidc-provider/example.com`.
      class IdentityProviderArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identity_provider_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("identityProviderArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::IdentityStoreArn | Variants::IdentityProviderArn | Unknown

    define_variant_factories(
      {identity_store_arn, IdentityStoreArn, ::String},
      {identity_provider_arn, IdentityProviderArn, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "identityStoreArn"    then Variants::IdentityStoreArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "identityProviderArn" then Variants::IdentityProviderArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                            (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TrustedIdentitySource", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TrustedIdentitySource", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource to untag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove, 1–200 per request.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateAgentContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context to update, by its ID or ARN.
    member agent_context_id : ::String, "agentContextId", required: true

    # The new name. If you omit it, the name is unchanged.
    member name : ::String, "name"

    # The new description. Absent leaves the description unchanged. An empty
    # string removes it.
    member description : ::String, "description"

    # The connection mappings for this agent context, 0–20 entries. If you
    # provide a list, it replaces the stored set: AWS Context removes
    # entries that are not in the list, adds new entries, and overwrites
    # retained entries with exactly the values that you provide, without
    # merging fields. An empty list removes all connection links. If you
    # omit this member, the existing links are unchanged.
    #
    # Each newly referenced connection must exist, be owned by your account,
    # and be `ACTIVE`. Order is significant. When several connections reach
    # the same AWS Glue Data Catalog table, AWS Context tries the connection
    # mapped first, with its own access, and then the next.
    member connection_mappings : ::Array(AWS::Context::ConnectionMapping), "connectionMappings"

    # Merged into the agent context's trace analysis settings: an absent
    # member leaves its stored value unchanged. `status` ENABLED requires a
    # role, supplied here or already on the agent context. A role supplied
    # without `status` requires the agent context's `status` to read
    # ENABLED.
    member trace_analysis_config : AWS::Context::TraceAnalysisConfig, "traceAnalysisConfig"

    # Merged into the agent context's workforce sign-in settings: an absent
    # member leaves its stored value unchanged. `signInUrl` replaces the
    # stored URL and reads ENABLED. `status` DISABLED removes the stored
    # URL. `status` ENABLED requires a URL, supplied here or already on the
    # agent context.
    member workforce_sign_in_config : AWS::Context::WorkforceSignInConfig, "workforceSignInConfig"

    # Merged into the agent context's entity resolution settings: an absent
    # member leaves its stored value unchanged.
    member entity_resolution_config : AWS::Context::EntityResolutionConfig, "entityResolutionConfig"

    # Identity sources to trust in addition to your account. A present list
    # replaces the stored list, `[]` clears it so only your account is
    # trusted, and an absent field leaves it unchanged. Order is not
    # significant: a list with the stored entries in another order changes
    # nothing. A change takes effect within about a minute.
    member trusted_identity_sources : ::Array(AWS::Context::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::Context::TrustedIdentitySource::JSONArrayConverter

    define_shape_methods
  end

  # An agent context, as returned by CreateAgentContext, GetAgentContext,
  # and UpdateAgentContext.
  class UpdateAgentContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's opaque ID.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the agent context, in the form
    # `arn::context:::agent-context/`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the agent context. If you didn't specify a name when you
    # created it, the name is `default`.
    member name : ::String, "name", required: true

    # **Required.**
    # The agent context's lifecycle status.
    #
    # Valid values:
    #
    # - `CREATING` - The agent context is being created.
    # - `ACTIVE` - The agent context is ready to use.
    # - `UPDATING` - The agent context is being updated.
    # - `DELETING` - The agent context is being deleted.
    # - `FAILED` - The agent context failed.
    member status : (AWS::Context::AgentContextStatus | ::String), "status", converter: AWS::Context::Converters::AgentContextStatus, required: true

    # **Required.**
    # The date and time when the agent context was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The agent context's encryption settings.
    member encryption_config : AWS::Context::EncryptionConfig, "encryptionConfig", required: true

    # A human-readable description, if one was set.
    member description : ::String, "description"

    # The agent context's connection mappings.
    member connection_mappings : ::Array(AWS::Context::ConnectionMapping), "connectionMappings"

    # The agent context's trace analysis settings.
    member trace_analysis_config : AWS::Context::TraceAnalysisConfig, "traceAnalysisConfig"

    # How your employees sign in to this agent context's MCP server through
    # your identity provider (workforce sign-in). `status` reads ENABLED
    # while a sign-in URL is stored, DISABLED otherwise.
    member workforce_sign_in_config : AWS::Context::WorkforceSignInConfig, "workforceSignInConfig"

    # The agent context's entity resolution settings. Populated on every
    # response path that returns the resource.
    member entity_resolution_config : AWS::Context::EntityResolutionConfig, "entityResolutionConfig"

    # The Model Context Protocol (MCP) server URL to give your employees
    # while workforce sign-in is `ENABLED`. The URL is the agent context's
    # MCP endpoint, with `workforceSignInConfig.signInUrl` as its
    # `login_hint` query parameter and the ID that AWS Context assigns to
    # that sign-in URL as its `tenantId` query parameter. Absent while
    # workforce sign-in is `DISABLED`.
    member mcp_server_url : ::String, "mcpServerUrl"

    # Identity sources this agent context trusts in addition to its owner's
    # account. Absent or empty: only the owner's account is trusted.
    member trusted_identity_sources : ::Array(AWS::Context::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::Context::TrustedIdentitySource::JSONArrayConverter

    define_shape_methods
  end

  class UpdateChangeSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The change set to edit: the `changeSetId` that GetCurationProposal
    # returns.
    member change_set_id : ::String, "changeSetId", required: true

    # **Required.**
    # The agent context that the change set belongs to, by its ID or ARN.
    # AWS Context authorizes the request on this agent context's ARN. If the
    # change set belongs to another agent context, the request fails with
    # `ResourceNotFoundException`.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The change set version that you read with GetChangeSet. The edit
    # applies only if it's still the latest version. Otherwise, the request
    # fails with `ConflictException`.
    member change_set_version : ::Int32, "changeSetVersion", required: true

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. For 8 hours, a retry of the same request with the
    # same token returns the change set's latest version without writing
    # again, and the same token used for another change set or a different
    # request returns a `ValidationException`.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Operations to remove, copied unchanged from `ListChangeSetOperations`.
    # A retry must resend the same list with the same clientToken.
    member operations_to_remove : ::Array(AWS::Context::ChangeSetOperation::Type), "operationsToRemove", converter: AWS::Context::ChangeSetOperation::JSONArrayConverter, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " change_set_id="
      @change_set_id.inspect(io)
      io << ", agent_context_id="
      @agent_context_id.inspect(io)
      io << ", change_set_version="
      @change_set_version.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", operations_to_remove="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The change set version the edit created. Read its operations with
  # ListChangeSetOperations.
  class UpdateChangeSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent context's ID.
    member agent_context_id : ::String, "agentContextId", required: true

    # **Required.**
    # The status of the change set. Valid values:
    #
    # - `DRAFT` - AWS Context is evaluating the change set against the agent
    #   context's curation policies.
    # - `PENDING` - Held for review as a curation proposal. While the change
    #   set is `PENDING`, you can remove operations from it with
    #   `UpdateChangeSet`.
    # - `AUTHORIZED` - The change set is approved, and AWS Context is
    #   applying it.
    # - `SUPPRESSED` - AWS Context won't apply the change set, because a
    #   curation policy denied it or its curation proposal was closed
    #   without approval.
    # - `PUBLISHED` - AWS Context applied the change set to the agent
    #   context.
    # - `FAILED` - AWS Context couldn't apply the change set.
    #
    # `SUPPRESSED` and `PUBLISHED` are final. A `FAILED` change set can
    # still change to `PUBLISHED` or `PENDING` if AWS Context retries
    # applying it. New values can be added, so handle a status that you
    # don't recognize.
    member status : (AWS::Context::ChangeSetStatus | ::String), "status", converter: AWS::Context::Converters::ChangeSetStatus, required: true

    # **Required.**
    # The date and time when the change set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the change set was last updated, such as when
    # its status changed or its operations were edited.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The change set's opaque instance ID. Requests take it as
    # `changeSetId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The version the edit created. Pass it to the next UpdateChangeSet.
    member change_set_version : ::Int32, "changeSetVersion", required: true

    # See `AccessControl`. The service returns it on every item.
    #
    # Valid values:
    #
    # - `ACL_RESTRICTED` - Only an allowed end user can read the content
    #   (its operations), and the change set can't be edited. Every caller
    #   can read its metadata, and its proposal's `title` names no nodes or
    #   edges.
    # - `NO_ACL` - Every caller can read the content.
    member access_control : (AWS::Context::AccessControl | ::String), "accessControl", converter: AWS::Context::Converters::AccessControl

    # The activity that generated the change set. A change set that an
    # `IMPORT_ONTOLOGY` task writes carries `IMPORT_ONTOLOGY_TASK`, and one
    # that a `CreateChangeSet` call makes carries `DIRECT_MODIFICATION`. A
    # sync of a connected data source's own metadata, such as an AWS Glue
    # Data Catalog sync, carries `DATA_SOURCE_INGESTION`. To list the change
    # sets that carry a value, filter `ListChangeSets` on it.
    #
    # This member can be absent, so handle a change set that has no
    # activity. For example, it's absent on a change set that records a
    # connection's removal, on a change set that AWS Context wrote when it
    # loaded an ontology's schema, and on a change set whose activity this
    # API version doesn't recognize.
    member generated_by : (AWS::Context::Activity | ::String), "generatedBy", converter: AWS::Context::Converters::Activity

    # Why AWS Context created or closed the change set, for example because
    # a connection was removed from the agent context. AWS Context keeps it
    # across later status changes, including a curator's decision. Absent
    # when AWS Context gave no reason.
    member status_reason : AWS::Context::StatusReason, "statusReason"

    define_shape_methods
  end

  class UpdateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connection to update, by its ID (which starts with `conn-`) or its
    # ARN.
    member connection_id : ::String, "connectionId", required: true

    # The new name. If you omit it, the name is unchanged.
    member name : ::String, "name"

    # The new ingestion scope for the connection. If you omit it, the
    # existing scope is unchanged. The rules of
    # `CreateConnectionRequest.scope` apply, with the following additions:
    #
    # - A `DATABRICKS` or `SNOWFLAKE` scope names at most one
    #   `databricksCatalog` or `snowflakeDatabase`, unless the existing
    #   scope already names each one.
    # - If the stored scope has a selector with a `glueService` segment, the
    #   new scope can't be empty. Every selector that it adds must also have
    #   a `glueService` segment. Otherwise, the request fails with
    #   `ValidationException`. You can keep a selector that the stored scope
    #   already has, so resending the stored scope unchanged succeeds.
    member scope : AWS::Context::DataSourceScope, "scope"

    # The updated access configuration for the data source. If you omit it,
    # the existing configuration is unchanged. If you provide one, it
    # replaces the stored configuration, including its variant.
    #
    # For `DATABRICKS` and `SNOWFLAKE`, a configuration with no variant
    # clears a stored `iamRole`, and the connection is then returned with no
    # `accessConfig`.
    #
    # For `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`, you cannot add
    # or remove the `iamRole`. An update that adds an `iamRole` to a
    # connection stored without one fails with `ValidationException`. So
    # does an update that provides a configuration without `iamRole` for a
    # connection that has one. You can replace a stored role with another
    # role. To change how such a connection reads its data source, delete
    # the connection and create it again.
    member access_config : AWS::Context::AccessConfig::Type, "accessConfig", converter: AWS::Context::AccessConfig

    # The new sync schedule for a `DATABRICKS` or `SNOWFLAKE` source. If you
    # omit it, the existing schedule is unchanged. Not accepted for
    # `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections.
    member sync_schedule : AWS::Context::SyncSchedule::Type, "syncSchedule", converter: AWS::Context::SyncSchedule

    # **Required.**
    # The ingestion configuration: the IAM role that a data producer assumes
    # to push data into this connection. Required on every update, so that
    # an existing connection always has an ingestion role that AWS Context
    # can authorize. You must have `iam:PassRole` permission to pass this
    # role to the data producer, and the role must be in your account. You
    # can't clear the role.
    member ingestion_config : AWS::Context::IngestionConfig, "ingestionConfig", required: true

    # The AWS Glue connection for each `redshiftNamespace`, and for each
    # `rdsInstance` and `rdsDatabase` pair, in `scope`. If you omit it, the
    # stored list is kept. A list replaces the stored list, and an empty
    # list clears it. If the update changes `scope`, or changes the role of
    # a connection to another account's catalog, AWS Context validates the
    # kept list again. The rules are those of
    # `CreateConnectionRequest.glueConnectionMappings`. You can't change the
    # list of a `SNOWFLAKE` connection, which is keyed by
    # `snowflakeDatabase`: omit it or send it unchanged.
    member glue_connection_mappings : ::Array(AWS::Context::GlueConnectionMapping), "glueConnectionMappings"

    # Specifies whether to publish a third-party connection created with
    # `publish: false`. If `true`, AWS Context configures catalog
    # synchronization. The connection moves to ACTIVE when AWS Glue finishes
    # provisioning the managed crawler. This has no effect on an ACTIVE
    # connection. `false` is not accepted, because a connection can't be
    # unpublished. Delete the connection instead.
    member publish : ::Bool, "publish"

    define_shape_methods
  end

  # A connection, as returned by CreateConnection, GetConnection, and
  # UpdateConnection. `id`, `arn`, `name`, `dataSource`, `status`,
  # `createdAt`, and `updatedAt` are always present. Every other member is
  # optional.
  class UpdateConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the connection.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the connection.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the connection. You set it when you create the connection
    # and can change it with UpdateConnection. Uses the same constraints as
    # an agent context name. Always present.
    member name : ::String, "name", required: true

    # **Required.**
    # The typed reference to the external data source that this connection
    # binds to. Its `type`, the authoritative kind of data source, is in
    # `dataSource.type`.
    member data_source : AWS::Context::DataSourceReference, "dataSource", required: true

    # **Required.**
    # The connection's status. Valid values:
    #
    # - `CREATING` - Validation or provisioning is still in progress.
    # - `ACTIVE` - The data source is reachable and, for a `DATABRICKS` or
    #   `SNOWFLAKE` connection, AWS Glue has provisioned catalog
    #   synchronization and returned its crawler ARN. This doesn't mean that
    #   a crawl has started or completed.
    # - `UPDATING` - The connection is being updated.
    # - `DELETING` - The connection is being deleted.
    # - `FAILED` - Validation or provisioning failed, and the connection
    #   can't recover.
    member status : (AWS::Context::ConnectionStatus | ::String), "status", converter: AWS::Context::Converters::ConnectionStatus, required: true

    # **Required.**
    # The date and time when the connection was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The hierarchical subset of the data source this connection ingests.
    member scope : AWS::Context::DataSourceScope, "scope"

    # Per-connection access configuration: the IAM role used for data
    # access.
    member access_config : AWS::Context::AccessConfig::Type, "accessConfig", converter: AWS::Context::AccessConfig

    # The effective sync schedule. Present for `DATABRICKS` and `SNOWFLAKE`
    # connections (`DAILY` if you didn't specify one). Absent for
    # `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections, which
    # are event-driven.
    member sync_schedule : AWS::Context::SyncSchedule::Type, "syncSchedule", converter: AWS::Context::SyncSchedule

    # The connection's ingestion configuration (the IAM role a data producer
    # assumes to push into this connection). Absent when no ingestion role
    # is configured.
    member ingestion_config : AWS::Context::IngestionConfig, "ingestionConfig"

    # The AWS Glue connection for each `redshiftNamespace`, each
    # `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    # `scope`. Absent when none is configured.
    member glue_connection_mappings : ::Array(AWS::Context::GlueConnectionMapping), "glueConnectionMappings"

    # The reason the connection is FAILED. Absent in every other status.
    member failure : AWS::Context::ConnectionFailure, "failure"

    # The last milestone a third-party connection's lifecycle reached.
    # Present in two statuses: CREATING, where it shows the resources
    # provisioned so far, and DELETING, where it shows the resources removed
    # so far. Absent in every other status and while nothing has been done
    # yet in the current direction. CREATING at GLUE_CONNECTION_VALIDATED on
    # a connection created with `publish: false` means it is waiting for
    # UpdateConnection `publish: true`.
    member sub_status : (AWS::Context::ResourceSubStatus | ::String), "subStatus", converter: AWS::Context::Converters::ResourceSubStatus

    define_shape_methods
  end

  class UpdateCurationPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Makes a retry safe: the same token with the same parameters returns
    # the current policy instead of a ConflictException. A token used with
    # different parameters is a ValidationException whose message names
    # `clientToken`, checked first. A retry with the same parameters after
    # the policy was deleted is a ConflictException.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the curation policy to update.
    member curation_policy_id : ::String, "curationPolicyId", required: true

    # **Required.**
    # The `revisionId` of the working copy that you edited, as you last read
    # it. If a concurrent edit advanced the revision, the request fails with
    # `ConflictException`.
    member revision_id : ::String, "revisionId", required: true

    # The new name. If you omit it, the name is unchanged. This operation
    # updates only the members that you include. You can't use it to clear
    # an optional member.
    member name : ::String, "name"

    # The new description. If you omit it, the description is unchanged.
    member description : ::String, "description"

    # The new Cedar policy document. If you omit it, the document is
    # unchanged.
    member policy_document : ::String, "policyDocument"

    # The new auto-reject window, in seconds, from 86,400 (1 day) to
    # 15,552,000 (180 days). If you omit it, the window is unchanged. You
    # can't clear it with this operation.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateCurationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the curation policy. Requests take it as `curationPolicyId`.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the curation policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the curation policy.
    member name : ::String, "name", required: true

    # **Required.**
    # An opaque revision token for the working copy. Pass it as `revisionId`
    # on `UpdateCurationPolicy`. The update applies only if the token still
    # matches the current working copy.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The date and time when the curation policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource last changed. Equal to `createdAt` until the first
    # update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The policy's rules, as a Cedar policy document: the rule the engine
    # evaluates. Always present on the resource.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The policy's status.
    #
    # Valid values:
    #
    # - `DRAFT` - The policy has never been published, so no agent context
    #   enforces it.
    # - `ACTIVE` - The policy has a published version, which the agent
    #   contexts associated with it enforce.
    # - `DELETED` - The policy is deleted. Nothing enforces it, and only
    #   GetCurationPolicy still returns it.
    member status : (AWS::Context::CurationPolicyStatus | ::String), "status", converter: AWS::Context::Converters::CurationPolicyStatus, required: true

    # Newest published version. Absent until the policy's first version is
    # created (a DRAFT that has never been published has no version).
    member last_published_version : ::String, "lastPublishedVersion"

    # The number of seconds that a proposal held for review under this
    # policy can wait for a decision before AWS Context rejects it with
    # `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    # 15,552,000 seconds (180 days). Absent if proposals held under this
    # policy are never rejected automatically.
    member auto_reject_after_seconds : ::Int64, "autoRejectAfterSeconds"

    # The description of the curation policy.
    member description : ::String, "description"

    define_shape_methods
  end

  # The operation `update` of a `ChangeSetOperation`. Its `properties` keys
  # mean what they mean on `PutOperation`. An update of a node merges into
  # the stored node: only the properties that you include change, and the
  # others are kept.
  class UpdateOperation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The node or edge to change. A node's ID is built from its `nodeType`
    # and identity properties, so `entity.nodeId` is a placeholder that must
    # differ for each node in one write.
    member entity : AWS::Context::Entity::Type, "entity", converter: AWS::Context::Entity, required: true

    # **Required.**
    # The properties to set, up to 50. `{}` when there are none.
    # `ListChangeSetOperations` lists them as it lists those of
    # `PutOperation`.
    member properties : ::Hash(::String, AWS::Context::AnyValue::Type), "properties", converter: AWS::Context::AnyValue::JSONHashValueConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity="
      @entity.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # **Required.**
    # The reason that the input failed validation. Valid values:
    #
    # - `unknownOperation` - The operation isn't recognized.
    # - `cannotParse` - The request couldn't be parsed.
    # - `fieldValidationFailed` - One or more fields failed validation.
    #   `fieldList` describes them.
    # - `other` - Another reason. `message` describes it.
    member reason : (AWS::Context::ValidationExceptionReason | ::String), "reason", converter: AWS::Context::Converters::ValidationExceptionReason

    # The fields that failed validation, each with a message that describes
    # why.
    member field_list : ::Array(AWS::Context::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints of the operation. Correct the
  # input before you retry the request.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # Describes a field in the request that failed validation.
  class ValidationExceptionField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # A message that describes why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  # Contains the settings for workforce sign-in. Your employees can sign in
  # to an agent context's Model Context Protocol (MCP) server through your
  # own identity provider. While ENABLED, the resource's `mcpServerUrl`
  # carries `signInUrl` as its `login_hint`, so an MCP client that connects
  # without credentials is sent to that identity provider to sign in.
  #
  # On `UpdateAgentContext`, AWS Context merges the members that you send
  # into the stored settings. Setting `status` to DISABLED clears them.
  class WorkforceSignInConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Whether workforce sign-in is on. Reads ENABLED while a `signInUrl` is
    # stored, DISABLED otherwise. On Create, a config with a `signInUrl`
    # defaults to ENABLED. On Update, DISABLED removes the stored
    # `signInUrl`. ENABLED requires a `signInUrl`, supplied in the same
    # request or already stored on the resource.
    member status : (AWS::Context::WorkforceSignInStatus | ::String), "status", converter: AWS::Context::Converters::WorkforceSignInStatus

    # The URL that starts a sign-in to your AWS application at the identity
    # provider. For example, an Okta application link, a Microsoft Entra My
    # Apps link, or an IAM Identity Center access portal URL. HTTPS only, a
    # single line with no whitespace, 9 to 2048 characters. Sent alone, it
    # replaces the stored URL and turns sign-in ENABLED. It cannot be sent
    # together with `status` DISABLED in the same request.
    member sign_in_url : ::String, "signInUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Context::WorkforceSignInStatus, WorkforceSignInStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )
end
