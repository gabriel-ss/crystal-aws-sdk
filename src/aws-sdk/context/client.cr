require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Context
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Context", "context", config, sdk_id: "Context")
    end

    private RETRYABLE_ERRORS_ACCEPTCURATIONPROPOSAL       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTCURATIONPROPOSAL      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_AGENTICRETRIEVE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_AGENTICRETRIEVE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATECURATIONPOLICY      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATECURATIONPOLICY     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELONTOLOGYINDUCTION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELONTOLOGYINDUCTION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELTASK                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELTASK                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAGENTCONTEXT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAGENTCONTEXT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECHANGESET              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECHANGESET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONNECTION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECONNECTION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECURATIONPOLICY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECURATIONPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECURATIONPOLICYVERSION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECURATIONPOLICYVERSION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEONTOLOGY               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEONTOLOGY              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAGENTCONTEXT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAGENTCONTEXT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONNECTION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECONNECTION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECURATIONPOLICY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECURATIONPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEONTOLOGY               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEONTOLOGY              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEONTOLOGYINDUCTION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEONTOLOGYINDUCTION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATECURATIONPOLICY   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATECURATIONPOLICY  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_EXECUTESQL                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_EXECUTESQL                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAGENTCONTEXT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAGENTCONTEXT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCHANGESET                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCHANGESET                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONNECTION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCURATIONPOLICY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCURATIONPOLICY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCURATIONPROPOSAL          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCURATIONPROPOSAL         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETONTOLOGY                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETONTOLOGY                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETONTOLOGYINDUCTION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETONTOLOGYINDUCTION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTASK                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTASK                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAGENTCONTEXTS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAGENTCONTEXTS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHANGESETOPERATIONS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHANGESETOPERATIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHANGESETS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHANGESETS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONNECTIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCURATIONPOLICIES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCURATIONPOLICIES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCURATIONPROPOSALS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCURATIONPROPOSALS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTONTOLOGIES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTONTOLOGIES              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTONTOLOGYINDUCTIONS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTONTOLOGYINDUCTIONS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTASKS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTASKS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTTRACE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTTRACE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTCURATIONPROPOSAL       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTCURATIONPROPOSAL      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHAGENTCONTEXT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHAGENTCONTEXT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTONTOLOGYINDUCTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTONTOLOGYINDUCTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTTASK                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTTASK                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TRAVERSEAGENTCONTEXT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TRAVERSEAGENTCONTEXT        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAGENTCONTEXT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAGENTCONTEXT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECHANGESET              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECHANGESET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONNECTION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECONNECTION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECURATIONPOLICY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECURATIONPOLICY        = ::Set(::String){"ThrottlingException"}
    # Accepts a curation proposal and applies its change to the agent
    # context.
    cbor_operation accept_curation_proposal, "AcceptCurationProposal", ::AWS::Context::AcceptCurationProposalRequest, ::AWS::Context::AcceptCurationProposalResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTCURATIONPROPOSAL, throttling_error_codes: THROTTLING_ERRORS_ACCEPTCURATIONPROPOSAL},
      idempotency_token: true

    # Retrieves ranked context from an agent context for a natural-language
    # question, in a single response. Send the question as a user message in
    # `messages` and read the ranked `retrievedContext`. AWS Context
    # searches and traverses the agent context for you until it has gathered
    # enough context or reaches `maxIterations`. Prefer this over
    # SearchAgentContext when finding the context needs more than one search
    # or hop. To stream progress and receive a generated answer, use
    # AgenticRetrieveStream.
    cbor_operation agentic_retrieve, "AgenticRetrieve", ::AWS::Context::AgenticRetrieveRequest, ::AWS::Context::AgenticRetrieveResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_AGENTICRETRIEVE, throttling_error_codes: THROTTLING_ERRORS_AGENTICRETRIEVE}

    # Associates a curation policy with an agent context. The agent context
    # enforces the policy's latest published version, including versions
    # published later. Returns the association.
    cbor_operation associate_curation_policy, "AssociateCurationPolicy", ::AWS::Context::AssociateCurationPolicyRequest, ::AWS::Context::AssociateCurationPolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATECURATIONPOLICY, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATECURATIONPOLICY}

    # Cancels an ontology induction that is still `INDUCING`. The
    # induction's status changes to `CANCELLED`, and no ontology is created.
    cbor_operation cancel_ontology_induction, "CancelOntologyInduction", ::AWS::Context::CancelOntologyInductionRequest, ::AWS::Context::CancelOntologyInductionResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELONTOLOGYINDUCTION, throttling_error_codes: THROTTLING_ERRORS_CANCELONTOLOGYINDUCTION}

    # Cancels a task that is `PENDING` or `IN_PROGRESS`. The task moves to
    # `CANCELLING`, and then to `CANCELLED` when it stops. AWS Context keeps
    # the change sets that the task already created. Canceling a `CANCELLED`
    # task returns it unchanged. Canceling a `CANCELLING` task returns it
    # unchanged, unless the task's work has already stopped, in which case
    # the cancel completes and the task is returned as `CANCELLED`.
    # Canceling a `COMPLETED` or `FAILED` task fails with
    # `ConflictException`.
    cbor_operation cancel_task, "CancelTask", ::AWS::Context::CancelTaskRequest, ::AWS::Context::CancelTaskResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELTASK, throttling_error_codes: THROTTLING_ERRORS_CANCELTASK}

    # Creates an agent context over one or more connections. Creation is
    # asynchronous. GetAgentContext returns its status.
    cbor_operation create_agent_context, "CreateAgentContext", ::AWS::Context::CreateAgentContextRequest, ::AWS::Context::CreateAgentContextResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAGENTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_CREATEAGENTCONTEXT},
      idempotency_token: true

    # Proposes a change to an agent context, as ChangeSetOperation items
    # (the same items that ListChangeSetOperations returns), each setting
    # one of `put`, `update`, or `delete`.
    cbor_operation create_change_set, "CreateChangeSet", ::AWS::Context::CreateChangeSetRequest, ::AWS::Context::CreateChangeSetResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECHANGESET, throttling_error_codes: THROTTLING_ERRORS_CREATECHANGESET},
      idempotency_token: true

    # Creates a connection to a data source, such as an AWS Glue Data
    # Catalog, an Amazon Bedrock knowledge base, or a third-party data
    # catalog through an AWS Glue connection. GetConnection returns the
    # connection's status.
    cbor_operation create_connection, "CreateConnection", ::AWS::Context::CreateConnectionRequest, ::AWS::Context::CreateConnectionResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONNECTION, throttling_error_codes: THROTTLING_ERRORS_CREATECONNECTION},
      idempotency_token: true

    # Creates a curation policy, which decides which changes to an agent
    # context are held for review as curation proposals instead of applied
    # automatically. The policy starts as an unpublished draft. The agent
    # contexts associated with it enforce it once
    # CreateCurationPolicyVersion publishes it.
    cbor_operation create_curation_policy, "CreateCurationPolicy", ::AWS::Context::CreateCurationPolicyRequest, ::AWS::Context::CreateCurationPolicyResponse,
      errors: [ConflictException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECURATIONPOLICY, throttling_error_codes: THROTTLING_ERRORS_CREATECURATIONPOLICY},
      idempotency_token: true

    # Publishes a curation policy's working copy as a new, immutable
    # version. The agent contexts associated with the policy start enforcing
    # the new version. Returns the updated policy.
    cbor_operation create_curation_policy_version, "CreateCurationPolicyVersion", ::AWS::Context::CreateCurationPolicyVersionRequest, ::AWS::Context::CreateCurationPolicyVersionResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECURATIONPOLICYVERSION, throttling_error_codes: THROTTLING_ERRORS_CREATECURATIONPOLICYVERSION},
      idempotency_token: true

    # Creates an ontology from an OWL ontology document. An ontology defines
    # the types of nodes and edges in an agent context. Returns the new
    # ontology's ID and ARN.
    cbor_operation create_ontology, "CreateOntology", ::AWS::Context::CreateOntologyRequest, ::AWS::Context::CreateOntologyResponse,
      errors: [ConflictException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEONTOLOGY, throttling_error_codes: THROTTLING_ERRORS_CREATEONTOLOGY},
      idempotency_token: true

    # Deletes an agent context. Deletion is asynchronous. An agent context
    # that does not exist or is already being deleted returns
    # ResourceNotFoundException.
    cbor_operation delete_agent_context, "DeleteAgentContext", ::AWS::Context::DeleteAgentContextRequest, ::AWS::Context::DeleteAgentContextResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAGENTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_DELETEAGENTCONTEXT}

    # Deletes a connection. While any agent context still uses the
    # connection, the request fails with `ConflictException`. Remove the
    # connection from each agent context with UpdateAgentContext, and wait
    # until AWS Context has removed the connection's data from the agent
    # context, before you retry. For a `DATABRICKS` or `SNOWFLAKE`
    # connection, `deletionMode` specifies whether AWS Context also deletes
    # the AWS Glue connection. If the connection stays `DELETING`, call
    # DeleteConnection again to finish the cleanup. Deleting a connection
    # that doesn't exist or is already being deleted succeeds, so you can
    # safely retry.
    cbor_operation delete_connection, "DeleteConnection", ::AWS::Context::DeleteConnectionRequest, ::AWS::Context::DeleteConnectionResponse,
      errors: [ConflictException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTION, throttling_error_codes: THROTTLING_ERRORS_DELETECONNECTION}

    # Deletes a curation policy. While the policy is associated with any
    # agent context, the request fails with `ConflictException`.
    # Disassociate it with DisassociateCurationPolicy first. You can't
    # delete a default policy that AWS Context created in your account: the
    # request fails with `ConflictException`. Disassociate it instead. After
    # the delete, GetCurationPolicy returns the policy with status
    # `DELETED`, and ListCurationPolicies doesn't return it. Deleting a
    # policy that is already deleted succeeds.
    cbor_operation delete_curation_policy, "DeleteCurationPolicy", ::AWS::Context::DeleteCurationPolicyRequest, ::AWS::Context::DeleteCurationPolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECURATIONPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETECURATIONPOLICY}

    # Deletes an ontology that you own and all of its versions. You can't
    # delete an AWS managed ontology. While an agent context maps the
    # ontology, the request fails with `ConflictException`. Remove the
    # ontology from the agent context's connection mappings with
    # UpdateAgentContext first. If an agent context mapped the ontology in
    # the last 5 minutes, the request also fails with `ConflictException`,
    # and you can retry later. A `DRAFT` ontology that an induction created
    # is deleted together with its induction. Deleting an ontology that is
    # already deleted succeeds. AWS Context never reuses the ID of a deleted
    # ontology.
    cbor_operation delete_ontology, "DeleteOntology", ::AWS::Context::DeleteOntologyRequest, ::AWS::Context::DeleteOntologyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEONTOLOGY, throttling_error_codes: THROTTLING_ERRORS_DELETEONTOLOGY}

    # Deletes an ontology induction. You can delete a `FAILED` or
    # `CANCELLED` induction, or one whose ontology is `PUBLISHED` or was
    # deleted after it was published. While the induction is `INDUCING`, or
    # while its ontology is still a `DRAFT`, the request fails with
    # `ConflictException`. To stop a running induction, call
    # CancelOntologyInduction first. To delete a draft ontology and its
    # induction together, call DeleteOntology. Deleting an induction doesn't
    # change its published ontology.
    cbor_operation delete_ontology_induction, "DeleteOntologyInduction", ::AWS::Context::DeleteOntologyInductionRequest, ::AWS::Context::DeleteOntologyInductionResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEONTOLOGYINDUCTION, throttling_error_codes: THROTTLING_ERRORS_DELETEONTOLOGYINDUCTION}

    # Removes the resource-based policy from an agent context.
    cbor_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Context::DeleteResourcePolicyRequest, ::AWS::Context::DeleteResourcePolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPOLICY}

    # Disassociates a curation policy from an agent context, so the agent
    # context stops enforcing it.
    cbor_operation disassociate_curation_policy, "DisassociateCurationPolicy", ::AWS::Context::DisassociateCurationPolicyRequest, ::AWS::Context::DisassociateCurationPolicyResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATECURATIONPOLICY, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATECURATIONPOLICY}

    # Runs one read-only SQL query over the tables of a connection in an
    # agent context, and returns the result as typed columns and rows. Use
    # this to read structured data directly when you can write the query
    # yourself. If the result's rows are larger than 5 MiB, the call fails
    # with `ValidationException`. Add a `LIMIT` clause or select fewer
    # columns.
    cbor_operation execute_sql, "ExecuteSql", ::AWS::Context::ExecuteSqlRequest, ::AWS::Context::ExecuteSqlResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_EXECUTESQL, throttling_error_codes: THROTTLING_ERRORS_EXECUTESQL}

    # Returns an agent context's configuration and status.
    cbor_operation get_agent_context, "GetAgentContext", ::AWS::Context::GetAgentContextRequest, ::AWS::Context::GetAgentContextResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAGENTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_GETAGENTCONTEXT}

    # Returns one change set's metadata: its `status` and the other fields
    # of the change set, without its operations. To see what the change set
    # wrote, list its operations with ListChangeSetOperations. For
    # `changeSetId`, pass a change set's `id` from ListChangeSets.
    cbor_operation get_change_set, "GetChangeSet", ::AWS::Context::GetChangeSetRequest, ::AWS::Context::GetChangeSetResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCHANGESET, throttling_error_codes: THROTTLING_ERRORS_GETCHANGESET}

    # Returns a connection's configuration and status.
    cbor_operation get_connection, "GetConnection", ::AWS::Context::GetConnectionRequest, ::AWS::Context::GetConnectionResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTION, throttling_error_codes: THROTTLING_ERRORS_GETCONNECTION}

    # Returns a curation policy's configuration, status, and policy
    # document.
    cbor_operation get_curation_policy, "GetCurationPolicy", ::AWS::Context::GetCurationPolicyRequest, ::AWS::Context::GetCurationPolicyResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCURATIONPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETCURATIONPOLICY}

    # Returns a curation proposal and a summary of the change that it holds
    # for review. ListChangeSetOperations returns the change's individual
    # operations.
    cbor_operation get_curation_proposal, "GetCurationProposal", ::AWS::Context::GetCurationProposalRequest, ::AWS::Context::GetCurationProposalResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCURATIONPROPOSAL, throttling_error_codes: THROTTLING_ERRORS_GETCURATIONPROPOSAL}

    # Returns an ontology's status and one of its versions.
    cbor_operation get_ontology, "GetOntology", ::AWS::Context::GetOntologyRequest, ::AWS::Context::GetOntologyResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETONTOLOGY, throttling_error_codes: THROTTLING_ERRORS_GETONTOLOGY}

    # Returns an ontology induction's status, and, once it is a draft, the
    # ontology it created.
    cbor_operation get_ontology_induction, "GetOntologyInduction", ::AWS::Context::GetOntologyInductionRequest, ::AWS::Context::GetOntologyInductionResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETONTOLOGYINDUCTION, throttling_error_codes: THROTTLING_ERRORS_GETONTOLOGYINDUCTION}

    # Returns the resource-based policy attached to an agent context, with
    # its revision ID.
    cbor_operation get_resource_policy, "GetResourcePolicy", ::AWS::Context::GetResourcePolicyRequest, ::AWS::Context::GetResourcePolicyResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY}

    # Returns a task's configuration, status, and results.
    cbor_operation get_task, "GetTask", ::AWS::Context::GetTaskRequest, ::AWS::Context::GetTaskResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETTASK, throttling_error_codes: THROTTLING_ERRORS_GETTASK}

    # Lists the agent contexts in your account. A page can hold fewer items
    # than `maxResults`, or none, and still return a `nextToken`. Keep
    # paging until `nextToken` is absent.
    cbor_operation list_agent_contexts, "ListAgentContexts", ::AWS::Context::ListAgentContextsRequest, ::AWS::Context::ListAgentContextsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAGENTCONTEXTS, throttling_error_codes: THROTTLING_ERRORS_LISTAGENTCONTEXTS}

    # Returns what one change set wrote: every operation it holds (the nodes
    # and relationships it adds, updates, or deletes), one page at a time,
    # in order. This is the only read that returns a change set's contents.
    cbor_operation list_change_set_operations, "ListChangeSetOperations", ::AWS::Context::ListChangeSetOperationsRequest, ::AWS::Context::ListChangeSetOperationsResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCHANGESETOPERATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCHANGESETOPERATIONS}

    # Lists an agent context's change sets that have the specified `status`,
    # newest first. Each item is a summary of the change set, without its
    # operations. To see what a change set wrote, call
    # ListChangeSetOperations with its `id` as `changeSetId`.
    cbor_operation list_change_sets, "ListChangeSets", ::AWS::Context::ListChangeSetsRequest, ::AWS::Context::ListChangeSetsResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCHANGESETS, throttling_error_codes: THROTTLING_ERRORS_LISTCHANGESETS}

    # Lists the connections in your account, most recently updated first.
    cbor_operation list_connections, "ListConnections", ::AWS::Context::ListConnectionsRequest, ::AWS::Context::ListConnectionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCONNECTIONS}

    # Lists the curation policies in your account, or the ones associated
    # with an agent context. Each item is a summary without the policy
    # document. GetCurationPolicy returns the document. If `agentContextId`
    # doesn't name an agent context in your account, the operation returns
    # an empty page instead of an error.
    cbor_operation list_curation_policies, "ListCurationPolicies", ::AWS::Context::ListCurationPoliciesRequest, ::AWS::Context::ListCurationPoliciesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCURATIONPOLICIES, throttling_error_codes: THROTTLING_ERRORS_LISTCURATIONPOLICIES}

    # Lists an agent context's curation proposals, newest first. A curation
    # proposal holds a change to the agent context for review.
    cbor_operation list_curation_proposals, "ListCurationProposals", ::AWS::Context::ListCurationProposalsRequest, ::AWS::Context::ListCurationProposalsResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCURATIONPROPOSALS, throttling_error_codes: THROTTLING_ERRORS_LISTCURATIONPROPOSALS}

    # Lists the ontologies in your account, with the status of each.
    cbor_operation list_ontologies, "ListOntologies", ::AWS::Context::ListOntologiesRequest, ::AWS::Context::ListOntologiesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTONTOLOGIES, throttling_error_codes: THROTTLING_ERRORS_LISTONTOLOGIES}

    # Lists the ontology inductions in your account.
    cbor_operation list_ontology_inductions, "ListOntologyInductions", ::AWS::Context::ListOntologyInductionsRequest, ::AWS::Context::ListOntologyInductionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTONTOLOGYINDUCTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTONTOLOGYINDUCTIONS}

    # Returns the tags on an agent context, connection, curation policy,
    # customer-owned ontology, or ontology induction.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Context::ListTagsForResourceRequest, ::AWS::Context::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Lists an agent context's tasks, newest first.
    cbor_operation list_tasks, "ListTasks", ::AWS::Context::ListTasksRequest, ::AWS::Context::ListTasksResponse,
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTTASKS}

    # Attaches a resource-based policy to an agent context, or replaces the
    # one it has. The policy controls which other accounts can call
    # operations on the agent context. Returns the policy's revision ID.
    cbor_operation put_resource_policy, "PutResourcePolicy", ::AWS::Context::PutResourcePolicyRequest, ::AWS::Context::PutResourcePolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY}

    # Submits an agent's execution traces so that AWS Context can extract
    # reusable knowledge and skills from them. Call it when an agent
    # finishes a task or session that is worth learning from. In
    # `agentContextArns`, name the agent contexts that the traces are about.
    # AWS Context analyzes the traces for each of them.
    #
    # Each `traceDocuments` entry is one raw trace document in the trace
    # schema that `format` selects. You can send 1–100 documents per call.
    # Each document can be up to 5 MiB before encoding. If you use an AWS
    # SDK, pass each document's raw bytes. If you call PutTrace through the
    # agent context's MCP server or another JSON client, send each document
    # as a base64-encoded string. To send a larger trace, split it across
    # calls that share a `sessionId`.
    #
    # `sessionId` groups related calls into one session. If you omit it, AWS
    # Context generates one and returns it in the response so that you can
    # reuse it.
    #
    # Each agent context can hold up to 100,000 trace documents. If a
    # request would exceed this quota, it fails with
    # `ServiceQuotaExceededException`, and AWS Context stores no documents.
    # If a request fails for any other reason, AWS Context might have stored
    # some of its documents. To store the rest without duplicates, retry
    # with the same `clientToken`.
    cbor_operation put_trace, "PutTrace", ::AWS::Context::PutTraceRequest, ::AWS::Context::PutTraceResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTTRACE, throttling_error_codes: THROTTLING_ERRORS_PUTTRACE},
      idempotency_token: true

    # Rejects a curation proposal. Its change is not applied to the agent
    # context.
    cbor_operation reject_curation_proposal, "RejectCurationProposal", ::AWS::Context::RejectCurationProposalRequest, ::AWS::Context::RejectCurationProposalResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTCURATIONPROPOSAL, throttling_error_codes: THROTTLING_ERRORS_REJECTCURATIONPROPOSAL},
      idempotency_token: true

    # Searches an agent context for entities matching a query. Returns
    # ranked entities with relevance scores and metadata. To see the edges
    # around a result node, pass its node ID to TraverseAgentContext.
    cbor_operation search_agent_context, "SearchAgentContext", ::AWS::Context::SearchAgentContextRequest, ::AWS::Context::SearchAgentContextResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHAGENTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_SEARCHAGENTCONTEXT}

    # Starts an ontology induction, which induces a draft ontology from the
    # documents that you provide. The induction runs asynchronously. To get
    # its status, call GetOntologyInduction. When the induction's status is
    # `DRAFT`, AWS Context has created the ontology as a `DRAFT`:
    # GetOntologyInduction returns the ontology's ID, and GetOntology
    # returns the draft. To publish the draft, use the AWS Context console.
    # Because AWS Context creates the ontology on your behalf, you need
    # `context:CreateOntology` permission in addition to
    # `context:StartOntologyInduction`. If you specify tags, you also need
    # `context:TagResource` permission.
    cbor_operation start_ontology_induction, "StartOntologyInduction", ::AWS::Context::StartOntologyInductionRequest, ::AWS::Context::StartOntologyInductionResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTONTOLOGYINDUCTION, throttling_error_codes: THROTTLING_ERRORS_STARTONTOLOGYINDUCTION},
      idempotency_token: true

    # Starts a task that imports a data dictionary, verified queries, or
    # ontologies into an agent context. The task runs asynchronously and
    # records the changes it makes as change sets. GetTask returns its
    # status.
    cbor_operation start_task, "StartTask", ::AWS::Context::StartTaskRequest, ::AWS::Context::StartTaskResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTTASK, throttling_error_codes: THROTTLING_ERRORS_STARTTASK},
      idempotency_token: true

    # Adds tags to an agent context, connection, curation policy,
    # customer-owned ontology, or ontology induction.
    cbor_operation tag_resource, "TagResource", ::AWS::Context::TagResourceRequest, ::AWS::Context::TagResourceResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Returns the neighbors of a seed node in an agent context, each with
    # its properties, hop distance, and the edges that connect it to the
    # seed. To get the seed node ID, call SearchAgentContext.
    cbor_operation traverse_agent_context, "TraverseAgentContext", ::AWS::Context::TraverseAgentContextRequest, ::AWS::Context::TraverseAgentContextResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_TRAVERSEAGENTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_TRAVERSEAGENTCONTEXT}

    # Removes tags from an agent context, connection, curation policy,
    # customer-owned ontology, or ontology induction.
    cbor_operation untag_resource, "UntagResource", ::AWS::Context::UntagResourceRequest, ::AWS::Context::UntagResourceResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates an agent context's configuration.
    cbor_operation update_agent_context, "UpdateAgentContext", ::AWS::Context::UpdateAgentContextRequest, ::AWS::Context::UpdateAgentContextResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAGENTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_UPDATEAGENTCONTEXT}

    # Drops operations from a change set that is held for curator review.
    # Returns the updated change set.
    cbor_operation update_change_set, "UpdateChangeSet", ::AWS::Context::UpdateChangeSetRequest, ::AWS::Context::UpdateChangeSetResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECHANGESET, throttling_error_codes: THROTTLING_ERRORS_UPDATECHANGESET},
      idempotency_token: true

    # Updates a connection's configuration.
    cbor_operation update_connection, "UpdateConnection", ::AWS::Context::UpdateConnectionRequest, ::AWS::Context::UpdateConnectionResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONNECTION, throttling_error_codes: THROTTLING_ERRORS_UPDATECONNECTION}

    # Updates a curation policy's working copy.
    cbor_operation update_curation_policy, "UpdateCurationPolicy", ::AWS::Context::UpdateCurationPolicyRequest, ::AWS::Context::UpdateCurationPolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECURATIONPOLICY, throttling_error_codes: THROTTLING_ERRORS_UPDATECURATIONPOLICY},
      idempotency_token: true

    def list_agent_contexts_pages(input : ListAgentContextsRequest) : ::Iterator(ListAgentContextsResponse)
      Paginators::ListAgentContexts.new(self, input)
    end

    define_kwargs_overload(:list_agent_contexts_pages, ListAgentContextsRequest, ::Iterator(ListAgentContextsResponse))

    def list_agent_contexts_each_item(input : ListAgentContextsRequest) : ::Iterator(AgentContextSummary)
      list_agent_contexts_pages(input).flat_map do |page|
        page.items || ::Array(AgentContextSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_contexts_each_item, ListAgentContextsRequest, ::Iterator(AgentContextSummary))

    def list_change_set_operations_pages(input : ListChangeSetOperationsRequest) : ::Iterator(ListChangeSetOperationsResponse)
      Paginators::ListChangeSetOperations.new(self, input)
    end

    define_kwargs_overload(:list_change_set_operations_pages, ListChangeSetOperationsRequest, ::Iterator(ListChangeSetOperationsResponse))

    def list_change_set_operations_each_item(input : ListChangeSetOperationsRequest) : ::Iterator(ChangeSetOperation::Type)
      list_change_set_operations_pages(input).flat_map do |page|
        page.items || ::Array(ChangeSetOperation::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_change_set_operations_each_item, ListChangeSetOperationsRequest, ::Iterator(ChangeSetOperation::Type))

    def list_change_sets_pages(input : ListChangeSetsRequest) : ::Iterator(ListChangeSetsResponse)
      Paginators::ListChangeSets.new(self, input)
    end

    define_kwargs_overload(:list_change_sets_pages, ListChangeSetsRequest, ::Iterator(ListChangeSetsResponse))

    def list_change_sets_each_item(input : ListChangeSetsRequest) : ::Iterator(ChangeSetSummary)
      list_change_sets_pages(input).flat_map do |page|
        page.items || ::Array(ChangeSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_change_sets_each_item, ListChangeSetsRequest, ::Iterator(ChangeSetSummary))

    def list_connections_pages(input : ListConnectionsRequest) : ::Iterator(ListConnectionsResponse)
      Paginators::ListConnections.new(self, input)
    end

    define_kwargs_overload(:list_connections_pages, ListConnectionsRequest, ::Iterator(ListConnectionsResponse))

    def list_connections_each_item(input : ListConnectionsRequest) : ::Iterator(ConnectionSummary)
      list_connections_pages(input).flat_map do |page|
        page.items || ::Array(ConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connections_each_item, ListConnectionsRequest, ::Iterator(ConnectionSummary))

    def list_curation_policies_pages(input : ListCurationPoliciesRequest) : ::Iterator(ListCurationPoliciesResponse)
      Paginators::ListCurationPolicies.new(self, input)
    end

    define_kwargs_overload(:list_curation_policies_pages, ListCurationPoliciesRequest, ::Iterator(ListCurationPoliciesResponse))

    def list_curation_policies_each_item(input : ListCurationPoliciesRequest) : ::Iterator(CurationPolicySummary)
      list_curation_policies_pages(input).flat_map do |page|
        page.items || ::Array(CurationPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_curation_policies_each_item, ListCurationPoliciesRequest, ::Iterator(CurationPolicySummary))

    def list_curation_proposals_pages(input : ListCurationProposalsRequest) : ::Iterator(ListCurationProposalsResponse)
      Paginators::ListCurationProposals.new(self, input)
    end

    define_kwargs_overload(:list_curation_proposals_pages, ListCurationProposalsRequest, ::Iterator(ListCurationProposalsResponse))

    def list_curation_proposals_each_item(input : ListCurationProposalsRequest) : ::Iterator(CurationProposalSummary)
      list_curation_proposals_pages(input).flat_map do |page|
        page.items || ::Array(CurationProposalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_curation_proposals_each_item, ListCurationProposalsRequest, ::Iterator(CurationProposalSummary))

    def list_ontologies_pages(input : ListOntologiesRequest) : ::Iterator(ListOntologiesResponse)
      Paginators::ListOntologies.new(self, input)
    end

    define_kwargs_overload(:list_ontologies_pages, ListOntologiesRequest, ::Iterator(ListOntologiesResponse))

    def list_ontologies_each_item(input : ListOntologiesRequest) : ::Iterator(OntologySummary)
      list_ontologies_pages(input).flat_map do |page|
        page.items || ::Array(OntologySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ontologies_each_item, ListOntologiesRequest, ::Iterator(OntologySummary))

    def list_ontology_inductions_pages(input : ListOntologyInductionsRequest) : ::Iterator(ListOntologyInductionsResponse)
      Paginators::ListOntologyInductions.new(self, input)
    end

    define_kwargs_overload(:list_ontology_inductions_pages, ListOntologyInductionsRequest, ::Iterator(ListOntologyInductionsResponse))

    def list_ontology_inductions_each_item(input : ListOntologyInductionsRequest) : ::Iterator(OntologyInductionSummary)
      list_ontology_inductions_pages(input).flat_map do |page|
        page.items || ::Array(OntologyInductionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ontology_inductions_each_item, ListOntologyInductionsRequest, ::Iterator(OntologyInductionSummary))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(TaskSummary)
      list_tasks_pages(input).flat_map do |page|
        page.items || ::Array(TaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(TaskSummary))

    def search_agent_context_pages(input : SearchAgentContextRequest) : ::Iterator(SearchAgentContextResponse)
      Paginators::SearchAgentContext.new(self, input)
    end

    define_kwargs_overload(:search_agent_context_pages, SearchAgentContextRequest, ::Iterator(SearchAgentContextResponse))

    def search_agent_context_each_item(input : SearchAgentContextRequest) : ::Iterator(SearchAgentContextResultEntity)
      search_agent_context_pages(input).flat_map do |page|
        page.items || ::Array(SearchAgentContextResultEntity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_agent_context_each_item, SearchAgentContextRequest, ::Iterator(SearchAgentContextResultEntity))

    def traverse_agent_context_pages(input : TraverseAgentContextRequest) : ::Iterator(TraverseAgentContextResponse)
      Paginators::TraverseAgentContext.new(self, input)
    end

    define_kwargs_overload(:traverse_agent_context_pages, TraverseAgentContextRequest, ::Iterator(TraverseAgentContextResponse))

    def traverse_agent_context_each_item(input : TraverseAgentContextRequest) : ::Iterator(NeighborNode)
      traverse_agent_context_pages(input).flat_map do |page|
        page.items || ::Array(NeighborNode?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:traverse_agent_context_each_item, TraverseAgentContextRequest, ::Iterator(NeighborNode))
    OPERATIONS = {
      {name: :accept_curation_proposal, input: AcceptCurationProposalRequest, output: AcceptCurationProposalResponse, kind: :request},
      {name: :agentic_retrieve, input: AgenticRetrieveRequest, output: AgenticRetrieveResponse, kind: :request},
      {name: :associate_curation_policy, input: AssociateCurationPolicyRequest, output: AssociateCurationPolicyResponse, kind: :request},
      {name: :cancel_ontology_induction, input: CancelOntologyInductionRequest, output: CancelOntologyInductionResponse, kind: :request},
      {name: :cancel_task, input: CancelTaskRequest, output: CancelTaskResponse, kind: :request},
      {name: :create_agent_context, input: CreateAgentContextRequest, output: CreateAgentContextResponse, kind: :request},
      {name: :create_change_set, input: CreateChangeSetRequest, output: CreateChangeSetResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :create_curation_policy, input: CreateCurationPolicyRequest, output: CreateCurationPolicyResponse, kind: :request},
      {name: :create_curation_policy_version, input: CreateCurationPolicyVersionRequest, output: CreateCurationPolicyVersionResponse, kind: :request},
      {name: :create_ontology, input: CreateOntologyRequest, output: CreateOntologyResponse, kind: :request},
      {name: :delete_agent_context, input: DeleteAgentContextRequest, output: DeleteAgentContextResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_curation_policy, input: DeleteCurationPolicyRequest, output: DeleteCurationPolicyResponse, kind: :request},
      {name: :delete_ontology, input: DeleteOntologyRequest, output: DeleteOntologyResponse, kind: :request},
      {name: :delete_ontology_induction, input: DeleteOntologyInductionRequest, output: DeleteOntologyInductionResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :disassociate_curation_policy, input: DisassociateCurationPolicyRequest, output: DisassociateCurationPolicyResponse, kind: :request},
      {name: :execute_sql, input: ExecuteSqlRequest, output: ExecuteSqlResponse, kind: :request},
      {name: :get_agent_context, input: GetAgentContextRequest, output: GetAgentContextResponse, kind: :request},
      {name: :get_change_set, input: GetChangeSetRequest, output: GetChangeSetResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :get_curation_policy, input: GetCurationPolicyRequest, output: GetCurationPolicyResponse, kind: :request},
      {name: :get_curation_proposal, input: GetCurationProposalRequest, output: GetCurationProposalResponse, kind: :request},
      {name: :get_ontology, input: GetOntologyRequest, output: GetOntologyResponse, kind: :request},
      {name: :get_ontology_induction, input: GetOntologyInductionRequest, output: GetOntologyInductionResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_task, input: GetTaskRequest, output: GetTaskResponse, kind: :request},
      {name: :list_agent_contexts, input: ListAgentContextsRequest, output: ListAgentContextsResponse, kind: :request},
      {name: :list_change_set_operations, input: ListChangeSetOperationsRequest, output: ListChangeSetOperationsResponse, kind: :request},
      {name: :list_change_sets, input: ListChangeSetsRequest, output: ListChangeSetsResponse, kind: :request},
      {name: :list_connections, input: ListConnectionsRequest, output: ListConnectionsResponse, kind: :request},
      {name: :list_curation_policies, input: ListCurationPoliciesRequest, output: ListCurationPoliciesResponse, kind: :request},
      {name: :list_curation_proposals, input: ListCurationProposalsRequest, output: ListCurationProposalsResponse, kind: :request},
      {name: :list_ontologies, input: ListOntologiesRequest, output: ListOntologiesResponse, kind: :request},
      {name: :list_ontology_inductions, input: ListOntologyInductionsRequest, output: ListOntologyInductionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :put_trace, input: PutTraceRequest, output: PutTraceResponse, kind: :request},
      {name: :reject_curation_proposal, input: RejectCurationProposalRequest, output: RejectCurationProposalResponse, kind: :request},
      {name: :search_agent_context, input: SearchAgentContextRequest, output: SearchAgentContextResponse, kind: :request},
      {name: :start_ontology_induction, input: StartOntologyInductionRequest, output: StartOntologyInductionResponse, kind: :request},
      {name: :start_task, input: StartTaskRequest, output: StartTaskResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :traverse_agent_context, input: TraverseAgentContextRequest, output: TraverseAgentContextResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_agent_context, input: UpdateAgentContextRequest, output: UpdateAgentContextResponse, kind: :request},
      {name: :update_change_set, input: UpdateChangeSetRequest, output: UpdateChangeSetResponse, kind: :request},
      {name: :update_connection, input: UpdateConnectionRequest, output: UpdateConnectionResponse, kind: :request},
      {name: :update_curation_policy, input: UpdateCurationPolicyRequest, output: UpdateCurationPolicyResponse, kind: :request},
    }
  end
end
