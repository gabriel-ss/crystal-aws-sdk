module AWS::CloudDirectory::Paginators
  class ListAppliedSchemaArns
    include ::Iterator(::AWS::CloudDirectory::ListAppliedSchemaArnsResponse)

    @input : ::AWS::CloudDirectory::ListAppliedSchemaArnsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListAppliedSchemaArnsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applied_schema_arns(@input)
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

  class ListAttachedIndices
    include ::Iterator(::AWS::CloudDirectory::ListAttachedIndicesResponse)

    @input : ::AWS::CloudDirectory::ListAttachedIndicesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListAttachedIndicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attached_indices(@input)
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

  class ListDevelopmentSchemaArns
    include ::Iterator(::AWS::CloudDirectory::ListDevelopmentSchemaArnsResponse)

    @input : ::AWS::CloudDirectory::ListDevelopmentSchemaArnsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListDevelopmentSchemaArnsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_development_schema_arns(@input)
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

  class ListDirectories
    include ::Iterator(::AWS::CloudDirectory::ListDirectoriesResponse)

    @input : ::AWS::CloudDirectory::ListDirectoriesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListDirectoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_directories(@input)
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

  class ListFacetAttributes
    include ::Iterator(::AWS::CloudDirectory::ListFacetAttributesResponse)

    @input : ::AWS::CloudDirectory::ListFacetAttributesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListFacetAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_facet_attributes(@input)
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

  class ListFacetNames
    include ::Iterator(::AWS::CloudDirectory::ListFacetNamesResponse)

    @input : ::AWS::CloudDirectory::ListFacetNamesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListFacetNamesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_facet_names(@input)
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

  class ListIndex
    include ::Iterator(::AWS::CloudDirectory::ListIndexResponse)

    @input : ::AWS::CloudDirectory::ListIndexRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListIndexRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_index(@input)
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

  class ListManagedSchemaArns
    include ::Iterator(::AWS::CloudDirectory::ListManagedSchemaArnsResponse)

    @input : ::AWS::CloudDirectory::ListManagedSchemaArnsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListManagedSchemaArnsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_schema_arns(@input)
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

  class ListObjectAttributes
    include ::Iterator(::AWS::CloudDirectory::ListObjectAttributesResponse)

    @input : ::AWS::CloudDirectory::ListObjectAttributesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListObjectAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_object_attributes(@input)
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

  class ListObjectChildren
    include ::Iterator(::AWS::CloudDirectory::ListObjectChildrenResponse)

    @input : ::AWS::CloudDirectory::ListObjectChildrenRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListObjectChildrenRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_object_children(@input)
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

  class ListObjectParentPaths
    include ::Iterator(::AWS::CloudDirectory::ListObjectParentPathsResponse)

    @input : ::AWS::CloudDirectory::ListObjectParentPathsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListObjectParentPathsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_object_parent_paths(@input)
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

  class ListObjectParents
    include ::Iterator(::AWS::CloudDirectory::ListObjectParentsResponse)

    @input : ::AWS::CloudDirectory::ListObjectParentsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListObjectParentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_object_parents(@input)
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

  class ListObjectPolicies
    include ::Iterator(::AWS::CloudDirectory::ListObjectPoliciesResponse)

    @input : ::AWS::CloudDirectory::ListObjectPoliciesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListObjectPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_object_policies(@input)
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

  class ListPolicyAttachments
    include ::Iterator(::AWS::CloudDirectory::ListPolicyAttachmentsResponse)

    @input : ::AWS::CloudDirectory::ListPolicyAttachmentsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListPolicyAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_attachments(@input)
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

  class ListPublishedSchemaArns
    include ::Iterator(::AWS::CloudDirectory::ListPublishedSchemaArnsResponse)

    @input : ::AWS::CloudDirectory::ListPublishedSchemaArnsRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListPublishedSchemaArnsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_published_schema_arns(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::CloudDirectory::ListTagsForResourceResponse)

    @input : ::AWS::CloudDirectory::ListTagsForResourceRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListTypedLinkFacetAttributes
    include ::Iterator(::AWS::CloudDirectory::ListTypedLinkFacetAttributesResponse)

    @input : ::AWS::CloudDirectory::ListTypedLinkFacetAttributesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListTypedLinkFacetAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_typed_link_facet_attributes(@input)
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

  class ListTypedLinkFacetNames
    include ::Iterator(::AWS::CloudDirectory::ListTypedLinkFacetNamesResponse)

    @input : ::AWS::CloudDirectory::ListTypedLinkFacetNamesRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::ListTypedLinkFacetNamesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_typed_link_facet_names(@input)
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

  class LookupPolicy
    include ::Iterator(::AWS::CloudDirectory::LookupPolicyResponse)

    @input : ::AWS::CloudDirectory::LookupPolicyRequest

    def initialize(@client : ::AWS::CloudDirectory::Client, input : ::AWS::CloudDirectory::LookupPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.lookup_policy(@input)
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

class AWS::CloudDirectory::ListAppliedSchemaArnsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListAttachedIndicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListDevelopmentSchemaArnsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListDirectoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListFacetAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListFacetNamesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListIndexRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListManagedSchemaArnsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListObjectAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListObjectChildrenRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListObjectParentPathsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListObjectParentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListObjectPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListPolicyAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListPublishedSchemaArnsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListTypedLinkFacetAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::ListTypedLinkFacetNamesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudDirectory::LookupPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
