module AWS::DataBrew::Paginators
  class ListDatasets
    include ::Iterator(::AWS::DataBrew::ListDatasetsResponse)

    @input : ::AWS::DataBrew::ListDatasetsRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasets(@input)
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

  class ListJobRuns
    include ::Iterator(::AWS::DataBrew::ListJobRunsResponse)

    @input : ::AWS::DataBrew::ListJobRunsRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListJobRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_runs(@input)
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

  class ListJobs
    include ::Iterator(::AWS::DataBrew::ListJobsResponse)

    @input : ::AWS::DataBrew::ListJobsRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListProjects
    include ::Iterator(::AWS::DataBrew::ListProjectsResponse)

    @input : ::AWS::DataBrew::ListProjectsRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_projects(@input)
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

  class ListRecipes
    include ::Iterator(::AWS::DataBrew::ListRecipesResponse)

    @input : ::AWS::DataBrew::ListRecipesRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListRecipesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recipes(@input)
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

  class ListRecipeVersions
    include ::Iterator(::AWS::DataBrew::ListRecipeVersionsResponse)

    @input : ::AWS::DataBrew::ListRecipeVersionsRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListRecipeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recipe_versions(@input)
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

  class ListRulesets
    include ::Iterator(::AWS::DataBrew::ListRulesetsResponse)

    @input : ::AWS::DataBrew::ListRulesetsRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListRulesetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rulesets(@input)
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

  class ListSchedules
    include ::Iterator(::AWS::DataBrew::ListSchedulesResponse)

    @input : ::AWS::DataBrew::ListSchedulesRequest

    def initialize(@client : ::AWS::DataBrew::Client, input : ::AWS::DataBrew::ListSchedulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schedules(@input)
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

class AWS::DataBrew::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListJobRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListRecipesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListRecipeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListRulesetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataBrew::ListSchedulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
