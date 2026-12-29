module AWS::DirectoryService::Paginators
  class DescribeClientAuthenticationSettings
    include ::Iterator(::AWS::DirectoryService::DescribeClientAuthenticationSettingsResponse)

    @input : ::AWS::DirectoryService::DescribeClientAuthenticationSettingsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeClientAuthenticationSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_client_authentication_settings(@input)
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

  class DescribeDirectories
    include ::Iterator(::AWS::DirectoryService::DescribeDirectoriesResponse)

    @input : ::AWS::DirectoryService::DescribeDirectoriesRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeDirectoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_directories(@input)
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

  class DescribeDomainControllers
    include ::Iterator(::AWS::DirectoryService::DescribeDomainControllersResponse)

    @input : ::AWS::DirectoryService::DescribeDomainControllersRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeDomainControllersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_domain_controllers(@input)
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

  class DescribeLDAPSSettings
    include ::Iterator(::AWS::DirectoryService::DescribeLDAPSSettingsResponse)

    @input : ::AWS::DirectoryService::DescribeLDAPSSettingsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeLDAPSSettingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_ldaps_settings(@input)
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

  class DescribeRegions
    include ::Iterator(::AWS::DirectoryService::DescribeRegionsResponse)

    @input : ::AWS::DirectoryService::DescribeRegionsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeRegionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_regions(@input)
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

  class DescribeSharedDirectories
    include ::Iterator(::AWS::DirectoryService::DescribeSharedDirectoriesResponse)

    @input : ::AWS::DirectoryService::DescribeSharedDirectoriesRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeSharedDirectoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_shared_directories(@input)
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

  class DescribeSnapshots
    include ::Iterator(::AWS::DirectoryService::DescribeSnapshotsResponse)

    @input : ::AWS::DirectoryService::DescribeSnapshotsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_snapshots(@input)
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

  class DescribeTrusts
    include ::Iterator(::AWS::DirectoryService::DescribeTrustsResponse)

    @input : ::AWS::DirectoryService::DescribeTrustsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeTrustsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_trusts(@input)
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

  class DescribeUpdateDirectory
    include ::Iterator(::AWS::DirectoryService::DescribeUpdateDirectoryResponse)

    @input : ::AWS::DirectoryService::DescribeUpdateDirectoryRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::DescribeUpdateDirectoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_update_directory(@input)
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

  class ListADAssessments
    include ::Iterator(::AWS::DirectoryService::ListADAssessmentsResponse)

    @input : ::AWS::DirectoryService::ListADAssessmentsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::ListADAssessmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ad_assessments(@input)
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

  class ListCertificates
    include ::Iterator(::AWS::DirectoryService::ListCertificatesResponse)

    @input : ::AWS::DirectoryService::ListCertificatesRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::ListCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_certificates(@input)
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

  class ListIpRoutes
    include ::Iterator(::AWS::DirectoryService::ListIpRoutesResponse)

    @input : ::AWS::DirectoryService::ListIpRoutesRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::ListIpRoutesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ip_routes(@input)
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

  class ListLogSubscriptions
    include ::Iterator(::AWS::DirectoryService::ListLogSubscriptionsResponse)

    @input : ::AWS::DirectoryService::ListLogSubscriptionsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::ListLogSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_log_subscriptions(@input)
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

  class ListSchemaExtensions
    include ::Iterator(::AWS::DirectoryService::ListSchemaExtensionsResponse)

    @input : ::AWS::DirectoryService::ListSchemaExtensionsRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::ListSchemaExtensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schema_extensions(@input)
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
    include ::Iterator(::AWS::DirectoryService::ListTagsForResourceResponse)

    @input : ::AWS::DirectoryService::ListTagsForResourceRequest

    def initialize(@client : ::AWS::DirectoryService::Client, input : ::AWS::DirectoryService::ListTagsForResourceRequest)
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
end

class AWS::DirectoryService::DescribeClientAuthenticationSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeDirectoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeDomainControllersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeLDAPSSettingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeRegionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeSharedDirectoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeTrustsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::DescribeUpdateDirectoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::ListADAssessmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::ListCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::ListIpRoutesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::ListLogSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::ListSchemaExtensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DirectoryService::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
