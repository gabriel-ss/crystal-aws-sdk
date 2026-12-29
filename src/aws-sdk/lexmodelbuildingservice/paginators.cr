module AWS::LexModelBuildingService::Paginators
  class GetBotAliases
    include ::Iterator(::AWS::LexModelBuildingService::GetBotAliasesResponse)

    @input : ::AWS::LexModelBuildingService::GetBotAliasesRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetBotAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_bot_aliases(@input)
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

  class GetBotChannelAssociations
    include ::Iterator(::AWS::LexModelBuildingService::GetBotChannelAssociationsResponse)

    @input : ::AWS::LexModelBuildingService::GetBotChannelAssociationsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetBotChannelAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_bot_channel_associations(@input)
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

  class GetBots
    include ::Iterator(::AWS::LexModelBuildingService::GetBotsResponse)

    @input : ::AWS::LexModelBuildingService::GetBotsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_bots(@input)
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

  class GetBotVersions
    include ::Iterator(::AWS::LexModelBuildingService::GetBotVersionsResponse)

    @input : ::AWS::LexModelBuildingService::GetBotVersionsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetBotVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_bot_versions(@input)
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

  class GetBuiltinIntents
    include ::Iterator(::AWS::LexModelBuildingService::GetBuiltinIntentsResponse)

    @input : ::AWS::LexModelBuildingService::GetBuiltinIntentsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetBuiltinIntentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_builtin_intents(@input)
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

  class GetBuiltinSlotTypes
    include ::Iterator(::AWS::LexModelBuildingService::GetBuiltinSlotTypesResponse)

    @input : ::AWS::LexModelBuildingService::GetBuiltinSlotTypesRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetBuiltinSlotTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_builtin_slot_types(@input)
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

  class GetIntents
    include ::Iterator(::AWS::LexModelBuildingService::GetIntentsResponse)

    @input : ::AWS::LexModelBuildingService::GetIntentsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetIntentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_intents(@input)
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

  class GetIntentVersions
    include ::Iterator(::AWS::LexModelBuildingService::GetIntentVersionsResponse)

    @input : ::AWS::LexModelBuildingService::GetIntentVersionsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetIntentVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_intent_versions(@input)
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

  class GetMigrations
    include ::Iterator(::AWS::LexModelBuildingService::GetMigrationsResponse)

    @input : ::AWS::LexModelBuildingService::GetMigrationsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetMigrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_migrations(@input)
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

  class GetSlotTypes
    include ::Iterator(::AWS::LexModelBuildingService::GetSlotTypesResponse)

    @input : ::AWS::LexModelBuildingService::GetSlotTypesRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetSlotTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_slot_types(@input)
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

  class GetSlotTypeVersions
    include ::Iterator(::AWS::LexModelBuildingService::GetSlotTypeVersionsResponse)

    @input : ::AWS::LexModelBuildingService::GetSlotTypeVersionsRequest

    def initialize(@client : ::AWS::LexModelBuildingService::Client, input : ::AWS::LexModelBuildingService::GetSlotTypeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_slot_type_versions(@input)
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

class AWS::LexModelBuildingService::GetBotAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetBotChannelAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetBotVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetBuiltinIntentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetBuiltinSlotTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetIntentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetIntentVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetMigrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetSlotTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelBuildingService::GetSlotTypeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
