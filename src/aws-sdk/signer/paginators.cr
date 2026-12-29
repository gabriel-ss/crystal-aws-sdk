module AWS::Signer::Paginators
  class ListSigningJobs
    include ::Iterator(::AWS::Signer::ListSigningJobsResponse)

    @input : ::AWS::Signer::ListSigningJobsRequest

    def initialize(@client : ::AWS::Signer::Client, input : ::AWS::Signer::ListSigningJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signing_jobs(@input)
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

  class ListSigningPlatforms
    include ::Iterator(::AWS::Signer::ListSigningPlatformsResponse)

    @input : ::AWS::Signer::ListSigningPlatformsRequest

    def initialize(@client : ::AWS::Signer::Client, input : ::AWS::Signer::ListSigningPlatformsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signing_platforms(@input)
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

  class ListSigningProfiles
    include ::Iterator(::AWS::Signer::ListSigningProfilesResponse)

    @input : ::AWS::Signer::ListSigningProfilesRequest

    def initialize(@client : ::AWS::Signer::Client, input : ::AWS::Signer::ListSigningProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_signing_profiles(@input)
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

class AWS::Signer::ListSigningJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Signer::ListSigningPlatformsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Signer::ListSigningProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
