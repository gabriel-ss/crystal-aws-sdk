module AWS::ACM::Paginators
  class ListAcmeAccounts
    include ::Iterator(::AWS::ACM::ListAcmeAccountsResponse)

    @input : ::AWS::ACM::ListAcmeAccountsRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListAcmeAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_acme_accounts(@input)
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

  class ListAcmeDomainValidations
    include ::Iterator(::AWS::ACM::ListAcmeDomainValidationsResponse)

    @input : ::AWS::ACM::ListAcmeDomainValidationsRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListAcmeDomainValidationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_acme_domain_validations(@input)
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

  class ListAcmeEndpoints
    include ::Iterator(::AWS::ACM::ListAcmeEndpointsResponse)

    @input : ::AWS::ACM::ListAcmeEndpointsRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListAcmeEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_acme_endpoints(@input)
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

  class ListAcmeExternalAccountBindings
    include ::Iterator(::AWS::ACM::ListAcmeExternalAccountBindingsResponse)

    @input : ::AWS::ACM::ListAcmeExternalAccountBindingsRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListAcmeExternalAccountBindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_acme_external_account_bindings(@input)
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

  class ListCertificateDomainValidations
    include ::Iterator(::AWS::ACM::ListCertificateDomainValidationsResponse)

    @input : ::AWS::ACM::ListCertificateDomainValidationsRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListCertificateDomainValidationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificate_domain_validations(@input)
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

  class ListCertificates
    include ::Iterator(::AWS::ACM::ListCertificatesResponse)

    @input : ::AWS::ACM::ListCertificatesRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificates(@input)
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

  class ListInventoryFindings
    include ::Iterator(::AWS::ACM::ListInventoryFindingsResponse)

    @input : ::AWS::ACM::ListInventoryFindingsRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListInventoryFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inventory_findings(@input)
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

  class ListInventoryRelatedResources
    include ::Iterator(::AWS::ACM::ListInventoryRelatedResourcesResponse)

    @input : ::AWS::ACM::ListInventoryRelatedResourcesRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListInventoryRelatedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inventory_related_resources(@input)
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

  class ListInventoryUsages
    include ::Iterator(::AWS::ACM::ListInventoryUsagesResponse)

    @input : ::AWS::ACM::ListInventoryUsagesRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::ListInventoryUsagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_inventory_usages(@input)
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

  class SearchCertificates
    include ::Iterator(::AWS::ACM::SearchCertificatesResponse)

    @input : ::AWS::ACM::SearchCertificatesRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::SearchCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_certificates(@input)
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

  class SearchInventory
    include ::Iterator(::AWS::ACM::SearchInventoryResponse)

    @input : ::AWS::ACM::SearchInventoryRequest

    def initialize(@client : ::AWS::ACM::Client, input : ::AWS::ACM::SearchInventoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_inventory(@input)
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

class AWS::ACM::ListAcmeAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListAcmeDomainValidationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListAcmeEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListAcmeExternalAccountBindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListCertificateDomainValidationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListInventoryFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListInventoryRelatedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::ListInventoryUsagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::SearchCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ACM::SearchInventoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
