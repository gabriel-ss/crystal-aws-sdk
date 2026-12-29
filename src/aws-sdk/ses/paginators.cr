module AWS::SES::Paginators
  class ListCustomVerificationEmailTemplates
    include ::Iterator(::AWS::SES::ListCustomVerificationEmailTemplatesResponse)

    @input : ::AWS::SES::ListCustomVerificationEmailTemplatesRequest

    def initialize(@client : ::AWS::SES::Client, input : ::AWS::SES::ListCustomVerificationEmailTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_verification_email_templates(@input)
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

  class ListIdentities
    include ::Iterator(::AWS::SES::ListIdentitiesResponse)

    @input : ::AWS::SES::ListIdentitiesRequest

    def initialize(@client : ::AWS::SES::Client, input : ::AWS::SES::ListIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_identities(@input)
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

class AWS::SES::ListCustomVerificationEmailTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SES::ListIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
