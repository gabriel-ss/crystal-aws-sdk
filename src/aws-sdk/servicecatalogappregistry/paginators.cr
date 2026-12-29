module AWS::ServiceCatalogAppRegistry::Paginators
  class ListApplications
    include ::Iterator(::AWS::ServiceCatalogAppRegistry::ListApplicationsResponse)

    @input : ::AWS::ServiceCatalogAppRegistry::ListApplicationsRequest

    def initialize(@client : ::AWS::ServiceCatalogAppRegistry::Client, input : ::AWS::ServiceCatalogAppRegistry::ListApplicationsRequest)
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

  class ListAssociatedAttributeGroups
    include ::Iterator(::AWS::ServiceCatalogAppRegistry::ListAssociatedAttributeGroupsResponse)

    @input : ::AWS::ServiceCatalogAppRegistry::ListAssociatedAttributeGroupsRequest

    def initialize(@client : ::AWS::ServiceCatalogAppRegistry::Client, input : ::AWS::ServiceCatalogAppRegistry::ListAssociatedAttributeGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_attribute_groups(@input)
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

  class ListAssociatedResources
    include ::Iterator(::AWS::ServiceCatalogAppRegistry::ListAssociatedResourcesResponse)

    @input : ::AWS::ServiceCatalogAppRegistry::ListAssociatedResourcesRequest

    def initialize(@client : ::AWS::ServiceCatalogAppRegistry::Client, input : ::AWS::ServiceCatalogAppRegistry::ListAssociatedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_resources(@input)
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

  class ListAttributeGroups
    include ::Iterator(::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsResponse)

    @input : ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsRequest

    def initialize(@client : ::AWS::ServiceCatalogAppRegistry::Client, input : ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attribute_groups(@input)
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

  class ListAttributeGroupsForApplication
    include ::Iterator(::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsForApplicationResponse)

    @input : ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsForApplicationRequest

    def initialize(@client : ::AWS::ServiceCatalogAppRegistry::Client, input : ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsForApplicationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attribute_groups_for_application(@input)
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

class AWS::ServiceCatalogAppRegistry::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceCatalogAppRegistry::ListAssociatedAttributeGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceCatalogAppRegistry::ListAssociatedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceCatalogAppRegistry::ListAttributeGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceCatalogAppRegistry::ListAttributeGroupsForApplicationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
