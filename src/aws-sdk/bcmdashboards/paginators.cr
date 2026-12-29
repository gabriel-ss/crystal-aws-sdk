module AWS::BCMDashboards::Paginators
  class ListDashboards
    include ::Iterator(::AWS::BCMDashboards::ListDashboardsResponse)

    @input : ::AWS::BCMDashboards::ListDashboardsRequest

    def initialize(@client : ::AWS::BCMDashboards::Client, input : ::AWS::BCMDashboards::ListDashboardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dashboards(@input)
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

  class ListScheduledReports
    include ::Iterator(::AWS::BCMDashboards::ListScheduledReportsResponse)

    @input : ::AWS::BCMDashboards::ListScheduledReportsRequest

    def initialize(@client : ::AWS::BCMDashboards::Client, input : ::AWS::BCMDashboards::ListScheduledReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scheduled_reports(@input)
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

class AWS::BCMDashboards::ListDashboardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BCMDashboards::ListScheduledReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
