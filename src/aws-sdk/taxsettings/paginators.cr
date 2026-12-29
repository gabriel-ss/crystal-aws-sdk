module AWS::TaxSettings::Paginators
  class ListSupplementalTaxRegistrations
    include ::Iterator(::AWS::TaxSettings::ListSupplementalTaxRegistrationsResponse)

    @input : ::AWS::TaxSettings::ListSupplementalTaxRegistrationsRequest

    def initialize(@client : ::AWS::TaxSettings::Client, input : ::AWS::TaxSettings::ListSupplementalTaxRegistrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_supplemental_tax_registrations(@input)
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

  class ListTaxExemptions
    include ::Iterator(::AWS::TaxSettings::ListTaxExemptionsResponse)

    @input : ::AWS::TaxSettings::ListTaxExemptionsRequest

    def initialize(@client : ::AWS::TaxSettings::Client, input : ::AWS::TaxSettings::ListTaxExemptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tax_exemptions(@input)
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

  class ListTaxRegistrations
    include ::Iterator(::AWS::TaxSettings::ListTaxRegistrationsResponse)

    @input : ::AWS::TaxSettings::ListTaxRegistrationsRequest

    def initialize(@client : ::AWS::TaxSettings::Client, input : ::AWS::TaxSettings::ListTaxRegistrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tax_registrations(@input)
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

class AWS::TaxSettings::ListSupplementalTaxRegistrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TaxSettings::ListTaxExemptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::TaxSettings::ListTaxRegistrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
