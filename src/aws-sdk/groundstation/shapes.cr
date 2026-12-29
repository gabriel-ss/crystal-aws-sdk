require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GroundStation
  # Detailed information about the agent.
  class AgentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Current agent version.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # ID of EC2 instance agent is running on.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # Type of EC2 instance agent is running on.
    member instance_type : ::String, "instanceType", required: true

    # **Required.**
    # List of versions being used by agent components.
    member component_versions : ::Array(AWS::GroundStation::ComponentVersion), "componentVersions", required: true

    # **Note:**
    #
    # This field should not be used. Use agentCpuCores instead.
    #
    # List of CPU cores reserved for processes other than the agent running
    # on the EC2 instance.
    member reserved_cpu_cores : ::Array(::Int32), "reservedCpuCores"

    # List of CPU cores reserved for the agent.
    member agent_cpu_cores : ::Array(::Int32), "agentCpuCores"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::AgentStatus, AgentStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Aggregate status of Agent components.
  class AggregateStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Aggregate status.
    member status : (AWS::GroundStation::AgentStatus | ::String), "status", converter: AWS::GroundStation::Converters::AgentStatus, required: true

    # Sparse map of failure signatures.
    member signature_map : ::Hash(::String, ::Bool), "signatureMap"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::AngleUnits, AngleUnits,
    {DegreeAngle, "DEGREE_ANGLE", ""},
    {Radian, "RADIAN", ""},
  )

  # Details about an antenna demod decode `Config` used in a contact.
  class AntennaDemodDecodeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of an antenna demod decode output node used in a contact.
    member output_node : ::String, "outputNode"

    define_shape_methods
  end

  # Information about how AWS Ground Station should configure an antenna for
  # downlink during a contact.
  class AntennaDownlinkConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Object that describes a spectral `Config`.
    member spectrum_config : AWS::GroundStation::SpectrumConfig, "spectrumConfig", required: true

    define_shape_methods
  end

  # Information about how AWS Ground Station should conﬁgure an antenna
  # for downlink demod decode during a contact.
  class AntennaDownlinkDemodDecodeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the spectral `Config`.
    member spectrum_config : AWS::GroundStation::SpectrumConfig, "spectrumConfig", required: true

    # **Required.**
    # Information about the demodulation `Config`.
    member demodulation_config : AWS::GroundStation::DemodulationConfig, "demodulationConfig", required: true

    # **Required.**
    # Information about the decode `Config`.
    member decode_config : AWS::GroundStation::DecodeConfig, "decodeConfig", required: true

    define_shape_methods
  end

  # An antenna at a ground station.
  class AntennaListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the ground station the antenna is associated with.
    member ground_station_name : ::String, "groundStationName", required: true

    # **Required.**
    # Name of the antenna.
    member antenna_name : ::String, "antennaName", required: true

    # **Required.**
    # Region of the antenna.
    member region : ::String, "region", required: true

    define_shape_methods
  end

  # Information about the uplink `Config` of an antenna.
  class AntennaUplinkConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the uplink spectral `Config`.
    member spectrum_config : AWS::GroundStation::UplinkSpectrumConfig, "spectrumConfig", required: true

    # **Required.**
    # EIRP of the target.
    member target_eirp : AWS::GroundStation::Eirp, "targetEirp", required: true

    # Whether or not uplink transmit is disabled.
    member transmit_disabled : ::Bool, "transmitDisabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::AuditResults, AuditResults,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  # Information about AwsGroundStationAgentEndpoint.
  class AwsGroundStationAgentEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name string associated with AgentEndpoint. Used as a human-readable
    # identifier for AgentEndpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The egress address of AgentEndpoint.
    member egress_address : AWS::GroundStation::ConnectionDetails, "egressAddress", required: true

    # **Required.**
    # The ingress address of AgentEndpoint.
    member ingress_address : AWS::GroundStation::RangedConnectionDetails, "ingressAddress", required: true

    # The status of AgentEndpoint.
    member agent_status : (AWS::GroundStation::AgentStatus | ::String), "agentStatus", converter: AWS::GroundStation::Converters::AgentStatus

    # The results of the audit.
    member audit_results : (AWS::GroundStation::AuditResults | ::String), "auditResults", converter: AWS::GroundStation::Converters::AuditResults

    define_shape_methods
  end

  # Azimuth elevation ephemeris data.
  #
  # Use this ephemeris type to provide pointing angles directly, rather than
  # satellite orbital elements. Use this when you need precise antenna
  # pointing but have imprecise or unknown satellite trajectory information.
  #
  # The azimuth elevation data specifies the antenna pointing direction at
  # specific times relative to a ground station location. AWS Ground Station
  # uses 4th order Lagrange interpolation to compute pointing angles between
  # the provided data points.
  #
  # AWS Ground Station automatically filters interpolated pointing angles,
  # including only those that are above the site mask elevation of the
  # specified ground station.
  #
  # For more detail about providing azimuth elevation ephemerides to AWS
  # Ground Station, see the [azimuth elevation ephemeris
  # section](https://docs.aws.amazon.com/ground-station/latest/ug/providing-azimuth-elevation-ephemeris-data.html)
  # of the AWS Ground Station User Guide.
  class AzElEphemeris
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ground station name for which you're providing azimuth elevation
    # data.
    #
    # This ephemeris is specific to this ground station and can't be used at
    # other locations.
    member ground_station : ::String, "groundStation", required: true

    # **Required.**
    # Azimuth elevation segment data.
    #
    # You can provide data inline in the request or through an Amazon S3
    # object reference.
    member data : AWS::GroundStation::AzElSegmentsData::Type, "data", converter: AWS::GroundStation::AzElSegmentsData, required: true

    define_shape_methods
  end

  # Filter for selecting contacts that use a specific AzElEphemeris.
  class AzElEphemerisFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the azimuth elevation ephemeris.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Program track settings for AzElEphemeris.
  class AzElProgramTrackSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the azimuth elevation ephemeris.
    member ephemeris_id : ::String, "ephemerisId", required: true

    define_shape_methods
  end

  # A time segment containing azimuth elevation pointing data.
  #
  # Each segment defines a continuous time period with pointing angle data
  # points. AWS Ground Station uses 4th order Lagrange interpolation between
  # the provided points, so each segment must contain at least five data
  # points.
  class AzElSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference time for this segment in ISO 8601 format in Coordinated
    # Universal Time (UTC).
    #
    # All time values within the segment's AzElSegment$azElList are
    # specified as offsets in atomic seconds from this reference epoch.
    #
    # Example: `2024-01-15T12:00:00.000Z`
    member reference_epoch : ::Time, "referenceEpoch", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The valid time range for this segment.
    #
    # Specifies the start and end timestamps in ISO 8601 format in
    # Coordinated Universal Time (UTC). The segment's pointing data must
    # cover this entire time range.
    member valid_time_range : AWS::GroundStation::ISO8601TimeRange, "validTimeRange", required: true

    # **Required.**
    # List of time-tagged azimuth elevation data points.
    #
    # Must contain at least five points to support 4th order Lagrange
    # interpolation. Points must be in chronological order with no
    # duplicates.
    member az_el_list : ::Array(AWS::GroundStation::TimeAzEl), "azElList", required: true

    define_shape_methods
  end

  # Azimuth elevation segment collection.
  #
  # Contains five or more time-ordered segments that define antenna pointing
  # angles over the ephemeris validity period.
  class AzElSegments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unit of measure for azimuth and elevation angles. All angles in
    # all segments must use the same unit.
    member angle_unit : (AWS::GroundStation::AngleUnits | ::String), "angleUnit", converter: AWS::GroundStation::Converters::AngleUnits, required: true

    # **Required.**
    # List of azimuth elevation segments.
    #
    # Must contain between 1 and 100 segments. Segments must be in
    # chronological order with no overlaps.
    member az_el_segment_list : ::Array(AWS::GroundStation::AzElSegment), "azElSegmentList", required: true

    define_shape_methods
  end

  # Container for azimuth elevation segment data.
  #
  # Specify either AzElSegmentsData$s3Object to reference data in Amazon S3,
  # or AzElSegmentsData$azElData to provide data inline.
  module AzElSegmentsData
    module Readers
      define_variant_readers(
        {as_s3_object, Variants::S3Object, AWS::GroundStation::S3Object},
        {as_az_el_data, Variants::AzElData, AWS::GroundStation::AzElSegments},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 object containing azimuth elevation segment data.
      #
      # The Amazon S3 object must contain JSON-formatted azimuth elevation
      # data matching the AzElSegments structure.
      class S3Object
        getter value : AWS::GroundStation::S3Object

        def initialize(@value : AWS::GroundStation::S3Object)
        end

        include Readers
        override_variant_reader(as_s3_object, AWS::GroundStation::S3Object)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::S3Object.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Azimuth elevation segment data provided directly in the request.
      #
      # Use this option for smaller datasets or when Amazon S3 access is not
      # available.
      class AzElData
        getter value : AWS::GroundStation::AzElSegments

        def initialize(@value : AWS::GroundStation::AzElSegments)
        end

        include Readers
        override_variant_reader(as_az_el_data, AWS::GroundStation::AzElSegments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AzElSegments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Object | Variants::AzElData | Unknown

    define_variant_factories(
      {s3_object, S3Object, AWS::GroundStation::S3Object},
      {az_el_data, AzElData, AWS::GroundStation::AzElSegments},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "s3Object" then Variants::S3Object.new(pull)
                 when "azElData" then Variants::AzElData.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AzElSegmentsData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AzElSegmentsData",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::S3Object then "s3Object"
              in Variants::AzElData then "azElData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::AzElSegmentsData::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::AzElSegmentsData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::AzElSegmentsData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::AzElSegmentsData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::AzElSegmentsData.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::BandwidthUnits, BandwidthUnits,
    {Ghz, "GHz", ""},
    {Mhz, "MHz", ""},
    {Khz, "kHz", ""},
  )

  # Input for the `CancelContact` operation.
  class CancelContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a contact.
    member contact_id : ::String, "contactId", ignore_serialize: true, required: true, http: {location: :label, wire: "contactId"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::CapabilityHealth, CapabilityHealth,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::CapabilityHealthReason, CapabilityHealthReason,
    {NoRegisteredAgent, "NO_REGISTERED_AGENT", ""},
    {InvalidIpOwnership, "INVALID_IP_OWNERSHIP", ""},
    {NotAuthorizedToCreateSlr, "NOT_AUTHORIZED_TO_CREATE_SLR", ""},
    {UnverifiedIpOwnership, "UNVERIFIED_IP_OWNERSHIP", ""},
    {InitializingDataplane, "INITIALIZING_DATAPLANE", ""},
    {DataplaneFailure, "DATAPLANE_FAILURE", ""},
    {Healthy, "HEALTHY", ""},
  )

  # Data on the status of agent components.
  class ComponentStatusData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Component type.
    member component_type : ::String, "componentType", required: true

    # **Required.**
    # Capability ARN of the component.
    member capability_arn : ::String, "capabilityArn", required: true

    # **Required.**
    # Component status.
    member status : (AWS::GroundStation::AgentStatus | ::String), "status", converter: AWS::GroundStation::Converters::AgentStatus, required: true

    # **Required.**
    # Dataflow UUID associated with the component.
    member dataflow_id : ::String, "dataflowId", required: true

    # Bytes sent by the component.
    member bytes_sent : ::Int64, "bytesSent"

    # Bytes received by the component.
    member bytes_received : ::Int64, "bytesReceived"

    # Packets dropped by component.
    member packets_dropped : ::Int64, "packetsDropped"

    define_shape_methods
  end

  # Version information for agent components.
  class ComponentVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Component type.
    member component_type : ::String, "componentType", required: true

    # **Required.**
    # List of versions.
    member versions : ::Array(::String), "versions", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::ConfigCapabilityType, ConfigCapabilityType,
    {AntennaDownlink, "antenna-downlink", ""},
    {AntennaDownlinkDemodDecode, "antenna-downlink-demod-decode", ""},
    {Tracking, "tracking", ""},
    {DataflowEndpoint, "dataflow-endpoint", ""},
    {AntennaUplink, "antenna-uplink", ""},
    {UplinkEcho, "uplink-echo", ""},
    {S3Recording, "s3-recording", ""},
    {TelemetrySink, "telemetry-sink", ""},
  )

  # Details for certain `Config` object types in a contact.
  module ConfigDetails
    module Readers
      define_variant_readers(
        {as_endpoint_details, Variants::EndpointDetails, AWS::GroundStation::EndpointDetails},
        {as_antenna_demod_decode_details, Variants::AntennaDemodDecodeDetails, AWS::GroundStation::AntennaDemodDecodeDetails},
        {as_s3_recording_details, Variants::S3RecordingDetails, AWS::GroundStation::S3RecordingDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class EndpointDetails
        getter value : AWS::GroundStation::EndpointDetails

        def initialize(@value : AWS::GroundStation::EndpointDetails)
        end

        include Readers
        override_variant_reader(as_endpoint_details, AWS::GroundStation::EndpointDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::EndpointDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details for antenna demod decode `Config` in a contact.
      class AntennaDemodDecodeDetails
        getter value : AWS::GroundStation::AntennaDemodDecodeDetails

        def initialize(@value : AWS::GroundStation::AntennaDemodDecodeDetails)
        end

        include Readers
        override_variant_reader(as_antenna_demod_decode_details, AWS::GroundStation::AntennaDemodDecodeDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AntennaDemodDecodeDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details for an S3 recording `Config` in a contact.
      class S3RecordingDetails
        getter value : AWS::GroundStation::S3RecordingDetails

        def initialize(@value : AWS::GroundStation::S3RecordingDetails)
        end

        include Readers
        override_variant_reader(as_s3_recording_details, AWS::GroundStation::S3RecordingDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::S3RecordingDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EndpointDetails | Variants::AntennaDemodDecodeDetails | Variants::S3RecordingDetails | Unknown

    define_variant_factories(
      {endpoint_details, EndpointDetails, AWS::GroundStation::EndpointDetails},
      {antenna_demod_decode_details, AntennaDemodDecodeDetails, AWS::GroundStation::AntennaDemodDecodeDetails},
      {s3_recording_details, S3RecordingDetails, AWS::GroundStation::S3RecordingDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "endpointDetails"           then Variants::EndpointDetails.new(pull)
                 when "antennaDemodDecodeDetails" then Variants::AntennaDemodDecodeDetails.new(pull)
                 when "s3RecordingDetails"        then Variants::S3RecordingDetails.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfigDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfigDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::EndpointDetails           then "endpointDetails"
              in Variants::AntennaDemodDecodeDetails then "antennaDemodDecodeDetails"
              in Variants::S3RecordingDetails        then "s3RecordingDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::ConfigDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::ConfigDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::ConfigDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::ConfigDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::ConfigDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Response containing the ARN, ID, and type of a `Config`.
  class ConfigIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a `Config`.
    member config_id : ::String, "configId"

    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType

    # ARN of a `Config`.
    member config_arn : ::String, "configArn"

    define_shape_methods
  end

  # An item in a list of `Config` objects.
  class ConfigListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a `Config`.
    member config_id : ::String, "configId"

    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType

    # ARN of a `Config`.
    member config_arn : ::String, "configArn"

    # Name of a `Config`.
    member name : ::String, "name"

    define_shape_methods
  end

  # Object containing the parameters of a `Config`.
  #
  # See the subtype definitions for what each type of `Config` contains.
  module ConfigTypeData
    module Readers
      define_variant_readers(
        {as_antenna_downlink_config, Variants::AntennaDownlinkConfig, AWS::GroundStation::AntennaDownlinkConfig},
        {as_tracking_config, Variants::TrackingConfig, AWS::GroundStation::TrackingConfig},
        {as_dataflow_endpoint_config, Variants::DataflowEndpointConfig, AWS::GroundStation::DataflowEndpointConfig},
        {as_antenna_downlink_demod_decode_config, Variants::AntennaDownlinkDemodDecodeConfig, AWS::GroundStation::AntennaDownlinkDemodDecodeConfig},
        {as_antenna_uplink_config, Variants::AntennaUplinkConfig, AWS::GroundStation::AntennaUplinkConfig},
        {as_uplink_echo_config, Variants::UplinkEchoConfig, AWS::GroundStation::UplinkEchoConfig},
        {as_s3_recording_config, Variants::S3RecordingConfig, AWS::GroundStation::S3RecordingConfig},
        {as_telemetry_sink_config, Variants::TelemetrySinkConfig, AWS::GroundStation::TelemetrySinkConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about how AWS Ground Station should configure an antenna
      # for downlink during a contact.
      class AntennaDownlinkConfig
        getter value : AWS::GroundStation::AntennaDownlinkConfig

        def initialize(@value : AWS::GroundStation::AntennaDownlinkConfig)
        end

        include Readers
        override_variant_reader(as_antenna_downlink_config, AWS::GroundStation::AntennaDownlinkConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AntennaDownlinkConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Object that determines whether tracking should be used during a
      # contact executed with this `Config` in the mission profile.
      class TrackingConfig
        getter value : AWS::GroundStation::TrackingConfig

        def initialize(@value : AWS::GroundStation::TrackingConfig)
        end

        include Readers
        override_variant_reader(as_tracking_config, AWS::GroundStation::TrackingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::TrackingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about the dataflow endpoint `Config`.
      class DataflowEndpointConfig
        getter value : AWS::GroundStation::DataflowEndpointConfig

        def initialize(@value : AWS::GroundStation::DataflowEndpointConfig)
        end

        include Readers
        override_variant_reader(as_dataflow_endpoint_config, AWS::GroundStation::DataflowEndpointConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::DataflowEndpointConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about how AWS Ground Station should conﬁgure an antenna
      # for downlink demod decode during a contact.
      class AntennaDownlinkDemodDecodeConfig
        getter value : AWS::GroundStation::AntennaDownlinkDemodDecodeConfig

        def initialize(@value : AWS::GroundStation::AntennaDownlinkDemodDecodeConfig)
        end

        include Readers
        override_variant_reader(as_antenna_downlink_demod_decode_config, AWS::GroundStation::AntennaDownlinkDemodDecodeConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AntennaDownlinkDemodDecodeConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about how AWS Ground Station should conﬁgure an antenna
      # for uplink during a contact.
      class AntennaUplinkConfig
        getter value : AWS::GroundStation::AntennaUplinkConfig

        def initialize(@value : AWS::GroundStation::AntennaUplinkConfig)
        end

        include Readers
        override_variant_reader(as_antenna_uplink_config, AWS::GroundStation::AntennaUplinkConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AntennaUplinkConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about an uplink echo `Config`.
      #
      # Parameters from the `AntennaUplinkConfig`, corresponding to the
      # specified `AntennaUplinkConfigArn`, are used when this
      # `UplinkEchoConfig` is used in a contact.
      class UplinkEchoConfig
        getter value : AWS::GroundStation::UplinkEchoConfig

        def initialize(@value : AWS::GroundStation::UplinkEchoConfig)
        end

        include Readers
        override_variant_reader(as_uplink_echo_config, AWS::GroundStation::UplinkEchoConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::UplinkEchoConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about an S3 recording `Config`.
      class S3RecordingConfig
        getter value : AWS::GroundStation::S3RecordingConfig

        def initialize(@value : AWS::GroundStation::S3RecordingConfig)
        end

        include Readers
        override_variant_reader(as_s3_recording_config, AWS::GroundStation::S3RecordingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::S3RecordingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a telemetry sink `Config`.
      class TelemetrySinkConfig
        getter value : AWS::GroundStation::TelemetrySinkConfig

        def initialize(@value : AWS::GroundStation::TelemetrySinkConfig)
        end

        include Readers
        override_variant_reader(as_telemetry_sink_config, AWS::GroundStation::TelemetrySinkConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::TelemetrySinkConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AntennaDownlinkConfig | Variants::TrackingConfig | Variants::DataflowEndpointConfig | Variants::AntennaDownlinkDemodDecodeConfig | Variants::AntennaUplinkConfig | Variants::UplinkEchoConfig | Variants::S3RecordingConfig | Variants::TelemetrySinkConfig | Unknown

    define_variant_factories(
      {antenna_downlink_config, AntennaDownlinkConfig, AWS::GroundStation::AntennaDownlinkConfig},
      {tracking_config, TrackingConfig, AWS::GroundStation::TrackingConfig},
      {dataflow_endpoint_config, DataflowEndpointConfig, AWS::GroundStation::DataflowEndpointConfig},
      {antenna_downlink_demod_decode_config, AntennaDownlinkDemodDecodeConfig, AWS::GroundStation::AntennaDownlinkDemodDecodeConfig},
      {antenna_uplink_config, AntennaUplinkConfig, AWS::GroundStation::AntennaUplinkConfig},
      {uplink_echo_config, UplinkEchoConfig, AWS::GroundStation::UplinkEchoConfig},
      {s3_recording_config, S3RecordingConfig, AWS::GroundStation::S3RecordingConfig},
      {telemetry_sink_config, TelemetrySinkConfig, AWS::GroundStation::TelemetrySinkConfig},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "antennaDownlinkConfig"            then Variants::AntennaDownlinkConfig.new(pull)
                 when "trackingConfig"                   then Variants::TrackingConfig.new(pull)
                 when "dataflowEndpointConfig"           then Variants::DataflowEndpointConfig.new(pull)
                 when "antennaDownlinkDemodDecodeConfig" then Variants::AntennaDownlinkDemodDecodeConfig.new(pull)
                 when "antennaUplinkConfig"              then Variants::AntennaUplinkConfig.new(pull)
                 when "uplinkEchoConfig"                 then Variants::UplinkEchoConfig.new(pull)
                 when "s3RecordingConfig"                then Variants::S3RecordingConfig.new(pull)
                 when "telemetrySinkConfig"              then Variants::TelemetrySinkConfig.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfigTypeData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfigTypeData",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AntennaDownlinkConfig            then "antennaDownlinkConfig"
              in Variants::TrackingConfig                   then "trackingConfig"
              in Variants::DataflowEndpointConfig           then "dataflowEndpointConfig"
              in Variants::AntennaDownlinkDemodDecodeConfig then "antennaDownlinkDemodDecodeConfig"
              in Variants::AntennaUplinkConfig              then "antennaUplinkConfig"
              in Variants::UplinkEchoConfig                 then "uplinkEchoConfig"
              in Variants::S3RecordingConfig                then "s3RecordingConfig"
              in Variants::TelemetrySinkConfig              then "telemetrySinkConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::ConfigTypeData::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::ConfigTypeData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::ConfigTypeData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::ConfigTypeData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::ConfigTypeData.to_json(__v, json) } }
        end
      end
    end
  end

  # Egress address of AgentEndpoint with an optional mtu.
  class ConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A socket address.
    member socket_address : AWS::GroundStation::SocketAddress, "socketAddress", required: true

    # Maximum transmission unit (MTU) size in bytes of a dataflow endpoint.
    member mtu : ::Int32, "mtu"

    define_shape_methods
  end

  # Data describing a contact.
  class ContactData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a contact.
    member contact_id : ::String, "contactId"

    # ARN of a mission profile.
    member mission_profile_arn : ::String, "missionProfileArn"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    # Start time of a contact in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # End time of a contact in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Start time in UTC of the pre-pass period, at which you receive a
    # CloudWatch event indicating an upcoming pass.
    member pre_pass_start_time : ::Time, "prePassStartTime", converter: AWS::JSON::EpochSecondsConverter

    # End time in UTC of the post-pass period, at which you receive a
    # CloudWatch event indicating the pass has finished.
    member post_pass_end_time : ::Time, "postPassEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Name of a ground station.
    member ground_station : ::String, "groundStation"

    # Status of a contact.
    member contact_status : (AWS::GroundStation::ContactStatus | ::String), "contactStatus", converter: AWS::GroundStation::Converters::ContactStatus

    # Error message of a contact.
    member error_message : ::String, "errorMessage"

    # Maximum elevation angle of a contact.
    member maximum_elevation : AWS::GroundStation::Elevation, "maximumElevation"

    # Region of a contact.
    member region : ::String, "region"

    # Tags assigned to a contact.
    member tags : ::Hash(::String, ::String), "tags"

    # Projected time in UTC your satellite will rise above the [receive
    # mask](https://docs.aws.amazon.com/ground-station/latest/ug/site-masks.html).
    # This time is based on the satellite's current active ephemeris for
    # future contacts and the ephemeris that was active during contact
    # execution for completed contacts. *This field is not present for
    # contacts with a `SCHEDULING` or `SCHEDULED` status.*
    member visibility_start_time : ::Time, "visibilityStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Projected time in UTC your satellite will set below the [receive
    # mask](https://docs.aws.amazon.com/ground-station/latest/ug/site-masks.html).
    # This time is based on the satellite's current active ephemeris for
    # future contacts and the ephemeris that was active during contact
    # execution for completed contacts. *This field is not present for
    # contacts with a `SCHEDULING` or `SCHEDULED` status.*
    member visibility_end_time : ::Time, "visibilityEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The ephemeris that determines antenna pointing for the contact.
    member ephemeris : AWS::GroundStation::EphemerisResponseData, "ephemeris"

    # Version information for a contact.
    member version : AWS::GroundStation::ContactVersion, "version"

    define_shape_methods
  end

  # Response containing the ID of a contact.
  class ContactIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a contact.
    member contact_id : ::String, "contactId"

    # Version ID of a contact.
    member version_id : ::Int32, "versionId"

    define_shape_methods
  end

  # Details of a contact reservation.
  class ContactReservationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a contact.
    member contact_id : ::String, "contactId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::ContactStatus, ContactStatus,
    {Scheduling, "SCHEDULING", ""},
    {FailedToSchedule, "FAILED_TO_SCHEDULE", ""},
    {Scheduled, "SCHEDULED", ""},
    {Cancelled, "CANCELLED", ""},
    {AwsCancelled, "AWS_CANCELLED", ""},
    {Prepass, "PREPASS", ""},
    {Pass, "PASS", ""},
    {Postpass, "POSTPASS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Cancelling, "CANCELLING", ""},
    {AwsFailed, "AWS_FAILED", ""},
  )

  # Version information for a contact.
  class ContactVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Version ID of a contact.
    member version_id : ::Int32, "versionId"

    # Time the contact version was created in UTC.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # Time the contact version was activated in UTC. A version is activated
    # when it becomes the current active version of the contact.
    member activated : ::Time, "activated", converter: AWS::JSON::EpochSecondsConverter

    # Time the contact version was superseded in UTC. A version is
    # superseded when a newer version becomes active.
    member superseded : ::Time, "superseded", converter: AWS::JSON::EpochSecondsConverter

    # Time the contact version was last updated in UTC.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # Status of the contact version.
    member status : (AWS::GroundStation::VersionStatus | ::String), "status", converter: AWS::GroundStation::Converters::VersionStatus

    # List of failure codes for the contact version.
    member failure_codes : ::Array((AWS::GroundStation::VersionFailureReasonCode | ::String)), "failureCodes", converter: ::JSON::ArrayConverter(AWS::GroundStation::Converters::VersionFailureReasonCode)

    # Failure message for the contact version.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Input for the `CreateConfig` operation.
  class CreateConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a `Config`.
    member name : ::String, "name", required: true

    # **Required.**
    # Parameters of a `Config`.
    member config_data : AWS::GroundStation::ConfigTypeData::Type, "configData", converter: AWS::GroundStation::ConfigTypeData, required: true

    # Tags assigned to a `Config`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for the `CreateDataflowEndpointGroup` operation.
  class CreateDataflowEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Endpoint details of each endpoint in the dataflow endpoint group. All
    # dataflow endpoints within a single dataflow endpoint group must be of
    # the same type. You cannot mix [AWS Ground Station Agent
    # endpoints](https://docs.aws.amazon.com/ground-station/latest/APIReference/API_AwsGroundStationAgentEndpoint.html)
    # with [Dataflow
    # endpoints](https://docs.aws.amazon.com/ground-station/latest/APIReference/API_DataflowEndpoint.html)
    # in the same group. If your use case requires both types of endpoints,
    # you must create separate dataflow endpoint groups for each type.
    member endpoint_details : ::Array(AWS::GroundStation::EndpointDetails), "endpointDetails", required: true

    # Tags of a dataflow endpoint group.
    member tags : ::Hash(::String, ::String), "tags"

    # Amount of time, in seconds, before a contact starts that the Ground
    # Station Dataflow Endpoint Group will be in a `PREPASS` state. A
    # [Ground Station Dataflow Endpoint Group State Change
    # event](https://docs.aws.amazon.com/ground-station/latest/ug/monitoring.automating-events.html)
    # will be emitted when the Dataflow Endpoint Group enters and exits the
    # `PREPASS` state.
    member contact_pre_pass_duration_seconds : ::Int32, "contactPrePassDurationSeconds"

    # Amount of time, in seconds, after a contact ends that the Ground
    # Station Dataflow Endpoint Group will be in a `POSTPASS` state. A
    # [Ground Station Dataflow Endpoint Group State Change
    # event](https://docs.aws.amazon.com/ground-station/latest/ug/monitoring.automating-events.html)
    # will be emitted when the Dataflow Endpoint Group enters and exits the
    # `POSTPASS` state.
    member contact_post_pass_duration_seconds : ::Int32, "contactPostPassDurationSeconds"

    define_shape_methods
  end

  class CreateDataflowEndpointGroupV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dataflow endpoint group's endpoint definitions
    member endpoints : ::Array(AWS::GroundStation::CreateEndpointDetails::Type), "endpoints", converter: AWS::GroundStation::CreateEndpointDetails::JSONArrayConverter, required: true

    # Amount of time, in seconds, before a contact starts that the Ground
    # Station Dataflow Endpoint Group will be in a `PREPASS` state. A
    # [Ground Station Dataflow Endpoint Group State Change
    # event](https://docs.aws.amazon.com/ground-station/latest/ug/monitoring.automating-events.html)
    # will be emitted when the Dataflow Endpoint Group enters and exits the
    # `PREPASS` state.
    member contact_pre_pass_duration_seconds : ::Int32, "contactPrePassDurationSeconds"

    # Amount of time, in seconds, after a contact ends that the Ground
    # Station Dataflow Endpoint Group will be in a `POSTPASS` state. A
    # [Ground Station Dataflow Endpoint Group State Change
    # event](https://docs.aws.amazon.com/ground-station/latest/ug/monitoring.automating-events.html)
    # will be emitted when the Dataflow Endpoint Group enters and exits the
    # `POSTPASS` state.
    member contact_post_pass_duration_seconds : ::Int32, "contactPostPassDurationSeconds"

    # Tags of a V2 dataflow endpoint group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDataflowEndpointGroupV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Dataflow endpoint group ID
    member dataflow_endpoint_group_id : ::String, "dataflowEndpointGroupId"

    define_shape_methods
  end

  # Endpoint definition used for creating a dataflow endpoint
  module CreateEndpointDetails
    module Readers
      define_variant_readers(
        {as_uplink_aws_ground_station_agent_endpoint, Variants::UplinkAwsGroundStationAgentEndpoint, AWS::GroundStation::UplinkAwsGroundStationAgentEndpoint},
        {as_downlink_aws_ground_station_agent_endpoint, Variants::DownlinkAwsGroundStationAgentEndpoint, AWS::GroundStation::DownlinkAwsGroundStationAgentEndpoint},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Definition for an uplink agent endpoint
      class UplinkAwsGroundStationAgentEndpoint
        getter value : AWS::GroundStation::UplinkAwsGroundStationAgentEndpoint

        def initialize(@value : AWS::GroundStation::UplinkAwsGroundStationAgentEndpoint)
        end

        include Readers
        override_variant_reader(as_uplink_aws_ground_station_agent_endpoint, AWS::GroundStation::UplinkAwsGroundStationAgentEndpoint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::UplinkAwsGroundStationAgentEndpoint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Definition for a downlink agent endpoint
      class DownlinkAwsGroundStationAgentEndpoint
        getter value : AWS::GroundStation::DownlinkAwsGroundStationAgentEndpoint

        def initialize(@value : AWS::GroundStation::DownlinkAwsGroundStationAgentEndpoint)
        end

        include Readers
        override_variant_reader(as_downlink_aws_ground_station_agent_endpoint, AWS::GroundStation::DownlinkAwsGroundStationAgentEndpoint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::DownlinkAwsGroundStationAgentEndpoint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UplinkAwsGroundStationAgentEndpoint | Variants::DownlinkAwsGroundStationAgentEndpoint | Unknown

    define_variant_factories(
      {uplink_aws_ground_station_agent_endpoint, UplinkAwsGroundStationAgentEndpoint, AWS::GroundStation::UplinkAwsGroundStationAgentEndpoint},
      {downlink_aws_ground_station_agent_endpoint, DownlinkAwsGroundStationAgentEndpoint, AWS::GroundStation::DownlinkAwsGroundStationAgentEndpoint},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "uplinkAwsGroundStationAgentEndpoint"   then Variants::UplinkAwsGroundStationAgentEndpoint.new(pull)
                 when "downlinkAwsGroundStationAgentEndpoint" then Variants::DownlinkAwsGroundStationAgentEndpoint.new(pull)
                 else                                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CreateEndpointDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CreateEndpointDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::UplinkAwsGroundStationAgentEndpoint   then "uplinkAwsGroundStationAgentEndpoint"
              in Variants::DownlinkAwsGroundStationAgentEndpoint then "downlinkAwsGroundStationAgentEndpoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::CreateEndpointDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::CreateEndpointDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::CreateEndpointDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::CreateEndpointDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::CreateEndpointDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateEphemerisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The satellite ID that associates this ephemeris with a satellite in
    # AWS Ground Station.
    member satellite_id : ::String, "satelliteId"

    # Set to `true` to enable the ephemeris after validation. Set to `false`
    # to keep it disabled.
    member enabled : ::Bool, "enabled"

    # A priority score that determines which ephemeris to use when multiple
    # ephemerides overlap.
    #
    # Higher numbers take precedence. The default is 1. Must be 1 or
    # greater.
    member priority : ::Int32, "priority"

    # An overall expiration time for the ephemeris in UTC, after which it
    # will become `EXPIRED`.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # A name that you can use to identify the ephemeris.
    member name : ::String, "name", required: true

    # The ARN of the KMS key to use for encrypting the ephemeris.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Ephemeris data.
    member ephemeris : AWS::GroundStation::EphemerisData::Type, "ephemeris", converter: AWS::GroundStation::EphemerisData

    # Tags assigned to an ephemeris.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for the `CreateMissionProfile` operation.
  class CreateMissionProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a mission profile.
    member name : ::String, "name", required: true

    # Amount of time prior to contact start you'd like to receive a Ground
    # Station Contact State Change event indicating an upcoming pass.
    member contact_pre_pass_duration_seconds : ::Int32, "contactPrePassDurationSeconds"

    # Amount of time after a contact ends that you'd like to receive a
    # Ground Station Contact State Change event indicating the pass has
    # finished.
    member contact_post_pass_duration_seconds : ::Int32, "contactPostPassDurationSeconds"

    # **Required.**
    # Smallest amount of time in seconds that you'd like to see for an
    # available contact. AWS Ground Station will not present you with
    # contacts shorter than this duration.
    member minimum_viable_contact_duration_seconds : ::Int32, "minimumViableContactDurationSeconds", required: true

    # **Required.**
    # A list of lists of ARNs. Each list of ARNs is an edge, with a *from*
    # `Config` and a *to* `Config`.
    member dataflow_edges : ::Array(::Array(::String)), "dataflowEdges", required: true

    # **Required.**
    # ARN of a tracking `Config`.
    member tracking_config_arn : ::String, "trackingConfigArn", required: true

    # ARN of a telemetry sink `Config`.
    member telemetry_sink_config_arn : ::String, "telemetrySinkConfigArn"

    # Tags assigned to a mission profile.
    member tags : ::Hash(::String, ::String), "tags"

    # KMS key to use for encrypting streams.
    member streams_kms_key : AWS::GroundStation::KmsKey::Type, "streamsKmsKey", converter: AWS::GroundStation::KmsKey

    # Role to use for encrypting streams with KMS key.
    member streams_kms_role : ::String, "streamsKmsRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::Criticality, Criticality,
    {Required, "REQUIRED", ""},
    {Preferred, "PREFERRED", ""},
    {Removed, "REMOVED", ""},
  )

  # Information about a dataflow edge used in a contact.
  class DataflowDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member source : AWS::GroundStation::Source, "source"

    member destination : AWS::GroundStation::Destination, "destination"

    # Error message for a dataflow.
    member error_message : ::String, "errorMessage"

    # The UUID of the dataflow.
    member dataflow_id : ::String, "dataflowId"

    define_shape_methods
  end

  # Information about a dataflow endpoint.
  class DataflowEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of a dataflow endpoint.
    member name : ::String, "name"

    # Socket address of a dataflow endpoint.
    member address : AWS::GroundStation::SocketAddress, "address"

    # Status of a dataflow endpoint.
    member status : (AWS::GroundStation::EndpointStatus | ::String), "status", converter: AWS::GroundStation::Converters::EndpointStatus

    # Maximum transmission unit (MTU) size in bytes of a dataflow endpoint.
    member mtu : ::Int32, "mtu"

    define_shape_methods
  end

  # Information about the dataflow endpoint `Config`.
  class DataflowEndpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a dataflow endpoint.
    member dataflow_endpoint_name : ::String, "dataflowEndpointName", required: true

    # Region of a dataflow endpoint.
    member dataflow_endpoint_region : ::String, "dataflowEndpointRegion"

    define_shape_methods
  end

  # Response containing the ID of a dataflow endpoint group.
  class DataflowEndpointGroupIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a dataflow endpoint group.
    member dataflow_endpoint_group_id : ::String, "dataflowEndpointGroupId"

    define_shape_methods
  end

  # Item in a list of `DataflowEndpoint` groups.
  class DataflowEndpointListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a dataflow endpoint group.
    member dataflow_endpoint_group_id : ::String, "dataflowEndpointGroupId"

    # ARN of a dataflow endpoint group.
    member dataflow_endpoint_group_arn : ::String, "dataflowEndpointGroupArn"

    define_shape_methods
  end

  # Information about the decode `Config`.
  class DecodeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unvalidated JSON of a decode `Config`.
    member unvalidated_json : ::String, "unvalidatedJSON", required: true

    define_shape_methods
  end

  # Input for the `DeleteConfig` operation.
  class DeleteConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a `Config`.
    member config_id : ::String, "configId", ignore_serialize: true, required: true, http: {location: :label, wire: "configId"}

    # **Required.**
    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType, ignore_serialize: true, required: true, http: {location: :label, wire: "configType"}

    define_shape_methods
  end

  # Input for the `DeleteDataflowEndpointGroup` operation.
  class DeleteDataflowEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a dataflow endpoint group.
    member dataflow_endpoint_group_id : ::String, "dataflowEndpointGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataflowEndpointGroupId"}

    define_shape_methods
  end

  class DeleteEphemerisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Ground Station ephemeris ID.
    member ephemeris_id : ::String, "ephemerisId", ignore_serialize: true, required: true, http: {location: :label, wire: "ephemerisId"}

    define_shape_methods
  end

  # Input for the `DeleteMissionProfile` operation.
  class DeleteMissionProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a mission profile.
    member mission_profile_id : ::String, "missionProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "missionProfileId"}

    define_shape_methods
  end

  # Information about the demodulation `Config`.
  class DemodulationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unvalidated JSON of a demodulation `Config`.
    member unvalidated_json : ::String, "unvalidatedJSON", required: true

    define_shape_methods
  end

  struct DependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Name of the parameter that caused the exception.
    member parameter_name : ::String, "parameterName"

    define_shape_methods
  end

  # Dependency encountered an error.
  class DependencyException < ServiceError
    json_error DependencyExceptionPayload, message: message, message_key: "message"
  end

  # Input for the `DescribeContact` operation.
  class DescribeContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a contact.
    member contact_id : ::String, "contactId", ignore_serialize: true, required: true, http: {location: :label, wire: "contactId"}

    define_shape_methods
  end

  # Output for the `DescribeContact` operation.
  class DescribeContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a contact.
    member contact_id : ::String, "contactId"

    # ARN of a mission profile.
    member mission_profile_arn : ::String, "missionProfileArn"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    # Start time of a contact in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # End time of a contact in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Start time in UTC of the pre-pass period, at which you receive a
    # CloudWatch event indicating an upcoming pass.
    member pre_pass_start_time : ::Time, "prePassStartTime", converter: AWS::JSON::EpochSecondsConverter

    # End time in UTC of the post-pass period, at which you receive a
    # CloudWatch event indicating the pass has finished.
    member post_pass_end_time : ::Time, "postPassEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Ground station for a contact.
    member ground_station : ::String, "groundStation"

    # Status of a contact.
    member contact_status : (AWS::GroundStation::ContactStatus | ::String), "contactStatus", converter: AWS::GroundStation::Converters::ContactStatus

    # Error message for a contact.
    member error_message : ::String, "errorMessage"

    # Maximum elevation angle of a contact.
    member maximum_elevation : AWS::GroundStation::Elevation, "maximumElevation"

    # Tags assigned to a contact.
    member tags : ::Hash(::String, ::String), "tags"

    # Region where the `ReserveContact` API was called to schedule this
    # contact.
    member region : ::String, "region"

    # List describing source and destination details for each dataflow edge.
    member dataflow_list : ::Array(AWS::GroundStation::DataflowDetail), "dataflowList"

    # Projected time in UTC your satellite will rise above the [receive
    # mask](https://docs.aws.amazon.com/ground-station/latest/ug/site-masks.html).
    # This time is based on the satellite's current active ephemeris for
    # future contacts and the ephemeris that was active during contact
    # execution for completed contacts.
    member visibility_start_time : ::Time, "visibilityStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Projected time in UTC your satellite will set below the [receive
    # mask](https://docs.aws.amazon.com/ground-station/latest/ug/site-masks.html).
    # This time is based on the satellite's current active ephemeris for
    # future contacts and the ephemeris that was active during contact
    # execution for completed contacts.
    member visibility_end_time : ::Time, "visibilityEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Tracking configuration overrides specified when the contact was
    # reserved.
    member tracking_overrides : AWS::GroundStation::TrackingOverrides, "trackingOverrides"

    # The ephemeris that determines antenna pointing directions for the
    # contact.
    member ephemeris : AWS::GroundStation::EphemerisResponseData, "ephemeris"

    # Version information for a contact.
    member version : AWS::GroundStation::ContactVersion, "version"

    define_shape_methods
  end

  class DescribeContactVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a contact.
    member contact_id : ::String, "contactId", ignore_serialize: true, required: true, http: {location: :label, wire: "contactId"}

    # **Required.**
    # Version ID of a contact.
    member version_id : ::Int32, "versionId", ignore_serialize: true, required: true, http: {location: :label, wire: "versionId"}

    define_shape_methods
  end

  class DescribeContactVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a contact.
    member contact_id : ::String, "contactId"

    # ARN of the contact's mission profile.
    member mission_profile_arn : ::String, "missionProfileArn"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    # Start time of a contact in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # End time of a contact in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Start time in UTC of the pre-pass period, at which you receive a
    # CloudWatch event indicating an upcoming pass.
    member pre_pass_start_time : ::Time, "prePassStartTime", converter: AWS::JSON::EpochSecondsConverter

    # End time in UTC of the post-pass period, at which you receive a
    # CloudWatch event indicating the pass has finished.
    member post_pass_end_time : ::Time, "postPassEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Ground station for a contact.
    member ground_station : ::String, "groundStation"

    # Status of a contact.
    member contact_status : (AWS::GroundStation::ContactStatus | ::String), "contactStatus", converter: AWS::GroundStation::Converters::ContactStatus

    # Error message for a contact.
    member error_message : ::String, "errorMessage"

    # Maximum elevation angle of a contact.
    member maximum_elevation : AWS::GroundStation::Elevation, "maximumElevation"

    # Tags assigned to a contact.
    member tags : ::Hash(::String, ::String), "tags"

    # Region where the `ReserveContact` API was called to schedule this
    # contact.
    member region : ::String, "region"

    # List describing source and destination details for each dataflow edge.
    member dataflow_list : ::Array(AWS::GroundStation::DataflowDetail), "dataflowList"

    # Projected time in UTC your satellite will rise above the [receive
    # mask](https://docs.aws.amazon.com/ground-station/latest/ug/site-masks.html).
    # This time is based on the satellite's current active ephemeris for
    # future contacts and the ephemeris that was active during contact
    # execution for completed contacts.
    member visibility_start_time : ::Time, "visibilityStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Projected time in UTC your satellite will set below the [receive
    # mask](https://docs.aws.amazon.com/ground-station/latest/ug/site-masks.html).
    # This time is based on the satellite's current active ephemeris for
    # future contacts and the ephemeris that was active during contact
    # execution for completed contacts.
    member visibility_end_time : ::Time, "visibilityEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Tracking configuration overrides applied to this contact version. For
    # the initial version, these are the overrides specified when the
    # contact was reserved. For subsequent versions, these are the overrides
    # associated with that specific version update.
    member tracking_overrides : AWS::GroundStation::TrackingOverrides, "trackingOverrides"

    # The ephemeris that determines antenna pointing directions for the
    # contact.
    member ephemeris : AWS::GroundStation::EphemerisResponseData, "ephemeris"

    # Version information for a contact.
    member version : AWS::GroundStation::ContactVersion, "version"

    define_shape_methods
  end

  class DescribeEphemerisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Ground Station ephemeris ID.
    member ephemeris_id : ::String, "ephemerisId", ignore_serialize: true, required: true, http: {location: :label, wire: "ephemerisId"}

    define_shape_methods
  end

  class DescribeEphemerisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS Ground Station ephemeris ID.
    member ephemeris_id : ::String, "ephemerisId"

    # The AWS Ground Station satellite ID associated with ephemeris.
    member satellite_id : ::String, "satelliteId"

    # The status of the ephemeris.
    member status : (AWS::GroundStation::EphemerisStatus | ::String), "status", converter: AWS::GroundStation::Converters::EphemerisStatus

    # A priority score that determines which ephemeris to use when multiple
    # ephemerides overlap.
    #
    # Higher numbers take precedence. The default is 1. Must be 1 or
    # greater.
    member priority : ::Int32, "priority"

    # The time the ephemeris was uploaded in UTC.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # Whether or not the ephemeris is enabled.
    member enabled : ::Bool, "enabled"

    # A name that you can use to identify the ephemeris.
    member name : ::String, "name"

    # Tags assigned to an ephemeris.
    member tags : ::Hash(::String, ::String), "tags"

    # Supplied ephemeris data.
    member supplied_data : AWS::GroundStation::EphemerisTypeDescription::Type, "suppliedData", converter: AWS::GroundStation::EphemerisTypeDescription

    # Reason that an ephemeris failed validation. Appears only when the
    # status is `INVALID`.
    member invalid_reason : (AWS::GroundStation::EphemerisInvalidReason | ::String), "invalidReason", converter: AWS::GroundStation::Converters::EphemerisInvalidReason

    # Detailed error information for ephemerides with `INVALID` status.
    #
    # Provides specific error codes and messages to help diagnose validation
    # failures.
    member error_reasons : ::Array(AWS::GroundStation::EphemerisErrorReason), "errorReasons"

    define_shape_methods
  end

  # Dataflow details for the destination side.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType

    # UUID of a `Config`.
    member config_id : ::String, "configId"

    # Additional details for a `Config`, if type is dataflow endpoint or
    # antenna demod decode.
    member config_details : AWS::GroundStation::ConfigDetails::Type, "configDetails", converter: AWS::GroundStation::ConfigDetails

    # Region of a dataflow destination.
    member dataflow_destination_region : ::String, "dataflowDestinationRegion"

    define_shape_methods
  end

  # Data for agent discovery.
  class DiscoveryData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of public IP addresses to associate with agent.
    member public_ip_addresses : ::Array(::String), "publicIpAddresses", required: true

    # **Required.**
    # List of private IP addresses to associate with agent.
    member private_ip_addresses : ::Array(::String), "privateIpAddresses", required: true

    # **Required.**
    # List of capabilities to associate with agent.
    member capability_arns : ::Array(::String), "capabilityArns", required: true

    define_shape_methods
  end

  # Definition for a downlink agent endpoint
  class DownlinkAwsGroundStationAgentEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Downlink dataflow endpoint name
    member name : ::String, "name", required: true

    # **Required.**
    # Dataflow details for the downlink endpoint
    member dataflow_details : AWS::GroundStation::DownlinkDataflowDetails::Type, "dataflowDetails", converter: AWS::GroundStation::DownlinkDataflowDetails, required: true

    define_shape_methods
  end

  # Details for a downlink agent endpoint
  class DownlinkAwsGroundStationAgentEndpointDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Downlink dataflow endpoint name
    member name : ::String, "name", required: true

    # **Required.**
    # Dataflow details for the downlink endpoint
    member dataflow_details : AWS::GroundStation::DownlinkDataflowDetails::Type, "dataflowDetails", converter: AWS::GroundStation::DownlinkDataflowDetails, required: true

    # Status of the agent associated with the downlink dataflow endpoint
    member agent_status : (AWS::GroundStation::AgentStatus | ::String), "agentStatus", converter: AWS::GroundStation::Converters::AgentStatus

    # Health audit results for the downlink dataflow endpoint
    member audit_results : (AWS::GroundStation::AuditResults | ::String), "auditResults", converter: AWS::GroundStation::Converters::AuditResults

    define_shape_methods
  end

  # Connection details for Ground Station to Agent and Agent to customer
  class DownlinkConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member agent_ip_and_port_address : AWS::GroundStation::RangedConnectionDetails, "agentIpAndPortAddress", required: true

    # **Required.**
    member egress_address_and_port : AWS::GroundStation::ConnectionDetails, "egressAddressAndPort", required: true

    define_shape_methods
  end

  # Dataflow details for a downlink endpoint
  module DownlinkDataflowDetails
    module Readers
      define_variant_readers(
        {as_agent_connection_details, Variants::AgentConnectionDetails, AWS::GroundStation::DownlinkConnectionDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Downlink connection details for Ground Station to Agent and Agent to
      # customer
      class AgentConnectionDetails
        getter value : AWS::GroundStation::DownlinkConnectionDetails

        def initialize(@value : AWS::GroundStation::DownlinkConnectionDetails)
        end

        include Readers
        override_variant_reader(as_agent_connection_details, AWS::GroundStation::DownlinkConnectionDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::DownlinkConnectionDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentConnectionDetails | Unknown

    define_variant_factories(
      {agent_connection_details, AgentConnectionDetails, AWS::GroundStation::DownlinkConnectionDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "agentConnectionDetails" then Variants::AgentConnectionDetails.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DownlinkDataflowDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DownlinkDataflowDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AgentConnectionDetails then "agentConnectionDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::DownlinkDataflowDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::DownlinkDataflowDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::DownlinkDataflowDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::DownlinkDataflowDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::DownlinkDataflowDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Object that represents EIRP.
  class Eirp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Value of an EIRP. Valid values are between 20.0 to 50.0 dBW.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Units of an EIRP.
    member units : (AWS::GroundStation::EirpUnits | ::String), "units", converter: AWS::GroundStation::Converters::EirpUnits, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EirpUnits, EirpUnits,
    {Dbw, "dBW", ""},
  )

  # Elevation angle of the satellite in the sky during a contact.
  class Elevation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Elevation angle value.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Elevation angle units.
    member unit : (AWS::GroundStation::AngleUnits | ::String), "unit", converter: AWS::GroundStation::Converters::AngleUnits, required: true

    define_shape_methods
  end

  # Information about the endpoint details.
  class EndpointDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Endpoint security details including a list of subnets, a list of
    # security groups and a role to connect streams to instances.
    member security_details : AWS::GroundStation::SecurityDetails, "securityDetails"

    # A dataflow endpoint.
    member endpoint : AWS::GroundStation::DataflowEndpoint, "endpoint"

    # An agent endpoint.
    member aws_ground_station_agent_endpoint : AWS::GroundStation::AwsGroundStationAgentEndpoint, "awsGroundStationAgentEndpoint"

    # Definition for an uplink agent endpoint
    member uplink_aws_ground_station_agent_endpoint : AWS::GroundStation::UplinkAwsGroundStationAgentEndpointDetails, "uplinkAwsGroundStationAgentEndpoint"

    # Definition for a downlink agent endpoint
    member downlink_aws_ground_station_agent_endpoint : AWS::GroundStation::DownlinkAwsGroundStationAgentEndpointDetails, "downlinkAwsGroundStationAgentEndpoint"

    # A dataflow endpoint health status. This field is ignored when calling
    # `CreateDataflowEndpointGroup`.
    member health_status : (AWS::GroundStation::CapabilityHealth | ::String), "healthStatus", converter: AWS::GroundStation::Converters::CapabilityHealth

    # Health reasons for a dataflow endpoint. This field is ignored when
    # calling `CreateDataflowEndpointGroup`.
    member health_reasons : ::Array((AWS::GroundStation::CapabilityHealthReason | ::String)), "healthReasons", converter: ::JSON::ArrayConverter(AWS::GroundStation::Converters::CapabilityHealthReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EndpointStatus, EndpointStatus,
    {Created, "created", ""},
    {Creating, "creating", ""},
    {Deleted, "deleted", ""},
    {Deleting, "deleting", ""},
    {Failed, "failed", ""},
  )

  # Ephemeris data.
  module EphemerisData
    module Readers
      define_variant_readers(
        {as_tle, Variants::Tle, AWS::GroundStation::TLEEphemeris},
        {as_oem, Variants::Oem, AWS::GroundStation::OEMEphemeris},
        {as_az_el, Variants::AzEl, AWS::GroundStation::AzElEphemeris},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Tle
        getter value : AWS::GroundStation::TLEEphemeris

        def initialize(@value : AWS::GroundStation::TLEEphemeris)
        end

        include Readers
        override_variant_reader(as_tle, AWS::GroundStation::TLEEphemeris)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::TLEEphemeris.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Oem
        getter value : AWS::GroundStation::OEMEphemeris

        def initialize(@value : AWS::GroundStation::OEMEphemeris)
        end

        include Readers
        override_variant_reader(as_oem, AWS::GroundStation::OEMEphemeris)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::OEMEphemeris.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class AzEl
        getter value : AWS::GroundStation::AzElEphemeris

        def initialize(@value : AWS::GroundStation::AzElEphemeris)
        end

        include Readers
        override_variant_reader(as_az_el, AWS::GroundStation::AzElEphemeris)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AzElEphemeris.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tle | Variants::Oem | Variants::AzEl | Unknown

    define_variant_factories(
      {tle, Tle, AWS::GroundStation::TLEEphemeris},
      {oem, Oem, AWS::GroundStation::OEMEphemeris},
      {az_el, AzEl, AWS::GroundStation::AzElEphemeris},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "tle"  then Variants::Tle.new(pull)
                 when "oem"  then Variants::Oem.new(pull)
                 when "azEl" then Variants::AzEl.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EphemerisData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EphemerisData",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Tle  then "tle"
              in Variants::Oem  then "oem"
              in Variants::AzEl then "azEl"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::EphemerisData::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::EphemerisData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::EphemerisData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::EphemerisData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::EphemerisData.to_json(__v, json) } }
        end
      end
    end
  end

  # Description of ephemeris.
  class EphemerisDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Source Amazon S3 object used for the ephemeris.
    member source_s3_object : AWS::GroundStation::S3Object, "sourceS3Object"

    # Supplied ephemeris data.
    member ephemeris_data : ::String, "ephemerisData"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EphemerisErrorCode, EphemerisErrorCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {MismatchedSatcatId, "MISMATCHED_SATCAT_ID", ""},
    {OemVersionUnsupported, "OEM_VERSION_UNSUPPORTED", ""},
    {OriginatorMissing, "ORIGINATOR_MISSING", ""},
    {CreationDateMissing, "CREATION_DATE_MISSING", ""},
    {ObjectNameMissing, "OBJECT_NAME_MISSING", ""},
    {ObjectIdMissing, "OBJECT_ID_MISSING", ""},
    {RefFrameUnsupported, "REF_FRAME_UNSUPPORTED", ""},
    {RefFrameEpochUnsupported, "REF_FRAME_EPOCH_UNSUPPORTED", ""},
    {TimeSystemUnsupported, "TIME_SYSTEM_UNSUPPORTED", ""},
    {CenterBodyUnsupported, "CENTER_BODY_UNSUPPORTED", ""},
    {InterpolationMissing, "INTERPOLATION_MISSING", ""},
    {InterpolationDegreeInvalid, "INTERPOLATION_DEGREE_INVALID", ""},
    {AzElSegmentListMissing, "AZ_EL_SEGMENT_LIST_MISSING", ""},
    {InsufficientTimeAzEl, "INSUFFICIENT_TIME_AZ_EL", ""},
    {StartTimeInFuture, "START_TIME_IN_FUTURE", ""},
    {EndTimeInPast, "END_TIME_IN_PAST", ""},
    {ExpirationTimeTooEarly, "EXPIRATION_TIME_TOO_EARLY", ""},
    {StartTimeMetadataTooEarly, "START_TIME_METADATA_TOO_EARLY", ""},
    {StopTimeMetadataTooLate, "STOP_TIME_METADATA_TOO_LATE", ""},
    {AzElSegmentEndTimeBeforeStartTime, "AZ_EL_SEGMENT_END_TIME_BEFORE_START_TIME", ""},
    {AzElSegmentTimesOverlap, "AZ_EL_SEGMENT_TIMES_OVERLAP", ""},
    {AzElSegmentsOutOfOrder, "AZ_EL_SEGMENTS_OUT_OF_ORDER", ""},
    {TimeAzElItemsOutOfOrder, "TIME_AZ_EL_ITEMS_OUT_OF_ORDER", ""},
    {MeanMotionInvalid, "MEAN_MOTION_INVALID", ""},
    {TimeAzElAzRadianRangeInvalid, "TIME_AZ_EL_AZ_RADIAN_RANGE_INVALID", ""},
    {TimeAzElElRadianRangeInvalid, "TIME_AZ_EL_EL_RADIAN_RANGE_INVALID", ""},
    {TimeAzElAzDegreeRangeInvalid, "TIME_AZ_EL_AZ_DEGREE_RANGE_INVALID", ""},
    {TimeAzElElDegreeRangeInvalid, "TIME_AZ_EL_EL_DEGREE_RANGE_INVALID", ""},
    {TimeAzElAngleUnitsInvalid, "TIME_AZ_EL_ANGLE_UNITS_INVALID", ""},
    {InsufficientKmsPermissions, "INSUFFICIENT_KMS_PERMISSIONS", ""},
    {FileFormatInvalid, "FILE_FORMAT_INVALID", ""},
    {AzElSegmentReferenceEpochInvalid, "AZ_EL_SEGMENT_REFERENCE_EPOCH_INVALID", ""},
    {AzElSegmentStartTimeInvalid, "AZ_EL_SEGMENT_START_TIME_INVALID", ""},
    {AzElSegmentEndTimeInvalid, "AZ_EL_SEGMENT_END_TIME_INVALID", ""},
    {AzElSegmentValidTimeRangeInvalid, "AZ_EL_SEGMENT_VALID_TIME_RANGE_INVALID", ""},
    {AzElSegmentEndTimeTooLate, "AZ_EL_SEGMENT_END_TIME_TOO_LATE", ""},
    {AzElTotalDurationExceeded, "AZ_EL_TOTAL_DURATION_EXCEEDED", ""},
  )

  # Detailed error information for ephemeris validation failures.
  #
  # Provides an error code and descriptive message to help diagnose and
  # resolve validation issues.
  class EphemerisErrorReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code identifying the type of validation failure.
    #
    # See the [Troubleshooting Invalid Ephemerides
    # guide](https://docs.aws.amazon.com/ground-station/latest/ug/troubleshooting-invalid-ephemerides.html)
    # for error code details.
    member error_code : (AWS::GroundStation::EphemerisErrorCode | ::String), "errorCode", converter: AWS::GroundStation::Converters::EphemerisErrorCode, required: true

    # **Required.**
    # A human-readable message describing the validation failure.
    #
    # Provides specific details about what failed and may include
    # suggestions for remediation.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Filter for selecting contacts that use a specific ephemeris".
  module EphemerisFilter
    module Readers
      define_variant_readers(
        {as_az_el, Variants::AzEl, AWS::GroundStation::AzElEphemerisFilter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter for AzElEphemeris.
      class AzEl
        getter value : AWS::GroundStation::AzElEphemerisFilter

        def initialize(@value : AWS::GroundStation::AzElEphemerisFilter)
        end

        include Readers
        override_variant_reader(as_az_el, AWS::GroundStation::AzElEphemerisFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AzElEphemerisFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AzEl | Unknown

    define_variant_factories(
      {az_el, AzEl, AWS::GroundStation::AzElEphemerisFilter},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "azEl" then Variants::AzEl.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EphemerisFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EphemerisFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AzEl then "azEl"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::EphemerisFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::EphemerisFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::EphemerisFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::EphemerisFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::EphemerisFilter.to_json(__v, json) } }
        end
      end
    end
  end

  class EphemerisIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS Ground Station ephemeris ID.
    member ephemeris_id : ::String, "ephemerisId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EphemerisInvalidReason, EphemerisInvalidReason,
    {MetadataInvalid, "METADATA_INVALID", "Provided spacecraft identifiers such as spacecraft NORAD ID are invalid."},
    {TimeRangeInvalid, "TIME_RANGE_INVALID", "Start, end, or expiration time(s) are invalid for the provided ephemeris."},
    {TrajectoryInvalid, "TRAJECTORY_INVALID", "Provided ephemeris defines invalid spacecraft trajectory."},
    {KmsKeyInvalid, "KMS_KEY_INVALID", "Provided KMS key is invalid."},
    {ValidationError, "VALIDATION_ERROR", "Internal service error occurred while processing ephemeris."},
  )

  # Ephemeris item.
  class EphemerisItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS Ground Station ephemeris ID.
    member ephemeris_id : ::String, "ephemerisId"

    # The type of ephemeris.
    member ephemeris_type : (AWS::GroundStation::EphemerisType | ::String), "ephemerisType", converter: AWS::GroundStation::Converters::EphemerisType

    # The status of the ephemeris.
    member status : (AWS::GroundStation::EphemerisStatus | ::String), "status", converter: AWS::GroundStation::Converters::EphemerisStatus

    # A priority score that determines which ephemeris to use when multiple
    # ephemerides overlap.
    #
    # Higher numbers take precedence. The default is 1. Must be 1 or
    # greater.
    member priority : ::Int32, "priority"

    # Whether or not the ephemeris is enabled.
    member enabled : ::Bool, "enabled"

    # The time the ephemeris was uploaded in UTC.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # A name that you can use to identify the ephemeris.
    member name : ::String, "name"

    # Source Amazon S3 object used for the ephemeris.
    member source_s3_object : AWS::GroundStation::S3Object, "sourceS3Object"

    define_shape_methods
  end

  # Metadata describing a particular ephemeris.
  class EphemerisMetaData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `EphemerisSource` that generated a given ephemeris.
    member source : (AWS::GroundStation::EphemerisSource | ::String), "source", converter: AWS::GroundStation::Converters::EphemerisSource, required: true

    # UUID of a customer-provided ephemeris.
    #
    # This field is not populated for default ephemerides from Space Track.
    member ephemeris_id : ::String, "ephemerisId"

    # The epoch of a default, ephemeris from Space Track in UTC.
    #
    # This field is not populated for customer-provided ephemerides.
    member epoch : ::Time, "epoch", converter: AWS::JSON::EpochSecondsConverter

    # A name string associated with the ephemeris. Used as a human-readable
    # identifier for the ephemeris.
    #
    # A name is only returned for customer-provider ephemerides that have a
    # name associated.
    member name : ::String, "name"

    define_shape_methods
  end

  # Ephemeris data for a contact.
  class EphemerisResponseData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Type of ephemeris.
    member ephemeris_type : (AWS::GroundStation::EphemerisType | ::String), "ephemerisType", converter: AWS::GroundStation::Converters::EphemerisType, required: true

    # Unique identifier of the ephemeris. Appears only for custom
    # ephemerides.
    member ephemeris_id : ::String, "ephemerisId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EphemerisSource, EphemerisSource,
    {CustomerProvided, "CUSTOMER_PROVIDED", ""},
    {SpaceTrack, "SPACE_TRACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EphemerisStatus, EphemerisStatus,
    {Validating, "VALIDATING", ""},
    {Invalid, "INVALID", ""},
    {Error, "ERROR", ""},
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::EphemerisType, EphemerisType,
    {Tle, "TLE", ""},
    {Oem, "OEM", ""},
    {AzEl, "AZ_EL", ""},
    {ServiceManaged, "SERVICE_MANAGED", ""},
  )

  module EphemerisTypeDescription
    module Readers
      define_variant_readers(
        {as_tle, Variants::Tle, AWS::GroundStation::EphemerisDescription},
        {as_oem, Variants::Oem, AWS::GroundStation::EphemerisDescription},
        {as_az_el, Variants::AzEl, AWS::GroundStation::EphemerisDescription},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Tle
        getter value : AWS::GroundStation::EphemerisDescription

        def initialize(@value : AWS::GroundStation::EphemerisDescription)
        end

        include Readers
        override_variant_reader(as_tle, AWS::GroundStation::EphemerisDescription)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::EphemerisDescription.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Oem
        getter value : AWS::GroundStation::EphemerisDescription

        def initialize(@value : AWS::GroundStation::EphemerisDescription)
        end

        include Readers
        override_variant_reader(as_oem, AWS::GroundStation::EphemerisDescription)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::EphemerisDescription.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class AzEl
        getter value : AWS::GroundStation::EphemerisDescription

        def initialize(@value : AWS::GroundStation::EphemerisDescription)
        end

        include Readers
        override_variant_reader(as_az_el, AWS::GroundStation::EphemerisDescription)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::EphemerisDescription.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tle | Variants::Oem | Variants::AzEl | Unknown

    define_variant_factories(
      {tle, Tle, AWS::GroundStation::EphemerisDescription},
      {oem, Oem, AWS::GroundStation::EphemerisDescription},
      {az_el, AzEl, AWS::GroundStation::EphemerisDescription},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "tle"  then Variants::Tle.new(pull)
                 when "oem"  then Variants::Oem.new(pull)
                 when "azEl" then Variants::AzEl.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EphemerisTypeDescription",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EphemerisTypeDescription",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Tle  then "tle"
              in Variants::Oem  then "oem"
              in Variants::AzEl then "azEl"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::EphemerisTypeDescription::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::EphemerisTypeDescription.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::EphemerisTypeDescription.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::EphemerisTypeDescription.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::EphemerisTypeDescription.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the frequency.
  class Frequency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the frequency value. Valid values depend on the antenna
    # capabilities at the ground station used for the contact. For the
    # frequency ranges supported at public ground stations, see the [AWS
    # Ground Station Site
    # Capabilities](https://docs.aws.amazon.com/ground-station/latest/ug/locations.capabilities.html).
    # If you have access to a Dedicated Antenna, the Dedicated Antenna
    # contract holder can provide this information.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Frequency units.
    member units : (AWS::GroundStation::FrequencyUnits | ::String), "units", converter: AWS::GroundStation::Converters::FrequencyUnits, required: true

    define_shape_methods
  end

  # Describes the signal bandwidth.
  class FrequencyBandwidth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the signal bandwidth value. Valid values depend on the
    # `Config` type and on the antenna capabilities at the ground station
    # used for the contact. For the bandwidths supported at public ground
    # stations, see the [AWS Ground Station Site
    # Capabilities](https://docs.aws.amazon.com/ground-station/latest/ug/locations.capabilities.html).
    # If you have access to a Dedicated Antenna, the Dedicated Antenna
    # contract holder can provide this information.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Signal bandwidth units.
    member units : (AWS::GroundStation::BandwidthUnits | ::String), "units", converter: AWS::GroundStation::Converters::BandwidthUnits, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::FrequencyUnits, FrequencyUnits,
    {Ghz, "GHz", ""},
    {Mhz, "MHz", ""},
    {Khz, "kHz", ""},
  )

  class GetAgentConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of agent to get configuration information for.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    define_shape_methods
  end

  class GetAgentConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of agent.
    member agent_id : ::String, "agentId"

    # Tasking document for agent.
    member tasking_document : ::String, "taskingDocument"

    define_shape_methods
  end

  class GetAgentTaskResponseUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of agent requesting the response URL.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # GUID of the agent task for which the response URL is being requested.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class GetAgentTaskResponseUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # UUID of the agent.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # GUID of the agent task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # Presigned URL for uploading agent task response logs.
    member presigned_log_url : ::String, "presignedLogUrl", required: true

    define_shape_methods
  end

  # Input for the `GetConfig` operation.
  class GetConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a `Config`.
    member config_id : ::String, "configId", ignore_serialize: true, required: true, http: {location: :label, wire: "configId"}

    # **Required.**
    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType, ignore_serialize: true, required: true, http: {location: :label, wire: "configType"}

    define_shape_methods
  end

  # Output for the `GetConfig` operation.
  class GetConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # UUID of a `Config`.
    member config_id : ::String, "configId", required: true

    # **Required.**
    # ARN of a `Config`
    member config_arn : ::String, "configArn", required: true

    # **Required.**
    # Name of a `Config`.
    member name : ::String, "name", required: true

    # **Required.**
    # Data elements in a `Config`.
    member config_data : AWS::GroundStation::ConfigTypeData::Type, "configData", converter: AWS::GroundStation::ConfigTypeData, required: true

    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType

    # Tags assigned to a `Config`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for the `GetDataflowEndpointGroup` operation.
  class GetDataflowEndpointGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a dataflow endpoint group.
    member dataflow_endpoint_group_id : ::String, "dataflowEndpointGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataflowEndpointGroupId"}

    define_shape_methods
  end

  # Output for the `GetDataflowEndpointGroup` operation.
  class GetDataflowEndpointGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a dataflow endpoint group.
    member dataflow_endpoint_group_id : ::String, "dataflowEndpointGroupId"

    # ARN of a dataflow endpoint group.
    member dataflow_endpoint_group_arn : ::String, "dataflowEndpointGroupArn"

    # Details of a dataflow endpoint.
    member endpoints_details : ::Array(AWS::GroundStation::EndpointDetails), "endpointsDetails"

    # Tags assigned to a dataflow endpoint group.
    member tags : ::Hash(::String, ::String), "tags"

    # Amount of time, in seconds, before a contact starts that the Ground
    # Station Dataflow Endpoint Group will be in a `PREPASS` state. A Ground
    # Station Dataflow Endpoint Group State Change event will be emitted
    # when the Dataflow Endpoint Group enters and exits the `PREPASS` state.
    member contact_pre_pass_duration_seconds : ::Int32, "contactPrePassDurationSeconds"

    # Amount of time, in seconds, after a contact ends that the Ground
    # Station Dataflow Endpoint Group will be in a `POSTPASS` state. A
    # Ground Station Dataflow Endpoint Group State Change event will be
    # emitted when the Dataflow Endpoint Group enters and exits the
    # `POSTPASS` state.
    member contact_post_pass_duration_seconds : ::Int32, "contactPostPassDurationSeconds"

    define_shape_methods
  end

  # Input for the `GetMinuteUsage` operation.
  class GetMinuteUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The month being requested, with a value of 1-12.
    member month : ::Int32, "month", required: true

    # **Required.**
    # The year being requested, in the format of YYYY.
    member year : ::Int32, "year", required: true

    define_shape_methods
  end

  # Output for the `GetMinuteUsage` operation.
  class GetMinuteUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns whether or not an account has signed up for the reserved
    # minutes pricing plan, specific to the month being requested.
    member is_reserved_minutes_customer : ::Bool, "isReservedMinutesCustomer"

    # Total number of reserved minutes allocated, specific to the month
    # being requested.
    member total_reserved_minute_allocation : ::Int32, "totalReservedMinuteAllocation"

    # Upcoming minutes scheduled for an account, specific to the month being
    # requested.
    member upcoming_minutes_scheduled : ::Int32, "upcomingMinutesScheduled"

    # Total scheduled minutes for an account, specific to the month being
    # requested.
    member total_scheduled_minutes : ::Int32, "totalScheduledMinutes"

    # Estimated number of minutes remaining for an account, specific to the
    # month being requested.
    member estimated_minutes_remaining : ::Int32, "estimatedMinutesRemaining"

    define_shape_methods
  end

  # Input for the `GetMissionProfile` operation.
  class GetMissionProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a mission profile.
    member mission_profile_id : ::String, "missionProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "missionProfileId"}

    define_shape_methods
  end

  # Output for the `GetMissionProfile` operation.
  class GetMissionProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a mission profile.
    member mission_profile_id : ::String, "missionProfileId"

    # ARN of a mission profile.
    member mission_profile_arn : ::String, "missionProfileArn"

    # Name of a mission profile.
    member name : ::String, "name"

    # Region of a mission profile.
    member region : ::String, "region"

    # Amount of time prior to contact start you'd like to receive a
    # CloudWatch event indicating an upcoming pass.
    member contact_pre_pass_duration_seconds : ::Int32, "contactPrePassDurationSeconds"

    # Amount of time after a contact ends that you'd like to receive a
    # CloudWatch event indicating the pass has finished.
    member contact_post_pass_duration_seconds : ::Int32, "contactPostPassDurationSeconds"

    # Smallest amount of time in seconds that you'd like to see for an
    # available contact. AWS Ground Station will not present you with
    # contacts shorter than this duration.
    member minimum_viable_contact_duration_seconds : ::Int32, "minimumViableContactDurationSeconds"

    # A list of lists of ARNs. Each list of ARNs is an edge, with a *from*
    # `Config` and a *to* `Config`.
    member dataflow_edges : ::Array(::Array(::String)), "dataflowEdges"

    # ARN of a tracking `Config`.
    member tracking_config_arn : ::String, "trackingConfigArn"

    # ARN of a telemetry sink `Config`.
    member telemetry_sink_config_arn : ::String, "telemetrySinkConfigArn"

    # Tags assigned to a mission profile.
    member tags : ::Hash(::String, ::String), "tags"

    # KMS key to use for encrypting streams.
    member streams_kms_key : AWS::GroundStation::KmsKey::Type, "streamsKmsKey", converter: AWS::GroundStation::KmsKey

    # Role to use for encrypting streams with KMS key.
    member streams_kms_role : ::String, "streamsKmsRole"

    define_shape_methods
  end

  # Input for the `GetSatellite` operation.
  class GetSatelliteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a satellite.
    member satellite_id : ::String, "satelliteId", ignore_serialize: true, required: true, http: {location: :label, wire: "satelliteId"}

    define_shape_methods
  end

  # Output for the `GetSatellite` operation.
  class GetSatelliteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a satellite.
    member satellite_id : ::String, "satelliteId"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    # NORAD satellite ID number.
    member norad_satellite_id : ::Int32, "noradSatelliteID", default: 0

    # A list of ground stations to which the satellite is on-boarded.
    member ground_stations : ::Array(::String), "groundStations"

    # The current ephemeris being used to compute the trajectory of the
    # satellite.
    member current_ephemeris : AWS::GroundStation::EphemerisMetaData, "currentEphemeris"

    define_shape_methods
  end

  # Information about the ground station data.
  class GroundStationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of a ground station.
    member ground_station_id : ::String, "groundStationId"

    # Name of a ground station.
    member ground_station_name : ::String, "groundStationName"

    # Ground station Region.
    member region : ::String, "region"

    define_shape_methods
  end

  # Item in a list of ground station reservations.
  class GroundStationReservationListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Type of a ground station reservation.
    member reservation_type : (AWS::GroundStation::ReservationType | ::String), "reservationType", converter: AWS::GroundStation::Converters::ReservationType, required: true

    # **Required.**
    # ID of a ground station.
    member ground_station_id : ::String, "groundStationId", required: true

    # **Required.**
    # Name of an antenna.
    member antenna_name : ::String, "antennaName", required: true

    # **Required.**
    # Start time of a ground station reservation in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End time of a ground station reservation in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Details of a ground station reservation.
    member reservation_details : AWS::GroundStation::ReservationDetails::Type, "reservationDetails", converter: AWS::GroundStation::ReservationDetails, required: true

    define_shape_methods
  end

  # Time range specified using ISO 8601 format timestamps.
  class ISO8601TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start time in ISO 8601 format in Coordinated Universal Time (UTC).
    #
    # Example: `2026-11-15T10:28:48.000Z`
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # End time in ISO 8601 format in Coordinated Universal Time (UTC).
    #
    # Example: `2024-01-15T12:00:00.000Z`
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # An integer range that has a minimum and maximum value.
  class IntegerRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A minimum value.
    member minimum : ::Int32, "minimum", required: true

    # **Required.**
    # A maximum value.
    member maximum : ::Int32, "maximum", required: true

    define_shape_methods
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Name of the invalid parameter.
    member parameter_name : ::String, "parameterName"

    define_shape_methods
  end

  # One or more parameters are not valid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  # Information for telemetry delivery to Kinesis Data Streams.
  class KinesisDataStreamData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the IAM Role used by AWS Ground Station to deliver telemetry.
    member kinesis_role_arn : ::String, "kinesisRoleArn", required: true

    # **Required.**
    # ARN of the Kinesis Data Stream to deliver telemetry to.
    member kinesis_data_stream_arn : ::String, "kinesisDataStreamArn", required: true

    define_shape_methods
  end

  # KMS key info.
  module KmsKey
    module Readers
      define_variant_readers(
        {as_kms_key_arn, Variants::KmsKeyArn, ::String},
        {as_kms_alias_arn, Variants::KmsAliasArn, ::String},
        {as_kms_alias_name, Variants::KmsAliasName, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # KMS Key Arn.
      class KmsKeyArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_kms_key_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # KMS Alias Arn.
      class KmsAliasArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_kms_alias_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # KMS Alias Name.
      class KmsAliasName
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_kms_alias_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KmsKeyArn | Variants::KmsAliasArn | Variants::KmsAliasName | Unknown

    define_variant_factories(
      {kms_key_arn, KmsKeyArn, ::String},
      {kms_alias_arn, KmsAliasArn, ::String},
      {kms_alias_name, KmsAliasName, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "kmsKeyArn"    then Variants::KmsKeyArn.new(pull)
                 when "kmsAliasArn"  then Variants::KmsAliasArn.new(pull)
                 when "kmsAliasName" then Variants::KmsAliasName.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "KmsKey",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "KmsKey",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::KmsKeyArn    then "kmsKeyArn"
              in Variants::KmsAliasArn  then "kmsAliasArn"
              in Variants::KmsAliasName then "kmsAliasName"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::KmsKey::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::KmsKey.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::KmsKey.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::KmsKey.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::KmsKey.to_json(__v, json) } }
        end
      end
    end
  end

  class ListAntennasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of a ground station.
    member ground_station_id : ::String, "groundStationId", ignore_serialize: true, required: true, http: {location: :label, wire: "groundStationId"}

    # Maximum number of antennas returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the request of a previous `ListAntennas` call.
    # Used to get the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAntennasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of antennas.
    member antenna_list : ::Array(AWS::GroundStation::AntennaListItem), "antennaList", required: true

    # Next token to be used in a subsequent `ListAntennas` call to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for the `ListConfigs` operation.
  class ListConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of `Configs` returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the request of a previous `ListConfigs` call.
    # Used to get the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the `ListConfigs` operation.
  class ListConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token returned in the response of a previous `ListConfigs` call.
    # Used to get the next page of results.
    member next_token : ::String, "nextToken"

    # List of `Config` items.
    member config_list : ::Array(AWS::GroundStation::ConfigListItem), "configList"

    define_shape_methods
  end

  class ListContactVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a contact.
    member contact_id : ::String, "contactId", ignore_serialize: true, required: true, http: {location: :label, wire: "contactId"}

    # Maximum number of contact versions returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the request of a previous `ListContactVersions`
    # call. Used to get the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListContactVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token to be used in a subsequent `ListContactVersions` call to
    # retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # List of contact versions.
    member contact_versions_list : ::Array(AWS::GroundStation::ContactVersion), "contactVersionsList"

    define_shape_methods
  end

  # Input for the `ListContacts` operation.
  class ListContactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of contacts returned.
    member max_results : ::Int32, "maxResults"

    # Next token returned in the request of a previous `ListContacts` call.
    # Used to get the next page of results.
    member next_token : ::String, "nextToken"

    # **Required.**
    # Status of a contact reservation.
    member status_list : ::Array((AWS::GroundStation::ContactStatus | ::String)), "statusList", converter: ::JSON::ArrayConverter(AWS::GroundStation::Converters::ContactStatus), required: true

    # **Required.**
    # Start time of a contact in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End time of a contact in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Name of a ground station.
    member ground_station : ::String, "groundStation"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    # ARN of a mission profile.
    member mission_profile_arn : ::String, "missionProfileArn"

    # Filter for selecting contacts that use a specific ephemeris".
    member ephemeris : AWS::GroundStation::EphemerisFilter::Type, "ephemeris", converter: AWS::GroundStation::EphemerisFilter

    define_shape_methods
  end

  # Output for the `ListContacts` operation.
  class ListContactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token returned in the response of a previous `ListContacts` call.
    # Used to get the next page of results.
    member next_token : ::String, "nextToken"

    # List of contacts.
    member contact_list : ::Array(AWS::GroundStation::ContactData), "contactList"

    define_shape_methods
  end

  # Input for the `ListDataflowEndpointGroups` operation.
  class ListDataflowEndpointGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of dataflow endpoint groups returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the request of a previous
    # `ListDataflowEndpointGroups` call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the `ListDataflowEndpointGroups` operation.
  class ListDataflowEndpointGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token returned in the response of a previous
    # `ListDataflowEndpointGroups` call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken"

    # A list of dataflow endpoint groups.
    member dataflow_endpoint_group_list : ::Array(AWS::GroundStation::DataflowEndpointListItem), "dataflowEndpointGroupList"

    define_shape_methods
  end

  class ListEphemeridesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AWS Ground Station satellite ID to list ephemeris for.
    member satellite_id : ::String, "satelliteId"

    # Filter ephemerides by type. If not specified, all ephemeris types will
    # be returned.
    member ephemeris_type : (AWS::GroundStation::EphemerisType | ::String), "ephemerisType", converter: AWS::GroundStation::Converters::EphemerisType

    # **Required.**
    # The start time for the list operation in UTC. Returns ephemerides with
    # expiration times within your specified time range.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time for the list operation in UTC. Returns ephemerides with
    # expiration times within your specified time range.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The list of ephemeris status to return.
    member status_list : ::Array((AWS::GroundStation::EphemerisStatus | ::String)), "statusList", converter: ::JSON::ArrayConverter(AWS::GroundStation::Converters::EphemerisStatus)

    # Maximum number of ephemerides to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEphemeridesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token.
    member next_token : ::String, "nextToken"

    # List of ephemerides.
    member ephemerides : ::Array(AWS::GroundStation::EphemerisItem), "ephemerides"

    define_shape_methods
  end

  class ListGroundStationReservationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of a ground station.
    member ground_station_id : ::String, "groundStationId", ignore_serialize: true, required: true, http: {location: :label, wire: "groundStationId"}

    # **Required.**
    # Start time of the reservation window in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime", format: "epoch-seconds"}

    # **Required.**
    # End time of the reservation window in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime", format: "epoch-seconds"}

    # Types of reservations to filter by.
    member reservation_types : ::Array((AWS::GroundStation::ReservationType | ::String)), "reservationTypes", converter: ::JSON::ArrayConverter(AWS::GroundStation::Converters::ReservationType), ignore_serialize: true, http: {location: :query, wire: "reservationTypes", list: true}

    # Maximum number of ground station reservations returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the request of a previous
    # `ListGroundStationReservations` call. Used to get the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGroundStationReservationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of ground station reservations.
    member reservation_list : ::Array(AWS::GroundStation::GroundStationReservationListItem), "reservationList", required: true

    # Next token to be used in a subsequent `ListGroundStationReservations`
    # call to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for the `ListGroundStations` operation.
  class ListGroundStationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Satellite ID to retrieve on-boarded ground stations.
    member satellite_id : ::String, "satelliteId", ignore_serialize: true, http: {location: :query, wire: "satelliteId"}

    # Maximum number of ground stations returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token that can be supplied in the next call to get the next page
    # of ground stations.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the `ListGroundStations` operation.
  class ListGroundStationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token that can be supplied in the next call to get the next page
    # of ground stations.
    member next_token : ::String, "nextToken"

    # List of ground stations.
    member ground_station_list : ::Array(AWS::GroundStation::GroundStationData), "groundStationList"

    define_shape_methods
  end

  # Input for the `ListMissionProfiles` operation.
  class ListMissionProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of mission profiles returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token returned in the request of a previous `ListMissionProfiles`
    # call. Used to get the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the `ListMissionProfiles` operation.
  class ListMissionProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token returned in the response of a previous
    # `ListMissionProfiles` call. Used to get the next page of results.
    member next_token : ::String, "nextToken"

    # List of mission profiles.
    member mission_profile_list : ::Array(AWS::GroundStation::MissionProfileListItem), "missionProfileList"

    define_shape_methods
  end

  # Input for the `ListSatellites` operation.
  class ListSatellitesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of satellites returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next token that can be supplied in the next call to get the next page
    # of satellites.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the `ListSatellites` operation.
  class ListSatellitesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Next token that can be supplied in the next call to get the next page
    # of satellites.
    member next_token : ::String, "nextToken"

    # List of satellites.
    member satellites : ::Array(AWS::GroundStation::SatelliteListItem), "satellites"

    define_shape_methods
  end

  # Input for the `ListTagsForResource` operation.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of a resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # Output for the `ListTagsForResource` operation.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags assigned to a resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Details of a maintenance reservation.
  class MaintenanceReservationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Type of maintenance.
    member maintenance_type : (AWS::GroundStation::MaintenanceType | ::String), "maintenanceType", converter: AWS::GroundStation::Converters::MaintenanceType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::MaintenanceType, MaintenanceType,
    {Planned, "PLANNED", ""},
    {Unplanned, "UNPLANNED", ""},
  )

  # Response containing the ID of a mission profile.
  class MissionProfileIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a mission profile.
    member mission_profile_id : ::String, "missionProfileId"

    define_shape_methods
  end

  # Item in a list of mission profiles.
  class MissionProfileListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a mission profile.
    member mission_profile_id : ::String, "missionProfileId"

    # ARN of a mission profile.
    member mission_profile_arn : ::String, "missionProfileArn"

    # Region of a mission profile.
    member region : ::String, "region"

    # Name of a mission profile.
    member name : ::String, "name"

    define_shape_methods
  end

  # Ephemeris data in Orbit Ephemeris Message (OEM) format.
  #
  # AWS Ground Station processes OEM ephemerides according to the [CCSDS
  # standard](https://ccsds.org/Pubs/502x0b3e1.pdf) with some extra
  # restrictions. OEM files should be in KVN format. For more detail about
  # the OEM format that AWS Ground Station supports, see [OEM ephemeris
  # format](https://docs.aws.amazon.com/ground-station/latest/ug/providing-oem-ephemeris-data.html#oem-ephemeris-format)
  # in the AWS Ground Station user guide.
  class OEMEphemeris
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 object that contains the ephemeris data.
    member s3_object : AWS::GroundStation::S3Object, "s3Object"

    # OEM data that you provide directly instead of using an Amazon S3
    # object.
    member oem_data : ::String, "oemData"

    define_shape_methods
  end

  # Program track settings for OEMEphemeris.
  class OemProgramTrackSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the OEM ephemeris.
    member ephemeris_id : ::String, "ephemerisId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::Polarization, Polarization,
    {RightHand, "RIGHT_HAND", ""},
    {LeftHand, "LEFT_HAND", ""},
    {None, "NONE", ""},
  )

  # Program track settings for an antenna during a contact.
  module ProgramTrackSettings
    module Readers
      define_variant_readers(
        {as_az_el, Variants::AzEl, AWS::GroundStation::AzElProgramTrackSettings},
        {as_oem, Variants::Oem, AWS::GroundStation::OemProgramTrackSettings},
        {as_tle, Variants::Tle, AWS::GroundStation::TleProgramTrackSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Program track settings for AzElEphemeris.
      class AzEl
        getter value : AWS::GroundStation::AzElProgramTrackSettings

        def initialize(@value : AWS::GroundStation::AzElProgramTrackSettings)
        end

        include Readers
        override_variant_reader(as_az_el, AWS::GroundStation::AzElProgramTrackSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::AzElProgramTrackSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Program track settings for OEMEphemeris.
      class Oem
        getter value : AWS::GroundStation::OemProgramTrackSettings

        def initialize(@value : AWS::GroundStation::OemProgramTrackSettings)
        end

        include Readers
        override_variant_reader(as_oem, AWS::GroundStation::OemProgramTrackSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::OemProgramTrackSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Program track settings for TLEEphemeris.
      class Tle
        getter value : AWS::GroundStation::TleProgramTrackSettings

        def initialize(@value : AWS::GroundStation::TleProgramTrackSettings)
        end

        include Readers
        override_variant_reader(as_tle, AWS::GroundStation::TleProgramTrackSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::TleProgramTrackSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AzEl | Variants::Oem | Variants::Tle | Unknown

    define_variant_factories(
      {az_el, AzEl, AWS::GroundStation::AzElProgramTrackSettings},
      {oem, Oem, AWS::GroundStation::OemProgramTrackSettings},
      {tle, Tle, AWS::GroundStation::TleProgramTrackSettings},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "azEl" then Variants::AzEl.new(pull)
                 when "oem"  then Variants::Oem.new(pull)
                 when "tle"  then Variants::Tle.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProgramTrackSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProgramTrackSettings",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AzEl then "azEl"
              in Variants::Oem  then "oem"
              in Variants::Tle  then "tle"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::ProgramTrackSettings::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::ProgramTrackSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::ProgramTrackSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::ProgramTrackSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::ProgramTrackSettings.to_json(__v, json) } }
        end
      end
    end
  end

  # Ingress address of AgentEndpoint with a port range and an optional mtu.
  class RangedConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A ranged socket address.
    member socket_address : AWS::GroundStation::RangedSocketAddress, "socketAddress", required: true

    # Maximum transmission unit (MTU) size in bytes of a dataflow endpoint.
    member mtu : ::Int32, "mtu"

    define_shape_methods
  end

  # A socket address with a port range.
  class RangedSocketAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # IPv4 socket address.
    member name : ::String, "name", required: true

    # **Required.**
    # Port range of a socket address.
    member port_range : AWS::GroundStation::IntegerRange, "portRange", required: true

    define_shape_methods
  end

  class RegisterAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Data for associating an agent with the capabilities it is managing.
    member discovery_data : AWS::GroundStation::DiscoveryData, "discoveryData", required: true

    # **Required.**
    # Detailed information about the agent being registered.
    member agent_details : AWS::GroundStation::AgentDetails, "agentDetails", required: true

    # Tags assigned to an `Agent`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class RegisterAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of registered agent.
    member agent_id : ::String, "agentId"

    define_shape_methods
  end

  # Details of a ground station reservation.
  module ReservationDetails
    module Readers
      define_variant_readers(
        {as_maintenance, Variants::Maintenance, AWS::GroundStation::MaintenanceReservationDetails},
        {as_contact, Variants::Contact, AWS::GroundStation::ContactReservationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details of a maintenance reservation.
      class Maintenance
        getter value : AWS::GroundStation::MaintenanceReservationDetails

        def initialize(@value : AWS::GroundStation::MaintenanceReservationDetails)
        end

        include Readers
        override_variant_reader(as_maintenance, AWS::GroundStation::MaintenanceReservationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::MaintenanceReservationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details of a contact reservation.
      class Contact
        getter value : AWS::GroundStation::ContactReservationDetails

        def initialize(@value : AWS::GroundStation::ContactReservationDetails)
        end

        include Readers
        override_variant_reader(as_contact, AWS::GroundStation::ContactReservationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::ContactReservationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Maintenance | Variants::Contact | Unknown

    define_variant_factories(
      {maintenance, Maintenance, AWS::GroundStation::MaintenanceReservationDetails},
      {contact, Contact, AWS::GroundStation::ContactReservationDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "maintenance" then Variants::Maintenance.new(pull)
                 when "contact"     then Variants::Contact.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReservationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReservationDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Maintenance then "maintenance"
              in Variants::Contact     then "contact"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::ReservationDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::ReservationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::ReservationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::ReservationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::ReservationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::ReservationType, ReservationType,
    {Maintenance, "MAINTENANCE", ""},
    {Contact, "CONTACT", ""},
  )

  # Input for the `ReserveContact` operation.
  class ReserveContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of a mission profile.
    member mission_profile_arn : ::String, "missionProfileArn", required: true

    # ARN of a satellite
    member satellite_arn : ::String, "satelliteArn"

    # **Required.**
    # Start time of a contact in UTC.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End time of a contact in UTC.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Name of a ground station.
    member ground_station : ::String, "groundStation", required: true

    # Tags assigned to a contact.
    member tags : ::Hash(::String, ::String), "tags"

    # Tracking configuration overrides for the contact.
    member tracking_overrides : AWS::GroundStation::TrackingOverrides, "trackingOverrides"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource is in use by non-terminal state contacts and
  # cannot be modified or deleted.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Name of the parameter that exceeded the resource limit.
    member parameter_name : ::String, "parameterName"

    define_shape_methods
  end

  # Account limits for this resource have been exceeded.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Object stored in Amazon S3 containing ephemeris data.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amazon S3 Bucket name.
    member bucket : ::String, "bucket"

    # An Amazon S3 key for the ephemeris.
    member key : ::String, "key"

    # For versioned Amazon S3 objects, the version to use for the ephemeris.
    member version : ::String, "version"

    define_shape_methods
  end

  # Information about an S3 recording `Config`.
  class S3RecordingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the bucket to record to.
    member bucket_arn : ::String, "bucketArn", required: true

    # **Required.**
    # ARN of the role Ground Station assumes to write data to the bucket.
    member role_arn : ::String, "roleArn", required: true

    # S3 Key prefix to prefice data files.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Details about an S3 recording `Config` used in a contact.
  class S3RecordingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the bucket used.
    member bucket_arn : ::String, "bucketArn"

    # Key template used for the S3 Recording Configuration
    member key_template : ::String, "keyTemplate"

    define_shape_methods
  end

  # Item in a list of satellites.
  class SatelliteListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a satellite.
    member satellite_id : ::String, "satelliteId"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    # NORAD satellite ID number.
    member norad_satellite_id : ::Int32, "noradSatelliteID", default: 0

    # A list of ground stations to which the satellite is on-boarded.
    member ground_stations : ::Array(::String), "groundStations"

    # The current ephemeris being used to compute the trajectory of the
    # satellite.
    member current_ephemeris : AWS::GroundStation::EphemerisMetaData, "currentEphemeris"

    define_shape_methods
  end

  # Information about endpoints.
  class SecurityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of subnets where AWS Ground Station places elastic network
    # interfaces to send streams to your instances.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The security groups to attach to the elastic network interfaces.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # ARN to a role needed for connecting streams to your instances.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Parameter name that caused the exception
    member parameter_name : ::String, "parameterName"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about the socket address.
  class SocketAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a socket address.
    member name : ::String, "name", required: true

    # **Required.**
    # Port of a socket address.
    member port : ::Int32, "port", required: true

    define_shape_methods
  end

  # Dataflow details for the source side.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType

    # UUID of a `Config`.
    member config_id : ::String, "configId"

    # Additional details for a `Config`, if type is `dataflow-endpoint` or
    # `antenna-downlink-demod-decode`
    member config_details : AWS::GroundStation::ConfigDetails::Type, "configDetails", converter: AWS::GroundStation::ConfigDetails

    # Region of a dataflow source.
    member dataflow_source_region : ::String, "dataflowSourceRegion"

    define_shape_methods
  end

  # Object that describes a spectral `Config`.
  class SpectrumConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the center frequency of a spectral `Config`. Valid values
    # depend on the antenna capabilities at the ground station used for the
    # contact. For the frequency ranges supported at public ground stations,
    # see the [AWS Ground Station Site
    # Capabilities](https://docs.aws.amazon.com/ground-station/latest/ug/locations.capabilities.html).
    # If you have access to a Dedicated Antenna, the Dedicated Antenna
    # contract holder can provide this information.
    member center_frequency : AWS::GroundStation::Frequency, "centerFrequency", required: true

    # **Required.**
    # Specifies the signal bandwidth of a spectral `Config`. Valid values
    # depend on the `Config` type and on the antenna capabilities at the
    # ground station used for the contact. For the bandwidths supported at
    # public ground stations, see the [AWS Ground Station Site
    # Capabilities](https://docs.aws.amazon.com/ground-station/latest/ug/locations.capabilities.html).
    # If you have access to a Dedicated Antenna, the Dedicated Antenna
    # contract holder can provide this information.
    #
    # For the uplink bandwidth, use the `bandwidth` field of
    # `UplinkSpectrumConfig`.
    member bandwidth : AWS::GroundStation::FrequencyBandwidth, "bandwidth", required: true

    # Polarization of a spectral `Config`. Capturing both `"RIGHT_HAND"` and
    # `"LEFT_HAND"` polarization requires two separate configs.
    member polarization : (AWS::GroundStation::Polarization | ::String), "polarization", converter: AWS::GroundStation::Converters::Polarization

    define_shape_methods
  end

  # Two-line element set (TLE) data.
  class TLEData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # First line of two-line element set (TLE) data.
    member tle_line1 : ::String, "tleLine1", required: true

    # **Required.**
    # Second line of two-line element set (TLE) data.
    member tle_line2 : ::String, "tleLine2", required: true

    # **Required.**
    # The valid time range for the TLE. Time ranges must be continuous
    # without gaps or overlaps.
    member valid_time_range : AWS::GroundStation::TimeRange, "validTimeRange", required: true

    define_shape_methods
  end

  # Two-line element set (TLE) ephemeris.
  #
  # For more detail about providing Two-line element sets to AWS Ground
  # Station, see the [TLE
  # section](https://docs.aws.amazon.com/ground-station/latest/ug/providing-tle-ephemeris-data.html)
  # of the AWS Ground Station user guide.
  class TLEEphemeris
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 object that contains the ephemeris data.
    member s3_object : AWS::GroundStation::S3Object, "s3Object"

    # TLE data that you provide directly instead of using an Amazon S3
    # object.
    member tle_data : ::Array(AWS::GroundStation::TLEData), "tleData"

    define_shape_methods
  end

  # Input for the `TagResource` operation.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of a resource tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tags assigned to a resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Output for the `TagResource` operation.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a telemetry sink `Config`.
  class TelemetrySinkConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of telemetry sink.
    member telemetry_sink_type : (AWS::GroundStation::TelemetrySinkType | ::String), "telemetrySinkType", converter: AWS::GroundStation::Converters::TelemetrySinkType, required: true

    # **Required.**
    # Information about the telemetry sink specified by the
    # `telemetrySinkType`.
    member telemetry_sink_data : AWS::GroundStation::TelemetrySinkData::Type, "telemetrySinkData", converter: AWS::GroundStation::TelemetrySinkData, required: true

    define_shape_methods
  end

  # Information about a telemetry sink.
  module TelemetrySinkData
    module Readers
      define_variant_readers(
        {as_kinesis_data_stream_data, Variants::KinesisDataStreamData, AWS::GroundStation::KinesisDataStreamData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a telemetry sink of type `KINESIS_DATA_STREAM`.
      class KinesisDataStreamData
        getter value : AWS::GroundStation::KinesisDataStreamData

        def initialize(@value : AWS::GroundStation::KinesisDataStreamData)
        end

        include Readers
        override_variant_reader(as_kinesis_data_stream_data, AWS::GroundStation::KinesisDataStreamData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::KinesisDataStreamData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KinesisDataStreamData | Unknown

    define_variant_factories(
      {kinesis_data_stream_data, KinesisDataStreamData, AWS::GroundStation::KinesisDataStreamData},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "kinesisDataStreamData" then Variants::KinesisDataStreamData.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TelemetrySinkData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TelemetrySinkData",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::KinesisDataStreamData then "kinesisDataStreamData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::TelemetrySinkData::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::TelemetrySinkData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::TelemetrySinkData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::TelemetrySinkData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::TelemetrySinkData.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::TelemetrySinkType, TelemetrySinkType,
    {KinesisDataStream, "KINESIS_DATA_STREAM", ""},
  )

  # Time-tagged azimuth elevation pointing data.
  #
  # Specifies the antenna pointing direction at a specific time offset from
  # the segment's reference epoch.
  class TimeAzEl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Time offset in atomic seconds from the segment's reference epoch.
    #
    # All `dt` values within a segment must be in ascending order with no
    # duplicates.
    #
    # `dt` values may be:
    #
    # - negative
    # - expressed as fractions of a second
    # - expressed in scientific notation
    member dt : ::Float64, "dt", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Azimuth angle at the specified time.
    #
    # Valid ranges by unit:
    #
    # - `DEGREE_ANGLE`: -180 to 360 degrees, measured clockwise from true
    #   north
    # - `RADIAN`: -π to 2π radians, measured clockwise from true north
    member az : ::Float64, "az", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Elevation angle at the specified time.
    #
    # Valid ranges by unit:
    #
    # - `DEGREE_ANGLE`: -90 to 90 degrees, where 0 is the horizon, 90 is
    #   zenith, and negative values are below the horizon
    # - `RADIAN`: -π/2 to π/2 radians, where 0 is the horizon, π/2 is
    #   zenith, and negative values are below the horizon
    member el : ::Float64, "el", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A time range with a start and end time.
  class TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unix epoch timestamp in UTC at which the time range starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Unix epoch timestamp in UTC at which the time range ends.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Program track settings for TLEEphemeris.
  class TleProgramTrackSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the TLE ephemeris.
    member ephemeris_id : ::String, "ephemerisId", required: true

    define_shape_methods
  end

  # Object that determines whether tracking should be used during a contact
  # executed with this `Config` in the mission profile.
  class TrackingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Current setting for autotrack.
    member autotrack : (AWS::GroundStation::Criticality | ::String), "autotrack", converter: AWS::GroundStation::Converters::Criticality, required: true

    define_shape_methods
  end

  # Overrides the default tracking configuration on an antenna during a
  # contact.
  class TrackingOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Program track settings to override for antenna tracking during the
    # contact.
    member program_track_settings : AWS::GroundStation::ProgramTrackSettings::Type, "programTrackSettings", converter: AWS::GroundStation::ProgramTrackSettings

    define_shape_methods
  end

  # Input for the `UntagResource` operation.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of a resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Keys of a resource tag.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Output for the `UntagResource` operation.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAgentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of agent to update.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # GUID of agent task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # Aggregate status for agent.
    member aggregate_status : AWS::GroundStation::AggregateStatus, "aggregateStatus", required: true

    # **Required.**
    # List of component statuses for agent.
    member component_statuses : ::Array(AWS::GroundStation::ComponentStatusData), "componentStatuses", required: true

    define_shape_methods
  end

  class UpdateAgentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # UUID of updated agent.
    member agent_id : ::String, "agentId", required: true

    define_shape_methods
  end

  # Input for the `UpdateConfig` operation.
  class UpdateConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a `Config`.
    member config_id : ::String, "configId", ignore_serialize: true, required: true, http: {location: :label, wire: "configId"}

    # **Required.**
    # Name of a `Config`.
    member name : ::String, "name", required: true

    # **Required.**
    # Type of a `Config`.
    member config_type : (AWS::GroundStation::ConfigCapabilityType | ::String), "configType", converter: AWS::GroundStation::Converters::ConfigCapabilityType, ignore_serialize: true, required: true, http: {location: :label, wire: "configType"}

    # **Required.**
    # Parameters of a `Config`.
    member config_data : AWS::GroundStation::ConfigTypeData::Type, "configData", converter: AWS::GroundStation::ConfigTypeData, required: true

    define_shape_methods
  end

  class UpdateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a contact.
    member contact_id : ::String, "contactId", ignore_serialize: true, required: true, http: {location: :label, wire: "contactId"}

    # A client token is a unique, case-sensitive string of up to 64 ASCII
    # characters. It is generated by the client to ensure idempotent
    # operations, allowing safe retries without unintended side effects.
    member client_token : ::String, "clientToken"

    member tracking_overrides : AWS::GroundStation::TrackingOverrides, "trackingOverrides"

    # ARN of a satellite.
    member satellite_arn : ::String, "satelliteArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # UUID of a contact.
    member contact_id : ::String, "contactId"

    # Version ID of a contact.
    member version_id : ::Int32, "versionId"

    define_shape_methods
  end

  class UpdateEphemerisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Ground Station ephemeris ID.
    member ephemeris_id : ::String, "ephemerisId", ignore_serialize: true, required: true, http: {location: :label, wire: "ephemerisId"}

    # **Required.**
    # Enable or disable the ephemeris. Changing this value doesn't require
    # re-validation.
    member enabled : ::Bool, "enabled", required: true

    # A name that you can use to identify the ephemeris.
    member name : ::String, "name"

    # A priority score that determines which ephemeris to use when multiple
    # ephemerides overlap.
    #
    # Higher numbers take precedence. The default is 1. Must be 1 or
    # greater.
    member priority : ::Int32, "priority"

    define_shape_methods
  end

  # Input for the `UpdateMissionProfile` operation.
  class UpdateMissionProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID of a mission profile.
    member mission_profile_id : ::String, "missionProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "missionProfileId"}

    # Name of a mission profile.
    member name : ::String, "name"

    # Amount of time prior to contact start you'd like to receive a Ground
    # Station Contact State Change event indicating an upcoming pass.
    member contact_pre_pass_duration_seconds : ::Int32, "contactPrePassDurationSeconds"

    # Amount of time after a contact ends that you'd like to receive a
    # Ground Station Contact State Change event indicating the pass has
    # finished.
    member contact_post_pass_duration_seconds : ::Int32, "contactPostPassDurationSeconds"

    # Smallest amount of time in seconds that you'd like to see for an
    # available contact. AWS Ground Station will not present you with
    # contacts shorter than this duration.
    member minimum_viable_contact_duration_seconds : ::Int32, "minimumViableContactDurationSeconds"

    # A list of lists of ARNs. Each list of ARNs is an edge, with a *from*
    # `Config` and a *to* `Config`.
    member dataflow_edges : ::Array(::Array(::String)), "dataflowEdges"

    # ARN of a tracking `Config`.
    member tracking_config_arn : ::String, "trackingConfigArn"

    # ARN of a telemetry sink `Config`.
    member telemetry_sink_config_arn : ::String, "telemetrySinkConfigArn"

    # KMS key to use for encrypting streams.
    member streams_kms_key : AWS::GroundStation::KmsKey::Type, "streamsKmsKey", converter: AWS::GroundStation::KmsKey

    # Role to use for encrypting streams with KMS key.
    member streams_kms_role : ::String, "streamsKmsRole"

    define_shape_methods
  end

  # Definition for an uplink agent endpoint
  class UplinkAwsGroundStationAgentEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uplink dataflow endpoint name
    member name : ::String, "name", required: true

    # **Required.**
    # Dataflow details for the uplink endpoint
    member dataflow_details : AWS::GroundStation::UplinkDataflowDetails::Type, "dataflowDetails", converter: AWS::GroundStation::UplinkDataflowDetails, required: true

    define_shape_methods
  end

  # Details for an uplink agent endpoint
  class UplinkAwsGroundStationAgentEndpointDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uplink dataflow endpoint name
    member name : ::String, "name", required: true

    # **Required.**
    # Dataflow details for the uplink endpoint
    member dataflow_details : AWS::GroundStation::UplinkDataflowDetails::Type, "dataflowDetails", converter: AWS::GroundStation::UplinkDataflowDetails, required: true

    # Status of the agent associated with the uplink dataflow endpoint
    member agent_status : (AWS::GroundStation::AgentStatus | ::String), "agentStatus", converter: AWS::GroundStation::Converters::AgentStatus

    # Health audit results for the uplink dataflow endpoint
    member audit_results : (AWS::GroundStation::AuditResults | ::String), "auditResults", converter: AWS::GroundStation::Converters::AuditResults

    define_shape_methods
  end

  # Connection details for customer to Agent and Agent to Ground Station
  class UplinkConnectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member ingress_address_and_port : AWS::GroundStation::ConnectionDetails, "ingressAddressAndPort", required: true

    # **Required.**
    member agent_ip_and_port_address : AWS::GroundStation::RangedConnectionDetails, "agentIpAndPortAddress", required: true

    define_shape_methods
  end

  # Dataflow details for an uplink endpoint
  module UplinkDataflowDetails
    module Readers
      define_variant_readers(
        {as_agent_connection_details, Variants::AgentConnectionDetails, AWS::GroundStation::UplinkConnectionDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Uplink connection details for customer to Agent and Agent to Ground
      # Station
      class AgentConnectionDetails
        getter value : AWS::GroundStation::UplinkConnectionDetails

        def initialize(@value : AWS::GroundStation::UplinkConnectionDetails)
        end

        include Readers
        override_variant_reader(as_agent_connection_details, AWS::GroundStation::UplinkConnectionDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::GroundStation::UplinkConnectionDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentConnectionDetails | Unknown

    define_variant_factories(
      {agent_connection_details, AgentConnectionDetails, AWS::GroundStation::UplinkConnectionDetails},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "agentConnectionDetails" then Variants::AgentConnectionDetails.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UplinkDataflowDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UplinkDataflowDetails",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AgentConnectionDetails then "agentConnectionDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("GroundStation::UplinkDataflowDetails::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::GroundStation::UplinkDataflowDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::GroundStation::UplinkDataflowDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::GroundStation::UplinkDataflowDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::GroundStation::UplinkDataflowDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about an uplink echo `Config`.
  #
  # Parameters from the `AntennaUplinkConfig`, corresponding to the
  # specified `AntennaUplinkConfigArn`, are used when this
  # `UplinkEchoConfig` is used in a contact.
  class UplinkEchoConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether or not an uplink `Config` is enabled.
    member enabled : ::Bool, "enabled", required: true

    # **Required.**
    # ARN of an uplink `Config`.
    member antenna_uplink_config_arn : ::String, "antennaUplinkConfigArn", required: true

    define_shape_methods
  end

  # Information about the uplink spectral `Config`.
  class UplinkSpectrumConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the center frequency of an uplink spectral `Config`. Valid
    # values depend on the antenna capabilities at the ground station used
    # for the contact. For the frequency ranges supported at public ground
    # stations, see the [AWS Ground Station Site
    # Capabilities](https://docs.aws.amazon.com/ground-station/latest/ug/locations.capabilities.html).
    # If you have access to a Dedicated Antenna, the Dedicated Antenna
    # contract holder can provide this information.
    member center_frequency : AWS::GroundStation::Frequency, "centerFrequency", required: true

    # Polarization of an uplink spectral `Config`. Capturing both
    # `"RIGHT_HAND"` and `"LEFT_HAND"` polarization requires two separate
    # configs.
    member polarization : (AWS::GroundStation::Polarization | ::String), "polarization", converter: AWS::GroundStation::Converters::Polarization

    # Specifies the signal bandwidth of an uplink spectral `Config`. Valid
    # values depend on the antenna capabilities at the ground station used
    # for the contact. For the bandwidths supported at public ground
    # stations, see the [AWS Ground Station Site
    # Capabilities](https://docs.aws.amazon.com/ground-station/latest/ug/locations.capabilities.html).
    # If you have access to a Dedicated Antenna, the Dedicated Antenna
    # contract holder can provide this information.
    #
    # If you don't provide a value, AWS Ground Station uses an effective
    # bandwidth of 15 MHz for provisioning.
    #
    # Provide the `bandwidth` field so that AWS Ground Station validates
    # your request against the antenna capabilities at scheduling time. If
    # the bandwidth isn't supported at the selected ground station, the
    # contact ends in `FAILED_TO_SCHEDULE` status. This lets you correct the
    # configuration before the contact runs. The service can also use this
    # value to configure the data streams, which further reduces the
    # likelihood of data loss.
    member bandwidth : AWS::GroundStation::FrequencyBandwidth, "bandwidth"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::VersionFailureReasonCode, VersionFailureReasonCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {InvalidSatelliteArn, "INVALID_SATELLITE_ARN", ""},
    {InvalidUpdateContactRequest, "INVALID_UPDATE_CONTACT_REQUEST", ""},
    {EphemerisNotFound, "EPHEMERIS_NOT_FOUND", ""},
    {EphemerisTimeRangeInvalid, "EPHEMERIS_TIME_RANGE_INVALID", ""},
    {EphemerisNotEnabled, "EPHEMERIS_NOT_ENABLED", ""},
    {SatelliteDoesNotMatchEphemeris, "SATELLITE_DOES_NOT_MATCH_EPHEMERIS", ""},
    {NotOnboardedToAzelEphemeris, "NOT_ONBOARDED_TO_AZEL_EPHEMERIS", ""},
    {AzelEphemerisNotFound, "AZEL_EPHEMERIS_NOT_FOUND", ""},
    {AzelEphemerisWrongGroundStation, "AZEL_EPHEMERIS_WRONG_GROUND_STATION", ""},
    {AzelEphemerisInvalidStatus, "AZEL_EPHEMERIS_INVALID_STATUS", ""},
    {AzelEphemerisTimeRangeInvalid, "AZEL_EPHEMERIS_TIME_RANGE_INVALID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GroundStation::VersionStatus, VersionStatus,
    {Updating, "UPDATING", "The version is being applied to the contact."},
    {Active, "ACTIVE", "The version is the current active version of the contact."},
    {Superseded, "SUPERSEDED", "The version has been replaced by a newer version."},
    {FailedToUpdate, "FAILED_TO_UPDATE", "The version update failed."},
  )
end
