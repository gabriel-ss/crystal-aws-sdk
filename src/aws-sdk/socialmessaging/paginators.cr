module AWS::SocialMessaging::Paginators
  class ListLinkedWhatsAppBusinessAccounts
    include ::Iterator(::AWS::SocialMessaging::ListLinkedWhatsAppBusinessAccountsResponse)

    @input : ::AWS::SocialMessaging::ListLinkedWhatsAppBusinessAccountsRequest

    def initialize(@client : ::AWS::SocialMessaging::Client, input : ::AWS::SocialMessaging::ListLinkedWhatsAppBusinessAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_linked_whats_app_business_accounts(@input)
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

  class ListWhatsAppFlowAssets
    include ::Iterator(::AWS::SocialMessaging::ListWhatsAppFlowAssetsResponse)

    @input : ::AWS::SocialMessaging::ListWhatsAppFlowAssetsRequest

    def initialize(@client : ::AWS::SocialMessaging::Client, input : ::AWS::SocialMessaging::ListWhatsAppFlowAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_whats_app_flow_assets(@input)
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

  class ListWhatsAppFlows
    include ::Iterator(::AWS::SocialMessaging::ListWhatsAppFlowsResponse)

    @input : ::AWS::SocialMessaging::ListWhatsAppFlowsRequest

    def initialize(@client : ::AWS::SocialMessaging::Client, input : ::AWS::SocialMessaging::ListWhatsAppFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_whats_app_flows(@input)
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

  class ListWhatsAppMessageTemplates
    include ::Iterator(::AWS::SocialMessaging::ListWhatsAppMessageTemplatesResponse)

    @input : ::AWS::SocialMessaging::ListWhatsAppMessageTemplatesRequest

    def initialize(@client : ::AWS::SocialMessaging::Client, input : ::AWS::SocialMessaging::ListWhatsAppMessageTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_whats_app_message_templates(@input)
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

  class ListWhatsAppTemplateLibrary
    include ::Iterator(::AWS::SocialMessaging::ListWhatsAppTemplateLibraryResponse)

    @input : ::AWS::SocialMessaging::ListWhatsAppTemplateLibraryRequest

    def initialize(@client : ::AWS::SocialMessaging::Client, input : ::AWS::SocialMessaging::ListWhatsAppTemplateLibraryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_whats_app_template_library(@input)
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

class AWS::SocialMessaging::ListLinkedWhatsAppBusinessAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SocialMessaging::ListWhatsAppFlowAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SocialMessaging::ListWhatsAppFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SocialMessaging::ListWhatsAppMessageTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SocialMessaging::ListWhatsAppTemplateLibraryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
