module AWS::ConfigService::Paginators
  class DescribeAggregateComplianceByConfigRules
    include ::Iterator(::AWS::ConfigService::DescribeAggregateComplianceByConfigRulesResponse)

    @input : ::AWS::ConfigService::DescribeAggregateComplianceByConfigRulesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeAggregateComplianceByConfigRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_aggregate_compliance_by_config_rules(@input)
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

  class DescribeAggregateComplianceByConformancePacks
    include ::Iterator(::AWS::ConfigService::DescribeAggregateComplianceByConformancePacksResponse)

    @input : ::AWS::ConfigService::DescribeAggregateComplianceByConformancePacksRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeAggregateComplianceByConformancePacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_aggregate_compliance_by_conformance_packs(@input)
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

  class DescribeAggregationAuthorizations
    include ::Iterator(::AWS::ConfigService::DescribeAggregationAuthorizationsResponse)

    @input : ::AWS::ConfigService::DescribeAggregationAuthorizationsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeAggregationAuthorizationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_aggregation_authorizations(@input)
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

  class DescribeComplianceByConfigRule
    include ::Iterator(::AWS::ConfigService::DescribeComplianceByConfigRuleResponse)

    @input : ::AWS::ConfigService::DescribeComplianceByConfigRuleRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeComplianceByConfigRuleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_compliance_by_config_rule(@input)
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

  class DescribeComplianceByResource
    include ::Iterator(::AWS::ConfigService::DescribeComplianceByResourceResponse)

    @input : ::AWS::ConfigService::DescribeComplianceByResourceRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeComplianceByResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_compliance_by_resource(@input)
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

  class DescribeConfigRuleEvaluationStatus
    include ::Iterator(::AWS::ConfigService::DescribeConfigRuleEvaluationStatusResponse)

    @input : ::AWS::ConfigService::DescribeConfigRuleEvaluationStatusRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConfigRuleEvaluationStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_config_rule_evaluation_status(@input)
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

  class DescribeConfigRules
    include ::Iterator(::AWS::ConfigService::DescribeConfigRulesResponse)

    @input : ::AWS::ConfigService::DescribeConfigRulesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConfigRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_config_rules(@input)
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

  class DescribeConfigurationAggregators
    include ::Iterator(::AWS::ConfigService::DescribeConfigurationAggregatorsResponse)

    @input : ::AWS::ConfigService::DescribeConfigurationAggregatorsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConfigurationAggregatorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_configuration_aggregators(@input)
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

  class DescribeConfigurationAggregatorSourcesStatus
    include ::Iterator(::AWS::ConfigService::DescribeConfigurationAggregatorSourcesStatusResponse)

    @input : ::AWS::ConfigService::DescribeConfigurationAggregatorSourcesStatusRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConfigurationAggregatorSourcesStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_configuration_aggregator_sources_status(@input)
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

  class DescribeConformancePackCompliance
    include ::Iterator(::AWS::ConfigService::DescribeConformancePackComplianceResponse)

    @input : ::AWS::ConfigService::DescribeConformancePackComplianceRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConformancePackComplianceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_conformance_pack_compliance(@input)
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

  class DescribeConformancePacks
    include ::Iterator(::AWS::ConfigService::DescribeConformancePacksResponse)

    @input : ::AWS::ConfigService::DescribeConformancePacksRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConformancePacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_conformance_packs(@input)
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

  class DescribeConformancePackStatus
    include ::Iterator(::AWS::ConfigService::DescribeConformancePackStatusResponse)

    @input : ::AWS::ConfigService::DescribeConformancePackStatusRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeConformancePackStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_conformance_pack_status(@input)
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

  class DescribeOrganizationConfigRules
    include ::Iterator(::AWS::ConfigService::DescribeOrganizationConfigRulesResponse)

    @input : ::AWS::ConfigService::DescribeOrganizationConfigRulesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeOrganizationConfigRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_organization_config_rules(@input)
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

  class DescribeOrganizationConfigRuleStatuses
    include ::Iterator(::AWS::ConfigService::DescribeOrganizationConfigRuleStatusesResponse)

    @input : ::AWS::ConfigService::DescribeOrganizationConfigRuleStatusesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeOrganizationConfigRuleStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_organization_config_rule_statuses(@input)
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

  class DescribeOrganizationConformancePacks
    include ::Iterator(::AWS::ConfigService::DescribeOrganizationConformancePacksResponse)

    @input : ::AWS::ConfigService::DescribeOrganizationConformancePacksRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeOrganizationConformancePacksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_organization_conformance_packs(@input)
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

  class DescribeOrganizationConformancePackStatuses
    include ::Iterator(::AWS::ConfigService::DescribeOrganizationConformancePackStatusesResponse)

    @input : ::AWS::ConfigService::DescribeOrganizationConformancePackStatusesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeOrganizationConformancePackStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_organization_conformance_pack_statuses(@input)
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

  class DescribePendingAggregationRequests
    include ::Iterator(::AWS::ConfigService::DescribePendingAggregationRequestsResponse)

    @input : ::AWS::ConfigService::DescribePendingAggregationRequestsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribePendingAggregationRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_pending_aggregation_requests(@input)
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

  class DescribeRemediationExceptions
    include ::Iterator(::AWS::ConfigService::DescribeRemediationExceptionsResponse)

    @input : ::AWS::ConfigService::DescribeRemediationExceptionsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeRemediationExceptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_remediation_exceptions(@input)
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

  class DescribeRemediationExecutionStatus
    include ::Iterator(::AWS::ConfigService::DescribeRemediationExecutionStatusResponse)

    @input : ::AWS::ConfigService::DescribeRemediationExecutionStatusRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeRemediationExecutionStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_remediation_execution_status(@input)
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

  class DescribeRetentionConfigurations
    include ::Iterator(::AWS::ConfigService::DescribeRetentionConfigurationsResponse)

    @input : ::AWS::ConfigService::DescribeRetentionConfigurationsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::DescribeRetentionConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_retention_configurations(@input)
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

  class GetAggregateComplianceDetailsByConfigRule
    include ::Iterator(::AWS::ConfigService::GetAggregateComplianceDetailsByConfigRuleResponse)

    @input : ::AWS::ConfigService::GetAggregateComplianceDetailsByConfigRuleRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetAggregateComplianceDetailsByConfigRuleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_aggregate_compliance_details_by_config_rule(@input)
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

  class GetAggregateConfigRuleComplianceSummary
    include ::Iterator(::AWS::ConfigService::GetAggregateConfigRuleComplianceSummaryResponse)

    @input : ::AWS::ConfigService::GetAggregateConfigRuleComplianceSummaryRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetAggregateConfigRuleComplianceSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_aggregate_config_rule_compliance_summary(@input)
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

  class GetAggregateConformancePackComplianceSummary
    include ::Iterator(::AWS::ConfigService::GetAggregateConformancePackComplianceSummaryResponse)

    @input : ::AWS::ConfigService::GetAggregateConformancePackComplianceSummaryRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetAggregateConformancePackComplianceSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_aggregate_conformance_pack_compliance_summary(@input)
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

  class GetAggregateDiscoveredResourceCounts
    include ::Iterator(::AWS::ConfigService::GetAggregateDiscoveredResourceCountsResponse)

    @input : ::AWS::ConfigService::GetAggregateDiscoveredResourceCountsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetAggregateDiscoveredResourceCountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_aggregate_discovered_resource_counts(@input)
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

  class GetComplianceDetailsByConfigRule
    include ::Iterator(::AWS::ConfigService::GetComplianceDetailsByConfigRuleResponse)

    @input : ::AWS::ConfigService::GetComplianceDetailsByConfigRuleRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetComplianceDetailsByConfigRuleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_compliance_details_by_config_rule(@input)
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

  class GetComplianceDetailsByResource
    include ::Iterator(::AWS::ConfigService::GetComplianceDetailsByResourceResponse)

    @input : ::AWS::ConfigService::GetComplianceDetailsByResourceRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetComplianceDetailsByResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_compliance_details_by_resource(@input)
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

  class GetConformancePackComplianceDetails
    include ::Iterator(::AWS::ConfigService::GetConformancePackComplianceDetailsResponse)

    @input : ::AWS::ConfigService::GetConformancePackComplianceDetailsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetConformancePackComplianceDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_conformance_pack_compliance_details(@input)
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

  class GetConformancePackComplianceSummary
    include ::Iterator(::AWS::ConfigService::GetConformancePackComplianceSummaryResponse)

    @input : ::AWS::ConfigService::GetConformancePackComplianceSummaryRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetConformancePackComplianceSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_conformance_pack_compliance_summary(@input)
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

  class GetDiscoveredResourceCounts
    include ::Iterator(::AWS::ConfigService::GetDiscoveredResourceCountsResponse)

    @input : ::AWS::ConfigService::GetDiscoveredResourceCountsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetDiscoveredResourceCountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_discovered_resource_counts(@input)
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

  class GetOrganizationConfigRuleDetailedStatus
    include ::Iterator(::AWS::ConfigService::GetOrganizationConfigRuleDetailedStatusResponse)

    @input : ::AWS::ConfigService::GetOrganizationConfigRuleDetailedStatusRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetOrganizationConfigRuleDetailedStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_organization_config_rule_detailed_status(@input)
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

  class GetOrganizationConformancePackDetailedStatus
    include ::Iterator(::AWS::ConfigService::GetOrganizationConformancePackDetailedStatusResponse)

    @input : ::AWS::ConfigService::GetOrganizationConformancePackDetailedStatusRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetOrganizationConformancePackDetailedStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_organization_conformance_pack_detailed_status(@input)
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

  class GetResourceConfigHistory
    include ::Iterator(::AWS::ConfigService::GetResourceConfigHistoryResponse)

    @input : ::AWS::ConfigService::GetResourceConfigHistoryRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::GetResourceConfigHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_config_history(@input)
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

  class ListAggregateDiscoveredResources
    include ::Iterator(::AWS::ConfigService::ListAggregateDiscoveredResourcesResponse)

    @input : ::AWS::ConfigService::ListAggregateDiscoveredResourcesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListAggregateDiscoveredResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aggregate_discovered_resources(@input)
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

  class ListConfigurationRecorders
    include ::Iterator(::AWS::ConfigService::ListConfigurationRecordersResponse)

    @input : ::AWS::ConfigService::ListConfigurationRecordersRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListConfigurationRecordersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_recorders(@input)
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

  class ListConformancePackComplianceScores
    include ::Iterator(::AWS::ConfigService::ListConformancePackComplianceScoresResponse)

    @input : ::AWS::ConfigService::ListConformancePackComplianceScoresRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListConformancePackComplianceScoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_conformance_pack_compliance_scores(@input)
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

  class ListConnectors
    include ::Iterator(::AWS::ConfigService::ListConnectorsResponse)

    @input : ::AWS::ConfigService::ListConnectorsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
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

  class ListDiscoveredResources
    include ::Iterator(::AWS::ConfigService::ListDiscoveredResourcesResponse)

    @input : ::AWS::ConfigService::ListDiscoveredResourcesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListDiscoveredResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discovered_resources(@input)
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

  class ListResourceEvaluations
    include ::Iterator(::AWS::ConfigService::ListResourceEvaluationsResponse)

    @input : ::AWS::ConfigService::ListResourceEvaluationsRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListResourceEvaluationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_evaluations(@input)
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

  class ListStoredQueries
    include ::Iterator(::AWS::ConfigService::ListStoredQueriesResponse)

    @input : ::AWS::ConfigService::ListStoredQueriesRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListStoredQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stored_queries(@input)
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
    include ::Iterator(::AWS::ConfigService::ListTagsForResourceResponse)

    @input : ::AWS::ConfigService::ListTagsForResourceRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::ListTagsForResourceRequest)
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

  class SelectAggregateResourceConfig
    include ::Iterator(::AWS::ConfigService::SelectAggregateResourceConfigResponse)

    @input : ::AWS::ConfigService::SelectAggregateResourceConfigRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::SelectAggregateResourceConfigRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.select_aggregate_resource_config(@input)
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

  class SelectResourceConfig
    include ::Iterator(::AWS::ConfigService::SelectResourceConfigResponse)

    @input : ::AWS::ConfigService::SelectResourceConfigRequest

    def initialize(@client : ::AWS::ConfigService::Client, input : ::AWS::ConfigService::SelectResourceConfigRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.select_resource_config(@input)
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

class AWS::ConfigService::DescribeAggregateComplianceByConfigRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeAggregateComplianceByConformancePacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeAggregationAuthorizationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeComplianceByConfigRuleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeComplianceByResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConfigRuleEvaluationStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConfigRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConfigurationAggregatorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConfigurationAggregatorSourcesStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConformancePackComplianceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConformancePacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeConformancePackStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeOrganizationConfigRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeOrganizationConfigRuleStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeOrganizationConformancePacksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeOrganizationConformancePackStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribePendingAggregationRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeRemediationExceptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeRemediationExecutionStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::DescribeRetentionConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetAggregateComplianceDetailsByConfigRuleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetAggregateConfigRuleComplianceSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetAggregateConformancePackComplianceSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetAggregateDiscoveredResourceCountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetComplianceDetailsByConfigRuleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetComplianceDetailsByResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetConformancePackComplianceDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetConformancePackComplianceSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetDiscoveredResourceCountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetOrganizationConfigRuleDetailedStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetOrganizationConformancePackDetailedStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::GetResourceConfigHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListAggregateDiscoveredResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListConfigurationRecordersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListConformancePackComplianceScoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListDiscoveredResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListResourceEvaluationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListStoredQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::SelectAggregateResourceConfigRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConfigService::SelectResourceConfigRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
