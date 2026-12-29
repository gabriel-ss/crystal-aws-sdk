module AWS::Forecast::Paginators
  class ListDatasetGroups
    include ::Iterator(::AWS::Forecast::ListDatasetGroupsResponse)

    @input : ::AWS::Forecast::ListDatasetGroupsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListDatasetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_groups(@input)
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

  class ListDatasetImportJobs
    include ::Iterator(::AWS::Forecast::ListDatasetImportJobsResponse)

    @input : ::AWS::Forecast::ListDatasetImportJobsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListDatasetImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_import_jobs(@input)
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

  class ListDatasets
    include ::Iterator(::AWS::Forecast::ListDatasetsResponse)

    @input : ::AWS::Forecast::ListDatasetsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListDatasetsRequest)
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

  class ListExplainabilities
    include ::Iterator(::AWS::Forecast::ListExplainabilitiesResponse)

    @input : ::AWS::Forecast::ListExplainabilitiesRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListExplainabilitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_explainabilities(@input)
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

  class ListExplainabilityExports
    include ::Iterator(::AWS::Forecast::ListExplainabilityExportsResponse)

    @input : ::AWS::Forecast::ListExplainabilityExportsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListExplainabilityExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_explainability_exports(@input)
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

  class ListForecastExportJobs
    include ::Iterator(::AWS::Forecast::ListForecastExportJobsResponse)

    @input : ::AWS::Forecast::ListForecastExportJobsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListForecastExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_forecast_export_jobs(@input)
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

  class ListForecasts
    include ::Iterator(::AWS::Forecast::ListForecastsResponse)

    @input : ::AWS::Forecast::ListForecastsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListForecastsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_forecasts(@input)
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

  class ListMonitorEvaluations
    include ::Iterator(::AWS::Forecast::ListMonitorEvaluationsResponse)

    @input : ::AWS::Forecast::ListMonitorEvaluationsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListMonitorEvaluationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitor_evaluations(@input)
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

  class ListMonitors
    include ::Iterator(::AWS::Forecast::ListMonitorsResponse)

    @input : ::AWS::Forecast::ListMonitorsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListMonitorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_monitors(@input)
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

  class ListPredictorBacktestExportJobs
    include ::Iterator(::AWS::Forecast::ListPredictorBacktestExportJobsResponse)

    @input : ::AWS::Forecast::ListPredictorBacktestExportJobsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListPredictorBacktestExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_predictor_backtest_export_jobs(@input)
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

  class ListPredictors
    include ::Iterator(::AWS::Forecast::ListPredictorsResponse)

    @input : ::AWS::Forecast::ListPredictorsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListPredictorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_predictors(@input)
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

  class ListWhatIfAnalyses
    include ::Iterator(::AWS::Forecast::ListWhatIfAnalysesResponse)

    @input : ::AWS::Forecast::ListWhatIfAnalysesRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListWhatIfAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_what_if_analyses(@input)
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

  class ListWhatIfForecastExports
    include ::Iterator(::AWS::Forecast::ListWhatIfForecastExportsResponse)

    @input : ::AWS::Forecast::ListWhatIfForecastExportsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListWhatIfForecastExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_what_if_forecast_exports(@input)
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

  class ListWhatIfForecasts
    include ::Iterator(::AWS::Forecast::ListWhatIfForecastsResponse)

    @input : ::AWS::Forecast::ListWhatIfForecastsRequest

    def initialize(@client : ::AWS::Forecast::Client, input : ::AWS::Forecast::ListWhatIfForecastsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_what_if_forecasts(@input)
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

class AWS::Forecast::ListDatasetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListDatasetImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListExplainabilitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListExplainabilityExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListForecastExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListForecastsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListMonitorEvaluationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListPredictorBacktestExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListPredictorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListWhatIfAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListWhatIfForecastExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Forecast::ListWhatIfForecastsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
