module AWS::WorkDocs::Paginators
  class DescribeActivities
    include ::Iterator(::AWS::WorkDocs::DescribeActivitiesResponse)

    @input : ::AWS::WorkDocs::DescribeActivitiesRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeActivitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_activities(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeComments
    include ::Iterator(::AWS::WorkDocs::DescribeCommentsResponse)

    @input : ::AWS::WorkDocs::DescribeCommentsRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeCommentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_comments(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeDocumentVersions
    include ::Iterator(::AWS::WorkDocs::DescribeDocumentVersionsResponse)

    @input : ::AWS::WorkDocs::DescribeDocumentVersionsRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeDocumentVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_document_versions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeFolderContents
    include ::Iterator(::AWS::WorkDocs::DescribeFolderContentsResponse)

    @input : ::AWS::WorkDocs::DescribeFolderContentsRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeFolderContentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_folder_contents(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeGroups
    include ::Iterator(::AWS::WorkDocs::DescribeGroupsResponse)

    @input : ::AWS::WorkDocs::DescribeGroupsRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_groups(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeNotificationSubscriptions
    include ::Iterator(::AWS::WorkDocs::DescribeNotificationSubscriptionsResponse)

    @input : ::AWS::WorkDocs::DescribeNotificationSubscriptionsRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeNotificationSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_notification_subscriptions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeResourcePermissions
    include ::Iterator(::AWS::WorkDocs::DescribeResourcePermissionsResponse)

    @input : ::AWS::WorkDocs::DescribeResourcePermissionsRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeResourcePermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_resource_permissions(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeRootFolders
    include ::Iterator(::AWS::WorkDocs::DescribeRootFoldersResponse)

    @input : ::AWS::WorkDocs::DescribeRootFoldersRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeRootFoldersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_root_folders(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeUsers
    include ::Iterator(::AWS::WorkDocs::DescribeUsersResponse)

    @input : ::AWS::WorkDocs::DescribeUsersRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::DescribeUsersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_users(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class SearchResources
    include ::Iterator(::AWS::WorkDocs::SearchResourcesResponse)

    @input : ::AWS::WorkDocs::SearchResourcesRequest

    def initialize(@client : ::AWS::WorkDocs::Client, input : ::AWS::WorkDocs::SearchResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.search_resources(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::WorkDocs::DescribeActivitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeCommentsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeDocumentVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeFolderContentsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeNotificationSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeResourcePermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeRootFoldersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::DescribeUsersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::WorkDocs::SearchResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
