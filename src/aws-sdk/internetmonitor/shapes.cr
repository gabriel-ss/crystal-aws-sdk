require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::InternetMonitor
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Amazon CloudWatch Internet Monitor calculates measurements about the
  # availability for your application's internet traffic between client
  # locations and Amazon Web Services. 			Amazon Web Services has
  # substantial historical data about internet 			performance and
  # availability between Amazon Web Services services and different network
  # providers and geographies. By applying statistical analysis to the data,
  # Internet Monitor 			can detect when the performance and availability for
  # your application has dropped, compared to an estimated baseline that's
  # already calculated. To make it 			easier to see those drops, we report
  # that information to you in the form of health scores: a performance
  # score and an availability score.
  #
  # Availability in Internet Monitor represents the estimated percentage of
  # traffic that is not seeing an availability drop. For example, an
  # availability score of 99% 			for an end user and service location pair
  # is equivalent to 1% of the traffic experiencing an availability drop for
  # that pair.
  #
  # For more information, see [How Internet Monitor calculates performance
  # and availability
  # 				scores](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMExperienceScores)
  # in the Amazon CloudWatch Internet Monitor section of the *Amazon
  # CloudWatch User Guide*.
  class AvailabilityMeasurement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Experience scores, or health scores are calculated for different
    # geographic and network provider combinations (that is, different
    # granularities) and 			also summed into global scores. If you view
    # performance or availability scores without filtering for any specific
    # geography or service provider, Amazon CloudWatch Internet Monitor
    # 			provides global health scores.
    #
    # The Amazon CloudWatch Internet Monitor chapter in the *CloudWatch User
    # Guide* includes detailed information about how Internet Monitor
    # calculates health scores, including performance and 			availability
    # scores, and when it creates and resolves health events. For more
    # information, see [How Amazon Web Services calculates performance and
    # 				availability
    # scores](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMExperienceScores)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member experience_score : ::Float64, "ExperienceScore", converter: AWS::JSON::Float64Converter

    # The impact on total traffic that a health event has, in increased
    # latency or reduced availability. This is the 			percentage of how much
    # latency has increased or availability has decreased during the event,
    # compared to what is typical for traffic from this 			client location
    # to the Amazon Web Services location using this client network.
    #
    # For information about how Internet Monitor calculates impact, see [How
    # Internet Monitor
    # works](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html)
    # in the Amazon CloudWatch Internet Monitor section of the Amazon
    # CloudWatch User 			Guide.
    member percent_of_total_traffic_impacted : ::Float64, "PercentOfTotalTrafficImpacted", converter: AWS::JSON::Float64Converter

    # The percentage of impact caused by a health event for client location
    # traffic globally.
    #
    # For information about how Internet Monitor calculates impact, see
    # [Inside Internet
    # Monitor](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html)
    # in the Amazon CloudWatch Internet Monitor section of the Amazon
    # CloudWatch User 			Guide.
    member percent_of_client_location_impacted : ::Float64, "PercentOfClientLocationImpacted", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A bad request was received.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # The impacted location, such as a city, that Amazon Web Services clients
  # access application resources from.
  class ClientLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the internet service provider (ISP) or network (ASN).
    member as_name : ::String, "ASName", required: true

    # **Required.**
    # The Autonomous System Number (ASN) of the network at an impacted
    # location.
    member as_number : ::Int64, "ASNumber", required: true

    # **Required.**
    # The name of the country where the internet event is located.
    member country : ::String, "Country", required: true

    # **Required.**
    # The name of the city where the internet event is located.
    member city : ::String, "City", required: true

    # **Required.**
    # The latitude where the internet event is located.
    member latitude : ::Float64, "Latitude", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The longitude where the internet event is located.
    member longitude : ::Float64, "Longitude", converter: AWS::JSON::Float64Converter, required: true

    # The subdivision location where the health event is located. The
    # subdivision usually maps to states in most countries 			(including the
    # United States). For United Kingdom, it maps to a country (England,
    # Scotland, Wales) or province (Northern Ireland).
    member subdivision : ::String, "Subdivision"

    # The metro area where the health event is located.
    #
    # Metro indicates a metropolitan region in the United States, such as
    # the region around New York City. In non-US countries, 			this is a
    # second-level subdivision. For example, in the United Kingdom, it could
    # be a county, a London borough, a unitary 			authority, council area,
    # and so on.
    member metro : ::String, "Metro"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource is in use.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", required: true

    # The resources to include in a monitor, which you provide as a set of
    # Amazon Resource Names (ARNs). Resources can be VPCs, NLBs, 			Amazon
    # CloudFront distributions, or Amazon WorkSpaces directories.
    #
    # You can add a combination of VPCs and CloudFront distributions, or you
    # can add WorkSpaces directories, or you can add NLBs. You can't add
    # 			NLBs or WorkSpaces directories together with any other resources.
    #
    # **Note:**
    #
    # If you add only Amazon VPC resources, at least one VPC must have an
    # Internet Gateway attached to it, to make sure that it has 			internet
    # connectivity.
    member resources : ::Array(::String), "Resources"

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. Don't reuse the same client
    # token for 			other API requests.
    member client_token : ::String, "ClientToken"

    # The tags for a monitor. You can add a maximum of 50 tags in Internet
    # Monitor.
    member tags : ::Hash(::String, ::String), "Tags"

    # The maximum number of city-networks to monitor for your resources. A
    # city-network is the location (city) where clients access your
    # 			application resources from and the ASN or network provider, such as
    # an internet service provider (ISP), that clients access the resources
    # 			through. Setting this limit can help control billing costs.
    #
    # To learn more, see [Choosing a city-network maximum
    # value](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMCityNetworksMaximum.html)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member max_city_networks_to_monitor : ::Int32, "MaxCityNetworksToMonitor"

    # Publish internet measurements for Internet Monitor to an Amazon S3
    # bucket in addition to CloudWatch Logs.
    member internet_measurements_log_delivery : AWS::InternetMonitor::InternetMeasurementsLogDelivery, "InternetMeasurementsLogDelivery"

    # The percentage of the internet-facing traffic for your application
    # that you want to monitor with this monitor. If you set a city-networks
    # 			maximum, that limit overrides the traffic percentage that you set.
    #
    # To learn more, see [Choosing an application traffic percentage to
    # monitor](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMTrafficPercentage.html)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member traffic_percentage_to_monitor : ::Int32, "TrafficPercentageToMonitor"

    # Defines the threshold percentages and other configuration information
    # for when Amazon CloudWatch Internet Monitor creates a health event.
    # Internet Monitor creates a 			health event when an internet issue that
    # affects your application end users has a health score percentage that
    # is at or below a 			specific threshold, and, sometimes, when other
    # criteria are met.
    #
    # If you don't set a health event threshold, the default value is 95%.
    #
    # For more information, see [Change health event
    # thresholds](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-overview.html#IMUpdateThresholdFromOverview)
    # in the Internet Monitor section of the *CloudWatch User Guide*.
    member health_events_config : AWS::InternetMonitor::HealthEventsConfig, "HealthEventsConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The status of a monitor.
    member status : (AWS::InternetMonitor::MonitorConfigState | ::String), "Status", converter: AWS::InternetMonitor::Converters::MonitorConfigState, required: true

    define_shape_methods
  end

  class DeleteMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to delete.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    define_shape_methods
  end

  class DeleteMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A filter that you use with the results of a Amazon CloudWatch Internet
  # Monitor query that you created and ran. The query sets up a
  # 			repository of data that is a subset of your application's Internet
  # Monitor data. `FilterParameter` is a string 			that defines how you want
  # to filter the repository of data to return a set of results, based on
  # your criteria.
  #
  # The filter parameters that you can specify depend on the query type that
  # you used to create the repository, since 			each query type returns a
  # different set of Internet Monitor data.
  #
  # For each filter, you specify a field (such as `city`), an operator (such
  # as `not_equals`, 			and a value or array of values (such as `["Seattle",
  # "Redmond"]`). Separate values in the array with 			commas.
  #
  # For more information about specifying filter parameters, see 			[Using
  # the Amazon CloudWatch Internet Monitor query
  # interface](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-view-cw-tools-cwim-query.html)
  # 			in the Amazon CloudWatch Internet Monitor User Guide.
  class FilterParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A data field that you want to filter, to further scope your
    # application's Internet Monitor data in a repository that you
    # 			created by running a query. A field might be `city`, for example.
    # The field must be one of the fields 			that was returned by the
    # specific query that you used to create the repository.
    member field : ::String, "Field"

    # The operator to use with the filter field and a value, such as
    # `not_equals`.
    member operator : (AWS::InternetMonitor::Operator | ::String), "Operator", converter: AWS::InternetMonitor::Converters::Operator

    # One or more values to be used, together with the specified operator,
    # to filter data for a query. 			For example, you could specify an array
    # of values such as `["Seattle", "Redmond"]`. Values in the array are
    # separated by 			commas.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  class GetHealthEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # **Required.**
    # The internally-generated identifier of a health event. Because
    # `EventID` contains the forward slash (“/”) character, you must
    # 			URL-encode the `EventID` field in the request URL.
    member event_id : ::String, "EventId", ignore_serialize: true, required: true, http: {location: :label, wire: "EventId"}

    # The account ID for an account that you've set up cross-account sharing
    # for in Amazon CloudWatch Internet Monitor. You configure cross-account
    # 			sharing by using Amazon CloudWatch Observability Access Manager.
    # For more information, see 			[Internet Monitor cross-account
    # 			observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cwim-cross-account.html)
    # in the Amazon CloudWatch Internet Monitor User Guide.
    member linked_account_id : ::String, "LinkedAccountId", ignore_serialize: true, http: {location: :query, wire: "LinkedAccountId"}

    define_shape_methods
  end

  class GetHealthEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the event.
    member event_arn : ::String, "EventArn", required: true

    # **Required.**
    # The internally-generated identifier of a health event.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The time when a health event started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time when a health event was last updated or recalculated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The locations affected by a health event.
    member impacted_locations : ::Array(AWS::InternetMonitor::ImpactedLocation), "ImpactedLocations", required: true

    # **Required.**
    # The status of a health event.
    member status : (AWS::InternetMonitor::HealthEventStatus | ::String), "Status", converter: AWS::InternetMonitor::Converters::HealthEventStatus, required: true

    # **Required.**
    # The type of impairment of a specific health event.
    member impact_type : (AWS::InternetMonitor::HealthEventImpactType | ::String), "ImpactType", converter: AWS::InternetMonitor::Converters::HealthEventImpactType, required: true

    # The time when a health event was resolved. If the health event is
    # still active, the end time is not set.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time when a health event was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The impact on total traffic that a health event has, in increased
    # latency or reduced availability. This is the 			percentage of how much
    # latency has increased or availability has decreased during the event,
    # compared to what is typical for traffic from this 			client location
    # to the Amazon Web Services location using this client network.
    member percent_of_total_traffic_impacted : ::Float64, "PercentOfTotalTrafficImpacted", converter: AWS::JSON::Float64Converter

    # The threshold percentage for a health score that determines, along
    # with other configuration information, 			when Internet Monitor creates
    # a health event when there's an internet issue that affects your
    # application end users.
    member health_score_threshold : ::Float64, "HealthScoreThreshold", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetInternetEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `EventId` of the internet event to return information for.
    member event_id : ::String, "EventId", ignore_serialize: true, required: true, http: {location: :label, wire: "EventId"}

    define_shape_methods
  end

  class GetInternetEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The internally-generated identifier of an internet event.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the internet event.
    member event_arn : ::String, "EventArn", required: true

    # **Required.**
    # The time when the internet event started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The impacted location, such as a city, where clients access Amazon Web
    # Services application resources.
    member client_location : AWS::InternetMonitor::ClientLocation, "ClientLocation", required: true

    # **Required.**
    # The type of network impairment.
    member event_type : (AWS::InternetMonitor::InternetEventType | ::String), "EventType", converter: AWS::InternetMonitor::Converters::InternetEventType, required: true

    # **Required.**
    # The status of the internet event.
    member event_status : (AWS::InternetMonitor::InternetEventStatus | ::String), "EventStatus", converter: AWS::InternetMonitor::Converters::InternetEventStatus, required: true

    # The time when the internet event ended. If the event hasn't ended yet,
    # this value is empty.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # The account ID for an account that you've set up cross-account sharing
    # for in Amazon CloudWatch Internet Monitor. You configure cross-account
    # 			sharing by using Amazon CloudWatch Observability Access Manager.
    # For more information, see 			[Internet Monitor cross-account
    # 				observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cwim-cross-account.html)
    # in the Amazon CloudWatch Internet Monitor User Guide.
    member linked_account_id : ::String, "LinkedAccountId", ignore_serialize: true, http: {location: :query, wire: "LinkedAccountId"}

    define_shape_methods
  end

  class GetMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "MonitorArn", required: true

    # **Required.**
    # The resources monitored by the monitor. Resources are listed by their
    # Amazon Resource Names (ARNs).
    member resources : ::Array(::String), "Resources", required: true

    # **Required.**
    # The status of the monitor.
    member status : (AWS::InternetMonitor::MonitorConfigState | ::String), "Status", converter: AWS::InternetMonitor::Converters::MonitorConfigState, required: true

    # **Required.**
    # The time when the monitor was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The last time that the monitor was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The health of the data processing for the monitor.
    member processing_status : (AWS::InternetMonitor::MonitorProcessingStatusCode | ::String), "ProcessingStatus", converter: AWS::InternetMonitor::Converters::MonitorProcessingStatusCode

    # Additional information about the health of the data processing for the
    # monitor.
    member processing_status_info : ::String, "ProcessingStatusInfo"

    # The tags that have been added to monitor.
    member tags : ::Hash(::String, ::String), "Tags"

    # The maximum number of city-networks to monitor for your resources. A
    # city-network is the location (city) where clients access your
    # 			application resources from and the ASN or network provider, such as
    # an internet service provider (ISP), that clients access the resources
    # 			through. This limit can help control billing costs.
    #
    # To learn more, see [Choosing a city-network maximum
    # value](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMCityNetworksMaximum.html)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member max_city_networks_to_monitor : ::Int32, "MaxCityNetworksToMonitor"

    # Publish internet measurements for Internet Monitor to another
    # location, such as an Amazon S3 bucket. The measurements are also
    # published to Amazon CloudWatch Logs.
    member internet_measurements_log_delivery : AWS::InternetMonitor::InternetMeasurementsLogDelivery, "InternetMeasurementsLogDelivery"

    # The percentage of the internet-facing traffic for your application to
    # monitor with this monitor. If you set a city-networks 			maximum, that
    # limit overrides the traffic percentage that you set.
    #
    # To learn more, see [Choosing an application traffic percentage to
    # monitor](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMTrafficPercentage.html)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member traffic_percentage_to_monitor : ::Int32, "TrafficPercentageToMonitor"

    # The list of health event threshold configurations. The threshold
    # percentage for a health score determines, along with other
    # configuration 			information, when Internet Monitor creates a health
    # event when there's an internet issue that affects your application end
    # users.
    #
    # For more information, see [Change health event
    # thresholds](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-overview.html#IMUpdateThresholdFromOverview)
    # in the Internet Monitor section of the *CloudWatch User Guide*.
    member health_events_config : AWS::InternetMonitor::HealthEventsConfig, "HealthEventsConfig"

    define_shape_methods
  end

  class GetQueryResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to return data for.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # **Required.**
    # The ID of the query that you want to return data results for. A
    # `QueryId` is an 			internally-generated identifier for a specific
    # query.
    member query_id : ::String, "QueryId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryId"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class GetQueryResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fields that the query returns data for. Fields are name-data type
    # pairs, such as 			`availability_score`-`float`.
    member fields : ::Array(AWS::InternetMonitor::QueryField), "Fields", required: true

    # **Required.**
    # The data results that the query returns. Data is returned in arrays,
    # aligned with the `Fields` 		for the query, which creates a repository
    # of Amazon CloudWatch Internet Monitor information for your
    # application. Then, you can filter 		the information in the repository
    # by using `FilterParameters` that you define.
    member data : ::Array(::Array(::String)), "Data", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetQueryStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # **Required.**
    # The ID of the query that you want to return the status for. A
    # `QueryId` is an internally-generated 			dentifier for a specific
    # query.
    member query_id : ::String, "QueryId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryId"}

    define_shape_methods
  end

  class GetQueryStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status for a query.
    member status : (AWS::InternetMonitor::QueryStatus | ::String), "Status", converter: AWS::InternetMonitor::Converters::QueryStatus, required: true

    define_shape_methods
  end

  # Information about a health event created in a monitor in Amazon
  # CloudWatch Internet Monitor.
  class HealthEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the event.
    member event_arn : ::String, "EventArn", required: true

    # **Required.**
    # The internally-generated identifier of a specific network traffic
    # impairment health event.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # When a health event started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the health event was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The locations impacted by the health event.
    member impacted_locations : ::Array(AWS::InternetMonitor::ImpactedLocation), "ImpactedLocations", required: true

    # **Required.**
    # The status of a health event.
    member status : (AWS::InternetMonitor::HealthEventStatus | ::String), "Status", converter: AWS::InternetMonitor::Converters::HealthEventStatus, required: true

    # **Required.**
    # The type of impairment for a health event.
    member impact_type : (AWS::InternetMonitor::HealthEventImpactType | ::String), "ImpactType", converter: AWS::InternetMonitor::Converters::HealthEventImpactType, required: true

    # The time when a health event ended. If the health event is still
    # active, then the end time is not set.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # When the health event was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The impact on total traffic that a health event has, in increased
    # latency or reduced availability. This is the 			percentage of how much
    # latency has increased or availability has decreased during the event,
    # compared to what is typical for traffic from this 			client location
    # to the Amazon Web Services location using this client network.
    member percent_of_total_traffic_impacted : ::Float64, "PercentOfTotalTrafficImpacted", converter: AWS::JSON::Float64Converter

    # The value of the threshold percentage for performance or availability
    # that was configured when Amazon CloudWatch Internet Monitor created
    # the health event.
    member health_score_threshold : ::Float64, "HealthScoreThreshold", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::HealthEventImpactType, HealthEventImpactType,
    {Availability, "AVAILABILITY", ""},
    {Performance, "PERFORMANCE", ""},
    {LocalAvailability, "LOCAL_AVAILABILITY", ""},
    {LocalPerformance, "LOCAL_PERFORMANCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::HealthEventStatus, HealthEventStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
  )

  # A complex type with the configuration information that determines the
  # threshold and other conditions for when Internet Monitor creates a
  # health event 			for an overall performance or availability issue, across
  # an application's geographies.
  #
  # Defines the percentages, for overall performance scores and availability
  # scores for an application, that are the thresholds 			for when Amazon
  # CloudWatch Internet Monitor creates a health event. You can override the
  # defaults to set a custom threshold for overall performance or
  # availability scores, 			or both.
  #
  # You can also set thresholds for local health scores,, where Internet
  # Monitor creates a health event when scores cross a threshold for one or
  # more city-networks, 			in addition to creating an event when an overall
  # score crosses a threshold.
  #
  # If you don't set a health event threshold, the default value is 95%.
  #
  # For local thresholds, you also set a minimum percentage of overall
  # traffic that is impacted by an issue before Internet Monitor creates an
  # event. 			In addition, you can disable local thresholds, for performance
  # scores, availability scores, or both.
  #
  # For more information, see [Change health event
  # thresholds](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-overview.html#IMUpdateThresholdFromOverview)
  # in the Internet Monitor section of the *CloudWatch User Guide*.
  class HealthEventsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The health event threshold percentage set for availability scores.
    member availability_score_threshold : ::Float64, "AvailabilityScoreThreshold", default: 0.0, converter: AWS::JSON::Float64Converter

    # The health event threshold percentage set for performance scores.
    member performance_score_threshold : ::Float64, "PerformanceScoreThreshold", default: 0.0, converter: AWS::JSON::Float64Converter

    # The configuration that determines the threshold and other conditions
    # for when Internet Monitor creates a health event for a local
    # availability issue.
    member availability_local_health_events_config : AWS::InternetMonitor::LocalHealthEventsConfig, "AvailabilityLocalHealthEventsConfig"

    # The configuration that determines the threshold and other conditions
    # for when Internet Monitor creates a health event for a local
    # performance issue.
    member performance_local_health_events_config : AWS::InternetMonitor::LocalHealthEventsConfig, "PerformanceLocalHealthEventsConfig"

    define_shape_methods
  end

  # Information about a location impacted by a health event in Amazon
  # CloudWatch Internet Monitor.
  #
  # Geographic regions are hierarchically categorized into country,
  # subdivision, 		metro and city geographic granularities. The geographic
  # region is identified based 		on the IP address used at the client
  # locations.
  class ImpactedLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the internet service provider (ISP) or network (ASN).
    member as_name : ::String, "ASName", required: true

    # **Required.**
    # The Autonomous System Number (ASN) of the network at an impacted
    # location.
    member as_number : ::Int64, "ASNumber", required: true

    # **Required.**
    # The name of the country where the health event is located.
    member country : ::String, "Country", required: true

    # **Required.**
    # The status of the health event at an impacted location.
    member status : (AWS::InternetMonitor::HealthEventStatus | ::String), "Status", converter: AWS::InternetMonitor::Converters::HealthEventStatus, required: true

    # The subdivision location where the health event is located. The
    # subdivision usually maps to 				states in most countries (including
    # the United States). For United Kingdom, it maps to a country (England,
    # 				Scotland, Wales) or province (Northern Ireland).
    member subdivision : ::String, "Subdivision"

    # The metro area where the health event is located.
    #
    # Metro indicates a metropolitan region in the United States, such as
    # the region around New York City. 		In non-US countries, this is a
    # second-level subdivision. For example, in the United Kingdom, it could
    # be 		a county, a London borough, a unitary authority, council area,
    # and so on.
    member metro : ::String, "Metro"

    # The name of the city where the health event is located.
    member city : ::String, "City"

    # The latitude where the health event is located.
    member latitude : ::Float64, "Latitude", converter: AWS::JSON::Float64Converter

    # The longitude where the health event is located.
    member longitude : ::Float64, "Longitude", converter: AWS::JSON::Float64Converter

    # The country code where the health event is located. The ISO 3166-2
    # codes for the 		country is provided, when available.
    member country_code : ::String, "CountryCode"

    # The subdivision code where the health event is located. The ISO 3166-2
    # codes for 			country subdivisions is provided, when available.
    member subdivision_code : ::String, "SubdivisionCode"

    # The service location where the health event is located.
    member service_location : ::String, "ServiceLocation"

    # The cause of the impairment. There are two types of network
    # impairments: Amazon Web Services network issues 	or internet issues.
    # Internet issues are typically a problem with a network provider, like
    # an internet service provider (ISP).
    member caused_by : AWS::InternetMonitor::NetworkImpairment, "CausedBy"

    # The calculated health at a specific location.
    member internet_health : AWS::InternetMonitor::InternetHealth, "InternetHealth"

    # The IPv4 prefixes at the client location that was impacted by the
    # health event.
    member ipv4_prefixes : ::Array(::String), "Ipv4Prefixes"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was an internal server error.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::InternetEventStatus, InternetEventStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
  )

  # A summary of information about an internet event in Amazon CloudWatch
  # Internet Monitor. Internet events are issues that cause performance
  # degradation 			or availability problems for impacted Amazon Web Services
  # client locations. Internet Monitor displays information about 			recent
  # global health events, called internet events, on a global outages map
  # that is available to all Amazon Web Services 			customers.
  class InternetEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The internally-generated identifier of an internet event.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the internet event.
    member event_arn : ::String, "EventArn", required: true

    # **Required.**
    # The time when an internet event started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The impacted location, such as a city, that Amazon Web Services
    # clients access application resources from.
    member client_location : AWS::InternetMonitor::ClientLocation, "ClientLocation", required: true

    # **Required.**
    # The type of network impairment.
    member event_type : (AWS::InternetMonitor::InternetEventType | ::String), "EventType", converter: AWS::InternetMonitor::Converters::InternetEventType, required: true

    # **Required.**
    # The status of an internet event.
    member event_status : (AWS::InternetMonitor::InternetEventStatus | ::String), "EventStatus", converter: AWS::InternetMonitor::Converters::InternetEventStatus, required: true

    # The time when an internet event ended. If the event hasn't ended yet,
    # this value 		is empty.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::InternetEventType, InternetEventType,
    {Availability, "AVAILABILITY", ""},
    {Performance, "PERFORMANCE", ""},
  )

  # Internet health includes measurements calculated by Amazon CloudWatch
  # Internet Monitor about the performance and availability for your
  # application on the internet. Amazon Web Services has 			substantial
  # historical data about internet performance and availability between
  # Amazon Web Services services and different network providers and
  # geographies. By 			applying statistical analysis to the data, Internet
  # Monitor can detect when the performance and availability for your
  # application has dropped, compared to an 			estimated baseline that's
  # already calculated. To make it easier to see those drops, Internet
  # Monitor reports the information to you in the form of health scores: a
  # 			performance score and an availability score.
  class InternetHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Availability in Internet Monitor represents the estimated percentage
    # of traffic that is not seeing an availability drop. For example, an
    # availability score of 99% 			for an end user and service location pair
    # is equivalent to 1% of the traffic experiencing an availability drop
    # for that pair.
    #
    # For more information, see [How Internet Monitor calculates performance
    # and availability
    # 			scores](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMExperienceScores)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member availability : AWS::InternetMonitor::AvailabilityMeasurement, "Availability"

    # Performance in Internet Monitor represents the estimated percentage of
    # traffic that is not seeing a performance drop. For example, a
    # performance score of 99% for 			an end user and service location pair
    # is equivalent to 1% of the traffic experiencing a performance drop for
    # that pair.
    #
    # For more information, see [How Internet Monitor calculates performance
    # and availability
    # 			scores](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMExperienceScores)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member performance : AWS::InternetMonitor::PerformanceMeasurement, "Performance"

    define_shape_methods
  end

  # Publish internet measurements to an Amazon S3 bucket in addition to
  # CloudWatch Logs.
  class InternetMeasurementsLogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration information for publishing Internet Monitor internet
    # measurements to Amazon S3. The configuration includes the bucket name
    # and (optionally) prefix 			for the S3 bucket to store the
    # measurements, and the delivery status. The delivery status is
    # `ENABLED` or `DISABLED`, depending on 			whether you choose to deliver
    # internet measurements to S3 logs.
    member s3_config : AWS::InternetMonitor::S3Config, "S3Config"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded a service quota.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListHealthEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # The time when a health event started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "StartTime", format: "date-time"}

    # The time when a health event ended. If the health event is still
    # ongoing, then the end time is not set.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "EndTime", format: "date-time"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of health event objects that you want to return with this
    # call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The status of a health event.
    member event_status : (AWS::InternetMonitor::HealthEventStatus | ::String), "EventStatus", converter: AWS::InternetMonitor::Converters::HealthEventStatus, ignore_serialize: true, http: {location: :query, wire: "EventStatus"}

    # The account ID for an account that you've set up cross-account sharing
    # for in Amazon CloudWatch Internet Monitor. You configure cross-account
    # 			sharing by using Amazon CloudWatch Observability Access Manager.
    # For more information, see 			[Internet Monitor cross-account
    # 				observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cwim-cross-account.html)
    # in the Amazon CloudWatch Internet Monitor User Guide.
    member linked_account_id : ::String, "LinkedAccountId", ignore_serialize: true, http: {location: :query, wire: "LinkedAccountId"}

    define_shape_methods
  end

  class ListHealthEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of health events.
    member health_events : ::Array(AWS::InternetMonitor::HealthEvent), "HealthEvents", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInternetEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "InternetEventMaxResults"}

    # The start time of the time window that you want to get a list of
    # internet events for.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "StartTime", format: "date-time"}

    # The end time of the time window that you want to get a list of
    # internet events for.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "EndTime", format: "date-time"}

    # The status of an internet event.
    member event_status : ::String, "EventStatus", ignore_serialize: true, http: {location: :query, wire: "EventStatus"}

    # The type of network impairment.
    member event_type : ::String, "EventType", ignore_serialize: true, http: {location: :query, wire: "EventType"}

    define_shape_methods
  end

  class ListInternetEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A set of internet events returned for the list operation.
    member internet_events : ::Array(AWS::InternetMonitor::InternetEventSummary), "InternetEvents", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of monitor objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The status of a monitor. This includes the status of the data
    # processing for the monitor and the status of the monitor itself.
    #
    # For information about the statuses for a monitor, see
    # [Monitor](https://docs.aws.amazon.com/internet-monitor/latest/api/API_Monitor.html).
    member monitor_status : ::String, "MonitorStatus", ignore_serialize: true, http: {location: :query, wire: "MonitorStatus"}

    # A boolean option that you can set to `TRUE` to include monitors for
    # linked accounts in a list of 			monitors, when you've set up
    # cross-account sharing in Amazon CloudWatch Internet Monitor. You
    # configure cross-account 			sharing by using Amazon CloudWatch
    # Observability Access Manager. For more information, see 			[Internet
    # Monitor cross-account
    # 				observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cwim-cross-account.html)
    # in the Amazon CloudWatch Internet Monitor User Guide.
    member include_linked_accounts : ::Bool, "IncludeLinkedAccounts", ignore_serialize: true, http: {location: :query, wire: "IncludeLinkedAccounts"}

    define_shape_methods
  end

  class ListMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of monitors.
    member monitors : ::Array(AWS::InternetMonitor::Monitor), "Monitors", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags for a resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A complex type with the configuration information that determines the
  # threshold and other conditions for when Internet Monitor creates a
  # health event 			for a local performance or availability issue, when
  # scores cross a threshold for one or more city-networks.
  #
  # Defines the percentages, for performance scores or availability scores,
  # that are the local thresholds 			for when Amazon CloudWatch Internet
  # Monitor creates a health event. Also defines whether a local threshold
  # is enabled or disabled, and the minimum percentage 			of overall traffic
  # that must be impacted by an issue before Internet Monitor creates an
  # event when a	threshold is crossed for a local health score.
  #
  # If you don't set a local health event threshold, the default value is
  # 60%.
  #
  # For more information, see [Change health event
  # thresholds](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-overview.html#IMUpdateThresholdFromOverview)
  # in the Internet Monitor section of the *CloudWatch User Guide*.
  class LocalHealthEventsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of whether Internet Monitor creates a health event based on
    # a threshold percentage set for a local health score. The status can be
    # `ENABLED` 		or `DISABLED`.
    member status : (AWS::InternetMonitor::LocalHealthEventsConfigStatus | ::String), "Status", converter: AWS::InternetMonitor::Converters::LocalHealthEventsConfigStatus

    # The health event threshold percentage set for a local health score.
    member health_score_threshold : ::Float64, "HealthScoreThreshold", default: 0.0, converter: AWS::JSON::Float64Converter

    # The minimum percentage of overall traffic for an application that must
    # be impacted by an issue before Internet Monitor creates an event when
    # a 			threshold is crossed for a local health score.
    #
    # If you don't set a minimum traffic impact threshold, the default value
    # is 0.1%.
    member min_traffic_impact : ::Float64, "MinTrafficImpact", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::LocalHealthEventsConfigStatus, LocalHealthEventsConfigStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::LogDeliveryStatus, LogDeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The description of and information about a monitor in Amazon CloudWatch
  # Internet Monitor.
  class Monitor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "MonitorArn", required: true

    # **Required.**
    # The status of a monitor.
    member status : (AWS::InternetMonitor::MonitorConfigState | ::String), "Status", converter: AWS::InternetMonitor::Converters::MonitorConfigState, required: true

    # The health of data processing for the monitor.
    member processing_status : (AWS::InternetMonitor::MonitorProcessingStatusCode | ::String), "ProcessingStatus", converter: AWS::InternetMonitor::Converters::MonitorProcessingStatusCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::MonitorConfigState, MonitorConfigState,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::MonitorProcessingStatusCode, MonitorProcessingStatusCode,
    {Ok, "OK", ""},
    {Inactive, "INACTIVE", ""},
    {CollectingData, "COLLECTING_DATA", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
    {FaultService, "FAULT_SERVICE", ""},
    {FaultAccessCloudwatch, "FAULT_ACCESS_CLOUDWATCH", ""},
  )

  # An internet service provider (ISP) or network (ASN) in Amazon CloudWatch
  # Internet Monitor.
  class Network
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the internet service provider (ISP) or network (ASN).
    member as_name : ::String, "ASName", required: true

    # **Required.**
    # The Autonomous System Number (ASN) of the internet provider or
    # network.
    member as_number : ::Int64, "ASNumber", required: true

    define_shape_methods
  end

  # Information about the network impairment for a specific network measured
  # by Amazon CloudWatch Internet Monitor.
  class NetworkImpairment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The networks that could be impacted by a network impairment event.
    member networks : ::Array(AWS::InternetMonitor::Network), "Networks", required: true

    # **Required.**
    # The combination of the Autonomous System Number (ASN) of the network
    # and the name of the network.
    member as_path : ::Array(AWS::InternetMonitor::Network), "AsPath", required: true

    # **Required.**
    # The type of network impairment.
    member network_event_type : (AWS::InternetMonitor::TriangulationEventType | ::String), "NetworkEventType", converter: AWS::InternetMonitor::Converters::TriangulationEventType, required: true

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request specifies something that doesn't exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::Operator, Operator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # Amazon CloudWatch Internet Monitor calculates measurements about the
  # performance for your application's internet traffic between client
  # locations and Amazon Web Services. 			Amazon Web Services has
  # substantial historical data about internet 			performance and
  # availability between Amazon Web Services services and different network
  # providers and geographies. By applying statistical analysis to the data,
  # Internet Monitor 			can detect when the performance and availability for
  # your application has dropped, compared to an estimated baseline that's
  # already calculated. To make it 			easier to see those drops, we report
  # that information to you in the form of health scores: a performance
  # score and an availability score.
  #
  # Performance in Internet Monitor represents the estimated percentage of
  # traffic that is not seeing a performance drop. For example, a
  # performance score of 99% for 			an end user and service location pair is
  # equivalent to 1% of the traffic experiencing a performance drop for that
  # pair.
  #
  # For more information, see [How Internet Monitor calculates performance
  # and availability
  # 			scores](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMExperienceScores)
  # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
  # User Guide*.
  class PerformanceMeasurement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Experience scores, or health scores, are calculated for different
    # geographic and network provider combinations (that is, different
    # granularities) and 			also totaled into global scores. If you view
    # performance or availability scores without filtering for any specific
    # geography or service provider, Amazon CloudWatch Internet Monitor
    # 			provides global health scores.
    #
    # The Amazon CloudWatch Internet Monitor chapter in the CloudWatch User
    # Guide includes detailed information about how Internet Monitor
    # calculates health scores, including performance and 			availability
    # scores, and when it creates and resolves health events. For more
    # information, see [How Amazon Web Services calculates performance and
    # 				availability
    # scores](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMExperienceScores)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member experience_score : ::Float64, "ExperienceScore", converter: AWS::JSON::Float64Converter

    # The impact on total traffic that a health event has, in increased
    # latency or reduced availability. This is the 			percentage of how much
    # latency has increased or availability has decreased during the event,
    # compared to what is typical for traffic from this 			client location
    # to the Amazon Web Services location using this client network.
    #
    # For more information, see [When Amazon Web Services creates and
    # resolves health
    # 			events](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMHealthEventStartStop)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member percent_of_total_traffic_impacted : ::Float64, "PercentOfTotalTrafficImpacted", converter: AWS::JSON::Float64Converter

    # How much performance impact was caused by a health event at a client
    # location. For performance, this is the percentage of how much latency
    # increased 			during the event compared to typical performance for
    # traffic, from this client location to an Amazon Web Services location,
    # using a specific client network.
    #
    # For more information, see [When Amazon Web Services creates and
    # resolves health
    # 			events](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMHealthEventStartStop)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member percent_of_client_location_impacted : ::Float64, "PercentOfClientLocationImpacted", converter: AWS::JSON::Float64Converter

    # This is the percentage of how much round-trip time increased during
    # the event compared to typical round-trip time for your application for
    # traffic.
    #
    # For more information, see [When Amazon Web Services creates and
    # resolves health
    # 			events](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-inside-internet-monitor.html#IMHealthEventStartStop)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member round_trip_time : AWS::InternetMonitor::RoundTripTime, "RoundTripTime"

    define_shape_methods
  end

  # Defines a field to query for your application's Amazon CloudWatch
  # Internet Monitor data. You create a data repository by running a query
  # of a specific 			type. Each `QueryType` includes a specific set of
  # fields and datatypes to retrieve data for.
  class QueryField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a field to query your application's Amazon CloudWatch
    # Internet Monitor data for, such as `availability_score`.
    member name : ::String, "Name"

    # The data type for a query field, which must correspond to the field
    # you're defining for `QueryField`. For example, if the query 			field
    # name is `availability_score`, the data type is `float`.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::QueryStatus, QueryStatus,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::QueryType, QueryType,
    {Measurements, "MEASUREMENTS", ""},
    {TopLocations, "TOP_LOCATIONS", ""},
    {TopLocationDetails, "TOP_LOCATION_DETAILS", ""},
    {OverallTrafficSuggestions, "OVERALL_TRAFFIC_SUGGESTIONS", ""},
    {OverallTrafficSuggestionsDetails, "OVERALL_TRAFFIC_SUGGESTIONS_DETAILS", ""},
    {RoutingSuggestions, "ROUTING_SUGGESTIONS", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request specifies a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Round-trip time (RTT) is how long it takes for a request from the user
  # to return a response to the user. Amazon CloudWatch Internet Monitor
  # calculates RTT at different 			percentiles: p50, p90, and p95.
  class RoundTripTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # RTT at the 50th percentile (p50).
    member p50 : ::Float64, "P50", converter: AWS::JSON::Float64Converter

    # RTT at the 90th percentile (p90).
    member p90 : ::Float64, "P90", converter: AWS::JSON::Float64Converter

    # RTT at the 95th percentile (p95).
    member p95 : ::Float64, "P95", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration for publishing Amazon CloudWatch Internet Monitor
  # internet measurements to Amazon S3. The configuration includes the
  # bucket name and (optionally) prefix 			for the S3 bucket to store the
  # measurements, and the delivery status. The delivery status is `ENABLED`
  # or `DISABLED`, depending on 			whether you choose to deliver internet
  # measurements to S3 logs.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket name.
    member bucket_name : ::String, "BucketName"

    # The Amazon S3 bucket prefix.
    member bucket_prefix : ::String, "BucketPrefix"

    # The status of publishing Internet Monitor internet measurements to an
    # Amazon S3 bucket.
    member log_delivery_status : (AWS::InternetMonitor::LogDeliveryStatus | ::String), "LogDeliveryStatus", converter: AWS::InternetMonitor::Converters::LogDeliveryStatus

    define_shape_methods
  end

  class StartQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to query.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # **Required.**
    # The timestamp that is the beginning of the period that you want to
    # retrieve data for with your query.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp that is the end of the period that you want to retrieve
    # data for with your query.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of query to run. The following are the three types of queries
    # that you can run using the Internet Monitor query interface:
    #
    # - `MEASUREMENTS`: Provides availability score, performance score,
    #   total traffic, and round-trip times, at 5 minute intervals.
    # - `TOP_LOCATIONS`: Provides availability score, performance score,
    #   total traffic, and time to first byte (TTFB) information, for the
    #   top location and ASN combinations that you're monitoring, by traffic
    #   volume.
    # - `TOP_LOCATION_DETAILS`: Provides TTFB for Amazon CloudFront, your
    #   current configuration, and the best performing EC2 configuration, at
    #   1 hour intervals.
    # - `OVERALL_TRAFFIC_SUGGESTIONS`: Provides TTFB, using a 30-day
    #   weighted average, for all traffic in each Amazon Web Services
    #   location that is monitored.
    # - `OVERALL_TRAFFIC_SUGGESTIONS_DETAILS`: Provides TTFB, using a 30-day
    #   weighted average, for each top location, for a proposed Amazon Web
    #   Services location. Must provide an Amazon Web Services location to
    #   search.
    # - `ROUTING_SUGGESTIONS`: Provides the predicted average round-trip
    #   time (RTT) from an IP prefix toward an Amazon Web Services location
    #   for a DNS resolver. The RTT is calculated at one hour intervals,
    #   over a one hour period.
    #
    # For lists of the fields returned with each query type and more
    # information about how each type of query is 			performed, see [Using
    # the Amazon CloudWatch Internet Monitor query
    # interface](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-view-cw-tools-cwim-query.html)
    # in the Amazon CloudWatch Internet Monitor User Guide.
    member query_type : (AWS::InternetMonitor::QueryType | ::String), "QueryType", converter: AWS::InternetMonitor::Converters::QueryType, required: true

    # The `FilterParameters` field that you use with Amazon CloudWatch
    # Internet Monitor queries is a string the defines 			how you want a
    # query to be filtered. The filter parameters that you can specify
    # depend on the query type, since 			each query type returns a different
    # set of Internet Monitor data.
    #
    # For more information about specifying filter parameters, see 			[Using
    # the Amazon CloudWatch Internet Monitor query
    # interface](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-view-cw-tools-cwim-query.html)
    # 			in the Amazon CloudWatch Internet Monitor User Guide.
    member filter_parameters : ::Array(AWS::InternetMonitor::FilterParameter), "FilterParameters"

    # The account ID for an account that you've set up cross-account sharing
    # for in Amazon CloudWatch Internet Monitor. You configure cross-account
    # 			sharing by using Amazon CloudWatch Observability Access Manager.
    # For more information, see 			[Internet Monitor cross-account
    # 				observability](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cwim-cross-account.html)
    # in the Amazon CloudWatch Internet Monitor User Guide.
    member linked_account_id : ::String, "LinkedAccountId"

    define_shape_methods
  end

  class StartQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The internally-generated identifier of a specific query.
    member query_id : ::String, "QueryId", required: true

    define_shape_methods
  end

  class StopQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # **Required.**
    # The ID of the query that you want to stop. A `QueryId` is an
    # internally-generated identifier for a specific query.
    member query_id : ::String, "QueryId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryId"}

    define_shape_methods
  end

  class StopQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a tag that you add to a resource.
    # Tags are supported only for monitors in Amazon CloudWatch Internet
    # Monitor.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Tags that you add to a resource. You can add a maximum of 50 tags in
    # Internet Monitor.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There were too many requests.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::InternetMonitor::TriangulationEventType, TriangulationEventType,
    {Aws, "AWS", ""},
    {Internet, "Internet", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a tag you remove a resource from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Tag keys that you remove from a resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "MonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "MonitorName"}

    # The resources to include in a monitor, which you provide as a set of
    # Amazon Resource Names (ARNs). Resources can be VPCs, NLBs, 			Amazon
    # CloudFront distributions, or Amazon WorkSpaces directories.
    #
    # You can add a combination of VPCs and CloudFront distributions, or you
    # can add WorkSpaces directories, or you can add NLBs. You can't add
    # 			NLBs or WorkSpaces directories together with any other resources.
    #
    # **Note:**
    #
    # If you add only Amazon Virtual Private Clouds resources, at least one
    # VPC must have an Internet Gateway attached to it, to make sure that it
    # has internet 			connectivity.
    member resources_to_add : ::Array(::String), "ResourcesToAdd"

    # The resources to remove from a monitor, which you provide as a set of
    # Amazon Resource Names (ARNs).
    member resources_to_remove : ::Array(::String), "ResourcesToRemove"

    # The status for a monitor. The accepted values for `Status` with the
    # `UpdateMonitor` API call are the following: `ACTIVE` and
    # 			`INACTIVE`. The following values are *not* accepted: `PENDING`, and
    # `ERROR`.
    member status : (AWS::InternetMonitor::MonitorConfigState | ::String), "Status", converter: AWS::InternetMonitor::Converters::MonitorConfigState

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. You should not reuse the
    # same client 			token for other API requests.
    member client_token : ::String, "ClientToken"

    # The maximum number of city-networks to monitor for your application. A
    # city-network is the location (city) where clients access your
    # 			application resources from and the ASN or network provider, such as
    # an internet service provider (ISP), that clients access the resources
    # 			through. Setting this limit can help control billing costs.
    member max_city_networks_to_monitor : ::Int32, "MaxCityNetworksToMonitor"

    # Publish internet measurements for Internet Monitor to another
    # location, such as an Amazon S3 bucket. The measurements are also
    # published to Amazon CloudWatch Logs.
    member internet_measurements_log_delivery : AWS::InternetMonitor::InternetMeasurementsLogDelivery, "InternetMeasurementsLogDelivery"

    # The percentage of the internet-facing traffic for your application
    # that you want to monitor with this monitor. If you set a city-networks
    # 			maximum, that limit overrides the traffic percentage that you set.
    #
    # To learn more, see [Choosing an application traffic percentage to
    # monitor](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/IMTrafficPercentage.html)
    # in the Amazon CloudWatch Internet Monitor section of the *CloudWatch
    # User Guide*.
    member traffic_percentage_to_monitor : ::Int32, "TrafficPercentageToMonitor"

    # The list of health score thresholds. A threshold percentage for health
    # scores, along with other configuration information, 			determines when
    # Internet Monitor creates a health event when there's an internet issue
    # that affects your application end users.
    #
    # For more information, see [Change health event
    # thresholds](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-IM-overview.html#IMUpdateThresholdFromOverview)
    # in the Internet Monitor section of the *CloudWatch User Guide*.
    member health_events_config : AWS::InternetMonitor::HealthEventsConfig, "HealthEventsConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "MonitorArn", required: true

    # **Required.**
    # The status of a monitor.
    member status : (AWS::InternetMonitor::MonitorConfigState | ::String), "Status", converter: AWS::InternetMonitor::Converters::MonitorConfigState, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Invalid request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
