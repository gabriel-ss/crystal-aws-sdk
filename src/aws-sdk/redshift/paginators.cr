module AWS::Redshift::Paginators
  class DescribeClusterDbRevisions
    include ::Iterator(::AWS::Redshift::ClusterDbRevisionsMessage)

    @input : ::AWS::Redshift::DescribeClusterDbRevisionsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterDbRevisionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_db_revisions(@input)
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

  class DescribeClusterParameterGroups
    include ::Iterator(::AWS::Redshift::ClusterParameterGroupsMessage)

    @input : ::AWS::Redshift::DescribeClusterParameterGroupsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterParameterGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_parameter_groups(@input)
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

  class DescribeClusterParameters
    include ::Iterator(::AWS::Redshift::ClusterParameterGroupDetails)

    @input : ::AWS::Redshift::DescribeClusterParametersMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_parameters(@input)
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

  class DescribeClusters
    include ::Iterator(::AWS::Redshift::ClustersMessage)

    @input : ::AWS::Redshift::DescribeClustersMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClustersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_clusters(@input)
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

  class DescribeClusterSecurityGroups
    include ::Iterator(::AWS::Redshift::ClusterSecurityGroupMessage)

    @input : ::AWS::Redshift::DescribeClusterSecurityGroupsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterSecurityGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_security_groups(@input)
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

  class DescribeClusterSnapshots
    include ::Iterator(::AWS::Redshift::SnapshotMessage)

    @input : ::AWS::Redshift::DescribeClusterSnapshotsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterSnapshotsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_snapshots(@input)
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

  class DescribeClusterSubnetGroups
    include ::Iterator(::AWS::Redshift::ClusterSubnetGroupMessage)

    @input : ::AWS::Redshift::DescribeClusterSubnetGroupsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterSubnetGroupsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_subnet_groups(@input)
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

  class DescribeClusterTracks
    include ::Iterator(::AWS::Redshift::TrackListMessage)

    @input : ::AWS::Redshift::DescribeClusterTracksMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterTracksMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_tracks(@input)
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

  class DescribeClusterVersions
    include ::Iterator(::AWS::Redshift::ClusterVersionsMessage)

    @input : ::AWS::Redshift::DescribeClusterVersionsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeClusterVersionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_cluster_versions(@input)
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

  class DescribeCustomDomainAssociations
    include ::Iterator(::AWS::Redshift::CustomDomainAssociationsMessage)

    @input : ::AWS::Redshift::DescribeCustomDomainAssociationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeCustomDomainAssociationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_custom_domain_associations(@input)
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

  class DescribeDataShares
    include ::Iterator(::AWS::Redshift::DescribeDataSharesResponse)

    @input : ::AWS::Redshift::DescribeDataSharesMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeDataSharesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_shares(@input)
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

  class DescribeDataSharesForConsumer
    include ::Iterator(::AWS::Redshift::DescribeDataSharesForConsumerResponse)

    @input : ::AWS::Redshift::DescribeDataSharesForConsumerMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeDataSharesForConsumerMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_shares_for_consumer(@input)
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

  class DescribeDataSharesForProducer
    include ::Iterator(::AWS::Redshift::DescribeDataSharesForProducerResponse)

    @input : ::AWS::Redshift::DescribeDataSharesForProducerMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeDataSharesForProducerMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_data_shares_for_producer(@input)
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

  class DescribeDefaultClusterParameters
    include ::Iterator(::AWS::Redshift::DescribeDefaultClusterParametersResponse)

    @input : ::AWS::Redshift::DescribeDefaultClusterParametersMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeDefaultClusterParametersMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_default_cluster_parameters(@input)
      next_token = output.default_cluster_parameters.try(&.marker)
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

  class DescribeEndpointAccess
    include ::Iterator(::AWS::Redshift::EndpointAccessList)

    @input : ::AWS::Redshift::DescribeEndpointAccessMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeEndpointAccessMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_endpoint_access(@input)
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

  class DescribeEndpointAuthorization
    include ::Iterator(::AWS::Redshift::EndpointAuthorizationList)

    @input : ::AWS::Redshift::DescribeEndpointAuthorizationMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeEndpointAuthorizationMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_endpoint_authorization(@input)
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
    include ::Iterator(::AWS::Redshift::EventsMessage)

    @input : ::AWS::Redshift::DescribeEventsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeEventsMessage)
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
    include ::Iterator(::AWS::Redshift::EventSubscriptionsMessage)

    @input : ::AWS::Redshift::DescribeEventSubscriptionsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeEventSubscriptionsMessage)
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

  class DescribeHsmClientCertificates
    include ::Iterator(::AWS::Redshift::HsmClientCertificateMessage)

    @input : ::AWS::Redshift::DescribeHsmClientCertificatesMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeHsmClientCertificatesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_hsm_client_certificates(@input)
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

  class DescribeHsmConfigurations
    include ::Iterator(::AWS::Redshift::HsmConfigurationMessage)

    @input : ::AWS::Redshift::DescribeHsmConfigurationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeHsmConfigurationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_hsm_configurations(@input)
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

  class DescribeInboundIntegrations
    include ::Iterator(::AWS::Redshift::InboundIntegrationsMessage)

    @input : ::AWS::Redshift::DescribeInboundIntegrationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeInboundIntegrationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_inbound_integrations(@input)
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

  class DescribeIntegrations
    include ::Iterator(::AWS::Redshift::IntegrationsMessage)

    @input : ::AWS::Redshift::DescribeIntegrationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeIntegrationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_integrations(@input)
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

  class DescribeNodeConfigurationOptions
    include ::Iterator(::AWS::Redshift::NodeConfigurationOptionsMessage)

    @input : ::AWS::Redshift::DescribeNodeConfigurationOptionsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeNodeConfigurationOptionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_node_configuration_options(@input)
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

  class DescribeOrderableClusterOptions
    include ::Iterator(::AWS::Redshift::OrderableClusterOptionsMessage)

    @input : ::AWS::Redshift::DescribeOrderableClusterOptionsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeOrderableClusterOptionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_orderable_cluster_options(@input)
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

  class DescribeQev2IdcApplications
    include ::Iterator(::AWS::Redshift::DescribeQev2IdcApplicationsResponse)

    @input : ::AWS::Redshift::DescribeQev2IdcApplicationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeQev2IdcApplicationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_qev2_idc_applications(@input)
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

  class DescribeRedshiftIdcApplications
    include ::Iterator(::AWS::Redshift::DescribeRedshiftIdcApplicationsResponse)

    @input : ::AWS::Redshift::DescribeRedshiftIdcApplicationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeRedshiftIdcApplicationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_redshift_idc_applications(@input)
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

  class DescribeReservedNodeExchangeStatus
    include ::Iterator(::AWS::Redshift::DescribeReservedNodeExchangeStatusOutputMessage)

    @input : ::AWS::Redshift::DescribeReservedNodeExchangeStatusInputMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeReservedNodeExchangeStatusInputMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_node_exchange_status(@input)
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

  class DescribeReservedNodeOfferings
    include ::Iterator(::AWS::Redshift::ReservedNodeOfferingsMessage)

    @input : ::AWS::Redshift::DescribeReservedNodeOfferingsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeReservedNodeOfferingsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_node_offerings(@input)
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

  class DescribeReservedNodes
    include ::Iterator(::AWS::Redshift::ReservedNodesMessage)

    @input : ::AWS::Redshift::DescribeReservedNodesMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeReservedNodesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_reserved_nodes(@input)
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

  class DescribeScheduledActions
    include ::Iterator(::AWS::Redshift::ScheduledActionsMessage)

    @input : ::AWS::Redshift::DescribeScheduledActionsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeScheduledActionsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_scheduled_actions(@input)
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

  class DescribeSnapshotCopyGrants
    include ::Iterator(::AWS::Redshift::SnapshotCopyGrantMessage)

    @input : ::AWS::Redshift::DescribeSnapshotCopyGrantsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeSnapshotCopyGrantsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_snapshot_copy_grants(@input)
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

  class DescribeSnapshotSchedules
    include ::Iterator(::AWS::Redshift::DescribeSnapshotSchedulesOutputMessage)

    @input : ::AWS::Redshift::DescribeSnapshotSchedulesMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeSnapshotSchedulesMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_snapshot_schedules(@input)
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

  class DescribeTableRestoreStatus
    include ::Iterator(::AWS::Redshift::TableRestoreStatusMessage)

    @input : ::AWS::Redshift::DescribeTableRestoreStatusMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeTableRestoreStatusMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_table_restore_status(@input)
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

  class DescribeTags
    include ::Iterator(::AWS::Redshift::TaggedResourceListMessage)

    @input : ::AWS::Redshift::DescribeTagsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeTagsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_tags(@input)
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

  class DescribeUsageLimits
    include ::Iterator(::AWS::Redshift::UsageLimitList)

    @input : ::AWS::Redshift::DescribeUsageLimitsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::DescribeUsageLimitsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_usage_limits(@input)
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

  class GetReservedNodeExchangeConfigurationOptions
    include ::Iterator(::AWS::Redshift::GetReservedNodeExchangeConfigurationOptionsOutputMessage)

    @input : ::AWS::Redshift::GetReservedNodeExchangeConfigurationOptionsInputMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::GetReservedNodeExchangeConfigurationOptionsInputMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.get_reserved_node_exchange_configuration_options(@input)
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

  class GetReservedNodeExchangeOfferings
    include ::Iterator(::AWS::Redshift::GetReservedNodeExchangeOfferingsOutputMessage)

    @input : ::AWS::Redshift::GetReservedNodeExchangeOfferingsInputMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::GetReservedNodeExchangeOfferingsInputMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.get_reserved_node_exchange_offerings(@input)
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

  class ListRecommendations
    include ::Iterator(::AWS::Redshift::ListRecommendationsResponse)

    @input : ::AWS::Redshift::ListRecommendationsMessage

    def initialize(@client : ::AWS::Redshift::Client, input : ::AWS::Redshift::ListRecommendationsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_recommendations(@input)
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

class AWS::Redshift::DescribeClusterDbRevisionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterParameterGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClustersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterSecurityGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterSnapshotsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterSubnetGroupsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterTracksMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeClusterVersionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeCustomDomainAssociationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeDataSharesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeDataSharesForConsumerMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeDataSharesForProducerMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeDefaultClusterParametersMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeEndpointAccessMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeEndpointAuthorizationMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeEventSubscriptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeHsmClientCertificatesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeHsmConfigurationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeInboundIntegrationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeIntegrationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeNodeConfigurationOptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeOrderableClusterOptionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeQev2IdcApplicationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeRedshiftIdcApplicationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeReservedNodeExchangeStatusInputMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeReservedNodeOfferingsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeReservedNodesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeScheduledActionsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeSnapshotCopyGrantsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeSnapshotSchedulesMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeTableRestoreStatusMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeTagsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::DescribeUsageLimitsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::GetReservedNodeExchangeConfigurationOptionsInputMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::GetReservedNodeExchangeOfferingsInputMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Redshift::ListRecommendationsMessage
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
