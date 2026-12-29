module AWS::Chime::Paginators
  class ListAccounts
    include ::Iterator(::AWS::Chime::ListAccountsResponse)

    @input : ::AWS::Chime::ListAccountsRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts(@input)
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

  class ListBots
    include ::Iterator(::AWS::Chime::ListBotsResponse)

    @input : ::AWS::Chime::ListBotsRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bots(@input)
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

  class ListPhoneNumberOrders
    include ::Iterator(::AWS::Chime::ListPhoneNumberOrdersResponse)

    @input : ::AWS::Chime::ListPhoneNumberOrdersRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListPhoneNumberOrdersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_number_orders(@input)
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

  class ListPhoneNumbers
    include ::Iterator(::AWS::Chime::ListPhoneNumbersResponse)

    @input : ::AWS::Chime::ListPhoneNumbersRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListPhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_phone_numbers(@input)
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

  class ListRoomMemberships
    include ::Iterator(::AWS::Chime::ListRoomMembershipsResponse)

    @input : ::AWS::Chime::ListRoomMembershipsRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListRoomMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_room_memberships(@input)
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

  class ListRooms
    include ::Iterator(::AWS::Chime::ListRoomsResponse)

    @input : ::AWS::Chime::ListRoomsRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListRoomsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rooms(@input)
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

  class ListUsers
    include ::Iterator(::AWS::Chime::ListUsersResponse)

    @input : ::AWS::Chime::ListUsersRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::ListUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_users(@input)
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

  class SearchAvailablePhoneNumbers
    include ::Iterator(::AWS::Chime::SearchAvailablePhoneNumbersResponse)

    @input : ::AWS::Chime::SearchAvailablePhoneNumbersRequest

    def initialize(@client : ::AWS::Chime::Client, input : ::AWS::Chime::SearchAvailablePhoneNumbersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_available_phone_numbers(@input)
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

class AWS::Chime::ListAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::ListBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::ListPhoneNumberOrdersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::ListPhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::ListRoomMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::ListRoomsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::ListUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Chime::SearchAvailablePhoneNumbersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
