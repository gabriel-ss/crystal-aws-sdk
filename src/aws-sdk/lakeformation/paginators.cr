module AWS::LakeFormation::Paginators
  class GetEffectivePermissionsForPath
    include ::Iterator(::AWS::LakeFormation::GetEffectivePermissionsForPathResponse)

    @input : ::AWS::LakeFormation::GetEffectivePermissionsForPathRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::GetEffectivePermissionsForPathRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_effective_permissions_for_path(@input)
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

  class GetTableObjects
    include ::Iterator(::AWS::LakeFormation::GetTableObjectsResponse)

    @input : ::AWS::LakeFormation::GetTableObjectsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::GetTableObjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_table_objects(@input)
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

  class GetWorkUnits
    include ::Iterator(::AWS::LakeFormation::GetWorkUnitsResponse)

    @input : ::AWS::LakeFormation::GetWorkUnitsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::GetWorkUnitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_work_units(@input)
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

  class ListDataCellsFilter
    include ::Iterator(::AWS::LakeFormation::ListDataCellsFilterResponse)

    @input : ::AWS::LakeFormation::ListDataCellsFilterRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListDataCellsFilterRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_cells_filter(@input)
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

  class ListLakeFormationOptIns
    include ::Iterator(::AWS::LakeFormation::ListLakeFormationOptInsResponse)

    @input : ::AWS::LakeFormation::ListLakeFormationOptInsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListLakeFormationOptInsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lake_formation_opt_ins(@input)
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

  class ListLFTagExpressions
    include ::Iterator(::AWS::LakeFormation::ListLFTagExpressionsResponse)

    @input : ::AWS::LakeFormation::ListLFTagExpressionsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListLFTagExpressionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lf_tag_expressions(@input)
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

  class ListLFTags
    include ::Iterator(::AWS::LakeFormation::ListLFTagsResponse)

    @input : ::AWS::LakeFormation::ListLFTagsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListLFTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lf_tags(@input)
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

  class ListPermissions
    include ::Iterator(::AWS::LakeFormation::ListPermissionsResponse)

    @input : ::AWS::LakeFormation::ListPermissionsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_permissions(@input)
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

  class ListResources
    include ::Iterator(::AWS::LakeFormation::ListResourcesResponse)

    @input : ::AWS::LakeFormation::ListResourcesRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources(@input)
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

  class ListRLSPolicies
    include ::Iterator(::AWS::LakeFormation::ListRLSPoliciesResponse)

    @input : ::AWS::LakeFormation::ListRLSPoliciesRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListRLSPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rls_policies(@input)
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

  class ListRLSPolicyAttachments
    include ::Iterator(::AWS::LakeFormation::ListRLSPolicyAttachmentsResponse)

    @input : ::AWS::LakeFormation::ListRLSPolicyAttachmentsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListRLSPolicyAttachmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rls_policy_attachments(@input)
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

  class ListTableStorageOptimizers
    include ::Iterator(::AWS::LakeFormation::ListTableStorageOptimizersResponse)

    @input : ::AWS::LakeFormation::ListTableStorageOptimizersRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListTableStorageOptimizersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_table_storage_optimizers(@input)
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

  class ListTransactions
    include ::Iterator(::AWS::LakeFormation::ListTransactionsResponse)

    @input : ::AWS::LakeFormation::ListTransactionsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::ListTransactionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_transactions(@input)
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

  class SearchDatabasesByLFTags
    include ::Iterator(::AWS::LakeFormation::SearchDatabasesByLFTagsResponse)

    @input : ::AWS::LakeFormation::SearchDatabasesByLFTagsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::SearchDatabasesByLFTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_databases_by_lf_tags(@input)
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

  class SearchTablesByLFTags
    include ::Iterator(::AWS::LakeFormation::SearchTablesByLFTagsResponse)

    @input : ::AWS::LakeFormation::SearchTablesByLFTagsRequest

    def initialize(@client : ::AWS::LakeFormation::Client, input : ::AWS::LakeFormation::SearchTablesByLFTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_tables_by_lf_tags(@input)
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

class AWS::LakeFormation::GetEffectivePermissionsForPathRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::GetTableObjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::GetWorkUnitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListDataCellsFilterRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListLakeFormationOptInsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListLFTagExpressionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListLFTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListRLSPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListRLSPolicyAttachmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListTableStorageOptimizersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::ListTransactionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::SearchDatabasesByLFTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LakeFormation::SearchTablesByLFTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
