require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockAgent
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock-agent", config, signing_name: "bedrock", sdk_id: "Bedrock Agent")
    end

    # Creates a VPC configuration that lets a knowledge base connect to a
    # resource in your private VPC. This operation is asynchronous: it
    # returns a `vpcConfigurationId` with status `CREATING`. Poll
    # `GetVpcConfiguration` until the status becomes `CREATED` or
    # `CREATE_FAILED`.
    rest_operation create_vpc_configuration, "CreateVpcConfiguration", ::AWS::BedrockAgent::CreateVpcConfigurationRequest, ::AWS::BedrockAgent::CreateVpcConfigurationResponse, "POST", "/knowledgebases/{knowledgeBaseId}/vpcconfigurations/", path_shape: "CreateVpcConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Removes the resource policy associated with a knowledge base. After
    # deletion, other AWS accounts can no longer access the knowledge base
    # using cross-account permissions.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::BedrockAgent::DeleteResourcePolicyRequest, ::AWS::BedrockAgent::DeleteResourcePolicyResponse, "DELETE", "/resourcepolicy/{resourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a VPC configuration. This operation is asynchronous: it
    # returns status `DELETING`. Poll `GetVpcConfiguration` until it returns
    # a `ResourceNotFoundException`, indicating the configuration is
    # deleted. Delete requests are idempotent and safe to retry.
    rest_operation delete_vpc_configuration, "DeleteVpcConfiguration", ::AWS::BedrockAgent::DeleteVpcConfigurationRequest, ::AWS::BedrockAgent::DeleteVpcConfigurationResponse, "DELETE", "/knowledgebases/{knowledgeBaseId}/vpcconfigurations/{vpcConfigurationId}", path_shape: "DeleteVpcConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the resource policy associated with a knowledge base.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::BedrockAgent::GetResourcePolicyRequest, ::AWS::BedrockAgent::GetResourcePolicyResponse, "GET", "/resourcepolicy/{resourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the details and current status of a single VPC configuration.
    # Use this operation to poll for the outcome of an asynchronous create
    # or delete.
    rest_operation get_vpc_configuration, "GetVpcConfiguration", ::AWS::BedrockAgent::GetVpcConfigurationRequest, ::AWS::BedrockAgent::GetVpcConfigurationResponse, "GET", "/knowledgebases/{knowledgeBaseId}/vpcconfigurations/{vpcConfigurationId}", path_shape: "GetVpcConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a paginated list of the VPC configurations for a knowledge
    # base. You can optionally filter by status. Use the `nextToken`
    # parameter to retrieve additional results.
    rest_operation list_vpc_configurations, "ListVpcConfigurations", ::AWS::BedrockAgent::ListVpcConfigurationsRequest, ::AWS::BedrockAgent::ListVpcConfigurationsResponse, "GET", "/knowledgebases/{knowledgeBaseId}/vpcconfigurations/", path_shape: "ListVpcConfigurationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a resource policy with a knowledge base. A resource policy
    # allows other AWS accounts to access the knowledge base. For more
    # information, see [Cross-account access for knowledge
    # bases](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-managed-cross-account.html).
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::BedrockAgent::PutResourcePolicyRequest, ::AWS::BedrockAgent::PutResourcePolicyResponse, "PUT", "/resourcepolicy/{resourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Validates the definition of a flow.
    rest_operation validate_flow_definition, "ValidateFlowDefinition", ::AWS::BedrockAgent::ValidateFlowDefinitionRequest, ::AWS::BedrockAgent::ValidateFlowDefinitionResponse, "POST", "/flows/validate-definition",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an action group for an agent. An action group represents the
    # actions that an agent can carry out for the customer by defining the
    # APIs that an agent can call and the logic for calling them.
    #
    # To allow your agent to request the user for additional information
    # when trying to complete a task, add an action group with the
    # `parentActionGroupSignature` field set to `AMAZON.UserInput`.
    #
    # To allow your agent to generate, run, and troubleshoot code when
    # trying to complete a task, add an action group with the
    # `parentActionGroupSignature` field set to `AMAZON.CodeInterpreter`.
    #
    # You must leave the `description`, `apiSchema`, and
    # `actionGroupExecutor` fields blank for this action group. During
    # orchestration, if your agent determines that it needs to invoke an API
    # in an action group, but doesn't have enough information to complete
    # the API request, it will invoke this action group instead and return
    # an
    # [Observation](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Observation.html)
    # reprompting the user for more information.
    rest_operation create_agent_action_group, "CreateAgentActionGroup", ::AWS::BedrockAgent::CreateAgentActionGroupRequest, ::AWS::BedrockAgent::CreateAgentActionGroupResponse, "PUT", "/agents/{agentId}/agentversions/{agentVersion}/actiongroups/", path_shape: "CreateAgentActionGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an action group in an agent.
    rest_operation delete_agent_action_group, "DeleteAgentActionGroup", ::AWS::BedrockAgent::DeleteAgentActionGroupRequest, ::AWS::BedrockAgent::DeleteAgentActionGroupResponse, "DELETE", "/agents/{agentId}/agentversions/{agentVersion}/actiongroups/{actionGroupId}/", path_shape: "DeleteAgentActionGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an action group for an agent.
    rest_operation get_agent_action_group, "GetAgentActionGroup", ::AWS::BedrockAgent::GetAgentActionGroupRequest, ::AWS::BedrockAgent::GetAgentActionGroupResponse, "GET", "/agents/{agentId}/agentversions/{agentVersion}/actiongroups/{actionGroupId}/", path_shape: "GetAgentActionGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the action groups for an agent and information about each one.
    rest_operation list_agent_action_groups, "ListAgentActionGroups", ::AWS::BedrockAgent::ListAgentActionGroupsRequest, ::AWS::BedrockAgent::ListAgentActionGroupsResponse, "POST", "/agents/{agentId}/agentversions/{agentVersion}/actiongroups/", path_shape: "ListAgentActionGroupsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the configuration for an action group for an agent.
    rest_operation update_agent_action_group, "UpdateAgentActionGroup", ::AWS::BedrockAgent::UpdateAgentActionGroupRequest, ::AWS::BedrockAgent::UpdateAgentActionGroupResponse, "PUT", "/agents/{agentId}/agentversions/{agentVersion}/actiongroups/{actionGroupId}/", path_shape: "UpdateAgentActionGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Makes an agent a collaborator for another agent.
    rest_operation associate_agent_collaborator, "AssociateAgentCollaborator", ::AWS::BedrockAgent::AssociateAgentCollaboratorRequest, ::AWS::BedrockAgent::AssociateAgentCollaboratorResponse, "PUT", "/agents/{agentId}/agentversions/{agentVersion}/agentcollaborators/", path_shape: "AssociateAgentCollaboratorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Disassociates an agent collaborator.
    rest_operation disassociate_agent_collaborator, "DisassociateAgentCollaborator", ::AWS::BedrockAgent::DisassociateAgentCollaboratorRequest, ::AWS::BedrockAgent::DisassociateAgentCollaboratorResponse, "DELETE", "/agents/{agentId}/agentversions/{agentVersion}/agentcollaborators/{collaboratorId}/", path_shape: "DisassociateAgentCollaboratorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about an agent's collaborator.
    rest_operation get_agent_collaborator, "GetAgentCollaborator", ::AWS::BedrockAgent::GetAgentCollaboratorRequest, ::AWS::BedrockAgent::GetAgentCollaboratorResponse, "GET", "/agents/{agentId}/agentversions/{agentVersion}/agentcollaborators/{collaboratorId}/", path_shape: "GetAgentCollaboratorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieve a list of an agent's collaborators.
    rest_operation list_agent_collaborators, "ListAgentCollaborators", ::AWS::BedrockAgent::ListAgentCollaboratorsRequest, ::AWS::BedrockAgent::ListAgentCollaboratorsResponse, "POST", "/agents/{agentId}/agentversions/{agentVersion}/agentcollaborators/", path_shape: "ListAgentCollaboratorsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an agent's collaborator.
    rest_operation update_agent_collaborator, "UpdateAgentCollaborator", ::AWS::BedrockAgent::UpdateAgentCollaboratorRequest, ::AWS::BedrockAgent::UpdateAgentCollaboratorResponse, "PUT", "/agents/{agentId}/agentversions/{agentVersion}/agentcollaborators/{collaboratorId}/", path_shape: "UpdateAgentCollaboratorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Note:**
    #
    # Amazon Bedrock Agents (now Amazon Bedrock Agents Classic) is no longer
    # open to new customers. For capabilities similar to Bedrock Agents
    # Classic, explore Amazon Bedrock AgentCore. Existing customers can
    # continue to use the service as normal. For more information, see
    # [Amazon Bedrock Agents Classic availability
    # change](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-classic-maintenance-mode.html).
    #
    # Creates an agent that orchestrates interactions between foundation
    # models, data sources, software applications, user conversations, and
    # APIs to carry out tasks to help customers.
    #
    # - Specify the following fields for security purposes.
    #   `agentResourceRoleArn` – The Amazon Resource Name (ARN) of the
    #   role with permissions to invoke API operations on an agent.
    # - (Optional) `customerEncryptionKeyArn` – The Amazon Resource Name
    #   (ARN) of a KMS key to encrypt the creation of the agent.
    # - (Optional) `idleSessionTTLinSeconds` – Specify the number of
    #   seconds for which the agent should maintain session information.
    #   After this time expires, the subsequent `InvokeAgent` request begins
    #   a new session.
    #
    # To enable your agent to retain conversational context across multiple
    # sessions, include a `memoryConfiguration` object. For more
    # information, see [Configure
    # memory](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-configure-memory.html).
    #
    # To override the default prompt behavior for agent orchestration and to
    # use advanced prompts, include a `promptOverrideConfiguration` object.
    # For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    #
    # If your agent fails to be created, the response returns a list of
    # `failureReasons` alongside a list of `recommendedActions` for you to
    # troubleshoot.
    #
    # The agent instructions will not be honored if your agent has only one
    # knowledge base, uses default prompts, has no action group, and user
    # input is disabled.
    rest_operation create_agent, "CreateAgent", ::AWS::BedrockAgent::CreateAgentRequest, ::AWS::BedrockAgent::CreateAgentResponse, "PUT", "/agents/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an agent.
    rest_operation delete_agent, "DeleteAgent", ::AWS::BedrockAgent::DeleteAgentRequest, ::AWS::BedrockAgent::DeleteAgentResponse, "DELETE", "/agents/{agentId}/", path_shape: "DeleteAgentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an agent.
    rest_operation get_agent, "GetAgent", ::AWS::BedrockAgent::GetAgentRequest, ::AWS::BedrockAgent::GetAgentResponse, "GET", "/agents/{agentId}/", path_shape: "GetAgentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the agents belonging to an account and information about each
    # agent.
    rest_operation list_agents, "ListAgents", ::AWS::BedrockAgent::ListAgentsRequest, ::AWS::BedrockAgent::ListAgentsResponse, "POST", "/agents/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a `DRAFT` version of the agent that can be used for internal
    # testing.
    rest_operation prepare_agent, "PrepareAgent", ::AWS::BedrockAgent::PrepareAgentRequest, ::AWS::BedrockAgent::PrepareAgentResponse, "POST", "/agents/{agentId}/", path_shape: "PrepareAgentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the configuration of an agent.
    rest_operation update_agent, "UpdateAgent", ::AWS::BedrockAgent::UpdateAgentRequest, ::AWS::BedrockAgent::UpdateAgentResponse, "PUT", "/agents/{agentId}/", path_shape: "UpdateAgentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an alias of an agent that can be used to deploy the agent.
    rest_operation create_agent_alias, "CreateAgentAlias", ::AWS::BedrockAgent::CreateAgentAliasRequest, ::AWS::BedrockAgent::CreateAgentAliasResponse, "PUT", "/agents/{agentId}/agentaliases/", path_shape: "CreateAgentAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an alias of an agent.
    rest_operation delete_agent_alias, "DeleteAgentAlias", ::AWS::BedrockAgent::DeleteAgentAliasRequest, ::AWS::BedrockAgent::DeleteAgentAliasResponse, "DELETE", "/agents/{agentId}/agentaliases/{agentAliasId}/", path_shape: "DeleteAgentAliasRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an alias of an agent.
    rest_operation get_agent_alias, "GetAgentAlias", ::AWS::BedrockAgent::GetAgentAliasRequest, ::AWS::BedrockAgent::GetAgentAliasResponse, "GET", "/agents/{agentId}/agentaliases/{agentAliasId}/", path_shape: "GetAgentAliasRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the aliases of an agent and information about each one.
    rest_operation list_agent_aliases, "ListAgentAliases", ::AWS::BedrockAgent::ListAgentAliasesRequest, ::AWS::BedrockAgent::ListAgentAliasesResponse, "POST", "/agents/{agentId}/agentaliases/", path_shape: "ListAgentAliasesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates configurations for an alias of an agent.
    rest_operation update_agent_alias, "UpdateAgentAlias", ::AWS::BedrockAgent::UpdateAgentAliasRequest, ::AWS::BedrockAgent::UpdateAgentAliasResponse, "PUT", "/agents/{agentId}/agentaliases/{agentAliasId}/", path_shape: "UpdateAgentAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Connects a knowledge base to a data source. You specify the
    # configuration for the specific data source service in the
    # `dataSourceConfiguration` field.
    #
    # **Important:**
    #
    # You can't change the `chunkingConfiguration` after you create the data
    # source connector.
    rest_operation create_data_source, "CreateDataSource", ::AWS::BedrockAgent::CreateDataSourceRequest, ::AWS::BedrockAgent::CreateDataSourceResponse, "PUT", "/knowledgebases/{knowledgeBaseId}/datasources/", path_shape: "CreateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a data source from a knowledge base.
    rest_operation delete_data_source, "DeleteDataSource", ::AWS::BedrockAgent::DeleteDataSourceRequest, ::AWS::BedrockAgent::DeleteDataSourceResponse, "DELETE", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}", path_shape: "DeleteDataSourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a data source.
    rest_operation get_data_source, "GetDataSource", ::AWS::BedrockAgent::GetDataSourceRequest, ::AWS::BedrockAgent::GetDataSourceResponse, "GET", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}", path_shape: "GetDataSourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the data sources in a knowledge base and information about each
    # one.
    rest_operation list_data_sources, "ListDataSources", ::AWS::BedrockAgent::ListDataSourcesRequest, ::AWS::BedrockAgent::ListDataSourcesResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/", path_shape: "ListDataSourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the configurations for a data source connector.
    #
    # **Important:**
    #
    # You can't change the `chunkingConfiguration` after you create the data
    # source connector. Specify the existing `chunkingConfiguration`.
    rest_operation update_data_source, "UpdateDataSource", ::AWS::BedrockAgent::UpdateDataSourceRequest, ::AWS::BedrockAgent::UpdateDataSourceResponse, "PUT", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}", path_shape: "UpdateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a prompt flow that you can use to send an input through
    # various steps to yield an output. Configure nodes, each of which
    # corresponds to a step of the flow, and create connections between the
    # nodes to create paths to different outputs. For more information, see
    # [How it
    # works](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-how-it-works.html)
    # and [Create a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-create.html)
    # in the Amazon Bedrock User Guide.
    rest_operation create_flow, "CreateFlow", ::AWS::BedrockAgent::CreateFlowRequest, ::AWS::BedrockAgent::CreateFlowResponse, "POST", "/flows/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves information about a flow. For more information, see [Manage
    # a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-manage.html)
    # in the Amazon Bedrock User Guide.
    rest_operation get_flow, "GetFlow", ::AWS::BedrockAgent::GetFlowRequest, ::AWS::BedrockAgent::GetFlowResponse, "GET", "/flows/{flowIdentifier}/", path_shape: "GetFlowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Modifies a flow. Include both fields that you want to keep and fields
    # that you want to change. For more information, see [How it
    # works](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-how-it-works.html)
    # and [Create a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-create.html)
    # in the Amazon Bedrock User Guide.
    rest_operation update_flow, "UpdateFlow", ::AWS::BedrockAgent::UpdateFlowRequest, ::AWS::BedrockAgent::UpdateFlowResponse, "PUT", "/flows/{flowIdentifier}/", path_shape: "UpdateFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a flow.
    rest_operation delete_flow, "DeleteFlow", ::AWS::BedrockAgent::DeleteFlowRequest, ::AWS::BedrockAgent::DeleteFlowResponse, "DELETE", "/flows/{flowIdentifier}/", path_shape: "DeleteFlowRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of flows and information about each flow. For more
    # information, see [Manage a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-manage.html)
    # in the Amazon Bedrock User Guide.
    rest_operation list_flows, "ListFlows", ::AWS::BedrockAgent::ListFlowsRequest, ::AWS::BedrockAgent::ListFlowsResponse, "GET", "/flows/",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Prepares the `DRAFT` version of a flow so that it can be invoked. For
    # more information, see [Test a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-test.html)
    # in the Amazon Bedrock User Guide.
    rest_operation prepare_flow, "PrepareFlow", ::AWS::BedrockAgent::PrepareFlowRequest, ::AWS::BedrockAgent::PrepareFlowResponse, "POST", "/flows/{flowIdentifier}/", path_shape: "PrepareFlowRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an alias of a flow for deployment. For more information, see
    # [Deploy a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation create_flow_alias, "CreateFlowAlias", ::AWS::BedrockAgent::CreateFlowAliasRequest, ::AWS::BedrockAgent::CreateFlowAliasResponse, "POST", "/flows/{flowIdentifier}/aliases", path_shape: "CreateFlowAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves information about a flow. For more information, see [Deploy
    # a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation get_flow_alias, "GetFlowAlias", ::AWS::BedrockAgent::GetFlowAliasRequest, ::AWS::BedrockAgent::GetFlowAliasResponse, "GET", "/flows/{flowIdentifier}/aliases/{aliasIdentifier}", path_shape: "GetFlowAliasRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Modifies the alias of a flow. Include both fields that you want to
    # keep and ones that you want to change. For more information, see
    # [Deploy a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation update_flow_alias, "UpdateFlowAlias", ::AWS::BedrockAgent::UpdateFlowAliasRequest, ::AWS::BedrockAgent::UpdateFlowAliasResponse, "PUT", "/flows/{flowIdentifier}/aliases/{aliasIdentifier}", path_shape: "UpdateFlowAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an alias of a flow.
    rest_operation delete_flow_alias, "DeleteFlowAlias", ::AWS::BedrockAgent::DeleteFlowAliasRequest, ::AWS::BedrockAgent::DeleteFlowAliasResponse, "DELETE", "/flows/{flowIdentifier}/aliases/{aliasIdentifier}", path_shape: "DeleteFlowAliasRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of aliases for a flow.
    rest_operation list_flow_aliases, "ListFlowAliases", ::AWS::BedrockAgent::ListFlowAliasesRequest, ::AWS::BedrockAgent::ListFlowAliasesResponse, "GET", "/flows/{flowIdentifier}/aliases", path_shape: "ListFlowAliasesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a version of the flow that you can deploy. For more
    # information, see [Deploy a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation create_flow_version, "CreateFlowVersion", ::AWS::BedrockAgent::CreateFlowVersionRequest, ::AWS::BedrockAgent::CreateFlowVersionResponse, "POST", "/flows/{flowIdentifier}/versions", path_shape: "CreateFlowVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves information about a version of a flow. For more information,
    # see [Deploy a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation get_flow_version, "GetFlowVersion", ::AWS::BedrockAgent::GetFlowVersionRequest, ::AWS::BedrockAgent::GetFlowVersionResponse, "GET", "/flows/{flowIdentifier}/versions/{flowVersion}/", path_shape: "GetFlowVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a version of a flow.
    rest_operation delete_flow_version, "DeleteFlowVersion", ::AWS::BedrockAgent::DeleteFlowVersionRequest, ::AWS::BedrockAgent::DeleteFlowVersionResponse, "DELETE", "/flows/{flowIdentifier}/versions/{flowVersion}/", path_shape: "DeleteFlowVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of information about each flow. For more information,
    # see [Deploy a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation list_flow_versions, "ListFlowVersions", ::AWS::BedrockAgent::ListFlowVersionsRequest, ::AWS::BedrockAgent::ListFlowVersionsResponse, "GET", "/flows/{flowIdentifier}/versions", path_shape: "ListFlowVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a data ingestion job. Data sources are ingested
    # into your knowledge base so that Large Language Models (LLMs) can use
    # your data.
    rest_operation get_ingestion_job, "GetIngestionJob", ::AWS::BedrockAgent::GetIngestionJobRequest, ::AWS::BedrockAgent::GetIngestionJobResponse, "GET", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/ingestionjobs/{ingestionJobId}", path_shape: "GetIngestionJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the data ingestion jobs for a data source. The list also
    # includes information about each job.
    rest_operation list_ingestion_jobs, "ListIngestionJobs", ::AWS::BedrockAgent::ListIngestionJobsRequest, ::AWS::BedrockAgent::ListIngestionJobsResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/ingestionjobs/", path_shape: "ListIngestionJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Begins a data ingestion job. Data sources are ingested into your
    # knowledge base so that Large Language Models (LLMs) can use your data.
    rest_operation start_ingestion_job, "StartIngestionJob", ::AWS::BedrockAgent::StartIngestionJobRequest, ::AWS::BedrockAgent::StartIngestionJobResponse, "PUT", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/ingestionjobs/", path_shape: "StartIngestionJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Stops a currently running data ingestion job. You can send a
    # `StartIngestionJob` request again to ingest the rest of your data when
    # you are ready.
    rest_operation stop_ingestion_job, "StopIngestionJob", ::AWS::BedrockAgent::StopIngestionJobRequest, ::AWS::BedrockAgent::StopIngestionJobResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/ingestionjobs/{ingestionJobId}/stop", path_shape: "StopIngestionJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes documents from a data source and syncs the changes to the
    # knowledge base that is connected to it. For more information, see
    # [Ingest changes directly into a knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
    # in the Amazon Bedrock User Guide.
    rest_operation delete_knowledge_base_documents, "DeleteKnowledgeBaseDocuments", ::AWS::BedrockAgent::DeleteKnowledgeBaseDocumentsRequest, ::AWS::BedrockAgent::DeleteKnowledgeBaseDocumentsResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/documents/deleteDocuments", path_shape: "DeleteKnowledgeBaseDocumentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves specific documents from a data source that is connected to a
    # knowledge base. For more information, see [Ingest changes directly
    # into a knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
    # in the Amazon Bedrock User Guide.
    rest_operation get_knowledge_base_documents, "GetKnowledgeBaseDocuments", ::AWS::BedrockAgent::GetKnowledgeBaseDocumentsRequest, ::AWS::BedrockAgent::GetKnowledgeBaseDocumentsResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/documents/getDocuments", path_shape: "GetKnowledgeBaseDocumentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Ingests documents directly into the knowledge base that is connected
    # to the data source. The `dataSourceType` specified in the content for
    # each document must match the type of the data source that you specify
    # in the header. For more information, see [Ingest changes directly into
    # a knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
    # in the Amazon Bedrock User Guide.
    rest_operation ingest_knowledge_base_documents, "IngestKnowledgeBaseDocuments", ::AWS::BedrockAgent::IngestKnowledgeBaseDocumentsRequest, ::AWS::BedrockAgent::IngestKnowledgeBaseDocumentsResponse, "PUT", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/documents", path_shape: "IngestKnowledgeBaseDocumentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves all the documents contained in a data source that is
    # connected to a knowledge base. For more information, see [Ingest
    # changes directly into a knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
    # in the Amazon Bedrock User Guide.
    rest_operation list_knowledge_base_documents, "ListKnowledgeBaseDocuments", ::AWS::BedrockAgent::ListKnowledgeBaseDocumentsRequest, ::AWS::BedrockAgent::ListKnowledgeBaseDocumentsResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/documents", path_shape: "ListKnowledgeBaseDocumentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates a knowledge base with an agent. If a knowledge base is
    # associated and its `indexState` is set to `Enabled`, the agent queries
    # the knowledge base for information to augment its response to the
    # user.
    rest_operation associate_agent_knowledge_base, "AssociateAgentKnowledgeBase", ::AWS::BedrockAgent::AssociateAgentKnowledgeBaseRequest, ::AWS::BedrockAgent::AssociateAgentKnowledgeBaseResponse, "PUT", "/agents/{agentId}/agentversions/{agentVersion}/knowledgebases/", path_shape: "AssociateAgentKnowledgeBaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a knowledge base. A knowledge base contains your data sources
    # so that Large Language Models (LLMs) can use your data. To create a
    # knowledge base, you must first set up your data sources and configure
    # a supported vector store. For more information, see [Set up a
    # knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/knowlege-base-prereq.html).
    #
    # **Note:**
    #
    # To create a managed knowledge base, provide a
    # `managedKnowledgeBaseConfiguration` during creation. For more
    # information, see [Build a managed knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-build-managed.html).
    #
    # - Provide the `name` and an optional `description`.
    # - Provide the Amazon Resource Name (ARN) with permissions to create a
    #   knowledge base in the `roleArn` field.
    # - For managed knowledge bases, set `embeddingModelType` to `MANAGED`
    #   to use the service-managed embedding model, or `CUSTOM` with an
    #   `embeddingModelArn` to use your own. To use your own KMS key for
    #   encryption, provide the ARN in `serverSideEncryptionConfiguration`.
    #   No vector store configuration is required for managed knowledge
    #   bases.
    # - For self-managed knowledge bases, provide the embedding model to use
    #   in the `embeddingModelArn` field in the `knowledgeBaseConfiguration`
    #   object.
    # - For self-managed knowledge bases, provide the configuration for your
    #   vector store in the `storageConfiguration` object. For an Amazon
    #   OpenSearch Service database, use the
    #   `opensearchServerlessConfiguration` object. For more information,
    #   see [Create a vector store in Amazon OpenSearch
    #   Service](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-oss.html).
    # - For an Amazon Aurora database, use the `RdsConfiguration` object.
    #   For more information, see [Create a vector store in Amazon
    #   Aurora](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-rds.html).
    # - For a Pinecone database, use the `pineconeConfiguration` object. For
    #   more information, see [Create a vector store in
    #   Pinecone](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-pinecone.html).
    # - For a Redis Enterprise Cloud database, use the
    #   `redisEnterpriseCloudConfiguration` object. For more information,
    #   see [Create a vector store in Redis Enterprise
    #   Cloud](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-redis.html).
    rest_operation create_knowledge_base, "CreateKnowledgeBase", ::AWS::BedrockAgent::CreateKnowledgeBaseRequest, ::AWS::BedrockAgent::CreateKnowledgeBaseResponse, "PUT", "/knowledgebases/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a knowledge base. Before deleting a knowledge base, you should
    # disassociate the knowledge base from any agents that it is associated
    # with by making a
    # [DisassociateAgentKnowledgeBase](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_DisassociateAgentKnowledgeBase.html)
    # request.
    rest_operation delete_knowledge_base, "DeleteKnowledgeBase", ::AWS::BedrockAgent::DeleteKnowledgeBaseRequest, ::AWS::BedrockAgent::DeleteKnowledgeBaseResponse, "DELETE", "/knowledgebases/{knowledgeBaseId}", path_shape: "DeleteKnowledgeBaseRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a knowledge base from an agent.
    rest_operation disassociate_agent_knowledge_base, "DisassociateAgentKnowledgeBase", ::AWS::BedrockAgent::DisassociateAgentKnowledgeBaseRequest, ::AWS::BedrockAgent::DisassociateAgentKnowledgeBaseResponse, "DELETE", "/agents/{agentId}/agentversions/{agentVersion}/knowledgebases/{knowledgeBaseId}/", path_shape: "DisassociateAgentKnowledgeBaseRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a knowledge base associated with an agent.
    rest_operation get_agent_knowledge_base, "GetAgentKnowledgeBase", ::AWS::BedrockAgent::GetAgentKnowledgeBaseRequest, ::AWS::BedrockAgent::GetAgentKnowledgeBaseResponse, "GET", "/agents/{agentId}/agentversions/{agentVersion}/knowledgebases/{knowledgeBaseId}/", path_shape: "GetAgentKnowledgeBaseRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a knowledge base.
    rest_operation get_knowledge_base, "GetKnowledgeBase", ::AWS::BedrockAgent::GetKnowledgeBaseRequest, ::AWS::BedrockAgent::GetKnowledgeBaseResponse, "GET", "/knowledgebases/{knowledgeBaseId}", path_shape: "GetKnowledgeBaseRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists knowledge bases associated with an agent and information about
    # each one.
    rest_operation list_agent_knowledge_bases, "ListAgentKnowledgeBases", ::AWS::BedrockAgent::ListAgentKnowledgeBasesRequest, ::AWS::BedrockAgent::ListAgentKnowledgeBasesResponse, "POST", "/agents/{agentId}/agentversions/{agentVersion}/knowledgebases/", path_shape: "ListAgentKnowledgeBasesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the knowledge bases in an account. The list also
    # includesinformation about each knowledge base.
    rest_operation list_knowledge_bases, "ListKnowledgeBases", ::AWS::BedrockAgent::ListKnowledgeBasesRequest, ::AWS::BedrockAgent::ListKnowledgeBasesResponse, "POST", "/knowledgebases/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the configuration for a knowledge base that has been
    # associated with an agent.
    rest_operation update_agent_knowledge_base, "UpdateAgentKnowledgeBase", ::AWS::BedrockAgent::UpdateAgentKnowledgeBaseRequest, ::AWS::BedrockAgent::UpdateAgentKnowledgeBaseResponse, "PUT", "/agents/{agentId}/agentversions/{agentVersion}/knowledgebases/{knowledgeBaseId}/", path_shape: "UpdateAgentKnowledgeBaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the configuration of a knowledge base with the fields that you
    # specify. Because all fields will be overwritten, you must include the
    # same values for fields that you want to keep the same.
    #
    # You can change the following fields:
    #
    # - `name`
    # - `description`
    # - `roleArn`
    #
    # You can't change the `knowledgeBaseConfiguration` or
    # `storageConfiguration` fields, so you must specify the same
    # configurations as when you created the knowledge base. You can send a
    # [GetKnowledgeBase](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetKnowledgeBase.html)
    # request and copy the same configurations.
    rest_operation update_knowledge_base, "UpdateKnowledgeBase", ::AWS::BedrockAgent::UpdateKnowledgeBaseRequest, ::AWS::BedrockAgent::UpdateKnowledgeBaseResponse, "PUT", "/knowledgebases/{knowledgeBaseId}", path_shape: "UpdateKnowledgeBaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a prompt in your prompt library that you can add to a flow.
    # For more information, see [Prompt management in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html),
    # [Create a prompt using Prompt
    # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html)
    # and [Prompt flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows.html)
    # in the Amazon Bedrock User Guide.
    rest_operation create_prompt, "CreatePrompt", ::AWS::BedrockAgent::CreatePromptRequest, ::AWS::BedrockAgent::CreatePromptResponse, "POST", "/prompts/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves information about the working draft (`DRAFT` version) of a
    # prompt or a version of it, depending on whether you include the
    # `promptVersion` field or not. For more information, see [View
    # information about prompts using Prompt
    # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-view.html)
    # and [View information about a version of your
    # prompt](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-deploy.html#prompt-management-versions-view.html)
    # in the Amazon Bedrock User Guide.
    rest_operation get_prompt, "GetPrompt", ::AWS::BedrockAgent::GetPromptRequest, ::AWS::BedrockAgent::GetPromptResponse, "GET", "/prompts/{promptIdentifier}/", path_shape: "GetPromptRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Modifies a prompt in your prompt library. Include both fields that you
    # want to keep and fields that you want to replace. For more
    # information, see [Prompt management in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html)
    # and [Edit prompts in your prompt
    # library](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-edit)
    # in the Amazon Bedrock User Guide.
    rest_operation update_prompt, "UpdatePrompt", ::AWS::BedrockAgent::UpdatePromptRequest, ::AWS::BedrockAgent::UpdatePromptResponse, "PUT", "/prompts/{promptIdentifier}/", path_shape: "UpdatePromptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a prompt or a version of it, depending on whether you include
    # the `promptVersion` field or not. For more information, see [Delete
    # prompts from the Prompt management
    # tool](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-delete.html)
    # and [Delete a version of a prompt from the Prompt management
    # tool](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-deploy.html#prompt-management-versions-delete.html)
    # in the Amazon Bedrock User Guide.
    rest_operation delete_prompt, "DeletePrompt", ::AWS::BedrockAgent::DeletePromptRequest, ::AWS::BedrockAgent::DeletePromptResponse, "DELETE", "/prompts/{promptIdentifier}/", path_shape: "DeletePromptRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns either information about the working draft (`DRAFT` version)
    # of each prompt in an account, or information about of all versions of
    # a prompt, depending on whether you include the `promptIdentifier`
    # field or not. For more information, see [View information about
    # prompts using Prompt
    # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-view.html)
    # in the Amazon Bedrock User Guide.
    rest_operation list_prompts, "ListPrompts", ::AWS::BedrockAgent::ListPromptsRequest, ::AWS::BedrockAgent::ListPromptsResponse, "GET", "/prompts/",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a static snapshot of your prompt that can be deployed to
    # production. For more information, see [Deploy prompts using Prompt
    # management by creating
    # versions](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-deploy.html)
    # in the Amazon Bedrock User Guide.
    rest_operation create_prompt_version, "CreatePromptVersion", ::AWS::BedrockAgent::CreatePromptVersionRequest, ::AWS::BedrockAgent::CreatePromptVersionResponse, "POST", "/prompts/{promptIdentifier}/versions", path_shape: "CreatePromptVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new retrieval instruction. The retrieval instruction is
    # usable once its status becomes ACTIVE. Use GetRetrievalInstruction to
    # check whether it is ready.
    rest_operation create_retrieval_instruction, "CreateRetrievalInstruction", ::AWS::BedrockAgent::CreateRetrievalInstructionRequest, ::AWS::BedrockAgent::CreateRetrievalInstructionResponse, "POST", "/retrievalinstructions/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Gets a retrieval instruction. Also used to poll the terminal reporting
    # of an asynchronous create or update.
    rest_operation get_retrieval_instruction, "GetRetrievalInstruction", ::AWS::BedrockAgent::GetRetrievalInstructionRequest, ::AWS::BedrockAgent::GetRetrievalInstructionResponse, "GET", "/retrievalinstructions/{retrievalInstructionId}", path_shape: "GetRetrievalInstructionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the content of a retrieval instruction. The update is
    # processed asynchronously; the stored content is a candidate until
    # content review passes, and the served content does not change while
    # the update is in flight. The service rejects the request with
    # ConflictException while lastTransitionStatus is CREATING or UPDATING.
    rest_operation update_retrieval_instruction, "UpdateRetrievalInstruction", ::AWS::BedrockAgent::UpdateRetrievalInstructionRequest, ::AWS::BedrockAgent::UpdateRetrievalInstructionResponse, "PUT", "/retrievalinstructions/{retrievalInstructionId}", path_shape: "UpdateRetrievalInstructionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a retrieval instruction or a single version of it. Omit
    # retrievalInstructionVersion to delete the retrieval instruction
    # itself; the service rejects that request with ConflictException while
    # the retrieval instruction has versions or while lastTransitionStatus
    # is CREATING or UPDATING. Specify retrievalInstructionVersion to delete
    # only that version; the retrieval instruction and its other versions
    # are unaffected.
    rest_operation delete_retrieval_instruction, "DeleteRetrievalInstruction", ::AWS::BedrockAgent::DeleteRetrievalInstructionRequest, ::AWS::BedrockAgent::DeleteRetrievalInstructionResponse, "DELETE", "/retrievalinstructions/{retrievalInstructionId}", path_shape: "DeleteRetrievalInstructionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the retrieval instructions in the caller's account. Results are
    # paginated. Use the nextToken parameter to retrieve additional results.
    rest_operation list_retrieval_instructions, "ListRetrievalInstructions", ::AWS::BedrockAgent::ListRetrievalInstructionsRequest, ::AWS::BedrockAgent::ListRetrievalInstructionsResponse, "GET", "/retrievalinstructions/",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an immutable numbered version from the retrieval instruction's
    # current reviewed content. The service creates the version
    # synchronously.
    #
    # The service numbers versions from 1 and assigns them in order, never
    # reusing a number.
    rest_operation create_retrieval_instruction_version, "CreateRetrievalInstructionVersion", ::AWS::BedrockAgent::CreateRetrievalInstructionVersionRequest, ::AWS::BedrockAgent::CreateRetrievalInstructionVersionResponse, "POST", "/retrievalinstructions/{retrievalInstructionId}/versions", path_shape: "CreateRetrievalInstructionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists the numbered versions of a retrieval instruction, newest first.
    # DRAFT is not listed; read it with GetRetrievalInstruction without
    # retrievalInstructionVersion. Results are paginated. Use the nextToken
    # parameter to retrieve additional results.
    rest_operation list_retrieval_instruction_versions, "ListRetrievalInstructionVersions", ::AWS::BedrockAgent::ListRetrievalInstructionVersionsRequest, ::AWS::BedrockAgent::ListRetrievalInstructionVersionsResponse, "GET", "/retrievalinstructions/{retrievalInstructionId}/versions", path_shape: "ListRetrievalInstructionVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all the tags for the resource you specify.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BedrockAgent::ListTagsForResourceRequest, ::AWS::BedrockAgent::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associate tags with a resource. For more information, see [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    # in the Amazon Bedrock User Guide.
    rest_operation tag_resource, "TagResource", ::AWS::BedrockAgent::TagResourceRequest, ::AWS::BedrockAgent::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Remove tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::BedrockAgent::UntagResourceRequest, ::AWS::BedrockAgent::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a version of an agent.
    rest_operation delete_agent_version, "DeleteAgentVersion", ::AWS::BedrockAgent::DeleteAgentVersionRequest, ::AWS::BedrockAgent::DeleteAgentVersionResponse, "DELETE", "/agents/{agentId}/agentversions/{agentVersion}/", path_shape: "DeleteAgentVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets details about a version of an agent.
    rest_operation get_agent_version, "GetAgentVersion", ::AWS::BedrockAgent::GetAgentVersionRequest, ::AWS::BedrockAgent::GetAgentVersionResponse, "GET", "/agents/{agentId}/agentversions/{agentVersion}/", path_shape: "GetAgentVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the versions of an agent and information about each version.
    rest_operation list_agent_versions, "ListAgentVersions", ::AWS::BedrockAgent::ListAgentVersionsRequest, ::AWS::BedrockAgent::ListAgentVersionsResponse, "POST", "/agents/{agentId}/agentversions/", path_shape: "ListAgentVersionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_vpc_configurations_pages(input : ListVpcConfigurationsRequest) : ::Iterator(ListVpcConfigurationsResponse)
      Paginators::ListVpcConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_vpc_configurations_pages, ListVpcConfigurationsRequest, ::Iterator(ListVpcConfigurationsResponse))

    def list_vpc_configurations_each_item(input : ListVpcConfigurationsRequest) : ::Iterator(VpcConfigurationSummary)
      list_vpc_configurations_pages(input).flat_map do |page|
        page.items || ::Array(VpcConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vpc_configurations_each_item, ListVpcConfigurationsRequest, ::Iterator(VpcConfigurationSummary))

    def list_agent_action_groups_pages(input : ListAgentActionGroupsRequest) : ::Iterator(ListAgentActionGroupsResponse)
      Paginators::ListAgentActionGroups.new(self, input)
    end

    define_kwargs_overload(:list_agent_action_groups_pages, ListAgentActionGroupsRequest, ::Iterator(ListAgentActionGroupsResponse))

    def list_agent_action_groups_each_item(input : ListAgentActionGroupsRequest) : ::Iterator(ActionGroupSummary)
      list_agent_action_groups_pages(input).flat_map do |page|
        page.action_group_summaries || ::Array(ActionGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_action_groups_each_item, ListAgentActionGroupsRequest, ::Iterator(ActionGroupSummary))

    def list_agent_collaborators_pages(input : ListAgentCollaboratorsRequest) : ::Iterator(ListAgentCollaboratorsResponse)
      Paginators::ListAgentCollaborators.new(self, input)
    end

    define_kwargs_overload(:list_agent_collaborators_pages, ListAgentCollaboratorsRequest, ::Iterator(ListAgentCollaboratorsResponse))

    def list_agent_collaborators_each_item(input : ListAgentCollaboratorsRequest) : ::Iterator(AgentCollaboratorSummary)
      list_agent_collaborators_pages(input).flat_map do |page|
        page.agent_collaborator_summaries || ::Array(AgentCollaboratorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_collaborators_each_item, ListAgentCollaboratorsRequest, ::Iterator(AgentCollaboratorSummary))

    def list_agents_pages(input : ListAgentsRequest) : ::Iterator(ListAgentsResponse)
      Paginators::ListAgents.new(self, input)
    end

    define_kwargs_overload(:list_agents_pages, ListAgentsRequest, ::Iterator(ListAgentsResponse))

    def list_agents_each_item(input : ListAgentsRequest) : ::Iterator(AgentSummary)
      list_agents_pages(input).flat_map do |page|
        page.agent_summaries || ::Array(AgentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agents_each_item, ListAgentsRequest, ::Iterator(AgentSummary))

    def list_agent_aliases_pages(input : ListAgentAliasesRequest) : ::Iterator(ListAgentAliasesResponse)
      Paginators::ListAgentAliases.new(self, input)
    end

    define_kwargs_overload(:list_agent_aliases_pages, ListAgentAliasesRequest, ::Iterator(ListAgentAliasesResponse))

    def list_agent_aliases_each_item(input : ListAgentAliasesRequest) : ::Iterator(AgentAliasSummary)
      list_agent_aliases_pages(input).flat_map do |page|
        page.agent_alias_summaries || ::Array(AgentAliasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_aliases_each_item, ListAgentAliasesRequest, ::Iterator(AgentAliasSummary))

    def list_data_sources_pages(input : ListDataSourcesRequest) : ::Iterator(ListDataSourcesResponse)
      Paginators::ListDataSources.new(self, input)
    end

    define_kwargs_overload(:list_data_sources_pages, ListDataSourcesRequest, ::Iterator(ListDataSourcesResponse))

    def list_data_sources_each_item(input : ListDataSourcesRequest) : ::Iterator(DataSourceSummary)
      list_data_sources_pages(input).flat_map do |page|
        page.data_source_summaries || ::Array(DataSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sources_each_item, ListDataSourcesRequest, ::Iterator(DataSourceSummary))

    def list_flows_pages(input : ListFlowsRequest) : ::Iterator(ListFlowsResponse)
      Paginators::ListFlows.new(self, input)
    end

    define_kwargs_overload(:list_flows_pages, ListFlowsRequest, ::Iterator(ListFlowsResponse))

    def list_flows_each_item(input : ListFlowsRequest) : ::Iterator(FlowSummary)
      list_flows_pages(input).flat_map do |page|
        page.flow_summaries || ::Array(FlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flows_each_item, ListFlowsRequest, ::Iterator(FlowSummary))

    def list_flow_aliases_pages(input : ListFlowAliasesRequest) : ::Iterator(ListFlowAliasesResponse)
      Paginators::ListFlowAliases.new(self, input)
    end

    define_kwargs_overload(:list_flow_aliases_pages, ListFlowAliasesRequest, ::Iterator(ListFlowAliasesResponse))

    def list_flow_aliases_each_item(input : ListFlowAliasesRequest) : ::Iterator(FlowAliasSummary)
      list_flow_aliases_pages(input).flat_map do |page|
        page.flow_alias_summaries || ::Array(FlowAliasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_aliases_each_item, ListFlowAliasesRequest, ::Iterator(FlowAliasSummary))

    def list_flow_versions_pages(input : ListFlowVersionsRequest) : ::Iterator(ListFlowVersionsResponse)
      Paginators::ListFlowVersions.new(self, input)
    end

    define_kwargs_overload(:list_flow_versions_pages, ListFlowVersionsRequest, ::Iterator(ListFlowVersionsResponse))

    def list_flow_versions_each_item(input : ListFlowVersionsRequest) : ::Iterator(FlowVersionSummary)
      list_flow_versions_pages(input).flat_map do |page|
        page.flow_version_summaries || ::Array(FlowVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_versions_each_item, ListFlowVersionsRequest, ::Iterator(FlowVersionSummary))

    def list_ingestion_jobs_pages(input : ListIngestionJobsRequest) : ::Iterator(ListIngestionJobsResponse)
      Paginators::ListIngestionJobs.new(self, input)
    end

    define_kwargs_overload(:list_ingestion_jobs_pages, ListIngestionJobsRequest, ::Iterator(ListIngestionJobsResponse))

    def list_ingestion_jobs_each_item(input : ListIngestionJobsRequest) : ::Iterator(IngestionJobSummary)
      list_ingestion_jobs_pages(input).flat_map do |page|
        page.ingestion_job_summaries || ::Array(IngestionJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingestion_jobs_each_item, ListIngestionJobsRequest, ::Iterator(IngestionJobSummary))

    def list_knowledge_base_documents_pages(input : ListKnowledgeBaseDocumentsRequest) : ::Iterator(ListKnowledgeBaseDocumentsResponse)
      Paginators::ListKnowledgeBaseDocuments.new(self, input)
    end

    define_kwargs_overload(:list_knowledge_base_documents_pages, ListKnowledgeBaseDocumentsRequest, ::Iterator(ListKnowledgeBaseDocumentsResponse))

    def list_knowledge_base_documents_each_item(input : ListKnowledgeBaseDocumentsRequest) : ::Iterator(KnowledgeBaseDocumentDetail)
      list_knowledge_base_documents_pages(input).flat_map do |page|
        page.document_details || ::Array(KnowledgeBaseDocumentDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_knowledge_base_documents_each_item, ListKnowledgeBaseDocumentsRequest, ::Iterator(KnowledgeBaseDocumentDetail))

    def list_agent_knowledge_bases_pages(input : ListAgentKnowledgeBasesRequest) : ::Iterator(ListAgentKnowledgeBasesResponse)
      Paginators::ListAgentKnowledgeBases.new(self, input)
    end

    define_kwargs_overload(:list_agent_knowledge_bases_pages, ListAgentKnowledgeBasesRequest, ::Iterator(ListAgentKnowledgeBasesResponse))

    def list_agent_knowledge_bases_each_item(input : ListAgentKnowledgeBasesRequest) : ::Iterator(AgentKnowledgeBaseSummary)
      list_agent_knowledge_bases_pages(input).flat_map do |page|
        page.agent_knowledge_base_summaries || ::Array(AgentKnowledgeBaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_knowledge_bases_each_item, ListAgentKnowledgeBasesRequest, ::Iterator(AgentKnowledgeBaseSummary))

    def list_knowledge_bases_pages(input : ListKnowledgeBasesRequest) : ::Iterator(ListKnowledgeBasesResponse)
      Paginators::ListKnowledgeBases.new(self, input)
    end

    define_kwargs_overload(:list_knowledge_bases_pages, ListKnowledgeBasesRequest, ::Iterator(ListKnowledgeBasesResponse))

    def list_knowledge_bases_each_item(input : ListKnowledgeBasesRequest) : ::Iterator(KnowledgeBaseSummary)
      list_knowledge_bases_pages(input).flat_map do |page|
        page.knowledge_base_summaries || ::Array(KnowledgeBaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_knowledge_bases_each_item, ListKnowledgeBasesRequest, ::Iterator(KnowledgeBaseSummary))

    def list_prompts_pages(input : ListPromptsRequest) : ::Iterator(ListPromptsResponse)
      Paginators::ListPrompts.new(self, input)
    end

    define_kwargs_overload(:list_prompts_pages, ListPromptsRequest, ::Iterator(ListPromptsResponse))

    def list_prompts_each_item(input : ListPromptsRequest) : ::Iterator(PromptSummary)
      list_prompts_pages(input).flat_map do |page|
        page.prompt_summaries || ::Array(PromptSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prompts_each_item, ListPromptsRequest, ::Iterator(PromptSummary))

    def list_retrieval_instructions_pages(input : ListRetrievalInstructionsRequest) : ::Iterator(ListRetrievalInstructionsResponse)
      Paginators::ListRetrievalInstructions.new(self, input)
    end

    define_kwargs_overload(:list_retrieval_instructions_pages, ListRetrievalInstructionsRequest, ::Iterator(ListRetrievalInstructionsResponse))

    def list_retrieval_instructions_each_item(input : ListRetrievalInstructionsRequest) : ::Iterator(RetrievalInstructionSummary)
      list_retrieval_instructions_pages(input).flat_map do |page|
        page.retrieval_instruction_summaries || ::Array(RetrievalInstructionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_retrieval_instructions_each_item, ListRetrievalInstructionsRequest, ::Iterator(RetrievalInstructionSummary))

    def list_retrieval_instruction_versions_pages(input : ListRetrievalInstructionVersionsRequest) : ::Iterator(ListRetrievalInstructionVersionsResponse)
      Paginators::ListRetrievalInstructionVersions.new(self, input)
    end

    define_kwargs_overload(:list_retrieval_instruction_versions_pages, ListRetrievalInstructionVersionsRequest, ::Iterator(ListRetrievalInstructionVersionsResponse))

    def list_retrieval_instruction_versions_each_item(input : ListRetrievalInstructionVersionsRequest) : ::Iterator(RetrievalInstructionVersionSummary)
      list_retrieval_instruction_versions_pages(input).flat_map do |page|
        page.retrieval_instruction_version_summaries || ::Array(RetrievalInstructionVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_retrieval_instruction_versions_each_item, ListRetrievalInstructionVersionsRequest, ::Iterator(RetrievalInstructionVersionSummary))

    def list_agent_versions_pages(input : ListAgentVersionsRequest) : ::Iterator(ListAgentVersionsResponse)
      Paginators::ListAgentVersions.new(self, input)
    end

    define_kwargs_overload(:list_agent_versions_pages, ListAgentVersionsRequest, ::Iterator(ListAgentVersionsResponse))

    def list_agent_versions_each_item(input : ListAgentVersionsRequest) : ::Iterator(AgentVersionSummary)
      list_agent_versions_pages(input).flat_map do |page|
        page.agent_version_summaries || ::Array(AgentVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_versions_each_item, ListAgentVersionsRequest, ::Iterator(AgentVersionSummary))
    OPERATIONS = {
      {name: :create_vpc_configuration, input: CreateVpcConfigurationRequest, output: CreateVpcConfigurationResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_vpc_configuration, input: DeleteVpcConfigurationRequest, output: DeleteVpcConfigurationResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_vpc_configuration, input: GetVpcConfigurationRequest, output: GetVpcConfigurationResponse, kind: :request},
      {name: :list_vpc_configurations, input: ListVpcConfigurationsRequest, output: ListVpcConfigurationsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :validate_flow_definition, input: ValidateFlowDefinitionRequest, output: ValidateFlowDefinitionResponse, kind: :request},
      {name: :create_agent_action_group, input: CreateAgentActionGroupRequest, output: CreateAgentActionGroupResponse, kind: :request},
      {name: :delete_agent_action_group, input: DeleteAgentActionGroupRequest, output: DeleteAgentActionGroupResponse, kind: :request},
      {name: :get_agent_action_group, input: GetAgentActionGroupRequest, output: GetAgentActionGroupResponse, kind: :request},
      {name: :list_agent_action_groups, input: ListAgentActionGroupsRequest, output: ListAgentActionGroupsResponse, kind: :request},
      {name: :update_agent_action_group, input: UpdateAgentActionGroupRequest, output: UpdateAgentActionGroupResponse, kind: :request},
      {name: :associate_agent_collaborator, input: AssociateAgentCollaboratorRequest, output: AssociateAgentCollaboratorResponse, kind: :request},
      {name: :disassociate_agent_collaborator, input: DisassociateAgentCollaboratorRequest, output: DisassociateAgentCollaboratorResponse, kind: :request},
      {name: :get_agent_collaborator, input: GetAgentCollaboratorRequest, output: GetAgentCollaboratorResponse, kind: :request},
      {name: :list_agent_collaborators, input: ListAgentCollaboratorsRequest, output: ListAgentCollaboratorsResponse, kind: :request},
      {name: :update_agent_collaborator, input: UpdateAgentCollaboratorRequest, output: UpdateAgentCollaboratorResponse, kind: :request},
      {name: :create_agent, input: CreateAgentRequest, output: CreateAgentResponse, kind: :request},
      {name: :delete_agent, input: DeleteAgentRequest, output: DeleteAgentResponse, kind: :request},
      {name: :get_agent, input: GetAgentRequest, output: GetAgentResponse, kind: :request},
      {name: :list_agents, input: ListAgentsRequest, output: ListAgentsResponse, kind: :request},
      {name: :prepare_agent, input: PrepareAgentRequest, output: PrepareAgentResponse, kind: :request},
      {name: :update_agent, input: UpdateAgentRequest, output: UpdateAgentResponse, kind: :request},
      {name: :create_agent_alias, input: CreateAgentAliasRequest, output: CreateAgentAliasResponse, kind: :request},
      {name: :delete_agent_alias, input: DeleteAgentAliasRequest, output: DeleteAgentAliasResponse, kind: :request},
      {name: :get_agent_alias, input: GetAgentAliasRequest, output: GetAgentAliasResponse, kind: :request},
      {name: :list_agent_aliases, input: ListAgentAliasesRequest, output: ListAgentAliasesResponse, kind: :request},
      {name: :update_agent_alias, input: UpdateAgentAliasRequest, output: UpdateAgentAliasResponse, kind: :request},
      {name: :create_data_source, input: CreateDataSourceRequest, output: CreateDataSourceResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :get_data_source, input: GetDataSourceRequest, output: GetDataSourceResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :create_flow, input: CreateFlowRequest, output: CreateFlowResponse, kind: :request},
      {name: :get_flow, input: GetFlowRequest, output: GetFlowResponse, kind: :request},
      {name: :update_flow, input: UpdateFlowRequest, output: UpdateFlowResponse, kind: :request},
      {name: :delete_flow, input: DeleteFlowRequest, output: DeleteFlowResponse, kind: :request},
      {name: :list_flows, input: ListFlowsRequest, output: ListFlowsResponse, kind: :request},
      {name: :prepare_flow, input: PrepareFlowRequest, output: PrepareFlowResponse, kind: :request},
      {name: :create_flow_alias, input: CreateFlowAliasRequest, output: CreateFlowAliasResponse, kind: :request},
      {name: :get_flow_alias, input: GetFlowAliasRequest, output: GetFlowAliasResponse, kind: :request},
      {name: :update_flow_alias, input: UpdateFlowAliasRequest, output: UpdateFlowAliasResponse, kind: :request},
      {name: :delete_flow_alias, input: DeleteFlowAliasRequest, output: DeleteFlowAliasResponse, kind: :request},
      {name: :list_flow_aliases, input: ListFlowAliasesRequest, output: ListFlowAliasesResponse, kind: :request},
      {name: :create_flow_version, input: CreateFlowVersionRequest, output: CreateFlowVersionResponse, kind: :request},
      {name: :get_flow_version, input: GetFlowVersionRequest, output: GetFlowVersionResponse, kind: :request},
      {name: :delete_flow_version, input: DeleteFlowVersionRequest, output: DeleteFlowVersionResponse, kind: :request},
      {name: :list_flow_versions, input: ListFlowVersionsRequest, output: ListFlowVersionsResponse, kind: :request},
      {name: :get_ingestion_job, input: GetIngestionJobRequest, output: GetIngestionJobResponse, kind: :request},
      {name: :list_ingestion_jobs, input: ListIngestionJobsRequest, output: ListIngestionJobsResponse, kind: :request},
      {name: :start_ingestion_job, input: StartIngestionJobRequest, output: StartIngestionJobResponse, kind: :request},
      {name: :stop_ingestion_job, input: StopIngestionJobRequest, output: StopIngestionJobResponse, kind: :request},
      {name: :delete_knowledge_base_documents, input: DeleteKnowledgeBaseDocumentsRequest, output: DeleteKnowledgeBaseDocumentsResponse, kind: :request},
      {name: :get_knowledge_base_documents, input: GetKnowledgeBaseDocumentsRequest, output: GetKnowledgeBaseDocumentsResponse, kind: :request},
      {name: :ingest_knowledge_base_documents, input: IngestKnowledgeBaseDocumentsRequest, output: IngestKnowledgeBaseDocumentsResponse, kind: :request},
      {name: :list_knowledge_base_documents, input: ListKnowledgeBaseDocumentsRequest, output: ListKnowledgeBaseDocumentsResponse, kind: :request},
      {name: :associate_agent_knowledge_base, input: AssociateAgentKnowledgeBaseRequest, output: AssociateAgentKnowledgeBaseResponse, kind: :request},
      {name: :create_knowledge_base, input: CreateKnowledgeBaseRequest, output: CreateKnowledgeBaseResponse, kind: :request},
      {name: :delete_knowledge_base, input: DeleteKnowledgeBaseRequest, output: DeleteKnowledgeBaseResponse, kind: :request},
      {name: :disassociate_agent_knowledge_base, input: DisassociateAgentKnowledgeBaseRequest, output: DisassociateAgentKnowledgeBaseResponse, kind: :request},
      {name: :get_agent_knowledge_base, input: GetAgentKnowledgeBaseRequest, output: GetAgentKnowledgeBaseResponse, kind: :request},
      {name: :get_knowledge_base, input: GetKnowledgeBaseRequest, output: GetKnowledgeBaseResponse, kind: :request},
      {name: :list_agent_knowledge_bases, input: ListAgentKnowledgeBasesRequest, output: ListAgentKnowledgeBasesResponse, kind: :request},
      {name: :list_knowledge_bases, input: ListKnowledgeBasesRequest, output: ListKnowledgeBasesResponse, kind: :request},
      {name: :update_agent_knowledge_base, input: UpdateAgentKnowledgeBaseRequest, output: UpdateAgentKnowledgeBaseResponse, kind: :request},
      {name: :update_knowledge_base, input: UpdateKnowledgeBaseRequest, output: UpdateKnowledgeBaseResponse, kind: :request},
      {name: :create_prompt, input: CreatePromptRequest, output: CreatePromptResponse, kind: :request},
      {name: :get_prompt, input: GetPromptRequest, output: GetPromptResponse, kind: :request},
      {name: :update_prompt, input: UpdatePromptRequest, output: UpdatePromptResponse, kind: :request},
      {name: :delete_prompt, input: DeletePromptRequest, output: DeletePromptResponse, kind: :request},
      {name: :list_prompts, input: ListPromptsRequest, output: ListPromptsResponse, kind: :request},
      {name: :create_prompt_version, input: CreatePromptVersionRequest, output: CreatePromptVersionResponse, kind: :request},
      {name: :create_retrieval_instruction, input: CreateRetrievalInstructionRequest, output: CreateRetrievalInstructionResponse, kind: :request},
      {name: :get_retrieval_instruction, input: GetRetrievalInstructionRequest, output: GetRetrievalInstructionResponse, kind: :request},
      {name: :update_retrieval_instruction, input: UpdateRetrievalInstructionRequest, output: UpdateRetrievalInstructionResponse, kind: :request},
      {name: :delete_retrieval_instruction, input: DeleteRetrievalInstructionRequest, output: DeleteRetrievalInstructionResponse, kind: :request},
      {name: :list_retrieval_instructions, input: ListRetrievalInstructionsRequest, output: ListRetrievalInstructionsResponse, kind: :request},
      {name: :create_retrieval_instruction_version, input: CreateRetrievalInstructionVersionRequest, output: CreateRetrievalInstructionVersionResponse, kind: :request},
      {name: :list_retrieval_instruction_versions, input: ListRetrievalInstructionVersionsRequest, output: ListRetrievalInstructionVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :delete_agent_version, input: DeleteAgentVersionRequest, output: DeleteAgentVersionResponse, kind: :request},
      {name: :get_agent_version, input: GetAgentVersionRequest, output: GetAgentVersionResponse, kind: :request},
      {name: :list_agent_versions, input: ListAgentVersionsRequest, output: ListAgentVersionsResponse, kind: :request},
    }
  end
end
