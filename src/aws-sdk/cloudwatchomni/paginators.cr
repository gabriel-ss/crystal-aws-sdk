module AWS::CloudWatchOmni::Paginators
  class GetContextGraph
    include ::Iterator(::AWS::CloudWatchOmni::GetContextGraphResponse)

    @input : ::AWS::CloudWatchOmni::GetContextGraphRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::GetContextGraphRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_context_graph(@input)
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

  class GetTelemetryQueryResults
    include ::Iterator(::AWS::CloudWatchOmni::GetTelemetryQueryResultsResponse)

    @input : ::AWS::CloudWatchOmni::GetTelemetryQueryResultsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::GetTelemetryQueryResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_telemetry_query_results(@input)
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

  class ListAccessGrants
    include ::Iterator(::AWS::CloudWatchOmni::ListAccessGrantsResponse)

    @input : ::AWS::CloudWatchOmni::ListAccessGrantsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListAccessGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_grants(@input)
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

  class ListAccessProfiles
    include ::Iterator(::AWS::CloudWatchOmni::ListAccessProfilesResponse)

    @input : ::AWS::CloudWatchOmni::ListAccessProfilesRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListAccessProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_profiles(@input)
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

  class ListAlerts
    include ::Iterator(::AWS::CloudWatchOmni::ListAlertsResponse)

    @input : ::AWS::CloudWatchOmni::ListAlertsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListAlertsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_alerts(@input)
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

  class ListAnomalies
    include ::Iterator(::AWS::CloudWatchOmni::ListAnomaliesResponse)

    @input : ::AWS::CloudWatchOmni::ListAnomaliesRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListAnomaliesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_anomalies(@input)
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

  class ListDomainAccessGrantsForOrganization
    include ::Iterator(::AWS::CloudWatchOmni::ListDomainAccessGrantsForOrganizationResponse)

    @input : ::AWS::CloudWatchOmni::ListDomainAccessGrantsForOrganizationRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListDomainAccessGrantsForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_access_grants_for_organization(@input)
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

  class ListDomains
    include ::Iterator(::AWS::CloudWatchOmni::ListDomainsResponse)

    @input : ::AWS::CloudWatchOmni::ListDomainsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains(@input)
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

  class ListIntegrations
    include ::Iterator(::AWS::CloudWatchOmni::ListIntegrationsResponse)

    @input : ::AWS::CloudWatchOmni::ListIntegrationsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_integrations(@input)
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

  class ListLookups
    include ::Iterator(::AWS::CloudWatchOmni::ListLookupsResponse)

    @input : ::AWS::CloudWatchOmni::ListLookupsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListLookupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lookups(@input)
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

  class ListObservations
    include ::Iterator(::AWS::CloudWatchOmni::ListObservationsResponse)

    @input : ::AWS::CloudWatchOmni::ListObservationsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListObservationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_observations(@input)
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

  class ListOmniDashboards
    include ::Iterator(::AWS::CloudWatchOmni::ListOmniDashboardsResponse)

    @input : ::AWS::CloudWatchOmni::ListOmniDashboardsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListOmniDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_omni_dashboards(@input)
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

  class ListOmniSlos
    include ::Iterator(::AWS::CloudWatchOmni::ListOmniSlosResponse)

    @input : ::AWS::CloudWatchOmni::ListOmniSlosRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListOmniSlosRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_omni_slos(@input)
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

  class ListSpaces
    include ::Iterator(::AWS::CloudWatchOmni::ListSpacesResponse)

    @input : ::AWS::CloudWatchOmni::ListSpacesRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListSpacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_spaces(@input)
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

  class ListSpacesForOrganization
    include ::Iterator(::AWS::CloudWatchOmni::ListSpacesForOrganizationResponse)

    @input : ::AWS::CloudWatchOmni::ListSpacesForOrganizationRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListSpacesForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_spaces_for_organization(@input)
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

  class ListTelemetryFields
    include ::Iterator(::AWS::CloudWatchOmni::ListTelemetryFieldsResponse)

    @input : ::AWS::CloudWatchOmni::ListTelemetryFieldsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListTelemetryFieldsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_telemetry_fields(@input)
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

  class ListTelemetryQuerySessions
    include ::Iterator(::AWS::CloudWatchOmni::ListTelemetryQuerySessionsResponse)

    @input : ::AWS::CloudWatchOmni::ListTelemetryQuerySessionsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListTelemetryQuerySessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_telemetry_query_sessions(@input)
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
    include ::Iterator(::AWS::CloudWatchOmni::ListViewsResponse)

    @input : ::AWS::CloudWatchOmni::ListViewsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListViewsRequest)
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

  class SearchPrincipals
    include ::Iterator(::AWS::CloudWatchOmni::SearchPrincipalsResponse)

    @input : ::AWS::CloudWatchOmni::SearchPrincipalsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::SearchPrincipalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_principals(@input)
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

  class ListExperiments
    include ::Iterator(::AWS::CloudWatchOmni::ListExperimentsResponse)

    @input : ::AWS::CloudWatchOmni::ListExperimentsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListExperimentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiments(@input)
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

  class ListExperimentRuns
    include ::Iterator(::AWS::CloudWatchOmni::ListExperimentRunsResponse)

    @input : ::AWS::CloudWatchOmni::ListExperimentRunsRequest

    def initialize(@client : ::AWS::CloudWatchOmni::Client, input : ::AWS::CloudWatchOmni::ListExperimentRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiment_runs(@input)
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

class AWS::CloudWatchOmni::GetContextGraphRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::GetTelemetryQueryResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListAccessGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListAccessProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListAlertsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListAnomaliesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListDomainAccessGrantsForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListLookupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListObservationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListOmniDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListOmniSlosRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListSpacesForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListTelemetryFieldsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListTelemetryQuerySessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::SearchPrincipalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListExperimentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudWatchOmni::ListExperimentRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
