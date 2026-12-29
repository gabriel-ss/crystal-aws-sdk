module AWS::Route53Profiles::Paginators
  class ListProfileAssociations
    include ::Iterator(::AWS::Route53Profiles::ListProfileAssociationsResponse)

    @input : ::AWS::Route53Profiles::ListProfileAssociationsRequest

    def initialize(@client : ::AWS::Route53Profiles::Client, input : ::AWS::Route53Profiles::ListProfileAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profile_associations(@input)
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

  class ListProfileResourceAssociations
    include ::Iterator(::AWS::Route53Profiles::ListProfileResourceAssociationsResponse)

    @input : ::AWS::Route53Profiles::ListProfileResourceAssociationsRequest

    def initialize(@client : ::AWS::Route53Profiles::Client, input : ::AWS::Route53Profiles::ListProfileResourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profile_resource_associations(@input)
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
    include ::Iterator(::AWS::Route53Profiles::ListProfilesResponse)

    @input : ::AWS::Route53Profiles::ListProfilesRequest

    def initialize(@client : ::AWS::Route53Profiles::Client, input : ::AWS::Route53Profiles::ListProfilesRequest)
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
end

class AWS::Route53Profiles::ListProfileAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Profiles::ListProfileResourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Profiles::ListProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
