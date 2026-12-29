module AWS::BedrockAgentCoreControl::Paginators
  class ListAgentRuntimeEndpoints
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListAgentRuntimeEndpointsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimeEndpointsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimeEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_runtime_endpoints(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAgentInsightStores
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListAgentInsightStoresResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListAgentInsightStoresRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListAgentInsightStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_insight_stores(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAgentRuntimes
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListAgentRuntimesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_runtimes(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAgentRuntimeVersions
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_runtime_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListApiKeyCredentialProviders
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListApiKeyCredentialProvidersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListApiKeyCredentialProvidersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListApiKeyCredentialProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_api_key_credential_providers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBrowserProfiles
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListBrowserProfilesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListBrowserProfilesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListBrowserProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_browser_profiles(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBrowsers
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListBrowsersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListBrowsersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListBrowsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_browsers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListCapacityProviders
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListCapacityProvidersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListCapacityProvidersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListCapacityProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capacity_providers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAgentRuntimeVersionsByCapacityProvider
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsByCapacityProviderResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsByCapacityProviderRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsByCapacityProviderRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_runtime_versions_by_capacity_provider(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListCodeInterpreters
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListCodeInterpretersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListCodeInterpretersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListCodeInterpretersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_code_interpreters(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListConfigurationBundles
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListConfigurationBundlesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListConfigurationBundlesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListConfigurationBundlesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_bundles(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListConfigurationBundleVersions
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListConfigurationBundleVersionsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListConfigurationBundleVersionsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListConfigurationBundleVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_bundle_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListConsentPortals
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListConsentPortalsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListConsentPortalsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListConsentPortalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_consent_portals(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasets
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListDatasetsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListDatasetsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasetExamples
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListDatasetExamplesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListDatasetExamplesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListDatasetExamplesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_examples(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListDatasetVersions
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListDatasetVersionsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListDatasetVersionsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListDatasetVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListEvaluators
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListEvaluatorsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListEvaluatorsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListEvaluatorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evaluators(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListGatewayRateLimits
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListGatewayRateLimitsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListGatewayRateLimitsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListGatewayRateLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_rate_limits(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListGateways
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListGatewaysResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListGatewaysRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateways(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListGatewayRules
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListGatewayRulesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListGatewayRulesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListGatewayRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_rules(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListGatewayTargets
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListGatewayTargetsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListGatewayTargetsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListGatewayTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_gateway_targets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListHarnessEndpoints
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListHarnessEndpointsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListHarnessEndpointsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListHarnessEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_harness_endpoints(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListHarnesses
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListHarnessesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListHarnessesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListHarnessesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_harnesses(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListHarnessVersions
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListHarnessVersionsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListHarnessVersionsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListHarnessVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_harness_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListMemories
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListMemoriesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListMemoriesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListMemoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memories(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListOauth2CredentialProviders
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListOauth2CredentialProvidersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListOauth2CredentialProvidersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListOauth2CredentialProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_oauth2_credential_providers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListOnlineEvaluationConfigs
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListOnlineEvaluationConfigsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListOnlineEvaluationConfigsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListOnlineEvaluationConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_online_evaluation_configs(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPaymentCredentialProviders
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPaymentCredentialProvidersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPaymentCredentialProvidersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPaymentCredentialProvidersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_payment_credential_providers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPaymentManagers
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPaymentManagersResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPaymentManagersRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPaymentManagersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_payment_managers(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPaymentConnectors
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPaymentConnectorsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPaymentConnectorsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPaymentConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_payment_connectors(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicyEngines
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPolicyEnginesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPolicyEnginesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPolicyEnginesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_engines(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicyEngineSummaries
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPolicyEngineSummariesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPolicyEngineSummariesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPolicyEngineSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_engine_summaries(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicyGenerations
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPolicyGenerationsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPolicyGenerationsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPolicyGenerationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_generations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicyGenerationAssets
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPolicyGenerationAssetsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPolicyGenerationAssetsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPolicyGenerationAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_generation_assets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicyGenerationSummaries
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPolicyGenerationSummariesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPolicyGenerationSummariesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPolicyGenerationSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_generation_summaries(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicies
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPoliciesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPoliciesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policies(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListPolicySummaries
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListPolicySummariesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListPolicySummariesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListPolicySummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_summaries(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRegistryRecords
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListRegistryRecordsResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListRegistryRecordsRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListRegistryRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registry_records(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRegistries
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListRegistriesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListRegistriesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListRegistriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registries(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListWorkloadIdentities
    include ::Iterator(::AWS::BedrockAgentCoreControl::ListWorkloadIdentitiesResponse)

    @input : ::AWS::BedrockAgentCoreControl::ListWorkloadIdentitiesRequest

    def initialize(@client : ::AWS::BedrockAgentCoreControl::Client, input : ::AWS::BedrockAgentCoreControl::ListWorkloadIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workload_identities(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end
end

class AWS::BedrockAgentCoreControl::ListAgentRuntimeEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListAgentInsightStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListAgentRuntimesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListApiKeyCredentialProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListBrowserProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListBrowsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListCapacityProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListAgentRuntimeVersionsByCapacityProviderRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListCodeInterpretersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListConfigurationBundlesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListConfigurationBundleVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListConsentPortalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListDatasetExamplesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListDatasetVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListEvaluatorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListGatewayRateLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListGatewayRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListGatewayTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListHarnessEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListHarnessesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListHarnessVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListMemoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListOauth2CredentialProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListOnlineEvaluationConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPaymentCredentialProvidersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPaymentManagersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPaymentConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPolicyEnginesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPolicyEngineSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPolicyGenerationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPolicyGenerationAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPolicyGenerationSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListPolicySummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListRegistryRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListRegistriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCoreControl::ListWorkloadIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
