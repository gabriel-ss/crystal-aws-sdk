module AWS::Artifact::Paginators
  class ListComplianceInquiries
    include ::Iterator(::AWS::Artifact::ListComplianceInquiriesResponse)

    @input : ::AWS::Artifact::ListComplianceInquiriesRequest

    def initialize(@client : ::AWS::Artifact::Client, input : ::AWS::Artifact::ListComplianceInquiriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compliance_inquiries(@input)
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

  class ListComplianceInquiryQueries
    include ::Iterator(::AWS::Artifact::ListComplianceInquiryQueriesResponse)

    @input : ::AWS::Artifact::ListComplianceInquiryQueriesRequest

    def initialize(@client : ::AWS::Artifact::Client, input : ::AWS::Artifact::ListComplianceInquiryQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compliance_inquiry_queries(@input)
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

  class ListCustomerAgreements
    include ::Iterator(::AWS::Artifact::ListCustomerAgreementsResponse)

    @input : ::AWS::Artifact::ListCustomerAgreementsRequest

    def initialize(@client : ::AWS::Artifact::Client, input : ::AWS::Artifact::ListCustomerAgreementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_customer_agreements(@input)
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

  class ListReports
    include ::Iterator(::AWS::Artifact::ListReportsResponse)

    @input : ::AWS::Artifact::ListReportsRequest

    def initialize(@client : ::AWS::Artifact::Client, input : ::AWS::Artifact::ListReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reports(@input)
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

  class ListReportVersions
    include ::Iterator(::AWS::Artifact::ListReportVersionsResponse)

    @input : ::AWS::Artifact::ListReportVersionsRequest

    def initialize(@client : ::AWS::Artifact::Client, input : ::AWS::Artifact::ListReportVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_report_versions(@input)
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

class AWS::Artifact::ListComplianceInquiriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Artifact::ListComplianceInquiryQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Artifact::ListCustomerAgreementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Artifact::ListReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Artifact::ListReportVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
