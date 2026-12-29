module AWS::VoiceID::Paginators
  class ListFraudsterRegistrationJobs
    include ::Iterator(::AWS::VoiceID::ListFraudsterRegistrationJobsResponse)

    @input : ::AWS::VoiceID::ListFraudsterRegistrationJobsRequest

    def initialize(@client : ::AWS::VoiceID::Client, input : ::AWS::VoiceID::ListFraudsterRegistrationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fraudster_registration_jobs(@input)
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

  class ListFraudsters
    include ::Iterator(::AWS::VoiceID::ListFraudstersResponse)

    @input : ::AWS::VoiceID::ListFraudstersRequest

    def initialize(@client : ::AWS::VoiceID::Client, input : ::AWS::VoiceID::ListFraudstersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fraudsters(@input)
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

  class ListSpeakerEnrollmentJobs
    include ::Iterator(::AWS::VoiceID::ListSpeakerEnrollmentJobsResponse)

    @input : ::AWS::VoiceID::ListSpeakerEnrollmentJobsRequest

    def initialize(@client : ::AWS::VoiceID::Client, input : ::AWS::VoiceID::ListSpeakerEnrollmentJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_speaker_enrollment_jobs(@input)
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

  class ListSpeakers
    include ::Iterator(::AWS::VoiceID::ListSpeakersResponse)

    @input : ::AWS::VoiceID::ListSpeakersRequest

    def initialize(@client : ::AWS::VoiceID::Client, input : ::AWS::VoiceID::ListSpeakersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_speakers(@input)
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

  class ListWatchlists
    include ::Iterator(::AWS::VoiceID::ListWatchlistsResponse)

    @input : ::AWS::VoiceID::ListWatchlistsRequest

    def initialize(@client : ::AWS::VoiceID::Client, input : ::AWS::VoiceID::ListWatchlistsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_watchlists(@input)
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
    include ::Iterator(::AWS::VoiceID::ListDomainsResponse)

    @input : ::AWS::VoiceID::ListDomainsRequest

    def initialize(@client : ::AWS::VoiceID::Client, input : ::AWS::VoiceID::ListDomainsRequest)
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
end

class AWS::VoiceID::ListFraudsterRegistrationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VoiceID::ListFraudstersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VoiceID::ListSpeakerEnrollmentJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VoiceID::ListSpeakersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VoiceID::ListWatchlistsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::VoiceID::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
