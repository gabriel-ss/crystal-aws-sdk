module AWS::DataZone::Paginators
  class ListAccountPools
    include ::Iterator(::AWS::DataZone::ListAccountPoolsResponse)

    @input : ::AWS::DataZone::ListAccountPoolsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListAccountPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_pools(@input)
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

  class ListAccountsInAccountPool
    include ::Iterator(::AWS::DataZone::ListAccountsInAccountPoolResponse)

    @input : ::AWS::DataZone::ListAccountsInAccountPoolRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListAccountsInAccountPoolRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts_in_account_pool(@input)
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

  class ListAssetFilters
    include ::Iterator(::AWS::DataZone::ListAssetFiltersResponse)

    @input : ::AWS::DataZone::ListAssetFiltersRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListAssetFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_filters(@input)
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

  class ListAssetRevisions
    include ::Iterator(::AWS::DataZone::ListAssetRevisionsResponse)

    @input : ::AWS::DataZone::ListAssetRevisionsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListAssetRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_revisions(@input)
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

  class ListConnections
    include ::Iterator(::AWS::DataZone::ListConnectionsResponse)

    @input : ::AWS::DataZone::ListConnectionsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connections(@input)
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

  class ListDataProductRevisions
    include ::Iterator(::AWS::DataZone::ListDataProductRevisionsResponse)

    @input : ::AWS::DataZone::ListDataProductRevisionsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDataProductRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_product_revisions(@input)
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

  class ListDataSourceRunActivities
    include ::Iterator(::AWS::DataZone::ListDataSourceRunActivitiesResponse)

    @input : ::AWS::DataZone::ListDataSourceRunActivitiesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDataSourceRunActivitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_source_run_activities(@input)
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

  class ListDesignations
    include ::Iterator(::AWS::DataZone::ListDesignationsResponse)

    @input : ::AWS::DataZone::ListDesignationsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDesignationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_designations(@input)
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

  class ListEntityOwners
    include ::Iterator(::AWS::DataZone::ListEntityOwnersResponse)

    @input : ::AWS::DataZone::ListEntityOwnersRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListEntityOwnersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_owners(@input)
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

  class ListEnvironmentActions
    include ::Iterator(::AWS::DataZone::ListEnvironmentActionsResponse)

    @input : ::AWS::DataZone::ListEnvironmentActionsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListEnvironmentActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_actions(@input)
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

  class ListEnvironmentBlueprints
    include ::Iterator(::AWS::DataZone::ListEnvironmentBlueprintsResponse)

    @input : ::AWS::DataZone::ListEnvironmentBlueprintsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListEnvironmentBlueprintsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_blueprints(@input)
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

  class ListEnvironmentProfiles
    include ::Iterator(::AWS::DataZone::ListEnvironmentProfilesResponse)

    @input : ::AWS::DataZone::ListEnvironmentProfilesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListEnvironmentProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_profiles(@input)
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

  class ListEnvironments
    include ::Iterator(::AWS::DataZone::ListEnvironmentsResponse)

    @input : ::AWS::DataZone::ListEnvironmentsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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
    include ::Iterator(::AWS::DataZone::ListJobRunsResponse)

    @input : ::AWS::DataZone::ListJobRunsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListJobRunsRequest)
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

  class ListLineageEvents
    include ::Iterator(::AWS::DataZone::ListLineageEventsResponse)

    @input : ::AWS::DataZone::ListLineageEventsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListLineageEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lineage_events(@input)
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

  class ListLineageNodeHistory
    include ::Iterator(::AWS::DataZone::ListLineageNodeHistoryResponse)

    @input : ::AWS::DataZone::ListLineageNodeHistoryRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListLineageNodeHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lineage_node_history(@input)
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

  class ListNotifications
    include ::Iterator(::AWS::DataZone::ListNotificationsResponse)

    @input : ::AWS::DataZone::ListNotificationsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListNotificationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notifications(@input)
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

  class ListPolicyGrants
    include ::Iterator(::AWS::DataZone::ListPolicyGrantsResponse)

    @input : ::AWS::DataZone::ListPolicyGrantsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListPolicyGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_policy_grants(@input)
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

  class ListProjectMemberships
    include ::Iterator(::AWS::DataZone::ListProjectMembershipsResponse)

    @input : ::AWS::DataZone::ListProjectMembershipsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListProjectMembershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_project_memberships(@input)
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

  class ListProjectProfiles
    include ::Iterator(::AWS::DataZone::ListProjectProfilesResponse)

    @input : ::AWS::DataZone::ListProjectProfilesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListProjectProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_project_profiles(@input)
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
    include ::Iterator(::AWS::DataZone::ListProjectsResponse)

    @input : ::AWS::DataZone::ListProjectsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListProjectsRequest)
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

  class ListSubscriptionGrants
    include ::Iterator(::AWS::DataZone::ListSubscriptionGrantsResponse)

    @input : ::AWS::DataZone::ListSubscriptionGrantsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListSubscriptionGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscription_grants(@input)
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

  class ListSubscriptionRequests
    include ::Iterator(::AWS::DataZone::ListSubscriptionRequestsResponse)

    @input : ::AWS::DataZone::ListSubscriptionRequestsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListSubscriptionRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscription_requests(@input)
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

  class ListSubscriptions
    include ::Iterator(::AWS::DataZone::ListSubscriptionsResponse)

    @input : ::AWS::DataZone::ListSubscriptionsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscriptions(@input)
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

  class ListSubscriptionTargets
    include ::Iterator(::AWS::DataZone::ListSubscriptionTargetsResponse)

    @input : ::AWS::DataZone::ListSubscriptionTargetsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListSubscriptionTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscription_targets(@input)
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

  class ListTimeSeriesDataPoints
    include ::Iterator(::AWS::DataZone::ListTimeSeriesDataPointsResponse)

    @input : ::AWS::DataZone::ListTimeSeriesDataPointsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListTimeSeriesDataPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_time_series_data_points(@input)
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

  class QueryGraph
    include ::Iterator(::AWS::DataZone::QueryGraphResponse)

    @input : ::AWS::DataZone::QueryGraphRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::QueryGraphRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.query_graph(@input)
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

  class Search
    include ::Iterator(::AWS::DataZone::SearchResponse)

    @input : ::AWS::DataZone::SearchRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::SearchRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search(@input)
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

  class SearchGroupProfiles
    include ::Iterator(::AWS::DataZone::SearchGroupProfilesResponse)

    @input : ::AWS::DataZone::SearchGroupProfilesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::SearchGroupProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_group_profiles(@input)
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

  class SearchListings
    include ::Iterator(::AWS::DataZone::SearchListingsResponse)

    @input : ::AWS::DataZone::SearchListingsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::SearchListingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_listings(@input)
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

  class SearchTypes
    include ::Iterator(::AWS::DataZone::SearchTypesResponse)

    @input : ::AWS::DataZone::SearchTypesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::SearchTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_types(@input)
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

  class SearchUserProfiles
    include ::Iterator(::AWS::DataZone::SearchUserProfilesResponse)

    @input : ::AWS::DataZone::SearchUserProfilesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::SearchUserProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_user_profiles(@input)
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

  class ListDataSources
    include ::Iterator(::AWS::DataZone::ListDataSourcesResponse)

    @input : ::AWS::DataZone::ListDataSourcesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sources(@input)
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

  class ListDataSourceRuns
    include ::Iterator(::AWS::DataZone::ListDataSourceRunsResponse)

    @input : ::AWS::DataZone::ListDataSourceRunsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDataSourceRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_source_runs(@input)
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

  class ListDomains
    include ::Iterator(::AWS::DataZone::ListDomainsResponse)

    @input : ::AWS::DataZone::ListDomainsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains(@input)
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

  class ListDomainUnitsForParent
    include ::Iterator(::AWS::DataZone::ListDomainUnitsForParentResponse)

    @input : ::AWS::DataZone::ListDomainUnitsForParentRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListDomainUnitsForParentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_units_for_parent(@input)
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

  class ListEnvironmentBlueprintConfigurations
    include ::Iterator(::AWS::DataZone::ListEnvironmentBlueprintConfigurationsResponse)

    @input : ::AWS::DataZone::ListEnvironmentBlueprintConfigurationsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListEnvironmentBlueprintConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environment_blueprint_configurations(@input)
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

  class ListMetadataGenerationRuns
    include ::Iterator(::AWS::DataZone::ListMetadataGenerationRunsResponse)

    @input : ::AWS::DataZone::ListMetadataGenerationRunsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListMetadataGenerationRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_metadata_generation_runs(@input)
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

  class ListNotebooks
    include ::Iterator(::AWS::DataZone::ListNotebooksResponse)

    @input : ::AWS::DataZone::ListNotebooksRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListNotebooksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notebooks(@input)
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

  class ListNotebookRuns
    include ::Iterator(::AWS::DataZone::ListNotebookRunsResponse)

    @input : ::AWS::DataZone::ListNotebookRunsRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListNotebookRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_notebook_runs(@input)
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

  class ListRules
    include ::Iterator(::AWS::DataZone::ListRulesResponse)

    @input : ::AWS::DataZone::ListRulesRequest

    def initialize(@client : ::AWS::DataZone::Client, input : ::AWS::DataZone::ListRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rules(@input)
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

class AWS::DataZone::ListAccountPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListAccountsInAccountPoolRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListAssetFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListAssetRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDataProductRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDataSourceRunActivitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDesignationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListEntityOwnersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListEnvironmentActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListEnvironmentBlueprintsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListEnvironmentProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListJobRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListLineageEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListLineageNodeHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListNotificationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListPolicyGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListProjectMembershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListProjectProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListSubscriptionGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListSubscriptionRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListSubscriptionTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListTimeSeriesDataPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::QueryGraphRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::SearchRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::SearchGroupProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::SearchListingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::SearchTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::SearchUserProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDataSourceRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListDomainUnitsForParentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListEnvironmentBlueprintConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListMetadataGenerationRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListNotebooksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListNotebookRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataZone::ListRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
