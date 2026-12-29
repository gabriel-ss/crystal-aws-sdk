module AWS::QBusiness::Paginators
  class GetChatControlsConfiguration
    include ::Iterator(::AWS::QBusiness::GetChatControlsConfigurationResponse)

    @input : ::AWS::QBusiness::GetChatControlsConfigurationRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::GetChatControlsConfigurationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_chat_controls_configuration(@input)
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

  class ListAttachments
    include ::Iterator(::AWS::QBusiness::ListAttachmentsResponse)

    @input : ::AWS::QBusiness::ListAttachmentsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attachments(@input)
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

  class ListChatResponseConfigurations
    include ::Iterator(::AWS::QBusiness::ListChatResponseConfigurationsResponse)

    @input : ::AWS::QBusiness::ListChatResponseConfigurationsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListChatResponseConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_chat_response_configurations(@input)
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

  class ListConversations
    include ::Iterator(::AWS::QBusiness::ListConversationsResponse)

    @input : ::AWS::QBusiness::ListConversationsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListConversationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_conversations(@input)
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

  class ListDataSourceSyncJobs
    include ::Iterator(::AWS::QBusiness::ListDataSourceSyncJobsResponse)

    @input : ::AWS::QBusiness::ListDataSourceSyncJobsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListDataSourceSyncJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_source_sync_jobs(@input)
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

  class ListDocuments
    include ::Iterator(::AWS::QBusiness::ListDocumentsResponse)

    @input : ::AWS::QBusiness::ListDocumentsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListDocumentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_documents(@input)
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

  class ListGroups
    include ::Iterator(::AWS::QBusiness::ListGroupsResponse)

    @input : ::AWS::QBusiness::ListGroupsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups(@input)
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

  class ListMessages
    include ::Iterator(::AWS::QBusiness::ListMessagesResponse)

    @input : ::AWS::QBusiness::ListMessagesRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_messages(@input)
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

  class ListPluginActions
    include ::Iterator(::AWS::QBusiness::ListPluginActionsResponse)

    @input : ::AWS::QBusiness::ListPluginActionsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListPluginActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plugin_actions(@input)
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

  class ListPluginTypeActions
    include ::Iterator(::AWS::QBusiness::ListPluginTypeActionsResponse)

    @input : ::AWS::QBusiness::ListPluginTypeActionsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListPluginTypeActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plugin_type_actions(@input)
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

  class ListPluginTypeMetadata
    include ::Iterator(::AWS::QBusiness::ListPluginTypeMetadataResponse)

    @input : ::AWS::QBusiness::ListPluginTypeMetadataRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListPluginTypeMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plugin_type_metadata(@input)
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

  class ListSubscriptions
    include ::Iterator(::AWS::QBusiness::ListSubscriptionsResponse)

    @input : ::AWS::QBusiness::ListSubscriptionsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscriptions(@input)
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

  class SearchRelevantContent
    include ::Iterator(::AWS::QBusiness::SearchRelevantContentResponse)

    @input : ::AWS::QBusiness::SearchRelevantContentRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::SearchRelevantContentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_relevant_content(@input)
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

  class ListApplications
    include ::Iterator(::AWS::QBusiness::ListApplicationsResponse)

    @input : ::AWS::QBusiness::ListApplicationsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListDataAccessors
    include ::Iterator(::AWS::QBusiness::ListDataAccessorsResponse)

    @input : ::AWS::QBusiness::ListDataAccessorsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListDataAccessorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_accessors(@input)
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

  class ListIndices
    include ::Iterator(::AWS::QBusiness::ListIndicesResponse)

    @input : ::AWS::QBusiness::ListIndicesRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListIndicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indices(@input)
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

  class ListDataSources
    include ::Iterator(::AWS::QBusiness::ListDataSourcesResponse)

    @input : ::AWS::QBusiness::ListDataSourcesRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sources(@input)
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

  class ListPlugins
    include ::Iterator(::AWS::QBusiness::ListPluginsResponse)

    @input : ::AWS::QBusiness::ListPluginsRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListPluginsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plugins(@input)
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

  class ListRetrievers
    include ::Iterator(::AWS::QBusiness::ListRetrieversResponse)

    @input : ::AWS::QBusiness::ListRetrieversRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListRetrieversRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_retrievers(@input)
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

  class ListWebExperiences
    include ::Iterator(::AWS::QBusiness::ListWebExperiencesResponse)

    @input : ::AWS::QBusiness::ListWebExperiencesRequest

    def initialize(@client : ::AWS::QBusiness::Client, input : ::AWS::QBusiness::ListWebExperiencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_web_experiences(@input)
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

class AWS::QBusiness::GetChatControlsConfigurationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListChatResponseConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListConversationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListDataSourceSyncJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListDocumentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListPluginActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListPluginTypeActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListPluginTypeMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::SearchRelevantContentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListDataAccessorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListIndicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListPluginsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListRetrieversRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QBusiness::ListWebExperiencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
