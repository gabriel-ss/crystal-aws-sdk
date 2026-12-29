module AWS::Connect::Paginators
  class EvaluateDataTableValues
    include ::Iterator(::AWS::Connect::EvaluateDataTableValuesResponse)

    @input : ::AWS::Connect::EvaluateDataTableValuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::EvaluateDataTableValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.evaluate_data_table_values(@input)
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

  class GetCurrentMetricData
    include ::Iterator(::AWS::Connect::GetCurrentMetricDataResponse)

    @input : ::AWS::Connect::GetCurrentMetricDataRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::GetCurrentMetricDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_current_metric_data(@input)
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

  class GetCurrentUserData
    include ::Iterator(::AWS::Connect::GetCurrentUserDataResponse)

    @input : ::AWS::Connect::GetCurrentUserDataRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::GetCurrentUserDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_current_user_data(@input)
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

  class GetMetricData
    include ::Iterator(::AWS::Connect::GetMetricDataResponse)

    @input : ::AWS::Connect::GetMetricDataRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::GetMetricDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_metric_data(@input)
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

  class GetMetricDataV2
    include ::Iterator(::AWS::Connect::GetMetricDataV2Response)

    @input : ::AWS::Connect::GetMetricDataV2Request

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::GetMetricDataV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_metric_data_v2(@input)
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

  class ListAgentStatuses
    include ::Iterator(::AWS::Connect::ListAgentStatusResponse)

    @input : ::AWS::Connect::ListAgentStatusRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListAgentStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_statuses(@input)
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

  class ListAnalyticsDashboards
    include ::Iterator(::AWS::Connect::ListAnalyticsDashboardsResponse)

    @input : ::AWS::Connect::ListAnalyticsDashboardsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListAnalyticsDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analytics_dashboards(@input)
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

  class ListAnalyticsWidgets
    include ::Iterator(::AWS::Connect::ListAnalyticsWidgetsResponse)

    @input : ::AWS::Connect::ListAnalyticsWidgetsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListAnalyticsWidgetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analytics_widgets(@input)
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

  class ListApprovedOrigins
    include ::Iterator(::AWS::Connect::ListApprovedOriginsResponse)

    @input : ::AWS::Connect::ListApprovedOriginsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListApprovedOriginsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_approved_origins(@input)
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

  class ListAttachedFilesConfigurations
    include ::Iterator(::AWS::Connect::ListAttachedFilesConfigurationsResponse)

    @input : ::AWS::Connect::ListAttachedFilesConfigurationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListAttachedFilesConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attached_files_configurations(@input)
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

  class ListAuthenticationProfiles
    include ::Iterator(::AWS::Connect::ListAuthenticationProfilesResponse)

    @input : ::AWS::Connect::ListAuthenticationProfilesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListAuthenticationProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_authentication_profiles(@input)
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

  class ListBots
    include ::Iterator(::AWS::Connect::ListBotsResponse)

    @input : ::AWS::Connect::ListBotsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bots(@input)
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

  class ListChildHoursOfOperations
    include ::Iterator(::AWS::Connect::ListChildHoursOfOperationsResponse)

    @input : ::AWS::Connect::ListChildHoursOfOperationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListChildHoursOfOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_child_hours_of_operations(@input)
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

  class ListContactEvaluations
    include ::Iterator(::AWS::Connect::ListContactEvaluationsResponse)

    @input : ::AWS::Connect::ListContactEvaluationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactEvaluationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_evaluations(@input)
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

  class ListContactFlowAliases
    include ::Iterator(::AWS::Connect::ListContactFlowAliasesResponse)

    @input : ::AWS::Connect::ListContactFlowAliasesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactFlowAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_flow_aliases(@input)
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

  class ListContactFlowModuleAliases
    include ::Iterator(::AWS::Connect::ListContactFlowModuleAliasesResponse)

    @input : ::AWS::Connect::ListContactFlowModuleAliasesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactFlowModuleAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_flow_module_aliases(@input)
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

  class ListContactFlowModules
    include ::Iterator(::AWS::Connect::ListContactFlowModulesResponse)

    @input : ::AWS::Connect::ListContactFlowModulesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactFlowModulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_flow_modules(@input)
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

  class ListContactFlowModuleVersions
    include ::Iterator(::AWS::Connect::ListContactFlowModuleVersionsResponse)

    @input : ::AWS::Connect::ListContactFlowModuleVersionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactFlowModuleVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_flow_module_versions(@input)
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

  class ListContactFlows
    include ::Iterator(::AWS::Connect::ListContactFlowsResponse)

    @input : ::AWS::Connect::ListContactFlowsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_flows(@input)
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

  class ListContactFlowVersions
    include ::Iterator(::AWS::Connect::ListContactFlowVersionsResponse)

    @input : ::AWS::Connect::ListContactFlowVersionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactFlowVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_flow_versions(@input)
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

  class ListContactReferences
    include ::Iterator(::AWS::Connect::ListContactReferencesResponse)

    @input : ::AWS::Connect::ListContactReferencesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListContactReferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_references(@input)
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

  class ListDataTableAttributes
    include ::Iterator(::AWS::Connect::ListDataTableAttributesResponse)

    @input : ::AWS::Connect::ListDataTableAttributesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListDataTableAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_table_attributes(@input)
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

  class ListDataTablePrimaryValues
    include ::Iterator(::AWS::Connect::ListDataTablePrimaryValuesResponse)

    @input : ::AWS::Connect::ListDataTablePrimaryValuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListDataTablePrimaryValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_table_primary_values(@input)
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

  class ListDataTables
    include ::Iterator(::AWS::Connect::ListDataTablesResponse)

    @input : ::AWS::Connect::ListDataTablesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListDataTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_tables(@input)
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

  class ListDataTableValues
    include ::Iterator(::AWS::Connect::ListDataTableValuesResponse)

    @input : ::AWS::Connect::ListDataTableValuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListDataTableValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_table_values(@input)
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

  class ListDefaultVocabularies
    include ::Iterator(::AWS::Connect::ListDefaultVocabulariesResponse)

    @input : ::AWS::Connect::ListDefaultVocabulariesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListDefaultVocabulariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_default_vocabularies(@input)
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

  class ListEntitySecurityProfiles
    include ::Iterator(::AWS::Connect::ListEntitySecurityProfilesResponse)

    @input : ::AWS::Connect::ListEntitySecurityProfilesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListEntitySecurityProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_security_profiles(@input)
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

  class ListEvaluationFormAIVersions
    include ::Iterator(::AWS::Connect::ListEvaluationFormAIVersionsResponse)

    @input : ::AWS::Connect::ListEvaluationFormAIVersionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListEvaluationFormAIVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evaluation_form_ai_versions(@input)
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

  class ListEvaluationForms
    include ::Iterator(::AWS::Connect::ListEvaluationFormsResponse)

    @input : ::AWS::Connect::ListEvaluationFormsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListEvaluationFormsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evaluation_forms(@input)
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

  class ListEvaluationFormVersions
    include ::Iterator(::AWS::Connect::ListEvaluationFormVersionsResponse)

    @input : ::AWS::Connect::ListEvaluationFormVersionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListEvaluationFormVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_evaluation_form_versions(@input)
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

  class ListExtractionDefinitions
    include ::Iterator(::AWS::Connect::ListExtractionDefinitionsResponse)

    @input : ::AWS::Connect::ListExtractionDefinitionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListExtractionDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_extraction_definitions(@input)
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

  class ListFlowAssociations
    include ::Iterator(::AWS::Connect::ListFlowAssociationsResponse)

    @input : ::AWS::Connect::ListFlowAssociationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListFlowAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_associations(@input)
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

  class ListHoursOfOperationOverrides
    include ::Iterator(::AWS::Connect::ListHoursOfOperationOverridesResponse)

    @input : ::AWS::Connect::ListHoursOfOperationOverridesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListHoursOfOperationOverridesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hours_of_operation_overrides(@input)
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

  class ListHoursOfOperations
    include ::Iterator(::AWS::Connect::ListHoursOfOperationsResponse)

    @input : ::AWS::Connect::ListHoursOfOperationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListHoursOfOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hours_of_operations(@input)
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

  class ListInstanceAttributes
    include ::Iterator(::AWS::Connect::ListInstanceAttributesResponse)

    @input : ::AWS::Connect::ListInstanceAttributesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListInstanceAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instance_attributes(@input)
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

  class ListInstances
    include ::Iterator(::AWS::Connect::ListInstancesResponse)

    @input : ::AWS::Connect::ListInstancesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instances(@input)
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

  class ListInstanceStorageConfigs
    include ::Iterator(::AWS::Connect::ListInstanceStorageConfigsResponse)

    @input : ::AWS::Connect::ListInstanceStorageConfigsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListInstanceStorageConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instance_storage_configs(@input)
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

  class ListIntegrationAssociations
    include ::Iterator(::AWS::Connect::ListIntegrationAssociationsResponse)

    @input : ::AWS::Connect::ListIntegrationAssociationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListIntegrationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integration_associations(@input)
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

  class ListLambdaFunctions
    include ::Iterator(::AWS::Connect::ListLambdaFunctionsResponse)

    @input : ::AWS::Connect::ListLambdaFunctionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListLambdaFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lambda_functions(@input)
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

  class ListLexBots
    include ::Iterator(::AWS::Connect::ListLexBotsResponse)

    @input : ::AWS::Connect::ListLexBotsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListLexBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lex_bots(@input)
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

  class ListMetrics
    include ::Iterator(::AWS::Connect::ListMetricsResponse)

    @input : ::AWS::Connect::ListMetricsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metrics(@input)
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

  class ListPhoneNumbers
    include ::Iterator(::AWS::Connect::ListPhoneNumbersResponse)

    @input : ::AWS::Connect::ListPhoneNumbersRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListPhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_numbers(@input)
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

  class ListPhoneNumbersV2
    include ::Iterator(::AWS::Connect::ListPhoneNumbersV2Response)

    @input : ::AWS::Connect::ListPhoneNumbersV2Request

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListPhoneNumbersV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_numbers_v2(@input)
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

  class ListPredefinedAttributes
    include ::Iterator(::AWS::Connect::ListPredefinedAttributesResponse)

    @input : ::AWS::Connect::ListPredefinedAttributesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListPredefinedAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_predefined_attributes(@input)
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

  class ListPrompts
    include ::Iterator(::AWS::Connect::ListPromptsResponse)

    @input : ::AWS::Connect::ListPromptsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListPromptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_prompts(@input)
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

  class ListQueueQuickConnects
    include ::Iterator(::AWS::Connect::ListQueueQuickConnectsResponse)

    @input : ::AWS::Connect::ListQueueQuickConnectsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListQueueQuickConnectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queue_quick_connects(@input)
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

  class ListQueues
    include ::Iterator(::AWS::Connect::ListQueuesResponse)

    @input : ::AWS::Connect::ListQueuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queues(@input)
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

  class ListQuickConnects
    include ::Iterator(::AWS::Connect::ListQuickConnectsResponse)

    @input : ::AWS::Connect::ListQuickConnectsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListQuickConnectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_quick_connects(@input)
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

  class ListRealtimeContactAnalysisSegmentsV2
    include ::Iterator(::AWS::Connect::ListRealtimeContactAnalysisSegmentsV2Response)

    @input : ::AWS::Connect::ListRealtimeContactAnalysisSegmentsV2Request

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListRealtimeContactAnalysisSegmentsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_realtime_contact_analysis_segments_v2(@input)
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

  class ListReplicationFindings
    include ::Iterator(::AWS::Connect::ListReplicationFindingsResponse)

    @input : ::AWS::Connect::ListReplicationFindingsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListReplicationFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_replication_findings(@input)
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

  class ListRoutingProfileManualAssignmentQueues
    include ::Iterator(::AWS::Connect::ListRoutingProfileManualAssignmentQueuesResponse)

    @input : ::AWS::Connect::ListRoutingProfileManualAssignmentQueuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListRoutingProfileManualAssignmentQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routing_profile_manual_assignment_queues(@input)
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

  class ListRoutingProfileQueues
    include ::Iterator(::AWS::Connect::ListRoutingProfileQueuesResponse)

    @input : ::AWS::Connect::ListRoutingProfileQueuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListRoutingProfileQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routing_profile_queues(@input)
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

  class ListRoutingProfiles
    include ::Iterator(::AWS::Connect::ListRoutingProfilesResponse)

    @input : ::AWS::Connect::ListRoutingProfilesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListRoutingProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routing_profiles(@input)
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

  class ListRules
    include ::Iterator(::AWS::Connect::ListRulesResponse)

    @input : ::AWS::Connect::ListRulesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rules(@input)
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

  class ListSecurityKeys
    include ::Iterator(::AWS::Connect::ListSecurityKeysResponse)

    @input : ::AWS::Connect::ListSecurityKeysRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListSecurityKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_keys(@input)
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

  class ListSecurityProfileAIAgents
    include ::Iterator(::AWS::Connect::ListSecurityProfileAIAgentsResponse)

    @input : ::AWS::Connect::ListSecurityProfileAIAgentsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListSecurityProfileAIAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profile_ai_agents(@input)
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

  class ListSecurityProfileApplications
    include ::Iterator(::AWS::Connect::ListSecurityProfileApplicationsResponse)

    @input : ::AWS::Connect::ListSecurityProfileApplicationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListSecurityProfileApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profile_applications(@input)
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

  class ListSecurityProfileFlowModules
    include ::Iterator(::AWS::Connect::ListSecurityProfileFlowModulesResponse)

    @input : ::AWS::Connect::ListSecurityProfileFlowModulesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListSecurityProfileFlowModulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profile_flow_modules(@input)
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

  class ListSecurityProfilePermissions
    include ::Iterator(::AWS::Connect::ListSecurityProfilePermissionsResponse)

    @input : ::AWS::Connect::ListSecurityProfilePermissionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListSecurityProfilePermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profile_permissions(@input)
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

  class ListSecurityProfiles
    include ::Iterator(::AWS::Connect::ListSecurityProfilesResponse)

    @input : ::AWS::Connect::ListSecurityProfilesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListSecurityProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profiles(@input)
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

  class ListTaskTemplates
    include ::Iterator(::AWS::Connect::ListTaskTemplatesResponse)

    @input : ::AWS::Connect::ListTaskTemplatesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListTaskTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_task_templates(@input)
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

  class ListTestCases
    include ::Iterator(::AWS::Connect::ListTestCasesResponse)

    @input : ::AWS::Connect::ListTestCasesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListTestCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_cases(@input)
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

  class ListTrafficDistributionGroups
    include ::Iterator(::AWS::Connect::ListTrafficDistributionGroupsResponse)

    @input : ::AWS::Connect::ListTrafficDistributionGroupsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListTrafficDistributionGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_traffic_distribution_groups(@input)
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

  class ListTrafficDistributionGroupUsers
    include ::Iterator(::AWS::Connect::ListTrafficDistributionGroupUsersResponse)

    @input : ::AWS::Connect::ListTrafficDistributionGroupUsersRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListTrafficDistributionGroupUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_traffic_distribution_group_users(@input)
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

  class ListUseCases
    include ::Iterator(::AWS::Connect::ListUseCasesResponse)

    @input : ::AWS::Connect::ListUseCasesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListUseCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_use_cases(@input)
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

  class ListUserHierarchyGroups
    include ::Iterator(::AWS::Connect::ListUserHierarchyGroupsResponse)

    @input : ::AWS::Connect::ListUserHierarchyGroupsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListUserHierarchyGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_hierarchy_groups(@input)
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

  class ListUserProficiencies
    include ::Iterator(::AWS::Connect::ListUserProficienciesResponse)

    @input : ::AWS::Connect::ListUserProficienciesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListUserProficienciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_user_proficiencies(@input)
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

  class ListUsers
    include ::Iterator(::AWS::Connect::ListUsersResponse)

    @input : ::AWS::Connect::ListUsersRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users(@input)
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

  class ListViews
    include ::Iterator(::AWS::Connect::ListViewsResponse)

    @input : ::AWS::Connect::ListViewsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_views(@input)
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

  class ListViewVersions
    include ::Iterator(::AWS::Connect::ListViewVersionsResponse)

    @input : ::AWS::Connect::ListViewVersionsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListViewVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_view_versions(@input)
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

  class ListWorkspacePages
    include ::Iterator(::AWS::Connect::ListWorkspacePagesResponse)

    @input : ::AWS::Connect::ListWorkspacePagesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListWorkspacePagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspace_pages(@input)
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

  class ListWorkspaces
    include ::Iterator(::AWS::Connect::ListWorkspacesResponse)

    @input : ::AWS::Connect::ListWorkspacesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::ListWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspaces(@input)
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

  class SearchAgentStatuses
    include ::Iterator(::AWS::Connect::SearchAgentStatusesResponse)

    @input : ::AWS::Connect::SearchAgentStatusesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchAgentStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_agent_statuses(@input)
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

  class SearchAnalyticsDashboards
    include ::Iterator(::AWS::Connect::SearchAnalyticsDashboardsResponse)

    @input : ::AWS::Connect::SearchAnalyticsDashboardsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchAnalyticsDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_analytics_dashboards(@input)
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

  class SearchAnalyticsWidgets
    include ::Iterator(::AWS::Connect::SearchAnalyticsWidgetsResponse)

    @input : ::AWS::Connect::SearchAnalyticsWidgetsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchAnalyticsWidgetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_analytics_widgets(@input)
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

  class SearchAvailablePhoneNumbers
    include ::Iterator(::AWS::Connect::SearchAvailablePhoneNumbersResponse)

    @input : ::AWS::Connect::SearchAvailablePhoneNumbersRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchAvailablePhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_available_phone_numbers(@input)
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

  class SearchContactFlowModules
    include ::Iterator(::AWS::Connect::SearchContactFlowModulesResponse)

    @input : ::AWS::Connect::SearchContactFlowModulesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchContactFlowModulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_contact_flow_modules(@input)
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

  class SearchContactFlows
    include ::Iterator(::AWS::Connect::SearchContactFlowsResponse)

    @input : ::AWS::Connect::SearchContactFlowsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchContactFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_contact_flows(@input)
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

  class SearchContacts
    include ::Iterator(::AWS::Connect::SearchContactsResponse)

    @input : ::AWS::Connect::SearchContactsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchContactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_contacts(@input)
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

  class SearchDataTables
    include ::Iterator(::AWS::Connect::SearchDataTablesResponse)

    @input : ::AWS::Connect::SearchDataTablesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchDataTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_data_tables(@input)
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

  class SearchHoursOfOperationOverrides
    include ::Iterator(::AWS::Connect::SearchHoursOfOperationOverridesResponse)

    @input : ::AWS::Connect::SearchHoursOfOperationOverridesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchHoursOfOperationOverridesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_hours_of_operation_overrides(@input)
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

  class SearchHoursOfOperations
    include ::Iterator(::AWS::Connect::SearchHoursOfOperationsResponse)

    @input : ::AWS::Connect::SearchHoursOfOperationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchHoursOfOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_hours_of_operations(@input)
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

  class SearchMetrics
    include ::Iterator(::AWS::Connect::SearchMetricsResponse)

    @input : ::AWS::Connect::SearchMetricsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_metrics(@input)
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

  class SearchPredefinedAttributes
    include ::Iterator(::AWS::Connect::SearchPredefinedAttributesResponse)

    @input : ::AWS::Connect::SearchPredefinedAttributesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchPredefinedAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_predefined_attributes(@input)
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

  class SearchPrompts
    include ::Iterator(::AWS::Connect::SearchPromptsResponse)

    @input : ::AWS::Connect::SearchPromptsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchPromptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_prompts(@input)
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

  class SearchQueues
    include ::Iterator(::AWS::Connect::SearchQueuesResponse)

    @input : ::AWS::Connect::SearchQueuesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_queues(@input)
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

  class SearchQuickConnects
    include ::Iterator(::AWS::Connect::SearchQuickConnectsResponse)

    @input : ::AWS::Connect::SearchQuickConnectsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchQuickConnectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_quick_connects(@input)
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

  class SearchResourceTags
    include ::Iterator(::AWS::Connect::SearchResourceTagsResponse)

    @input : ::AWS::Connect::SearchResourceTagsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchResourceTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_resource_tags(@input)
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

  class SearchRoutingProfiles
    include ::Iterator(::AWS::Connect::SearchRoutingProfilesResponse)

    @input : ::AWS::Connect::SearchRoutingProfilesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchRoutingProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_routing_profiles(@input)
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

  class SearchRules
    include ::Iterator(::AWS::Connect::SearchRulesResponse)

    @input : ::AWS::Connect::SearchRulesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_rules(@input)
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

  class SearchSecurityProfiles
    include ::Iterator(::AWS::Connect::SearchSecurityProfilesResponse)

    @input : ::AWS::Connect::SearchSecurityProfilesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchSecurityProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_security_profiles(@input)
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

  class SearchTestCases
    include ::Iterator(::AWS::Connect::SearchTestCasesResponse)

    @input : ::AWS::Connect::SearchTestCasesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchTestCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_test_cases(@input)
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

  class SearchUserHierarchyGroups
    include ::Iterator(::AWS::Connect::SearchUserHierarchyGroupsResponse)

    @input : ::AWS::Connect::SearchUserHierarchyGroupsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchUserHierarchyGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_user_hierarchy_groups(@input)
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

  class SearchUsers
    include ::Iterator(::AWS::Connect::SearchUsersResponse)

    @input : ::AWS::Connect::SearchUsersRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_users(@input)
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

  class SearchViews
    include ::Iterator(::AWS::Connect::SearchViewsResponse)

    @input : ::AWS::Connect::SearchViewsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_views(@input)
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

  class SearchVocabularies
    include ::Iterator(::AWS::Connect::SearchVocabulariesResponse)

    @input : ::AWS::Connect::SearchVocabulariesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchVocabulariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_vocabularies(@input)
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

  class SearchWorkspaceAssociations
    include ::Iterator(::AWS::Connect::SearchWorkspaceAssociationsResponse)

    @input : ::AWS::Connect::SearchWorkspaceAssociationsRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchWorkspaceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_workspace_associations(@input)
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

  class SearchWorkspaces
    include ::Iterator(::AWS::Connect::SearchWorkspacesResponse)

    @input : ::AWS::Connect::SearchWorkspacesRequest

    def initialize(@client : ::AWS::Connect::Client, input : ::AWS::Connect::SearchWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_workspaces(@input)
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

class AWS::Connect::EvaluateDataTableValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::GetCurrentMetricDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::GetCurrentUserDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::GetMetricDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::GetMetricDataV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListAgentStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListAnalyticsDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListAnalyticsWidgetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListApprovedOriginsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListAttachedFilesConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListAuthenticationProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListChildHoursOfOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactEvaluationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactFlowAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactFlowModuleAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactFlowModulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactFlowModuleVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactFlowVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListContactReferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListDataTableAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListDataTablePrimaryValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListDataTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListDataTableValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListDefaultVocabulariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListEntitySecurityProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListEvaluationFormAIVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListEvaluationFormsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListEvaluationFormVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListExtractionDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListFlowAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListHoursOfOperationOverridesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListHoursOfOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListInstanceAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListInstanceStorageConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListIntegrationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListLambdaFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListLexBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListPhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListPhoneNumbersV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListPredefinedAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListPromptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListQueueQuickConnectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListQuickConnectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListRealtimeContactAnalysisSegmentsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListReplicationFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListRoutingProfileManualAssignmentQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListRoutingProfileQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListRoutingProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListSecurityKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListSecurityProfileAIAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListSecurityProfileApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListSecurityProfileFlowModulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListSecurityProfilePermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListSecurityProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListTaskTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListTestCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListTrafficDistributionGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListTrafficDistributionGroupUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListUseCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListUserHierarchyGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListUserProficienciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListViewVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListWorkspacePagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::ListWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchAgentStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchAnalyticsDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchAnalyticsWidgetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchAvailablePhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchContactFlowModulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchContactFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchContactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchDataTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchHoursOfOperationOverridesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchHoursOfOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchPredefinedAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchPromptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchQuickConnectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchResourceTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchRoutingProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchSecurityProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchTestCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchUserHierarchyGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchVocabulariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchWorkspaceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Connect::SearchWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
