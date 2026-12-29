module AWS::ConnectCases::Paginators
  class GetCase
    include ::Iterator(::AWS::ConnectCases::GetCaseResponse)

    @input : ::AWS::ConnectCases::GetCaseRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::GetCaseRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_case(@input)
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

  class GetCaseAuditEvents
    include ::Iterator(::AWS::ConnectCases::GetCaseAuditEventsResponse)

    @input : ::AWS::ConnectCases::GetCaseAuditEventsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::GetCaseAuditEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_case_audit_events(@input)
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

  class ListCasesForContact
    include ::Iterator(::AWS::ConnectCases::ListCasesForContactResponse)

    @input : ::AWS::ConnectCases::ListCasesForContactRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListCasesForContactRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cases_for_contact(@input)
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

  class SearchCases
    include ::Iterator(::AWS::ConnectCases::SearchCasesResponse)

    @input : ::AWS::ConnectCases::SearchCasesRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::SearchCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_cases(@input)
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

  class SearchRelatedItems
    include ::Iterator(::AWS::ConnectCases::SearchRelatedItemsResponse)

    @input : ::AWS::ConnectCases::SearchRelatedItemsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::SearchRelatedItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_related_items(@input)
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

  class ListCaseRules
    include ::Iterator(::AWS::ConnectCases::ListCaseRulesResponse)

    @input : ::AWS::ConnectCases::ListCaseRulesRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListCaseRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_case_rules(@input)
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
    include ::Iterator(::AWS::ConnectCases::ListDomainsResponse)

    @input : ::AWS::ConnectCases::ListDomainsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListDomainsRequest)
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

  class SearchAllRelatedItems
    include ::Iterator(::AWS::ConnectCases::SearchAllRelatedItemsResponse)

    @input : ::AWS::ConnectCases::SearchAllRelatedItemsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::SearchAllRelatedItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_all_related_items(@input)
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

  class ListFields
    include ::Iterator(::AWS::ConnectCases::ListFieldsResponse)

    @input : ::AWS::ConnectCases::ListFieldsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListFieldsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fields(@input)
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

  class ListFieldOptions
    include ::Iterator(::AWS::ConnectCases::ListFieldOptionsResponse)

    @input : ::AWS::ConnectCases::ListFieldOptionsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListFieldOptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_field_options(@input)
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

  class ListLayouts
    include ::Iterator(::AWS::ConnectCases::ListLayoutsResponse)

    @input : ::AWS::ConnectCases::ListLayoutsRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListLayoutsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_layouts(@input)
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

  class ListTemplates
    include ::Iterator(::AWS::ConnectCases::ListTemplatesResponse)

    @input : ::AWS::ConnectCases::ListTemplatesRequest

    def initialize(@client : ::AWS::ConnectCases::Client, input : ::AWS::ConnectCases::ListTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_templates(@input)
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

class AWS::ConnectCases::GetCaseRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::GetCaseAuditEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListCasesForContactRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::SearchCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::SearchRelatedItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListCaseRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::SearchAllRelatedItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListFieldsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListFieldOptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListLayoutsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCases::ListTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
