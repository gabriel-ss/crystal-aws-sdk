module AWS::SSMContacts::Paginators
  class ListContactChannels
    include ::Iterator(::AWS::SSMContacts::ListContactChannelsResponse)

    @input : ::AWS::SSMContacts::ListContactChannelsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListContactChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_channels(@input)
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

  class ListContacts
    include ::Iterator(::AWS::SSMContacts::ListContactsResponse)

    @input : ::AWS::SSMContacts::ListContactsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListContactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contacts(@input)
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

  class ListEngagements
    include ::Iterator(::AWS::SSMContacts::ListEngagementsResponse)

    @input : ::AWS::SSMContacts::ListEngagementsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListEngagementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_engagements(@input)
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

  class ListPageReceipts
    include ::Iterator(::AWS::SSMContacts::ListPageReceiptsResponse)

    @input : ::AWS::SSMContacts::ListPageReceiptsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListPageReceiptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_page_receipts(@input)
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

  class ListPageResolutions
    include ::Iterator(::AWS::SSMContacts::ListPageResolutionsResponse)

    @input : ::AWS::SSMContacts::ListPageResolutionsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListPageResolutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_page_resolutions(@input)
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

  class ListPagesByContact
    include ::Iterator(::AWS::SSMContacts::ListPagesByContactResponse)

    @input : ::AWS::SSMContacts::ListPagesByContactRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListPagesByContactRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pages_by_contact(@input)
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

  class ListPagesByEngagement
    include ::Iterator(::AWS::SSMContacts::ListPagesByEngagementResponse)

    @input : ::AWS::SSMContacts::ListPagesByEngagementRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListPagesByEngagementRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pages_by_engagement(@input)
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

  class ListPreviewRotationShifts
    include ::Iterator(::AWS::SSMContacts::ListPreviewRotationShiftsResponse)

    @input : ::AWS::SSMContacts::ListPreviewRotationShiftsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListPreviewRotationShiftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_preview_rotation_shifts(@input)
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

  class ListRotationOverrides
    include ::Iterator(::AWS::SSMContacts::ListRotationOverridesResponse)

    @input : ::AWS::SSMContacts::ListRotationOverridesRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListRotationOverridesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rotation_overrides(@input)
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

  class ListRotations
    include ::Iterator(::AWS::SSMContacts::ListRotationsResponse)

    @input : ::AWS::SSMContacts::ListRotationsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListRotationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rotations(@input)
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

  class ListRotationShifts
    include ::Iterator(::AWS::SSMContacts::ListRotationShiftsResponse)

    @input : ::AWS::SSMContacts::ListRotationShiftsRequest

    def initialize(@client : ::AWS::SSMContacts::Client, input : ::AWS::SSMContacts::ListRotationShiftsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rotation_shifts(@input)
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

class AWS::SSMContacts::ListContactChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListContactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListEngagementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListPageReceiptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListPageResolutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListPagesByContactRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListPagesByEngagementRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListPreviewRotationShiftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListRotationOverridesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListRotationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMContacts::ListRotationShiftsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
