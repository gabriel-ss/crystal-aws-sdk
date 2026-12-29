module AWS::Backup::Paginators
  class ListBackupAccessPoints
    include ::Iterator(::AWS::Backup::ListBackupAccessPointsResponse)

    @input : ::AWS::Backup::ListBackupAccessPointsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupAccessPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_access_points(@input)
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

  class ListBackupAccessPointsByRecoveryPoint
    include ::Iterator(::AWS::Backup::ListBackupAccessPointsByRecoveryPointResponse)

    @input : ::AWS::Backup::ListBackupAccessPointsByRecoveryPointRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupAccessPointsByRecoveryPointRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_access_points_by_recovery_point(@input)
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

  class ListBackupAccessPointsByResource
    include ::Iterator(::AWS::Backup::ListBackupAccessPointsByResourceResponse)

    @input : ::AWS::Backup::ListBackupAccessPointsByResourceRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupAccessPointsByResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_access_points_by_resource(@input)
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

  class ListBackupJobs
    include ::Iterator(::AWS::Backup::ListBackupJobsResponse)

    @input : ::AWS::Backup::ListBackupJobsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_jobs(@input)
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

  class ListBackupJobSummaries
    include ::Iterator(::AWS::Backup::ListBackupJobSummariesResponse)

    @input : ::AWS::Backup::ListBackupJobSummariesRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupJobSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_job_summaries(@input)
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

  class ListBackupPlans
    include ::Iterator(::AWS::Backup::ListBackupPlansResponse)

    @input : ::AWS::Backup::ListBackupPlansRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_plans(@input)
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

  class ListBackupPlanTemplates
    include ::Iterator(::AWS::Backup::ListBackupPlanTemplatesResponse)

    @input : ::AWS::Backup::ListBackupPlanTemplatesRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupPlanTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_plan_templates(@input)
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

  class ListBackupPlanVersions
    include ::Iterator(::AWS::Backup::ListBackupPlanVersionsResponse)

    @input : ::AWS::Backup::ListBackupPlanVersionsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupPlanVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_plan_versions(@input)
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

  class ListBackupSelections
    include ::Iterator(::AWS::Backup::ListBackupSelectionsResponse)

    @input : ::AWS::Backup::ListBackupSelectionsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupSelectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_selections(@input)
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

  class ListBackupVaults
    include ::Iterator(::AWS::Backup::ListBackupVaultsResponse)

    @input : ::AWS::Backup::ListBackupVaultsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListBackupVaultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backup_vaults(@input)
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

  class ListCopyJobs
    include ::Iterator(::AWS::Backup::ListCopyJobsResponse)

    @input : ::AWS::Backup::ListCopyJobsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListCopyJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_copy_jobs(@input)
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

  class ListCopyJobSummaries
    include ::Iterator(::AWS::Backup::ListCopyJobSummariesResponse)

    @input : ::AWS::Backup::ListCopyJobSummariesRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListCopyJobSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_copy_job_summaries(@input)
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

  class ListFrameworks
    include ::Iterator(::AWS::Backup::ListFrameworksResponse)

    @input : ::AWS::Backup::ListFrameworksRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListFrameworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_frameworks(@input)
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

  class ListIndexedRecoveryPoints
    include ::Iterator(::AWS::Backup::ListIndexedRecoveryPointsResponse)

    @input : ::AWS::Backup::ListIndexedRecoveryPointsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListIndexedRecoveryPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indexed_recovery_points(@input)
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

  class ListLegalHolds
    include ::Iterator(::AWS::Backup::ListLegalHoldsResponse)

    @input : ::AWS::Backup::ListLegalHoldsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListLegalHoldsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_legal_holds(@input)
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

  class ListProtectedResources
    include ::Iterator(::AWS::Backup::ListProtectedResourcesResponse)

    @input : ::AWS::Backup::ListProtectedResourcesRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListProtectedResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protected_resources(@input)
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

  class ListProtectedResourcesByBackupVault
    include ::Iterator(::AWS::Backup::ListProtectedResourcesByBackupVaultResponse)

    @input : ::AWS::Backup::ListProtectedResourcesByBackupVaultRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListProtectedResourcesByBackupVaultRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_protected_resources_by_backup_vault(@input)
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

  class ListRecoveryPointsByBackupVault
    include ::Iterator(::AWS::Backup::ListRecoveryPointsByBackupVaultResponse)

    @input : ::AWS::Backup::ListRecoveryPointsByBackupVaultRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRecoveryPointsByBackupVaultRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_points_by_backup_vault(@input)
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

  class ListRecoveryPointsByLegalHold
    include ::Iterator(::AWS::Backup::ListRecoveryPointsByLegalHoldResponse)

    @input : ::AWS::Backup::ListRecoveryPointsByLegalHoldRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRecoveryPointsByLegalHoldRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_points_by_legal_hold(@input)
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

  class ListRecoveryPointsByResource
    include ::Iterator(::AWS::Backup::ListRecoveryPointsByResourceResponse)

    @input : ::AWS::Backup::ListRecoveryPointsByResourceRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRecoveryPointsByResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_points_by_resource(@input)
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

  class ListReportJobs
    include ::Iterator(::AWS::Backup::ListReportJobsResponse)

    @input : ::AWS::Backup::ListReportJobsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListReportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_report_jobs(@input)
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

  class ListReportPlans
    include ::Iterator(::AWS::Backup::ListReportPlansResponse)

    @input : ::AWS::Backup::ListReportPlansRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListReportPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_report_plans(@input)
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

  class ListRestoreAccessBackupVaults
    include ::Iterator(::AWS::Backup::ListRestoreAccessBackupVaultsResponse)

    @input : ::AWS::Backup::ListRestoreAccessBackupVaultsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRestoreAccessBackupVaultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_restore_access_backup_vaults(@input)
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

  class ListRestoreJobs
    include ::Iterator(::AWS::Backup::ListRestoreJobsResponse)

    @input : ::AWS::Backup::ListRestoreJobsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRestoreJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_restore_jobs(@input)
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

  class ListRestoreJobsByProtectedResource
    include ::Iterator(::AWS::Backup::ListRestoreJobsByProtectedResourceResponse)

    @input : ::AWS::Backup::ListRestoreJobsByProtectedResourceRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRestoreJobsByProtectedResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_restore_jobs_by_protected_resource(@input)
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

  class ListRestoreJobSummaries
    include ::Iterator(::AWS::Backup::ListRestoreJobSummariesResponse)

    @input : ::AWS::Backup::ListRestoreJobSummariesRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRestoreJobSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_restore_job_summaries(@input)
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

  class ListRestoreTestingPlans
    include ::Iterator(::AWS::Backup::ListRestoreTestingPlansResponse)

    @input : ::AWS::Backup::ListRestoreTestingPlansRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRestoreTestingPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_restore_testing_plans(@input)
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

  class ListRestoreTestingSelections
    include ::Iterator(::AWS::Backup::ListRestoreTestingSelectionsResponse)

    @input : ::AWS::Backup::ListRestoreTestingSelectionsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListRestoreTestingSelectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_restore_testing_selections(@input)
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

  class ListScanJobs
    include ::Iterator(::AWS::Backup::ListScanJobsResponse)

    @input : ::AWS::Backup::ListScanJobsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListScanJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scan_jobs(@input)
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

  class ListScanJobSummaries
    include ::Iterator(::AWS::Backup::ListScanJobSummariesResponse)

    @input : ::AWS::Backup::ListScanJobSummariesRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListScanJobSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scan_job_summaries(@input)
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

  class ListTags
    include ::Iterator(::AWS::Backup::ListTagsResponse)

    @input : ::AWS::Backup::ListTagsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags(@input)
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

  class ListTieringConfigurations
    include ::Iterator(::AWS::Backup::ListTieringConfigurationsResponse)

    @input : ::AWS::Backup::ListTieringConfigurationsRequest

    def initialize(@client : ::AWS::Backup::Client, input : ::AWS::Backup::ListTieringConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tiering_configurations(@input)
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

class AWS::Backup::ListBackupAccessPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupAccessPointsByRecoveryPointRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupAccessPointsByResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupJobSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupPlanTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupPlanVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupSelectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListBackupVaultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListCopyJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListCopyJobSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListFrameworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListIndexedRecoveryPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListLegalHoldsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListProtectedResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListProtectedResourcesByBackupVaultRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRecoveryPointsByBackupVaultRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRecoveryPointsByLegalHoldRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRecoveryPointsByResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListReportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListReportPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRestoreAccessBackupVaultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRestoreJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRestoreJobsByProtectedResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRestoreJobSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRestoreTestingPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListRestoreTestingSelectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListScanJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListScanJobSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Backup::ListTieringConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
