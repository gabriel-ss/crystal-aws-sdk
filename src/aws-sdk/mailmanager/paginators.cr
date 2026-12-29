module AWS::MailManager::Paginators
  class ListAddressListImportJobs
    include ::Iterator(::AWS::MailManager::ListAddressListImportJobsResponse)

    @input : ::AWS::MailManager::ListAddressListImportJobsRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListAddressListImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_address_list_import_jobs(@input)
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

  class ListArchiveExports
    include ::Iterator(::AWS::MailManager::ListArchiveExportsResponse)

    @input : ::AWS::MailManager::ListArchiveExportsRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListArchiveExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_archive_exports(@input)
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

  class ListArchiveSearches
    include ::Iterator(::AWS::MailManager::ListArchiveSearchesResponse)

    @input : ::AWS::MailManager::ListArchiveSearchesRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListArchiveSearchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_archive_searches(@input)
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

  class ListMembersOfAddressList
    include ::Iterator(::AWS::MailManager::ListMembersOfAddressListResponse)

    @input : ::AWS::MailManager::ListMembersOfAddressListRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListMembersOfAddressListRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_members_of_address_list(@input)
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

  class ListAddonInstances
    include ::Iterator(::AWS::MailManager::ListAddonInstancesResponse)

    @input : ::AWS::MailManager::ListAddonInstancesRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListAddonInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_addon_instances(@input)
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

  class ListAddonSubscriptions
    include ::Iterator(::AWS::MailManager::ListAddonSubscriptionsResponse)

    @input : ::AWS::MailManager::ListAddonSubscriptionsRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListAddonSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_addon_subscriptions(@input)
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

  class ListAddressLists
    include ::Iterator(::AWS::MailManager::ListAddressListsResponse)

    @input : ::AWS::MailManager::ListAddressListsRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListAddressListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_address_lists(@input)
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

  class ListArchives
    include ::Iterator(::AWS::MailManager::ListArchivesResponse)

    @input : ::AWS::MailManager::ListArchivesRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListArchivesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_archives(@input)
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

  class ListIngressPoints
    include ::Iterator(::AWS::MailManager::ListIngressPointsResponse)

    @input : ::AWS::MailManager::ListIngressPointsRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListIngressPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingress_points(@input)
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

  class ListRelays
    include ::Iterator(::AWS::MailManager::ListRelaysResponse)

    @input : ::AWS::MailManager::ListRelaysRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListRelaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_relays(@input)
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

  class ListRuleSets
    include ::Iterator(::AWS::MailManager::ListRuleSetsResponse)

    @input : ::AWS::MailManager::ListRuleSetsRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListRuleSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rule_sets(@input)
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

  class ListTrafficPolicies
    include ::Iterator(::AWS::MailManager::ListTrafficPoliciesResponse)

    @input : ::AWS::MailManager::ListTrafficPoliciesRequest

    def initialize(@client : ::AWS::MailManager::Client, input : ::AWS::MailManager::ListTrafficPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_traffic_policies(@input)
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

class AWS::MailManager::ListAddressListImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListArchiveExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListArchiveSearchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListMembersOfAddressListRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListAddonInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListAddonSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListAddressListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListArchivesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListIngressPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListRelaysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListRuleSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MailManager::ListTrafficPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
