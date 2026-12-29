module AWS::AppIntegrations::Paginators
  class ListApplicationAssociations
    include ::Iterator(::AWS::AppIntegrations::ListApplicationAssociationsResponse)

    @input : ::AWS::AppIntegrations::ListApplicationAssociationsRequest

    def initialize(@client : ::AWS::AppIntegrations::Client, input : ::AWS::AppIntegrations::ListApplicationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_associations(@input)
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

  class ListApplications
    include ::Iterator(::AWS::AppIntegrations::ListApplicationsResponse)

    @input : ::AWS::AppIntegrations::ListApplicationsRequest

    def initialize(@client : ::AWS::AppIntegrations::Client, input : ::AWS::AppIntegrations::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListDataIntegrationAssociations
    include ::Iterator(::AWS::AppIntegrations::ListDataIntegrationAssociationsResponse)

    @input : ::AWS::AppIntegrations::ListDataIntegrationAssociationsRequest

    def initialize(@client : ::AWS::AppIntegrations::Client, input : ::AWS::AppIntegrations::ListDataIntegrationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_integration_associations(@input)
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

  class ListDataIntegrations
    include ::Iterator(::AWS::AppIntegrations::ListDataIntegrationsResponse)

    @input : ::AWS::AppIntegrations::ListDataIntegrationsRequest

    def initialize(@client : ::AWS::AppIntegrations::Client, input : ::AWS::AppIntegrations::ListDataIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_integrations(@input)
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

  class ListEventIntegrationAssociations
    include ::Iterator(::AWS::AppIntegrations::ListEventIntegrationAssociationsResponse)

    @input : ::AWS::AppIntegrations::ListEventIntegrationAssociationsRequest

    def initialize(@client : ::AWS::AppIntegrations::Client, input : ::AWS::AppIntegrations::ListEventIntegrationAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_integration_associations(@input)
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

  class ListEventIntegrations
    include ::Iterator(::AWS::AppIntegrations::ListEventIntegrationsResponse)

    @input : ::AWS::AppIntegrations::ListEventIntegrationsRequest

    def initialize(@client : ::AWS::AppIntegrations::Client, input : ::AWS::AppIntegrations::ListEventIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_integrations(@input)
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

class AWS::AppIntegrations::ListApplicationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppIntegrations::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppIntegrations::ListDataIntegrationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppIntegrations::ListDataIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppIntegrations::ListEventIntegrationAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppIntegrations::ListEventIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
