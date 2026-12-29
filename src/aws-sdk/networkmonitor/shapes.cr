require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NetworkMonitor
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkMonitor::AddressFamily, AddressFamily,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This operation attempted to create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name identifying the monitor. It can contain only letters,
    # underscores (_), or dashes (-), and can be up to 200 characters.
    member monitor_name : ::String, "monitorName", required: true

    # Displays a list of all of the probes created for a monitor.
    member probes : ::Array(AWS::NetworkMonitor::CreateMonitorProbeInput), "probes"

    # The time, in seconds, that metrics are aggregated and sent to Amazon
    # CloudWatch. Valid values are either `30` or `60`. `60` is the default
    # if no period is chosen.
    member aggregation_period : ::Int64, "aggregationPeriod"

    # Unique, case-sensitive identifier to ensure the idempotency of the
    # request. Only returned if a client token was provided in the request.
    member client_token : ::String, "clientToken"

    # The list of key-value pairs created and assigned to the monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The state of the monitor.
    member state : (AWS::NetworkMonitor::MonitorState | ::String), "state", converter: AWS::NetworkMonitor::Converters::MonitorState, required: true

    # The number of seconds that metrics are aggregated by and sent to
    # Amazon CloudWatch. This will be either `30` or `60`.
    member aggregation_period : ::Int64, "aggregationPeriod"

    # The list of key-value pairs assigned to the monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Creates a monitor probe.
  class CreateMonitorProbeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subnet.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The destination IP address. This must be either `IPV4` or `IPV6`.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The protocol used for the network traffic between the `source` and
    # `destination`. This must be either `TCP` or `ICMP`.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol, required: true

    # The port associated with the `destination`. This is required only if
    # the `protocol` is `TCP` and must be a number between `1` and `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The size of the packets sent between the source and destination. This
    # must be a number between `56` and `8500`.
    member packet_size : ::Int32, "packetSize"

    # The list of key-value pairs created and assigned to the monitor.
    member probe_tags : ::Hash(::String, ::String), "probeTags"

    define_shape_methods
  end

  class CreateProbeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to associated with the probe.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # Describes the details of an individual probe for a monitor.
    member probe : AWS::NetworkMonitor::ProbeInput, "probe", required: true

    # Unique, case-sensitive identifier to ensure the idempotency of the
    # request. Only returned if a client token was provided in the request.
    member client_token : ::String, "clientToken"

    # The list of key-value pairs created and assigned to the probe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProbeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the probe.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The destination IP address for the monitor. This must be either an
    # IPv4 or IPv6 address.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The protocol used for the network traffic between the `source` and
    # `destination`. This must be either `TCP` or `ICMP`.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol, required: true

    # The ID of the probe for which details are returned.
    member probe_id : ::String, "probeId"

    # The ARN of the probe.
    member probe_arn : ::String, "probeArn"

    # The port associated with the `destination`. This is required only if
    # the `protocol` is `TCP` and must be a number between `1` and `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The size of the packets sent between the source and destination. This
    # must be a number between `56` and `8500`.
    member packet_size : ::Int32, "packetSize"

    # Indicates whether the IP address is `IPV4` or `IPV6`.
    member address_family : (AWS::NetworkMonitor::AddressFamily | ::String), "addressFamily", converter: AWS::NetworkMonitor::Converters::AddressFamily

    # The ID of the source VPC or subnet.
    member vpc_id : ::String, "vpcId"

    # The state of the probe.
    member state : (AWS::NetworkMonitor::ProbeState | ::String), "state", converter: AWS::NetworkMonitor::Converters::ProbeState

    # The time and date that the probe was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time and date when the probe was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The list of key-value pairs assigned to the probe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DeleteMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to delete.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    define_shape_methods
  end

  class DeleteMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteProbeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to delete.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The ID of the probe to delete.
    member probe_id : ::String, "probeId", ignore_serialize: true, required: true, http: {location: :label, wire: "probeId"}

    define_shape_methods
  end

  class DeleteProbeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor that details are returned for.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    define_shape_methods
  end

  class GetMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the selected monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # Lists the status of the `state` of each monitor.
    member state : (AWS::NetworkMonitor::MonitorState | ::String), "state", converter: AWS::NetworkMonitor::Converters::MonitorState, required: true

    # **Required.**
    # The aggregation period for the specified monitor.
    member aggregation_period : ::Int64, "aggregationPeriod", required: true

    # **Required.**
    # The time and date when the monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time and date when the monitor was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The list of key-value pairs assigned to the monitor.
    member tags : ::Hash(::String, ::String), "tags"

    # The details about each probe associated with that monitor.
    member probes : ::Array(AWS::NetworkMonitor::Probe), "probes"

    define_shape_methods
  end

  class GetProbeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor associated with the probe. Run `ListMonitors`
    # to get a list of monitor names.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The ID of the probe to get information about. Run `GetMonitor` action
    # to get a list of probes and probe IDs for the monitor.
    member probe_id : ::String, "probeId", ignore_serialize: true, required: true, http: {location: :label, wire: "probeId"}

    define_shape_methods
  end

  class GetProbeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the probe.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The destination IP address for the monitor. This must be either an
    # IPv4 or IPv6 address.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The protocol used for the network traffic between the `source` and
    # `destination`. This must be either `TCP` or `ICMP`.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol, required: true

    # The ID of the probe for which details are returned.
    member probe_id : ::String, "probeId"

    # The ARN of the probe.
    member probe_arn : ::String, "probeArn"

    # The port associated with the `destination`. This is required only if
    # the `protocol` is `TCP` and must be a number between `1` and `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The size of the packets sent between the source and destination. This
    # must be a number between `56` and `8500`.
    member packet_size : ::Int32, "packetSize"

    # Indicates whether the IP address is `IPV4` or `IPV6`.
    member address_family : (AWS::NetworkMonitor::AddressFamily | ::String), "addressFamily", converter: AWS::NetworkMonitor::Converters::AddressFamily

    # The ID of the source VPC or subnet.
    member vpc_id : ::String, "vpcId"

    # The state of the probe.
    member state : (AWS::NetworkMonitor::ProbeState | ::String), "state", converter: AWS::NetworkMonitor::Converters::ProbeState

    # The time and date that the probe was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time and date that the probe was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The list of key-value pairs assigned to the probe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return with a single call. 	To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    #
    # If `MaxResults` is given a value larger than 100, only 100 results are
    # returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The list of all monitors and their states.
    member state : ::String, "state", ignore_serialize: true, http: {location: :query, wire: "state"}

    define_shape_methods
  end

  class ListMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists individual details about each of your monitors.
    member monitors : ::Array(AWS::NetworkMonitor::MonitorSummary), "monitors", required: true

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the tags assigned to the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkMonitor::MonitorState, MonitorState,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
  )

  # Displays summary information about a monitor.
  class MonitorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The state of the monitor.
    member state : (AWS::NetworkMonitor::MonitorState | ::String), "state", converter: AWS::NetworkMonitor::Converters::MonitorState, required: true

    # The time, in seconds, that metrics are collected and sent to Amazon
    # CloudWatch. Valid values are either `30` or `60`.
    member aggregation_period : ::Int64, "aggregationPeriod"

    # The list of key-value pairs assigned to the monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes information about a network monitor probe.
  class Probe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the probe source subnet.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The destination for the probe. This should be either an `IPV4` or
    # `IPV6`.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The network protocol for the destination. This can be either `TCP` or
    # `ICMP`. If the protocol is `TCP`, then `port` is also required.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol, required: true

    # The ID of the probe.
    member probe_id : ::String, "probeId"

    # The ARN of the probe.
    member probe_arn : ::String, "probeArn"

    # The destination port for the probe. This is required only if the
    # `protocol` is `TCP` and must be a number between `1` and `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The size of the packets traveling between the `source` and
    # `destination`. This must be a number between `56` and
    member packet_size : ::Int32, "packetSize"

    # The IPv4 or IPv6 address for the probe.
    member address_family : (AWS::NetworkMonitor::AddressFamily | ::String), "addressFamily", converter: AWS::NetworkMonitor::Converters::AddressFamily

    # The ID of the source VPC subnet.
    member vpc_id : ::String, "vpcId"

    # The state of the probe.
    member state : (AWS::NetworkMonitor::ProbeState | ::String), "state", converter: AWS::NetworkMonitor::Converters::ProbeState

    # The time and date the probe was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time and date that the probe was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The list of key-value pairs created and assigned to the probe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Defines a probe when creating a probe or monitor.
  class ProbeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the subnet.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The destination IP address. This must be either `IPV4` or `IPV6`.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The protocol used for the network traffic between the `source` and
    # `destination`. This must be either `TCP` or `ICMP`.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol, required: true

    # The port associated with the `destination`. This is required only if
    # the `protocol` is `TCP` and must be a number between `1` and `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The size of the packets sent between the source and destination. This
    # must be a number between `56` and `8500`.
    member packet_size : ::Int32, "packetSize"

    # The list of key-value pairs created and assigned to the monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkMonitor::ProbeState, ProbeState,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkMonitor::Protocol, Protocol,
    {Tcp, "TCP", ""},
    {Icmp, "ICMP", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the monitor or probe to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of key-value pairs assigned to the monitor or probe.
    member tags : ::Hash(::String, ::String), "tags", required: true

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

  # The request was denied due to request throttling
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the monitor or probe that the tag should be removed from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The key-value pa
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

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
    # The name of the monitor to update.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The aggregation time, in seconds, to change to. This must be either
    # `30` or `60`.
    member aggregation_period : ::Int64, "aggregationPeriod", required: true

    define_shape_methods
  end

  class UpdateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the monitor that was updated.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor that was updated.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The state of the updated monitor.
    member state : (AWS::NetworkMonitor::MonitorState | ::String), "state", converter: AWS::NetworkMonitor::Converters::MonitorState, required: true

    # The changed aggregation period.
    member aggregation_period : ::Int64, "aggregationPeriod"

    # The list of key-value pairs associated with the monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateProbeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor that the probe was updated for.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The ID of the probe to update.
    member probe_id : ::String, "probeId", ignore_serialize: true, required: true, http: {location: :label, wire: "probeId"}

    # The state of the probe update.
    member state : (AWS::NetworkMonitor::ProbeState | ::String), "state", converter: AWS::NetworkMonitor::Converters::ProbeState

    # The updated IP address for the probe destination. This must be either
    # an IPv4 or IPv6 address.
    member destination : ::String, "destination"

    # The updated port for the probe destination. This is required only if
    # the `protocol` is `TCP` and must be a number between `1` and `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The updated network protocol for the destination. This can be either
    # `TCP` or `ICMP`. If the protocol is `TCP`, then `port` is also
    # required.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol

    # he updated packets size for network traffic between the source and
    # destination. This must be a number between `56` and `8500`.
    member packet_size : ::Int32, "packetSize"

    define_shape_methods
  end

  class UpdateProbeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated ARN of the source subnet.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The updated destination IP address for the probe.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The updated protocol for the probe.
    member protocol : (AWS::NetworkMonitor::Protocol | ::String), "protocol", converter: AWS::NetworkMonitor::Converters::Protocol, required: true

    # The updated ID of the probe.
    member probe_id : ::String, "probeId"

    # The updated ARN of the probe.
    member probe_arn : ::String, "probeArn"

    # The updated destination port. This must be a number between `1` and
    # `65536`.
    member destination_port : ::Int32, "destinationPort"

    # The updated packet size for the probe.
    member packet_size : ::Int32, "packetSize"

    # The updated IP address family. This must be either `IPV4` or `IPV6`.
    member address_family : (AWS::NetworkMonitor::AddressFamily | ::String), "addressFamily", converter: AWS::NetworkMonitor::Converters::AddressFamily

    # The updated ID of the source VPC subnet ID.
    member vpc_id : ::String, "vpcId"

    # The state of the updated probe.
    member state : (AWS::NetworkMonitor::ProbeState | ::String), "state", converter: AWS::NetworkMonitor::Converters::ProbeState

    # The time and date that the probe was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time and date that the probe was last updated.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # Update tags for a probe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One of the parameters for the request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
