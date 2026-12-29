module AWS::ServiceCatalog::Paginators
  class DescribePortfolioShares
    include ::Iterator(::AWS::ServiceCatalog::DescribePortfolioSharesResponse)

    @input : ::AWS::ServiceCatalog::DescribePortfolioSharesRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::DescribePortfolioSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.describe_portfolio_shares(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class GetProvisionedProductOutputs
    include ::Iterator(::AWS::ServiceCatalog::GetProvisionedProductOutputsResponse)

    @input : ::AWS::ServiceCatalog::GetProvisionedProductOutputsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::GetProvisionedProductOutputsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.get_provisioned_product_outputs(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListAcceptedPortfolioShares
    include ::Iterator(::AWS::ServiceCatalog::ListAcceptedPortfolioSharesResponse)

    @input : ::AWS::ServiceCatalog::ListAcceptedPortfolioSharesRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListAcceptedPortfolioSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_accepted_portfolio_shares(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListBudgetsForResource
    include ::Iterator(::AWS::ServiceCatalog::ListBudgetsForResourceResponse)

    @input : ::AWS::ServiceCatalog::ListBudgetsForResourceRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListBudgetsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_budgets_for_resource(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListConstraintsForPortfolio
    include ::Iterator(::AWS::ServiceCatalog::ListConstraintsForPortfolioResponse)

    @input : ::AWS::ServiceCatalog::ListConstraintsForPortfolioRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListConstraintsForPortfolioRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_constraints_for_portfolio(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListLaunchPaths
    include ::Iterator(::AWS::ServiceCatalog::ListLaunchPathsResponse)

    @input : ::AWS::ServiceCatalog::ListLaunchPathsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListLaunchPathsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_launch_paths(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListOrganizationPortfolioAccess
    include ::Iterator(::AWS::ServiceCatalog::ListOrganizationPortfolioAccessResponse)

    @input : ::AWS::ServiceCatalog::ListOrganizationPortfolioAccessRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListOrganizationPortfolioAccessRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_organization_portfolio_access(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListPortfolioAccess
    include ::Iterator(::AWS::ServiceCatalog::ListPortfolioAccessResponse)

    @input : ::AWS::ServiceCatalog::ListPortfolioAccessRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListPortfolioAccessRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_portfolio_access(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListPortfolios
    include ::Iterator(::AWS::ServiceCatalog::ListPortfoliosResponse)

    @input : ::AWS::ServiceCatalog::ListPortfoliosRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListPortfoliosRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_portfolios(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListPortfoliosForProduct
    include ::Iterator(::AWS::ServiceCatalog::ListPortfoliosForProductResponse)

    @input : ::AWS::ServiceCatalog::ListPortfoliosForProductRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListPortfoliosForProductRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_portfolios_for_product(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListPrincipalsForPortfolio
    include ::Iterator(::AWS::ServiceCatalog::ListPrincipalsForPortfolioResponse)

    @input : ::AWS::ServiceCatalog::ListPrincipalsForPortfolioRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListPrincipalsForPortfolioRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_principals_for_portfolio(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListProvisionedProductPlans
    include ::Iterator(::AWS::ServiceCatalog::ListProvisionedProductPlansResponse)

    @input : ::AWS::ServiceCatalog::ListProvisionedProductPlansRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListProvisionedProductPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_provisioned_product_plans(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListProvisioningArtifactsForServiceAction
    include ::Iterator(::AWS::ServiceCatalog::ListProvisioningArtifactsForServiceActionResponse)

    @input : ::AWS::ServiceCatalog::ListProvisioningArtifactsForServiceActionRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListProvisioningArtifactsForServiceActionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_provisioning_artifacts_for_service_action(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListRecordHistory
    include ::Iterator(::AWS::ServiceCatalog::ListRecordHistoryResponse)

    @input : ::AWS::ServiceCatalog::ListRecordHistoryRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListRecordHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_record_history(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListResourcesForTagOption
    include ::Iterator(::AWS::ServiceCatalog::ListResourcesForTagOptionResponse)

    @input : ::AWS::ServiceCatalog::ListResourcesForTagOptionRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListResourcesForTagOptionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_resources_for_tag_option(@input)
      next_token = output.page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListServiceActions
    include ::Iterator(::AWS::ServiceCatalog::ListServiceActionsResponse)

    @input : ::AWS::ServiceCatalog::ListServiceActionsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListServiceActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_service_actions(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListServiceActionsForProvisioningArtifact
    include ::Iterator(::AWS::ServiceCatalog::ListServiceActionsForProvisioningArtifactResponse)

    @input : ::AWS::ServiceCatalog::ListServiceActionsForProvisioningArtifactRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListServiceActionsForProvisioningArtifactRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_service_actions_for_provisioning_artifact(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListStackInstancesForProvisionedProduct
    include ::Iterator(::AWS::ServiceCatalog::ListStackInstancesForProvisionedProductResponse)

    @input : ::AWS::ServiceCatalog::ListStackInstancesForProvisionedProductRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListStackInstancesForProvisionedProductRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_stack_instances_for_provisioned_product(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ListTagOptions
    include ::Iterator(::AWS::ServiceCatalog::ListTagOptionsResponse)

    @input : ::AWS::ServiceCatalog::ListTagOptionsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ListTagOptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.list_tag_options(@input)
      next_token = output.page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class ScanProvisionedProducts
    include ::Iterator(::AWS::ServiceCatalog::ScanProvisionedProductsResponse)

    @input : ::AWS::ServiceCatalog::ScanProvisionedProductsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::ScanProvisionedProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.scan_provisioned_products(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class SearchProducts
    include ::Iterator(::AWS::ServiceCatalog::SearchProductsResponse)

    @input : ::AWS::ServiceCatalog::SearchProductsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::SearchProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.search_products(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class SearchProductsAsAdmin
    include ::Iterator(::AWS::ServiceCatalog::SearchProductsAsAdminResponse)

    @input : ::AWS::ServiceCatalog::SearchProductsAsAdminRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::SearchProductsAsAdminRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.search_products_as_admin(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end

  class SearchProvisionedProducts
    include ::Iterator(::AWS::ServiceCatalog::SearchProvisionedProductsResponse)

    @input : ::AWS::ServiceCatalog::SearchProvisionedProductsRequest

    def initialize(@client : ::AWS::ServiceCatalog::Client, input : ::AWS::ServiceCatalog::SearchProvisionedProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.page_token
      output = @client.search_provisioned_products(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.page_token = next_token
      end
      output
    end
  end
end

class AWS::ServiceCatalog::DescribePortfolioSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::GetProvisionedProductOutputsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListAcceptedPortfolioSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListBudgetsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListConstraintsForPortfolioRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListLaunchPathsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListOrganizationPortfolioAccessRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListPortfolioAccessRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListPortfoliosRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListPortfoliosForProductRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListPrincipalsForPortfolioRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListProvisionedProductPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListProvisioningArtifactsForServiceActionRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListRecordHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListResourcesForTagOptionRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListServiceActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListServiceActionsForProvisioningArtifactRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListStackInstancesForProvisionedProductRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ListTagOptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::ScanProvisionedProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::SearchProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::SearchProductsAsAdminRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end

class AWS::ServiceCatalog::SearchProvisionedProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def page_token=(value : ::String?)
    @page_token = value
  end
end
