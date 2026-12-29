module AWS::CleanRooms::Paginators
  class ListAnalysisTemplates
    include ::Iterator(::AWS::CleanRooms::ListAnalysisTemplatesResponse)

    @input : ::AWS::CleanRooms::ListAnalysisTemplatesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListAnalysisTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analysis_templates(@input)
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

  class ListCollaborations
    include ::Iterator(::AWS::CleanRooms::ListCollaborationsResponse)

    @input : ::AWS::CleanRooms::ListCollaborationsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaborations(@input)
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

  class ListCollaborationAnalysisTemplates
    include ::Iterator(::AWS::CleanRooms::ListCollaborationAnalysisTemplatesResponse)

    @input : ::AWS::CleanRooms::ListCollaborationAnalysisTemplatesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationAnalysisTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_analysis_templates(@input)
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

  class ListCollaborationChangeRequests
    include ::Iterator(::AWS::CleanRooms::ListCollaborationChangeRequestsResponse)

    @input : ::AWS::CleanRooms::ListCollaborationChangeRequestsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationChangeRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_change_requests(@input)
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

  class ListCollaborationConfiguredAudienceModelAssociations
    include ::Iterator(::AWS::CleanRooms::ListCollaborationConfiguredAudienceModelAssociationsResponse)

    @input : ::AWS::CleanRooms::ListCollaborationConfiguredAudienceModelAssociationsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationConfiguredAudienceModelAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_configured_audience_model_associations(@input)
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

  class ListCollaborationIdNamespaceAssociations
    include ::Iterator(::AWS::CleanRooms::ListCollaborationIdNamespaceAssociationsResponse)

    @input : ::AWS::CleanRooms::ListCollaborationIdNamespaceAssociationsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationIdNamespaceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_id_namespace_associations(@input)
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

  class ListCollaborationPrivacyBudgets
    include ::Iterator(::AWS::CleanRooms::ListCollaborationPrivacyBudgetsResponse)

    @input : ::AWS::CleanRooms::ListCollaborationPrivacyBudgetsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationPrivacyBudgetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_privacy_budgets(@input)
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

  class ListCollaborationPrivacyBudgetTemplates
    include ::Iterator(::AWS::CleanRooms::ListCollaborationPrivacyBudgetTemplatesResponse)

    @input : ::AWS::CleanRooms::ListCollaborationPrivacyBudgetTemplatesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListCollaborationPrivacyBudgetTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collaboration_privacy_budget_templates(@input)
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

  class ListMembers
    include ::Iterator(::AWS::CleanRooms::ListMembersResponse)

    @input : ::AWS::CleanRooms::ListMembersRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_members(@input)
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

  class ListSchemas
    include ::Iterator(::AWS::CleanRooms::ListSchemasResponse)

    @input : ::AWS::CleanRooms::ListSchemasRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schemas(@input)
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

  class ListConfiguredAudienceModelAssociations
    include ::Iterator(::AWS::CleanRooms::ListConfiguredAudienceModelAssociationsResponse)

    @input : ::AWS::CleanRooms::ListConfiguredAudienceModelAssociationsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListConfiguredAudienceModelAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configured_audience_model_associations(@input)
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

  class ListConfiguredTableAssociations
    include ::Iterator(::AWS::CleanRooms::ListConfiguredTableAssociationsResponse)

    @input : ::AWS::CleanRooms::ListConfiguredTableAssociationsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListConfiguredTableAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configured_table_associations(@input)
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

  class ListConfiguredTables
    include ::Iterator(::AWS::CleanRooms::ListConfiguredTablesResponse)

    @input : ::AWS::CleanRooms::ListConfiguredTablesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListConfiguredTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configured_tables(@input)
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

  class ListIdMappingTables
    include ::Iterator(::AWS::CleanRooms::ListIdMappingTablesResponse)

    @input : ::AWS::CleanRooms::ListIdMappingTablesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListIdMappingTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_id_mapping_tables(@input)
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

  class ListIdNamespaceAssociations
    include ::Iterator(::AWS::CleanRooms::ListIdNamespaceAssociationsResponse)

    @input : ::AWS::CleanRooms::ListIdNamespaceAssociationsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListIdNamespaceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_id_namespace_associations(@input)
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

  class ListIntermediateTables
    include ::Iterator(::AWS::CleanRooms::ListIntermediateTablesResponse)

    @input : ::AWS::CleanRooms::ListIntermediateTablesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListIntermediateTablesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_intermediate_tables(@input)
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

  class ListIntermediateTableVersions
    include ::Iterator(::AWS::CleanRooms::ListIntermediateTableVersionsResponse)

    @input : ::AWS::CleanRooms::ListIntermediateTableVersionsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListIntermediateTableVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_intermediate_table_versions(@input)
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

  class ListMemberships
    include ::Iterator(::AWS::CleanRooms::ListMembershipsResponse)

    @input : ::AWS::CleanRooms::ListMembershipsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memberships(@input)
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

  class ListAnalysisLogExports
    include ::Iterator(::AWS::CleanRooms::ListAnalysisLogExportsResponse)

    @input : ::AWS::CleanRooms::ListAnalysisLogExportsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListAnalysisLogExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analysis_log_exports(@input)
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

  class ListPrivacyBudgets
    include ::Iterator(::AWS::CleanRooms::ListPrivacyBudgetsResponse)

    @input : ::AWS::CleanRooms::ListPrivacyBudgetsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListPrivacyBudgetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_privacy_budgets(@input)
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

  class ListProtectedJobs
    include ::Iterator(::AWS::CleanRooms::ListProtectedJobsResponse)

    @input : ::AWS::CleanRooms::ListProtectedJobsRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListProtectedJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protected_jobs(@input)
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

  class ListProtectedQueries
    include ::Iterator(::AWS::CleanRooms::ListProtectedQueriesResponse)

    @input : ::AWS::CleanRooms::ListProtectedQueriesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListProtectedQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protected_queries(@input)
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

  class ListPrivacyBudgetTemplates
    include ::Iterator(::AWS::CleanRooms::ListPrivacyBudgetTemplatesResponse)

    @input : ::AWS::CleanRooms::ListPrivacyBudgetTemplatesRequest

    def initialize(@client : ::AWS::CleanRooms::Client, input : ::AWS::CleanRooms::ListPrivacyBudgetTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_privacy_budget_templates(@input)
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

class AWS::CleanRooms::ListAnalysisTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationAnalysisTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationChangeRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationConfiguredAudienceModelAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationIdNamespaceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationPrivacyBudgetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListCollaborationPrivacyBudgetTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListConfiguredAudienceModelAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListConfiguredTableAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListConfiguredTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListIdMappingTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListIdNamespaceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListIntermediateTablesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListIntermediateTableVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListAnalysisLogExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListPrivacyBudgetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListProtectedJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListProtectedQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CleanRooms::ListPrivacyBudgetTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
