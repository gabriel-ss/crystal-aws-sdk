module AWS::CostExplorer::Paginators
  class GetAnomalies
    include ::Iterator(::AWS::CostExplorer::GetAnomaliesResponse)

    @input : ::AWS::CostExplorer::GetAnomaliesRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetAnomaliesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_anomalies(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetAnomalyMonitors
    include ::Iterator(::AWS::CostExplorer::GetAnomalyMonitorsResponse)

    @input : ::AWS::CostExplorer::GetAnomalyMonitorsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetAnomalyMonitorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_anomaly_monitors(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetAnomalySubscriptions
    include ::Iterator(::AWS::CostExplorer::GetAnomalySubscriptionsResponse)

    @input : ::AWS::CostExplorer::GetAnomalySubscriptionsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetAnomalySubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_anomaly_subscriptions(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetCostAndUsageComparisons
    include ::Iterator(::AWS::CostExplorer::GetCostAndUsageComparisonsResponse)

    @input : ::AWS::CostExplorer::GetCostAndUsageComparisonsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetCostAndUsageComparisonsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_cost_and_usage_comparisons(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetCostComparisonDrivers
    include ::Iterator(::AWS::CostExplorer::GetCostComparisonDriversResponse)

    @input : ::AWS::CostExplorer::GetCostComparisonDriversRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetCostComparisonDriversRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_cost_comparison_drivers(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetReservationPurchaseRecommendation
    include ::Iterator(::AWS::CostExplorer::GetReservationPurchaseRecommendationResponse)

    @input : ::AWS::CostExplorer::GetReservationPurchaseRecommendationRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetReservationPurchaseRecommendationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_reservation_purchase_recommendation(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetRightsizingRecommendation
    include ::Iterator(::AWS::CostExplorer::GetRightsizingRecommendationResponse)

    @input : ::AWS::CostExplorer::GetRightsizingRecommendationRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetRightsizingRecommendationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_rightsizing_recommendation(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class GetSavingsPlansCoverage
    include ::Iterator(::AWS::CostExplorer::GetSavingsPlansCoverageResponse)

    @input : ::AWS::CostExplorer::GetSavingsPlansCoverageRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetSavingsPlansCoverageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_savings_plans_coverage(@input)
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

  class GetSavingsPlansUtilizationDetails
    include ::Iterator(::AWS::CostExplorer::GetSavingsPlansUtilizationDetailsResponse)

    @input : ::AWS::CostExplorer::GetSavingsPlansUtilizationDetailsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::GetSavingsPlansUtilizationDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_savings_plans_utilization_details(@input)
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

  class ListCommitmentPurchaseAnalyses
    include ::Iterator(::AWS::CostExplorer::ListCommitmentPurchaseAnalysesResponse)

    @input : ::AWS::CostExplorer::ListCommitmentPurchaseAnalysesRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::ListCommitmentPurchaseAnalysesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_commitment_purchase_analyses(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class ListCostAllocationTagBackfillHistory
    include ::Iterator(::AWS::CostExplorer::ListCostAllocationTagBackfillHistoryResponse)

    @input : ::AWS::CostExplorer::ListCostAllocationTagBackfillHistoryRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::ListCostAllocationTagBackfillHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cost_allocation_tag_backfill_history(@input)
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

  class ListCostAllocationTags
    include ::Iterator(::AWS::CostExplorer::ListCostAllocationTagsResponse)

    @input : ::AWS::CostExplorer::ListCostAllocationTagsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::ListCostAllocationTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cost_allocation_tags(@input)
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

  class ListCostCategoryDefinitions
    include ::Iterator(::AWS::CostExplorer::ListCostCategoryDefinitionsResponse)

    @input : ::AWS::CostExplorer::ListCostCategoryDefinitionsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::ListCostCategoryDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cost_category_definitions(@input)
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

  class ListCostCategoryResourceAssociations
    include ::Iterator(::AWS::CostExplorer::ListCostCategoryResourceAssociationsResponse)

    @input : ::AWS::CostExplorer::ListCostCategoryResourceAssociationsRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::ListCostCategoryResourceAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cost_category_resource_associations(@input)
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

  class ListSavingsPlansPurchaseRecommendationGeneration
    include ::Iterator(::AWS::CostExplorer::ListSavingsPlansPurchaseRecommendationGenerationResponse)

    @input : ::AWS::CostExplorer::ListSavingsPlansPurchaseRecommendationGenerationRequest

    def initialize(@client : ::AWS::CostExplorer::Client, input : ::AWS::CostExplorer::ListSavingsPlansPurchaseRecommendationGenerationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_savings_plans_purchase_recommendation_generation(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end
end

class AWS::CostExplorer::GetAnomaliesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetAnomalyMonitorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetAnomalySubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetCostAndUsageComparisonsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetCostComparisonDriversRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetReservationPurchaseRecommendationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetRightsizingRecommendationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::GetSavingsPlansCoverageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostExplorer::GetSavingsPlansUtilizationDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostExplorer::ListCommitmentPurchaseAnalysesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::CostExplorer::ListCostAllocationTagBackfillHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostExplorer::ListCostAllocationTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostExplorer::ListCostCategoryDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostExplorer::ListCostCategoryResourceAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CostExplorer::ListSavingsPlansPurchaseRecommendationGenerationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end
