module AWS::RolesAnywhere::Paginators
  class ListCrls
    include ::Iterator(::AWS::RolesAnywhere::ListCrlsResponse)

    @input : ::AWS::RolesAnywhere::ListRequest

    def initialize(@client : ::AWS::RolesAnywhere::Client, input : ::AWS::RolesAnywhere::ListRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_crls(@input)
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

  class ListProfiles
    include ::Iterator(::AWS::RolesAnywhere::ListProfilesResponse)

    @input : ::AWS::RolesAnywhere::ListRequest

    def initialize(@client : ::AWS::RolesAnywhere::Client, input : ::AWS::RolesAnywhere::ListRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profiles(@input)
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

  class ListSubjects
    include ::Iterator(::AWS::RolesAnywhere::ListSubjectsResponse)

    @input : ::AWS::RolesAnywhere::ListRequest

    def initialize(@client : ::AWS::RolesAnywhere::Client, input : ::AWS::RolesAnywhere::ListRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subjects(@input)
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

  class ListTrustAnchors
    include ::Iterator(::AWS::RolesAnywhere::ListTrustAnchorsResponse)

    @input : ::AWS::RolesAnywhere::ListRequest

    def initialize(@client : ::AWS::RolesAnywhere::Client, input : ::AWS::RolesAnywhere::ListRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trust_anchors(@input)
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

class AWS::RolesAnywhere::ListRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
