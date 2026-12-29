module AWS::IoT::Paginators
  class GetBehaviorModelTrainingSummaries
    include ::Iterator(::AWS::IoT::GetBehaviorModelTrainingSummariesResponse)

    @input : ::AWS::IoT::GetBehaviorModelTrainingSummariesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::GetBehaviorModelTrainingSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_behavior_model_training_summaries(@input)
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

  class ListActiveViolations
    include ::Iterator(::AWS::IoT::ListActiveViolationsResponse)

    @input : ::AWS::IoT::ListActiveViolationsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListActiveViolationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_active_violations(@input)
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

  class ListAttachedPolicies
    include ::Iterator(::AWS::IoT::ListAttachedPoliciesResponse)

    @input : ::AWS::IoT::ListAttachedPoliciesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAttachedPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_attached_policies(@input)
      next_token = output.next_marker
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

  class ListAuditFindings
    include ::Iterator(::AWS::IoT::ListAuditFindingsResponse)

    @input : ::AWS::IoT::ListAuditFindingsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAuditFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audit_findings(@input)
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

  class ListAuditMitigationActionsExecutions
    include ::Iterator(::AWS::IoT::ListAuditMitigationActionsExecutionsResponse)

    @input : ::AWS::IoT::ListAuditMitigationActionsExecutionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAuditMitigationActionsExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audit_mitigation_actions_executions(@input)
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

  class ListAuditMitigationActionsTasks
    include ::Iterator(::AWS::IoT::ListAuditMitigationActionsTasksResponse)

    @input : ::AWS::IoT::ListAuditMitigationActionsTasksRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAuditMitigationActionsTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audit_mitigation_actions_tasks(@input)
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

  class ListAuditSuppressions
    include ::Iterator(::AWS::IoT::ListAuditSuppressionsResponse)

    @input : ::AWS::IoT::ListAuditSuppressionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAuditSuppressionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audit_suppressions(@input)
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

  class ListAuditTasks
    include ::Iterator(::AWS::IoT::ListAuditTasksResponse)

    @input : ::AWS::IoT::ListAuditTasksRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAuditTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_audit_tasks(@input)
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

  class ListAuthorizers
    include ::Iterator(::AWS::IoT::ListAuthorizersResponse)

    @input : ::AWS::IoT::ListAuthorizersRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListAuthorizersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_authorizers(@input)
      next_token = output.next_marker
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

  class ListBillingGroups
    include ::Iterator(::AWS::IoT::ListBillingGroupsResponse)

    @input : ::AWS::IoT::ListBillingGroupsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListBillingGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_billing_groups(@input)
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

  class ListCACertificates
    include ::Iterator(::AWS::IoT::ListCACertificatesResponse)

    @input : ::AWS::IoT::ListCACertificatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListCACertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_ca_certificates(@input)
      next_token = output.next_marker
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

  class ListCertificates
    include ::Iterator(::AWS::IoT::ListCertificatesResponse)

    @input : ::AWS::IoT::ListCertificatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_certificates(@input)
      next_token = output.next_marker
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

  class ListCertificatesByCA
    include ::Iterator(::AWS::IoT::ListCertificatesByCAResponse)

    @input : ::AWS::IoT::ListCertificatesByCARequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListCertificatesByCARequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_certificates_by_ca(@input)
      next_token = output.next_marker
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

  class ListCommandExecutions
    include ::Iterator(::AWS::IoT::ListCommandExecutionsResponse)

    @input : ::AWS::IoT::ListCommandExecutionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListCommandExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_command_executions(@input)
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

  class ListCommands
    include ::Iterator(::AWS::IoT::ListCommandsResponse)

    @input : ::AWS::IoT::ListCommandsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListCommandsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_commands(@input)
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

  class ListCustomMetrics
    include ::Iterator(::AWS::IoT::ListCustomMetricsResponse)

    @input : ::AWS::IoT::ListCustomMetricsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListCustomMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_metrics(@input)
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

  class ListDetectMitigationActionsExecutions
    include ::Iterator(::AWS::IoT::ListDetectMitigationActionsExecutionsResponse)

    @input : ::AWS::IoT::ListDetectMitigationActionsExecutionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListDetectMitigationActionsExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_detect_mitigation_actions_executions(@input)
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

  class ListDetectMitigationActionsTasks
    include ::Iterator(::AWS::IoT::ListDetectMitigationActionsTasksResponse)

    @input : ::AWS::IoT::ListDetectMitigationActionsTasksRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListDetectMitigationActionsTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_detect_mitigation_actions_tasks(@input)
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

  class ListDimensions
    include ::Iterator(::AWS::IoT::ListDimensionsResponse)

    @input : ::AWS::IoT::ListDimensionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListDimensionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dimensions(@input)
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

  class ListDomainConfigurations
    include ::Iterator(::AWS::IoT::ListDomainConfigurationsResponse)

    @input : ::AWS::IoT::ListDomainConfigurationsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListDomainConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_domain_configurations(@input)
      next_token = output.next_marker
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

  class ListFleetMetrics
    include ::Iterator(::AWS::IoT::ListFleetMetricsResponse)

    @input : ::AWS::IoT::ListFleetMetricsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListFleetMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleet_metrics(@input)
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

  class ListIndices
    include ::Iterator(::AWS::IoT::ListIndicesResponse)

    @input : ::AWS::IoT::ListIndicesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListIndicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indices(@input)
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

  class ListJobExecutionsForJob
    include ::Iterator(::AWS::IoT::ListJobExecutionsForJobResponse)

    @input : ::AWS::IoT::ListJobExecutionsForJobRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListJobExecutionsForJobRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_executions_for_job(@input)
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

  class ListJobExecutionsForThing
    include ::Iterator(::AWS::IoT::ListJobExecutionsForThingResponse)

    @input : ::AWS::IoT::ListJobExecutionsForThingRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListJobExecutionsForThingRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_executions_for_thing(@input)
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
    include ::Iterator(::AWS::IoT::ListJobsResponse)

    @input : ::AWS::IoT::ListJobsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListJobsRequest)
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

  class ListJobTemplates
    include ::Iterator(::AWS::IoT::ListJobTemplatesResponse)

    @input : ::AWS::IoT::ListJobTemplatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListJobTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_templates(@input)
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

  class ListManagedJobTemplates
    include ::Iterator(::AWS::IoT::ListManagedJobTemplatesResponse)

    @input : ::AWS::IoT::ListManagedJobTemplatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListManagedJobTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_job_templates(@input)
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

  class ListMetricValues
    include ::Iterator(::AWS::IoT::ListMetricValuesResponse)

    @input : ::AWS::IoT::ListMetricValuesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListMetricValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metric_values(@input)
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

  class ListMitigationActions
    include ::Iterator(::AWS::IoT::ListMitigationActionsResponse)

    @input : ::AWS::IoT::ListMitigationActionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListMitigationActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mitigation_actions(@input)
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

  class ListOTAUpdates
    include ::Iterator(::AWS::IoT::ListOTAUpdatesResponse)

    @input : ::AWS::IoT::ListOTAUpdatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListOTAUpdatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ota_updates(@input)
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

  class ListOutgoingCertificates
    include ::Iterator(::AWS::IoT::ListOutgoingCertificatesResponse)

    @input : ::AWS::IoT::ListOutgoingCertificatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListOutgoingCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_outgoing_certificates(@input)
      next_token = output.next_marker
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

  class ListPackages
    include ::Iterator(::AWS::IoT::ListPackagesResponse)

    @input : ::AWS::IoT::ListPackagesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPackagesRequest)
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

  class ListPackageVersions
    include ::Iterator(::AWS::IoT::ListPackageVersionsResponse)

    @input : ::AWS::IoT::ListPackageVersionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPackageVersionsRequest)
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

  class ListPolicies
    include ::Iterator(::AWS::IoT::ListPoliciesResponse)

    @input : ::AWS::IoT::ListPoliciesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_policies(@input)
      next_token = output.next_marker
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

  class ListPolicyPrincipals
    include ::Iterator(::AWS::IoT::ListPolicyPrincipalsResponse)

    @input : ::AWS::IoT::ListPolicyPrincipalsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPolicyPrincipalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_policy_principals(@input)
      next_token = output.next_marker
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

  class ListPrincipalPolicies
    include ::Iterator(::AWS::IoT::ListPrincipalPoliciesResponse)

    @input : ::AWS::IoT::ListPrincipalPoliciesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPrincipalPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_principal_policies(@input)
      next_token = output.next_marker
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

  class ListPrincipalThings
    include ::Iterator(::AWS::IoT::ListPrincipalThingsResponse)

    @input : ::AWS::IoT::ListPrincipalThingsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPrincipalThingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_principal_things(@input)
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

  class ListPrincipalThingsV2
    include ::Iterator(::AWS::IoT::ListPrincipalThingsV2Response)

    @input : ::AWS::IoT::ListPrincipalThingsV2Request

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListPrincipalThingsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_principal_things_v2(@input)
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

  class ListProvisioningTemplates
    include ::Iterator(::AWS::IoT::ListProvisioningTemplatesResponse)

    @input : ::AWS::IoT::ListProvisioningTemplatesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListProvisioningTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provisioning_templates(@input)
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

  class ListProvisioningTemplateVersions
    include ::Iterator(::AWS::IoT::ListProvisioningTemplateVersionsResponse)

    @input : ::AWS::IoT::ListProvisioningTemplateVersionsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListProvisioningTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provisioning_template_versions(@input)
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

  class ListRelatedResourcesForAuditFinding
    include ::Iterator(::AWS::IoT::ListRelatedResourcesForAuditFindingResponse)

    @input : ::AWS::IoT::ListRelatedResourcesForAuditFindingRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListRelatedResourcesForAuditFindingRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_related_resources_for_audit_finding(@input)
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

  class ListRoleAliases
    include ::Iterator(::AWS::IoT::ListRoleAliasesResponse)

    @input : ::AWS::IoT::ListRoleAliasesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListRoleAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_role_aliases(@input)
      next_token = output.next_marker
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

  class ListSbomValidationResults
    include ::Iterator(::AWS::IoT::ListSbomValidationResultsResponse)

    @input : ::AWS::IoT::ListSbomValidationResultsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListSbomValidationResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sbom_validation_results(@input)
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

  class ListScheduledAudits
    include ::Iterator(::AWS::IoT::ListScheduledAuditsResponse)

    @input : ::AWS::IoT::ListScheduledAuditsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListScheduledAuditsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scheduled_audits(@input)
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

  class ListSecurityProfiles
    include ::Iterator(::AWS::IoT::ListSecurityProfilesResponse)

    @input : ::AWS::IoT::ListSecurityProfilesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListSecurityProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profiles(@input)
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

  class ListSecurityProfilesForTarget
    include ::Iterator(::AWS::IoT::ListSecurityProfilesForTargetResponse)

    @input : ::AWS::IoT::ListSecurityProfilesForTargetRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListSecurityProfilesForTargetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_profiles_for_target(@input)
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

  class ListStreams
    include ::Iterator(::AWS::IoT::ListStreamsResponse)

    @input : ::AWS::IoT::ListStreamsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_streams(@input)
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
    include ::Iterator(::AWS::IoT::ListTagsForResourceResponse)

    @input : ::AWS::IoT::ListTagsForResourceRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListTagsForResourceRequest)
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

  class ListTargetsForPolicy
    include ::Iterator(::AWS::IoT::ListTargetsForPolicyResponse)

    @input : ::AWS::IoT::ListTargetsForPolicyRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListTargetsForPolicyRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_targets_for_policy(@input)
      next_token = output.next_marker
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

  class ListTargetsForSecurityProfile
    include ::Iterator(::AWS::IoT::ListTargetsForSecurityProfileResponse)

    @input : ::AWS::IoT::ListTargetsForSecurityProfileRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListTargetsForSecurityProfileRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_targets_for_security_profile(@input)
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

  class ListThingGroups
    include ::Iterator(::AWS::IoT::ListThingGroupsResponse)

    @input : ::AWS::IoT::ListThingGroupsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_groups(@input)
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

  class ListThingGroupsForThing
    include ::Iterator(::AWS::IoT::ListThingGroupsForThingResponse)

    @input : ::AWS::IoT::ListThingGroupsForThingRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingGroupsForThingRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_groups_for_thing(@input)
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

  class ListThingPrincipals
    include ::Iterator(::AWS::IoT::ListThingPrincipalsResponse)

    @input : ::AWS::IoT::ListThingPrincipalsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingPrincipalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_principals(@input)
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

  class ListThingPrincipalsV2
    include ::Iterator(::AWS::IoT::ListThingPrincipalsV2Response)

    @input : ::AWS::IoT::ListThingPrincipalsV2Request

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingPrincipalsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_principals_v2(@input)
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

  class ListThingRegistrationTaskReports
    include ::Iterator(::AWS::IoT::ListThingRegistrationTaskReportsResponse)

    @input : ::AWS::IoT::ListThingRegistrationTaskReportsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingRegistrationTaskReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_registration_task_reports(@input)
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

  class ListThingRegistrationTasks
    include ::Iterator(::AWS::IoT::ListThingRegistrationTasksResponse)

    @input : ::AWS::IoT::ListThingRegistrationTasksRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingRegistrationTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_registration_tasks(@input)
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

  class ListThings
    include ::Iterator(::AWS::IoT::ListThingsResponse)

    @input : ::AWS::IoT::ListThingsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_things(@input)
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

  class ListThingsInBillingGroup
    include ::Iterator(::AWS::IoT::ListThingsInBillingGroupResponse)

    @input : ::AWS::IoT::ListThingsInBillingGroupRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingsInBillingGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_things_in_billing_group(@input)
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

  class ListThingsInThingGroup
    include ::Iterator(::AWS::IoT::ListThingsInThingGroupResponse)

    @input : ::AWS::IoT::ListThingsInThingGroupRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingsInThingGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_things_in_thing_group(@input)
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

  class ListThingTypes
    include ::Iterator(::AWS::IoT::ListThingTypesResponse)

    @input : ::AWS::IoT::ListThingTypesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListThingTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thing_types(@input)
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

  class ListTopicRuleDestinations
    include ::Iterator(::AWS::IoT::ListTopicRuleDestinationsResponse)

    @input : ::AWS::IoT::ListTopicRuleDestinationsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListTopicRuleDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topic_rule_destinations(@input)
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

  class ListTopicRules
    include ::Iterator(::AWS::IoT::ListTopicRulesResponse)

    @input : ::AWS::IoT::ListTopicRulesRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListTopicRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topic_rules(@input)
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

  class ListV2LoggingLevels
    include ::Iterator(::AWS::IoT::ListV2LoggingLevelsResponse)

    @input : ::AWS::IoT::ListV2LoggingLevelsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListV2LoggingLevelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_v2_logging_levels(@input)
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

  class ListViolationEvents
    include ::Iterator(::AWS::IoT::ListViolationEventsResponse)

    @input : ::AWS::IoT::ListViolationEventsRequest

    def initialize(@client : ::AWS::IoT::Client, input : ::AWS::IoT::ListViolationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_violation_events(@input)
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

class AWS::IoT::GetBehaviorModelTrainingSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListActiveViolationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListAttachedPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListAuditFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListAuditMitigationActionsExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListAuditMitigationActionsTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListAuditSuppressionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListAuditTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListAuthorizersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListBillingGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListCACertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListCertificatesByCARequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListCommandExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListCommandsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListCustomMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListDetectMitigationActionsExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListDetectMitigationActionsTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListDimensionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListDomainConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListFleetMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListIndicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListJobExecutionsForJobRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListJobExecutionsForThingRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListJobTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListManagedJobTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListMetricValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListMitigationActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListOTAUpdatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListOutgoingCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListPackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListPackageVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListPolicyPrincipalsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListPrincipalPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListPrincipalThingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListPrincipalThingsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListProvisioningTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListProvisioningTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListRelatedResourcesForAuditFindingRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListRoleAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListSbomValidationResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListScheduledAuditsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListSecurityProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListSecurityProfilesForTargetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListTargetsForPolicyRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::IoT::ListTargetsForSecurityProfileRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingGroupsForThingRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingPrincipalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingPrincipalsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingRegistrationTaskReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingRegistrationTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingsInBillingGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingsInThingGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListThingTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListTopicRuleDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListTopicRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListV2LoggingLevelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoT::ListViolationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
