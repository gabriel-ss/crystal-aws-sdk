module AWS::EndUserMessaging::Paginators
  class ListAgreements
    include ::Iterator(::AWS::EndUserMessaging::ListAgreementsResponse)

    @input : ::AWS::EndUserMessaging::ListAgreementsRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListAgreementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreements(@input)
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

  class ListJobs
    include ::Iterator(::AWS::EndUserMessaging::ListJobsResponse)

    @input : ::AWS::EndUserMessaging::ListJobsRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListAgreementAcceptances
    include ::Iterator(::AWS::EndUserMessaging::ListAgreementAcceptancesResponse)

    @input : ::AWS::EndUserMessaging::ListAgreementAcceptancesRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListAgreementAcceptancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_acceptances(@input)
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

  class ListBrandProfiles
    include ::Iterator(::AWS::EndUserMessaging::ListBrandProfilesResponse)

    @input : ::AWS::EndUserMessaging::ListBrandProfilesRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListBrandProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_brand_profiles(@input)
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

  class ListBrandProfileAttributes
    include ::Iterator(::AWS::EndUserMessaging::ListBrandProfileAttributesResponse)

    @input : ::AWS::EndUserMessaging::ListBrandProfileAttributesRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListBrandProfileAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_brand_profile_attributes(@input)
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

  class ListRegistrationsFromBrandProfile
    include ::Iterator(::AWS::EndUserMessaging::ListRegistrationsFromBrandProfileResponse)

    @input : ::AWS::EndUserMessaging::ListRegistrationsFromBrandProfileRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListRegistrationsFromBrandProfileRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registrations_from_brand_profile(@input)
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

  class ListNotifyCodeConfigurations
    include ::Iterator(::AWS::EndUserMessaging::ListNotifyCodeConfigurationsResponse)

    @input : ::AWS::EndUserMessaging::ListNotifyCodeConfigurationsRequest

    def initialize(@client : ::AWS::EndUserMessaging::Client, input : ::AWS::EndUserMessaging::ListNotifyCodeConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notify_code_configurations(@input)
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

class AWS::EndUserMessaging::ListAgreementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EndUserMessaging::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EndUserMessaging::ListAgreementAcceptancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EndUserMessaging::ListBrandProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EndUserMessaging::ListBrandProfileAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EndUserMessaging::ListRegistrationsFromBrandProfileRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EndUserMessaging::ListNotifyCodeConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
