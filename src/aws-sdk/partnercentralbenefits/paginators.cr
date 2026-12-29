module AWS::PartnerCentralBenefits::Paginators
  class ListBenefitAllocations
    include ::Iterator(::AWS::PartnerCentralBenefits::ListBenefitAllocationsResponse)

    @input : ::AWS::PartnerCentralBenefits::ListBenefitAllocationsRequest

    def initialize(@client : ::AWS::PartnerCentralBenefits::Client, input : ::AWS::PartnerCentralBenefits::ListBenefitAllocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_benefit_allocations(@input)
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

  class ListBenefitApplications
    include ::Iterator(::AWS::PartnerCentralBenefits::ListBenefitApplicationsResponse)

    @input : ::AWS::PartnerCentralBenefits::ListBenefitApplicationsRequest

    def initialize(@client : ::AWS::PartnerCentralBenefits::Client, input : ::AWS::PartnerCentralBenefits::ListBenefitApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_benefit_applications(@input)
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

  class ListBenefits
    include ::Iterator(::AWS::PartnerCentralBenefits::ListBenefitsResponse)

    @input : ::AWS::PartnerCentralBenefits::ListBenefitsRequest

    def initialize(@client : ::AWS::PartnerCentralBenefits::Client, input : ::AWS::PartnerCentralBenefits::ListBenefitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_benefits(@input)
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

class AWS::PartnerCentralBenefits::ListBenefitAllocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralBenefits::ListBenefitApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralBenefits::ListBenefitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
