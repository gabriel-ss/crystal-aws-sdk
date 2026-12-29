module AWS::CodeArtifact::Paginators
  class ListAllowedRepositoriesForGroup
    include ::Iterator(::AWS::CodeArtifact::ListAllowedRepositoriesForGroupResponse)

    @input : ::AWS::CodeArtifact::ListAllowedRepositoriesForGroupRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListAllowedRepositoriesForGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_allowed_repositories_for_group(@input)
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

  class ListAssociatedPackages
    include ::Iterator(::AWS::CodeArtifact::ListAssociatedPackagesResponse)

    @input : ::AWS::CodeArtifact::ListAssociatedPackagesRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListAssociatedPackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_packages(@input)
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

  class ListDomains
    include ::Iterator(::AWS::CodeArtifact::ListDomainsResponse)

    @input : ::AWS::CodeArtifact::ListDomainsRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains(@input)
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

  class ListPackageGroups
    include ::Iterator(::AWS::CodeArtifact::ListPackageGroupsResponse)

    @input : ::AWS::CodeArtifact::ListPackageGroupsRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListPackageGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_package_groups(@input)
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

  class ListPackages
    include ::Iterator(::AWS::CodeArtifact::ListPackagesResponse)

    @input : ::AWS::CodeArtifact::ListPackagesRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListPackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_packages(@input)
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

  class ListPackageVersionAssets
    include ::Iterator(::AWS::CodeArtifact::ListPackageVersionAssetsResponse)

    @input : ::AWS::CodeArtifact::ListPackageVersionAssetsRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListPackageVersionAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_package_version_assets(@input)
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

  class ListPackageVersions
    include ::Iterator(::AWS::CodeArtifact::ListPackageVersionsResponse)

    @input : ::AWS::CodeArtifact::ListPackageVersionsRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListPackageVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_package_versions(@input)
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

  class ListRepositories
    include ::Iterator(::AWS::CodeArtifact::ListRepositoriesResponse)

    @input : ::AWS::CodeArtifact::ListRepositoriesRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repositories(@input)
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

  class ListRepositoriesInDomain
    include ::Iterator(::AWS::CodeArtifact::ListRepositoriesInDomainResponse)

    @input : ::AWS::CodeArtifact::ListRepositoriesInDomainRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListRepositoriesInDomainRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repositories_in_domain(@input)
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

  class ListSubPackageGroups
    include ::Iterator(::AWS::CodeArtifact::ListSubPackageGroupsResponse)

    @input : ::AWS::CodeArtifact::ListSubPackageGroupsRequest

    def initialize(@client : ::AWS::CodeArtifact::Client, input : ::AWS::CodeArtifact::ListSubPackageGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sub_package_groups(@input)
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

class AWS::CodeArtifact::ListAllowedRepositoriesForGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListAssociatedPackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListPackageGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListPackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListPackageVersionAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListPackageVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListRepositoriesInDomainRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeArtifact::ListSubPackageGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
