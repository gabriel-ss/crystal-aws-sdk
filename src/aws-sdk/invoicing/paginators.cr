module AWS::Invoicing::Paginators
  class ListInvoiceSummaries
    include ::Iterator(::AWS::Invoicing::ListInvoiceSummariesResponse)

    @input : ::AWS::Invoicing::ListInvoiceSummariesRequest

    def initialize(@client : ::AWS::Invoicing::Client, input : ::AWS::Invoicing::ListInvoiceSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invoice_summaries(@input)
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

  class ListInvoiceUnits
    include ::Iterator(::AWS::Invoicing::ListInvoiceUnitsResponse)

    @input : ::AWS::Invoicing::ListInvoiceUnitsRequest

    def initialize(@client : ::AWS::Invoicing::Client, input : ::AWS::Invoicing::ListInvoiceUnitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invoice_units(@input)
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

  class ListProcurementPortalPreferences
    include ::Iterator(::AWS::Invoicing::ListProcurementPortalPreferencesResponse)

    @input : ::AWS::Invoicing::ListProcurementPortalPreferencesRequest

    def initialize(@client : ::AWS::Invoicing::Client, input : ::AWS::Invoicing::ListProcurementPortalPreferencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_procurement_portal_preferences(@input)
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

  class ListProcurementPortals
    include ::Iterator(::AWS::Invoicing::ListProcurementPortalsResponse)

    @input : ::AWS::Invoicing::ListProcurementPortalsRequest

    def initialize(@client : ::AWS::Invoicing::Client, input : ::AWS::Invoicing::ListProcurementPortalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_procurement_portals(@input)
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

  class ListProcurementPortalSuppliers
    include ::Iterator(::AWS::Invoicing::ListProcurementPortalSuppliersResponse)

    @input : ::AWS::Invoicing::ListProcurementPortalSuppliersRequest

    def initialize(@client : ::AWS::Invoicing::Client, input : ::AWS::Invoicing::ListProcurementPortalSuppliersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_procurement_portal_suppliers(@input)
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

class AWS::Invoicing::ListInvoiceSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Invoicing::ListInvoiceUnitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Invoicing::ListProcurementPortalPreferencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Invoicing::ListProcurementPortalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Invoicing::ListProcurementPortalSuppliersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
