module AWS::ObservabilityAdmin::Paginators
  class ListCentralizationRulesForOrganization
    include ::Iterator(::AWS::ObservabilityAdmin::ListCentralizationRulesForOrganizationResponse)

    @input : ::AWS::ObservabilityAdmin::ListCentralizationRulesForOrganizationRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListCentralizationRulesForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_centralization_rules_for_organization(@input)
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

  class ListConnectors
    include ::Iterator(::AWS::ObservabilityAdmin::ListConnectorsResponse)

    @input : ::AWS::ObservabilityAdmin::ListConnectorsRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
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

  class ListDatasetIntegrations
    include ::Iterator(::AWS::ObservabilityAdmin::ListDatasetIntegrationsResponse)

    @input : ::AWS::ObservabilityAdmin::ListDatasetIntegrationsRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListDatasetIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_integrations(@input)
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

  class ListResourceTelemetry
    include ::Iterator(::AWS::ObservabilityAdmin::ListResourceTelemetryResponse)

    @input : ::AWS::ObservabilityAdmin::ListResourceTelemetryRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListResourceTelemetryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_telemetry(@input)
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

  class ListResourceTelemetryForOrganization
    include ::Iterator(::AWS::ObservabilityAdmin::ListResourceTelemetryForOrganizationResponse)

    @input : ::AWS::ObservabilityAdmin::ListResourceTelemetryForOrganizationRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListResourceTelemetryForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_telemetry_for_organization(@input)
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

  class ListS3TableIntegrations
    include ::Iterator(::AWS::ObservabilityAdmin::ListS3TableIntegrationsResponse)

    @input : ::AWS::ObservabilityAdmin::ListS3TableIntegrationsRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListS3TableIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_s3_table_integrations(@input)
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

  class ListTelemetryRules
    include ::Iterator(::AWS::ObservabilityAdmin::ListTelemetryRulesResponse)

    @input : ::AWS::ObservabilityAdmin::ListTelemetryRulesRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListTelemetryRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_telemetry_rules(@input)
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

  class ListTelemetryRulesForOrganization
    include ::Iterator(::AWS::ObservabilityAdmin::ListTelemetryRulesForOrganizationResponse)

    @input : ::AWS::ObservabilityAdmin::ListTelemetryRulesForOrganizationRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListTelemetryRulesForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_telemetry_rules_for_organization(@input)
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

  class ListThirdPartyTelemetryEnrichments
    include ::Iterator(::AWS::ObservabilityAdmin::ListThirdPartyTelemetryEnrichmentsResponse)

    @input : ::AWS::ObservabilityAdmin::ListThirdPartyTelemetryEnrichmentsRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListThirdPartyTelemetryEnrichmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_third_party_telemetry_enrichments(@input)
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

  class ListTelemetryPipelines
    include ::Iterator(::AWS::ObservabilityAdmin::ListTelemetryPipelinesResponse)

    @input : ::AWS::ObservabilityAdmin::ListTelemetryPipelinesRequest

    def initialize(@client : ::AWS::ObservabilityAdmin::Client, input : ::AWS::ObservabilityAdmin::ListTelemetryPipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_telemetry_pipelines(@input)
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

class AWS::ObservabilityAdmin::ListCentralizationRulesForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListDatasetIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListResourceTelemetryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListResourceTelemetryForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListS3TableIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListTelemetryRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListTelemetryRulesForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListThirdPartyTelemetryEnrichmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ObservabilityAdmin::ListTelemetryPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
