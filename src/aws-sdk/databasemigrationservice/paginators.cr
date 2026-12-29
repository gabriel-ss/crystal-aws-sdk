module AWS::DatabaseMigrationService::Paginators
  class DescribeApplicableIndividualAssessments
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeApplicableIndividualAssessmentsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeApplicableIndividualAssessmentsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeApplicableIndividualAssessmentsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_applicable_individual_assessments(@input)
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

  class DescribeCertificates
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeCertificatesResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeCertificatesMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeCertificatesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_certificates(@input)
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

  class DescribeConnections
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeConnectionsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeConnectionsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeConnectionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_connections(@input)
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

  class DescribeDataMigrations
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeDataMigrationsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeDataMigrationsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeDataMigrationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_migrations(@input)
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

  class DescribeDataProviders
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeDataProvidersResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeDataProvidersMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeDataProvidersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_providers(@input)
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

  class DescribeEndpoints
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeEndpointsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeEndpointsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeEndpointsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_endpoints(@input)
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

  class DescribeEndpointSettings
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeEndpointSettingsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeEndpointSettingsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeEndpointSettingsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_endpoint_settings(@input)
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

  class DescribeEndpointTypes
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeEndpointTypesResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeEndpointTypesMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeEndpointTypesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_endpoint_types(@input)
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

  class DescribeEngineVersions
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeEngineVersionsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeEngineVersionsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeEngineVersionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_engine_versions(@input)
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

  class DescribeEvents
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeEventsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeEventsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeEventsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_events(@input)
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

  class DescribeEventSubscriptions
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeEventSubscriptionsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeEventSubscriptionsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeEventSubscriptionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_event_subscriptions(@input)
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

  class DescribeExtensionPackAssociations
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeExtensionPackAssociationsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeExtensionPackAssociationsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeExtensionPackAssociationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_extension_pack_associations(@input)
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

  class DescribeFleetAdvisorCollectors
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeFleetAdvisorCollectorsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorCollectorsRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorCollectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_advisor_collectors(@input)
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

  class DescribeFleetAdvisorDatabases
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeFleetAdvisorDatabasesResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorDatabasesRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorDatabasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_advisor_databases(@input)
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

  class DescribeFleetAdvisorLsaAnalysis
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeFleetAdvisorLsaAnalysisResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorLsaAnalysisRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorLsaAnalysisRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_advisor_lsa_analysis(@input)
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

  class DescribeFleetAdvisorSchemaObjectSummary
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemaObjectSummaryResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemaObjectSummaryRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemaObjectSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_advisor_schema_object_summary(@input)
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

  class DescribeFleetAdvisorSchemas
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemasResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemasRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_fleet_advisor_schemas(@input)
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

  class DescribeInstanceProfiles
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeInstanceProfilesResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeInstanceProfilesMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeInstanceProfilesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_instance_profiles(@input)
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

  class DescribeMetadataModelAssessments
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelAssessmentsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelAssessmentsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelAssessmentsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_assessments(@input)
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

  class DescribeMetadataModelChildren
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelChildrenResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelChildrenMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelChildrenMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_children(@input)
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

  class DescribeMetadataModelConversions
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelConversionsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelConversionsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelConversionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_conversions(@input)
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

  class DescribeMetadataModelCreations
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelCreationsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelCreationsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelCreationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_creations(@input)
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

  class DescribeMetadataModelExportsAsScript
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelExportsAsScriptResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsAsScriptMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsAsScriptMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_exports_as_script(@input)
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

  class DescribeMetadataModelExportsToTarget
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelExportsToTargetResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsToTargetMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelExportsToTargetMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_exports_to_target(@input)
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

  class DescribeMetadataModelImports
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMetadataModelImportsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMetadataModelImportsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMetadataModelImportsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_metadata_model_imports(@input)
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

  class DescribeMigrationProjects
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeMigrationProjectsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeMigrationProjectsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeMigrationProjectsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_migration_projects(@input)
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

  class DescribeOrderableReplicationInstances
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeOrderableReplicationInstancesResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeOrderableReplicationInstancesMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeOrderableReplicationInstancesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_orderable_replication_instances(@input)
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

  class DescribePendingMaintenanceActions
    include ::Iterator(::AWS::DatabaseMigrationService::DescribePendingMaintenanceActionsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribePendingMaintenanceActionsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribePendingMaintenanceActionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_pending_maintenance_actions(@input)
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

  class DescribeRecommendationLimitations
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeRecommendationLimitationsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeRecommendationLimitationsRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeRecommendationLimitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_recommendation_limitations(@input)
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

  class DescribeRecommendations
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeRecommendationsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeRecommendationsRequest

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_recommendations(@input)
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

  class DescribeReplicationConfigs
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationConfigsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationConfigsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationConfigsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_configs(@input)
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

  class DescribeReplicationInstances
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationInstancesResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationInstancesMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationInstancesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_instances(@input)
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

  class DescribeReplicationInstanceTaskLogs
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationInstanceTaskLogsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationInstanceTaskLogsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationInstanceTaskLogsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_instance_task_logs(@input)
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

  class DescribeReplications
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replications(@input)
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

  class DescribeReplicationSubnetGroups
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationSubnetGroupsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationSubnetGroupsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationSubnetGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_subnet_groups(@input)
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

  class DescribeReplicationTableStatistics
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationTableStatisticsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationTableStatisticsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationTableStatisticsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_table_statistics(@input)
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

  class DescribeReplicationTaskAssessmentResults
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentResultsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentResultsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentResultsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_task_assessment_results(@input)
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

  class DescribeReplicationTaskAssessmentRuns
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentRunsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentRunsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentRunsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_task_assessment_runs(@input)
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

  class DescribeReplicationTaskIndividualAssessments
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationTaskIndividualAssessmentsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationTaskIndividualAssessmentsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationTaskIndividualAssessmentsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_task_individual_assessments(@input)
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

  class DescribeReplicationTasks
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeReplicationTasksResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeReplicationTasksMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeReplicationTasksMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_replication_tasks(@input)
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

  class DescribeSchemas
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeSchemasResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeSchemasMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeSchemasMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_schemas(@input)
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

  class DescribeTableStatistics
    include ::Iterator(::AWS::DatabaseMigrationService::DescribeTableStatisticsResponse)

    @input : ::AWS::DatabaseMigrationService::DescribeTableStatisticsMessage

    def initialize(@client : ::AWS::DatabaseMigrationService::Client, input : ::AWS::DatabaseMigrationService::DescribeTableStatisticsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_table_statistics(@input)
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

class AWS::DatabaseMigrationService::DescribeApplicableIndividualAssessmentsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeCertificatesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeConnectionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeDataMigrationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeDataProvidersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeEndpointsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeEndpointSettingsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeEndpointTypesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeEngineVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeEventSubscriptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeExtensionPackAssociationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeFleetAdvisorCollectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeFleetAdvisorDatabasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeFleetAdvisorLsaAnalysisRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemaObjectSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeFleetAdvisorSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeInstanceProfilesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelAssessmentsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelChildrenMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelConversionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelCreationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelExportsAsScriptMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelExportsToTargetMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMetadataModelImportsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeMigrationProjectsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeOrderableReplicationInstancesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribePendingMaintenanceActionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeRecommendationLimitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationConfigsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationInstancesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationInstanceTaskLogsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationSubnetGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationTableStatisticsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentResultsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationTaskAssessmentRunsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationTaskIndividualAssessmentsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeReplicationTasksMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeSchemasMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::DatabaseMigrationService::DescribeTableStatisticsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
