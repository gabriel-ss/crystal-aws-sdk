require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerGeospatial
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::AlgorithmNameCloudRemoval, AlgorithmNameCloudRemoval,
    {Interpolation, "INTERPOLATION", "INTERPOLATION"},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::AlgorithmNameGeoMosaic, AlgorithmNameGeoMosaic,
    {Near, "NEAR", "NEAR"},
    {Bilinear, "BILINEAR", "BILINEAR"},
    {Cubic, "CUBIC", "CUBIC"},
    {Cubicspline, "CUBICSPLINE", "CUBICSPLINE"},
    {Lanczos, "LANCZOS", "LANCZOS"},
    {Average, "AVERAGE", "AVERAGE"},
    {Rms, "RMS", "RMS"},
    {Mode, "MODE", "MODE"},
    {Max, "MAX", "MAX"},
    {Min, "MIN", "MIN"},
    {Med, "MED", "MED"},
    {Q1, "Q1", "Q1"},
    {Q3, "Q3", "Q3"},
    {Sum, "SUM", "SUM"},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::AlgorithmNameResampling, AlgorithmNameResampling,
    {Near, "NEAR", "NEAR"},
    {Bilinear, "BILINEAR", "BILINEAR"},
    {Cubic, "CUBIC", "CUBIC"},
    {Cubicspline, "CUBICSPLINE", "CUBICSPLINE"},
    {Lanczos, "LANCZOS", "LANCZOS"},
    {Average, "AVERAGE", "AVERAGE"},
    {Rms, "RMS", "RMS"},
    {Mode, "MODE", "MODE"},
    {Max, "MAX", "MAX"},
    {Min, "MIN", "MIN"},
    {Med, "MED", "MED"},
    {Q1, "Q1", "Q1"},
    {Q3, "Q3", "Q3"},
    {Sum, "SUM", "SUM"},
  )

  # The geographic extent of the Earth Observation job.
  module AreaOfInterest
    module Readers
      define_variant_readers(
        {as_area_of_interest_geometry, Variants::AreaOfInterestGeometry, AWS::SageMakerGeospatial::AreaOfInterestGeometry::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A GeoJSON object representing the geographic extent in the coordinate
      # space.
      class AreaOfInterestGeometry
        getter value : AWS::SageMakerGeospatial::AreaOfInterestGeometry::Type

        def initialize(@value : AWS::SageMakerGeospatial::AreaOfInterestGeometry::Type)
        end

        include Readers
        override_variant_reader(as_area_of_interest_geometry, AWS::SageMakerGeospatial::AreaOfInterestGeometry::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::AreaOfInterestGeometry.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::SageMakerGeospatial::AreaOfInterestGeometry.to_json(value, json)
        end
      end
    end

    alias Type = Variants::AreaOfInterestGeometry | Unknown

    define_variant_factories(
      {area_of_interest_geometry, AreaOfInterestGeometry, AWS::SageMakerGeospatial::AreaOfInterestGeometry::Type},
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
                 when "AreaOfInterestGeometry" then Variants::AreaOfInterestGeometry.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AreaOfInterest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AreaOfInterest",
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
              in Variants::AreaOfInterestGeometry then "AreaOfInterestGeometry"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGeospatial::AreaOfInterest::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGeospatial::AreaOfInterest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGeospatial::AreaOfInterest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGeospatial::AreaOfInterest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGeospatial::AreaOfInterest.to_json(__v, json) } }
        end
      end
    end
  end

  # A GeoJSON object representing the geographic extent in the coordinate
  # space.
  module AreaOfInterestGeometry
    module Readers
      define_variant_readers(
        {as_polygon_geometry, Variants::PolygonGeometry, AWS::SageMakerGeospatial::PolygonGeometryInput},
        {as_multi_polygon_geometry, Variants::MultiPolygonGeometry, AWS::SageMakerGeospatial::MultiPolygonGeometryInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The structure representing Polygon Geometry.
      class PolygonGeometry
        getter value : AWS::SageMakerGeospatial::PolygonGeometryInput

        def initialize(@value : AWS::SageMakerGeospatial::PolygonGeometryInput)
        end

        include Readers
        override_variant_reader(as_polygon_geometry, AWS::SageMakerGeospatial::PolygonGeometryInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::PolygonGeometryInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structure representing the MultiPolygon Geometry.
      class MultiPolygonGeometry
        getter value : AWS::SageMakerGeospatial::MultiPolygonGeometryInput

        def initialize(@value : AWS::SageMakerGeospatial::MultiPolygonGeometryInput)
        end

        include Readers
        override_variant_reader(as_multi_polygon_geometry, AWS::SageMakerGeospatial::MultiPolygonGeometryInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::MultiPolygonGeometryInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PolygonGeometry | Variants::MultiPolygonGeometry | Unknown

    define_variant_factories(
      {polygon_geometry, PolygonGeometry, AWS::SageMakerGeospatial::PolygonGeometryInput},
      {multi_polygon_geometry, MultiPolygonGeometry, AWS::SageMakerGeospatial::MultiPolygonGeometryInput},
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
                 when "PolygonGeometry"      then Variants::PolygonGeometry.new(pull)
                 when "MultiPolygonGeometry" then Variants::MultiPolygonGeometry.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AreaOfInterestGeometry",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AreaOfInterestGeometry",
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
              in Variants::PolygonGeometry      then "PolygonGeometry"
              in Variants::MultiPolygonGeometry then "MultiPolygonGeometry"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGeospatial::AreaOfInterestGeometry::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGeospatial::AreaOfInterestGeometry.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGeospatial::AreaOfInterestGeometry.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGeospatial::AreaOfInterestGeometry.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGeospatial::AreaOfInterestGeometry.to_json(__v, json) } }
        end
      end
    end
  end

  # The structure containing the asset properties.
  class AssetValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Link to the asset object.
    member href : ::String, "Href"

    define_shape_methods
  end

  # Input structure for the BandMath operation type. Defines Predefined and
  # CustomIndices to be computed using BandMath.
  class BandMathConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or many of the supported predefined indices to compute. Allowed
    # values: `NDVI`, `EVI2`, `MSAVI`, `NDWI`, `NDMI`, `NDSI`, and `WDRVI`.
    member predefined_indices : ::Array(::String), "PredefinedIndices"

    # CustomIndices that are computed.
    member custom_indices : AWS::SageMakerGeospatial::CustomIndicesInput, "CustomIndices"

    define_shape_methods
  end

  # Input structure for CloudMasking operation type.
  class CloudMaskingConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Input structure for Cloud Removal Operation type
  class CloudRemovalConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the algorithm used for cloud removal.
    member algorithm_name : (AWS::SageMakerGeospatial::AlgorithmNameCloudRemoval | ::String), "AlgorithmName", converter: AWS::SageMakerGeospatial::Converters::AlgorithmNameCloudRemoval

    # The interpolation value you provide for cloud removal.
    member interpolation_value : ::String, "InterpolationValue"

    # TargetBands to be returned in the output of CloudRemoval operation.
    member target_bands : ::Array(::String), "TargetBands"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::ComparisonOperator, ComparisonOperator,
    {Equals, "EQUALS", "EQUALS"},
    {NotEquals, "NOT_EQUALS", "NOT_EQUALS"},
    {StartsWith, "STARTS_WITH", "STARTS_WITH"},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Identifier of the resource affected.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Input object defining the custom BandMath indices to compute.
  class CustomIndicesInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of BandMath indices to compute.
    member operations : ::Array(AWS::SageMakerGeospatial::Operation), "Operations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::DataCollectionType, DataCollectionType,
    {Public, "PUBLIC", "PUBLIC"},
    {Premium, "PREMIUM", "PREMIUM"},
    {User, "USER", "USER"},
  )

  class DeleteEarthObservationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Earth Observation job being
    # deleted.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteEarthObservationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVectorEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job being
    # deleted.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteVectorEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The structure representing the errors in an EarthObservationJob.
  class EarthObservationJobErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of error in an Earth Observation job.
    member type_ : (AWS::SageMakerGeospatial::EarthObservationJobErrorType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobErrorType

    # A detailed message describing the error in an Earth Observation job.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::EarthObservationJobErrorType, EarthObservationJobErrorType,
    {ClientError, "CLIENT_ERROR", "CLIENT_ERROR"},
    {ServerError, "SERVER_ERROR", "SERVER_ERROR"},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::EarthObservationJobExportStatus, EarthObservationJobExportStatus,
    {InProgress, "IN_PROGRESS", "IN_PROGRESS"},
    {Succeeded, "SUCCEEDED", "SUCCEEDED"},
    {Failed, "FAILED", "FAILED"},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::EarthObservationJobStatus, EarthObservationJobStatus,
    {Initializing, "INITIALIZING", "INITIALIZING"},
    {InProgress, "IN_PROGRESS", "IN_PROGRESS"},
    {Stopping, "STOPPING", "STOPPING"},
    {Completed, "COMPLETED", "COMPLETED"},
    {Stopped, "STOPPED", "STOPPED"},
    {Failed, "FAILED", "FAILED"},
    {Deleting, "DELETING", "DELETING"},
    {Deleted, "DELETED", "DELETED"},
  )

  # The structure representing the EoCloudCover filter.
  class EoCloudCoverInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Lower bound for EoCloudCover.
    member lower_bound : ::Float32, "LowerBound", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # Upper bound for EoCloudCover.
    member upper_bound : ::Float32, "UpperBound", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  class ExportEarthObservationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input Amazon Resource Name (ARN) of the Earth Observation job
    # being exported.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # An object containing information about the output file.
    member output_config : AWS::SageMakerGeospatial::OutputConfigInput, "OutputConfig", required: true

    # A unique token that guarantees that the call to this API is
    # idempotent.
    member client_token : ::String, "ClientToken"

    # The source images provided to the Earth Observation job being
    # exported.
    member export_source_images : ::Bool, "ExportSourceImages"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ExportEarthObservationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output Amazon Resource Name (ARN) of the Earth Observation job
    # being exported.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of the results of the Earth Observation job being exported.
    member export_status : (AWS::SageMakerGeospatial::EarthObservationJobExportStatus | ::String), "ExportStatus", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobExportStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # An object containing information about the output file.
    member output_config : AWS::SageMakerGeospatial::OutputConfigInput, "OutputConfig", required: true

    # The source images provided to the Earth Observation job being
    # exported.
    member export_source_images : ::Bool, "ExportSourceImages"

    define_shape_methods
  end

  # The structure for returning the export error details in a
  # GetEarthObservationJob.
  class ExportErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The structure for returning the export error details while exporting
    # results of an Earth Observation job.
    member export_results : AWS::SageMakerGeospatial::ExportErrorDetailsOutput, "ExportResults"

    # The structure for returning the export error details while exporting
    # the source images of an Earth Observation job.
    member export_source_images : AWS::SageMakerGeospatial::ExportErrorDetailsOutput, "ExportSourceImages"

    define_shape_methods
  end

  # The structure representing the errors in an export EarthObservationJob
  # operation.
  class ExportErrorDetailsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of error in an export EarthObservationJob operation.
    member type_ : (AWS::SageMakerGeospatial::ExportErrorType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::ExportErrorType

    # A detailed message describing the error in an export
    # EarthObservationJob operation.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::ExportErrorType, ExportErrorType,
    {ClientError, "CLIENT_ERROR", "CLIENT_ERROR"},
    {ServerError, "SERVER_ERROR", "SERVER_ERROR"},
  )

  # The structure containing the Amazon S3 path to export the Earth
  # Observation job output.
  class ExportS3DataInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL to the Amazon S3 data input.
    member s3_uri : ::String, "S3Uri", required: true

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  class ExportVectorEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job.
    member arn : ::String, "Arn", required: true

    # A unique token that guarantees that the call to this API is
    # idempotent.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM rolewith permission to
    # upload to the location in OutputConfig.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # Output location information for exporting Vector Enrichment Job
    # results.
    member output_config : AWS::SageMakerGeospatial::ExportVectorEnrichmentJobOutputConfig, "OutputConfig", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ExportVectorEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job being
    # exported.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permission to
    # upload to the location in OutputConfig.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # The status of the results the Vector Enrichment job being exported.
    member export_status : (AWS::SageMakerGeospatial::VectorEnrichmentJobExportStatus | ::String), "ExportStatus", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobExportStatus, required: true

    # **Required.**
    # Output location information for exporting Vector Enrichment Job
    # results.
    member output_config : AWS::SageMakerGeospatial::ExportVectorEnrichmentJobOutputConfig, "OutputConfig", required: true

    define_shape_methods
  end

  # An object containing information about the output file.
  class ExportVectorEnrichmentJobOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input structure for Amazon S3 data; representing the Amazon S3
    # location of the input data objects.
    member s3_data : AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data, "S3Data", required: true

    define_shape_methods
  end

  # The structure representing the filters supported by a
  # RasterDataCollection.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the filter being used.
    member type_ : ::String, "Type", required: true

    # The minimum value of the filter.
    member minimum : ::Float32, "Minimum", converter: AWS::JSON::Float32Converter

    # The maximum value of the filter.
    member maximum : ::Float32, "Maximum", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Input configuration information for the geomosaic.
  class GeoMosaicConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the algorithm being used for geomosaic.
    member algorithm_name : (AWS::SageMakerGeospatial::AlgorithmNameGeoMosaic | ::String), "AlgorithmName", converter: AWS::SageMakerGeospatial::Converters::AlgorithmNameGeoMosaic

    # The target bands for geomosaic.
    member target_bands : ::Array(::String), "TargetBands"

    define_shape_methods
  end

  # The structure representing a Geometry in terms of Type and Coordinates
  # as per GeoJson spec.
  class Geometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # GeoJson Geometry types like Polygon and MultiPolygon.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # The coordinates of the GeoJson Geometry.
    member coordinates : ::Array(::Array(::Array(::Float64))), "Coordinates", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", coordinates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEarthObservationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Earth Observation job.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetEarthObservationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Earth Observation job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the Earth Observation job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The creation time of the initiated Earth Observation job.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The duration of Earth Observation job, in seconds.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    # **Required.**
    # The status of a previously initiated Earth Observation job.
    member status : (AWS::SageMakerGeospatial::EarthObservationJobStatus | ::String), "Status", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobStatus, required: true

    # **Required.**
    # Input data for the Earth Observation job.
    member input_config : AWS::SageMakerGeospatial::InputConfigOutput, "InputConfig", required: true

    # **Required.**
    # An object containing information about the job configuration.
    member job_config : AWS::SageMakerGeospatial::JobConfigInput::Type, "JobConfig", converter: AWS::SageMakerGeospatial::JobConfigInput, required: true

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # Bands available in the output of an operation.
    member output_bands : ::Array(AWS::SageMakerGeospatial::OutputBand), "OutputBands"

    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn"

    # Details about the errors generated during the Earth Observation job.
    member error_details : AWS::SageMakerGeospatial::EarthObservationJobErrorDetails, "ErrorDetails"

    # The status of the Earth Observation job.
    member export_status : (AWS::SageMakerGeospatial::EarthObservationJobExportStatus | ::String), "ExportStatus", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobExportStatus

    # Details about the errors generated during ExportEarthObservationJob.
    member export_error_details : AWS::SageMakerGeospatial::ExportErrorDetails, "ExportErrorDetails"

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", duration_in_seconds="
      @duration_in_seconds.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", input_config="
      io << "[REDACTED]"
      io << ", job_config="
      @job_config.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", output_bands="
      @output_bands.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", error_details="
      @error_details.inspect(io)
      io << ", export_status="
      @export_status.inspect(io)
      io << ", export_error_details="
      @export_error_details.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetRasterDataCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the raster data collection.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetRasterDataCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the raster data collection.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the raster data collection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The raster data collection type.
    member type_ : (AWS::SageMakerGeospatial::DataCollectionType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::DataCollectionType, required: true

    # **Required.**
    # A description of the raster data collection.
    member description : ::String, "Description", required: true

    # **Required.**
    # The URL of the description page.
    member description_page_url : ::String, "DescriptionPageUrl", required: true

    # **Required.**
    # The filters supported by the raster data collection.
    member supported_filters : ::Array(AWS::SageMakerGeospatial::Filter), "SupportedFilters", required: true

    # **Required.**
    # The list of image source bands in the raster data collection.
    member image_source_bands : ::Array(::String), "ImageSourceBands", required: true

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetTileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The x coordinate of the tile input.
    member x : ::Int32, "x", ignore_serialize: true, required: true, http: {location: :label, wire: "x"}

    # **Required.**
    # The y coordinate of the tile input.
    member y : ::Int32, "y", ignore_serialize: true, required: true, http: {location: :label, wire: "y"}

    # **Required.**
    # The z coordinate of the tile input.
    member z : ::Int32, "z", ignore_serialize: true, required: true, http: {location: :label, wire: "z"}

    # **Required.**
    # The particular assets or bands to tile.
    member image_assets : ::Array(::String), "ImageAssets", ignore_serialize: true, required: true, http: {location: :query, wire: "ImageAssets", list: true}

    # **Required.**
    # Determines what part of the Earth Observation job to tile. 'INPUT' or
    # 'OUTPUT' are the valid options.
    member target : (AWS::SageMakerGeospatial::TargetOptions | ::String), "Target", converter: AWS::SageMakerGeospatial::Converters::TargetOptions, ignore_serialize: true, required: true, http: {location: :query, wire: "Target"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the tile operation.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :query, wire: "Arn"}

    # Determines whether or not to return a valid data mask.
    member image_mask : ::Bool, "ImageMask", ignore_serialize: true, http: {location: :query, wire: "ImageMask"}

    # The data format of the output tile. The formats include .npy, .png and
    # .jpg.
    member output_format : ::String, "OutputFormat", ignore_serialize: true, http: {location: :query, wire: "OutputFormat"}

    # Time range filter applied to imagery to find the images to tile.
    member time_range_filter : ::String, "TimeRangeFilter", ignore_serialize: true, http: {location: :query, wire: "TimeRangeFilter"}

    # Property filters for the imagery to tile.
    member property_filters : ::String, "PropertyFilters", ignore_serialize: true, http: {location: :query, wire: "PropertyFilters"}

    # The output data type of the tile operation.
    member output_data_type : (AWS::SageMakerGeospatial::OutputType | ::String), "OutputDataType", converter: AWS::SageMakerGeospatial::Converters::OutputType, ignore_serialize: true, http: {location: :query, wire: "OutputDataType"}

    # The Amazon Resource Name (ARN) of the IAM role that you specify.
    member execution_role_arn : ::String, "ExecutionRoleArn", ignore_serialize: true, http: {location: :query, wire: "ExecutionRoleArn"}

    define_shape_methods
  end

  class GetTileResponse
    include ::JSON::Serializable

    # The output binary file.
    @[::JSON::Field(key: "BinaryFile", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @binary_file : ::IO? = nil
    define_field_accessors(binary_file, ::IO)

    def initialize(
      @binary_file : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.binary_file = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.binary_file = __body_io
      result
    end
  end

  class GetVectorEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetVectorEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of the Vector Enrichment job being initiated.
    member type_ : (AWS::SageMakerGeospatial::VectorEnrichmentJobType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobType, required: true

    # **Required.**
    # The name of the Vector Enrichment job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The duration of the Vector Enrichment job, in seconds.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    # **Required.**
    # The status of the initiated Vector Enrichment job.
    member status : (AWS::SageMakerGeospatial::VectorEnrichmentJobStatus | ::String), "Status", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobStatus, required: true

    # **Required.**
    # Input configuration information for the Vector Enrichment job.
    member input_config : AWS::SageMakerGeospatial::VectorEnrichmentJobInputConfig, "InputConfig", required: true

    # **Required.**
    # An object containing information about the job configuration.
    member job_config : AWS::SageMakerGeospatial::VectorEnrichmentJobConfig::Type, "JobConfig", converter: AWS::SageMakerGeospatial::VectorEnrichmentJobConfig, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # Details about the errors generated during the Vector Enrichment job.
    member error_details : AWS::SageMakerGeospatial::VectorEnrichmentJobErrorDetails, "ErrorDetails"

    # The export status of the Vector Enrichment job being initiated.
    member export_status : (AWS::SageMakerGeospatial::VectorEnrichmentJobExportStatus | ::String), "ExportStatus", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobExportStatus

    # Details about the errors generated during the
    # ExportVectorEnrichmentJob.
    member export_error_details : AWS::SageMakerGeospatial::VectorEnrichmentJobExportErrorDetails, "ExportErrorDetails"

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::GroupBy, GroupBy,
    {All, "ALL", "ALL"},
    {Yearly, "YEARLY", "YEARLY"},
  )

  # Input configuration information.
  class InputConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the previous Earth Observation job.
    member previous_earth_observation_job_arn : ::String, "PreviousEarthObservationJobArn"

    # The structure representing the RasterDataCollection Query consisting
    # of the Area of Interest, RasterDataCollectionArn,TimeRange and
    # Property Filters.
    member raster_data_collection_query : AWS::SageMakerGeospatial::RasterDataCollectionQueryInput, "RasterDataCollectionQuery"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " previous_earth_observation_job_arn="
      @previous_earth_observation_job_arn.inspect(io)
      io << ", raster_data_collection_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The InputConfig for an EarthObservationJob response.
  class InputConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the previous Earth Observation job.
    member previous_earth_observation_job_arn : ::String, "PreviousEarthObservationJobArn"

    # The structure representing the RasterDataCollection Query consisting
    # of the Area of Interest, RasterDataCollectionArn,
    # RasterDataCollectionName, TimeRange, and Property Filters.
    member raster_data_collection_query : AWS::SageMakerGeospatial::RasterDataCollectionQueryOutput, "RasterDataCollectionQuery"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " previous_earth_observation_job_arn="
      @previous_earth_observation_job_arn.inspect(io)
      io << ", raster_data_collection_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # The structure representing the items in the response for
  # SearchRasterDataCollection.
  class ItemSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique Id for the source item.
    member id : ::String, "Id", required: true

    # **Required.**
    # The item Geometry in GeoJson format.
    member geometry : AWS::SageMakerGeospatial::Geometry, "Geometry", required: true

    # **Required.**
    # The searchable date and time of the item, in UTC.
    member date_time : ::Time, "DateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # This is a dictionary of Asset Objects data associated with the Item
    # that can be downloaded or streamed, each with a unique key.
    member assets : ::Hash(::String, AWS::SageMakerGeospatial::AssetValue), "Assets"

    # This field contains additional properties of the item.
    member properties : AWS::SageMakerGeospatial::Properties, "Properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", geometry="
      io << "[REDACTED]"
      io << ", date_time="
      @date_time.inspect(io)
      io << ", assets="
      @assets.inspect(io)
      io << ", properties="
      @properties.inspect(io)
      io << ">"
    end
  end

  # The input structure for the JobConfig in an EarthObservationJob.
  module JobConfigInput
    module Readers
      define_variant_readers(
        {as_band_math_config, Variants::BandMathConfig, AWS::SageMakerGeospatial::BandMathConfigInput},
        {as_resampling_config, Variants::ResamplingConfig, AWS::SageMakerGeospatial::ResamplingConfigInput},
        {as_temporal_statistics_config, Variants::TemporalStatisticsConfig, AWS::SageMakerGeospatial::TemporalStatisticsConfigInput},
        {as_cloud_removal_config, Variants::CloudRemovalConfig, AWS::SageMakerGeospatial::CloudRemovalConfigInput},
        {as_zonal_statistics_config, Variants::ZonalStatisticsConfig, AWS::SageMakerGeospatial::ZonalStatisticsConfigInput},
        {as_geo_mosaic_config, Variants::GeoMosaicConfig, AWS::SageMakerGeospatial::GeoMosaicConfigInput},
        {as_stack_config, Variants::StackConfig, AWS::SageMakerGeospatial::StackConfigInput},
        {as_cloud_masking_config, Variants::CloudMaskingConfig, AWS::SageMakerGeospatial::CloudMaskingConfigInput},
        {as_land_cover_segmentation_config, Variants::LandCoverSegmentationConfig, AWS::SageMakerGeospatial::LandCoverSegmentationConfigInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object containing information about the job configuration for
      # BandMath.
      class BandMathConfig
        getter value : AWS::SageMakerGeospatial::BandMathConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::BandMathConfigInput)
        end

        include Readers
        override_variant_reader(as_band_math_config, AWS::SageMakerGeospatial::BandMathConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::BandMathConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for
      # resampling.
      class ResamplingConfig
        getter value : AWS::SageMakerGeospatial::ResamplingConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::ResamplingConfigInput)
        end

        include Readers
        override_variant_reader(as_resampling_config, AWS::SageMakerGeospatial::ResamplingConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::ResamplingConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for
      # temporal statistics.
      class TemporalStatisticsConfig
        getter value : AWS::SageMakerGeospatial::TemporalStatisticsConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::TemporalStatisticsConfigInput)
        end

        include Readers
        override_variant_reader(as_temporal_statistics_config, AWS::SageMakerGeospatial::TemporalStatisticsConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::TemporalStatisticsConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for cloud
      # removal.
      class CloudRemovalConfig
        getter value : AWS::SageMakerGeospatial::CloudRemovalConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::CloudRemovalConfigInput)
        end

        include Readers
        override_variant_reader(as_cloud_removal_config, AWS::SageMakerGeospatial::CloudRemovalConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::CloudRemovalConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for zonal
      # statistics.
      class ZonalStatisticsConfig
        getter value : AWS::SageMakerGeospatial::ZonalStatisticsConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::ZonalStatisticsConfigInput)
        end

        include Readers
        override_variant_reader(as_zonal_statistics_config, AWS::SageMakerGeospatial::ZonalStatisticsConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::ZonalStatisticsConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for
      # geomosaic.
      class GeoMosaicConfig
        getter value : AWS::SageMakerGeospatial::GeoMosaicConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::GeoMosaicConfigInput)
        end

        include Readers
        override_variant_reader(as_geo_mosaic_config, AWS::SageMakerGeospatial::GeoMosaicConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::GeoMosaicConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for a
      # Stacking Earth Observation job.
      class StackConfig
        getter value : AWS::SageMakerGeospatial::StackConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::StackConfigInput)
        end

        include Readers
        override_variant_reader(as_stack_config, AWS::SageMakerGeospatial::StackConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::StackConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for cloud
      # masking.
      class CloudMaskingConfig
        getter value : AWS::SageMakerGeospatial::CloudMaskingConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::CloudMaskingConfigInput)
        end

        include Readers
        override_variant_reader(as_cloud_masking_config, AWS::SageMakerGeospatial::CloudMaskingConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::CloudMaskingConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object containing information about the job configuration for land
      # cover segmentation.
      class LandCoverSegmentationConfig
        getter value : AWS::SageMakerGeospatial::LandCoverSegmentationConfigInput

        def initialize(@value : AWS::SageMakerGeospatial::LandCoverSegmentationConfigInput)
        end

        include Readers
        override_variant_reader(as_land_cover_segmentation_config, AWS::SageMakerGeospatial::LandCoverSegmentationConfigInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::LandCoverSegmentationConfigInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BandMathConfig | Variants::ResamplingConfig | Variants::TemporalStatisticsConfig | Variants::CloudRemovalConfig | Variants::ZonalStatisticsConfig | Variants::GeoMosaicConfig | Variants::StackConfig | Variants::CloudMaskingConfig | Variants::LandCoverSegmentationConfig | Unknown

    define_variant_factories(
      {band_math_config, BandMathConfig, AWS::SageMakerGeospatial::BandMathConfigInput},
      {resampling_config, ResamplingConfig, AWS::SageMakerGeospatial::ResamplingConfigInput},
      {temporal_statistics_config, TemporalStatisticsConfig, AWS::SageMakerGeospatial::TemporalStatisticsConfigInput},
      {cloud_removal_config, CloudRemovalConfig, AWS::SageMakerGeospatial::CloudRemovalConfigInput},
      {zonal_statistics_config, ZonalStatisticsConfig, AWS::SageMakerGeospatial::ZonalStatisticsConfigInput},
      {geo_mosaic_config, GeoMosaicConfig, AWS::SageMakerGeospatial::GeoMosaicConfigInput},
      {stack_config, StackConfig, AWS::SageMakerGeospatial::StackConfigInput},
      {cloud_masking_config, CloudMaskingConfig, AWS::SageMakerGeospatial::CloudMaskingConfigInput},
      {land_cover_segmentation_config, LandCoverSegmentationConfig, AWS::SageMakerGeospatial::LandCoverSegmentationConfigInput},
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
                 when "BandMathConfig"              then Variants::BandMathConfig.new(pull)
                 when "ResamplingConfig"            then Variants::ResamplingConfig.new(pull)
                 when "TemporalStatisticsConfig"    then Variants::TemporalStatisticsConfig.new(pull)
                 when "CloudRemovalConfig"          then Variants::CloudRemovalConfig.new(pull)
                 when "ZonalStatisticsConfig"       then Variants::ZonalStatisticsConfig.new(pull)
                 when "GeoMosaicConfig"             then Variants::GeoMosaicConfig.new(pull)
                 when "StackConfig"                 then Variants::StackConfig.new(pull)
                 when "CloudMaskingConfig"          then Variants::CloudMaskingConfig.new(pull)
                 when "LandCoverSegmentationConfig" then Variants::LandCoverSegmentationConfig.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "JobConfigInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "JobConfigInput",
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
              in Variants::BandMathConfig              then "BandMathConfig"
              in Variants::ResamplingConfig            then "ResamplingConfig"
              in Variants::TemporalStatisticsConfig    then "TemporalStatisticsConfig"
              in Variants::CloudRemovalConfig          then "CloudRemovalConfig"
              in Variants::ZonalStatisticsConfig       then "ZonalStatisticsConfig"
              in Variants::GeoMosaicConfig             then "GeoMosaicConfig"
              in Variants::StackConfig                 then "StackConfig"
              in Variants::CloudMaskingConfig          then "CloudMaskingConfig"
              in Variants::LandCoverSegmentationConfig then "LandCoverSegmentationConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGeospatial::JobConfigInput::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGeospatial::JobConfigInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGeospatial::JobConfigInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGeospatial::JobConfigInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGeospatial::JobConfigInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The input structure for Land Cover Operation type.
  class LandCoverSegmentationConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The structure representing Land Cloud Cover property for Landsat data
  # collection.
  class LandsatCloudCoverLandInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum value for Land Cloud Cover property filter. This will
    # filter items having Land Cloud Cover greater than or equal to this
    # value.
    member lower_bound : ::Float32, "LowerBound", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The maximum value for Land Cloud Cover property filter. This will
    # filter items having Land Cloud Cover less than or equal to this value.
    member upper_bound : ::Float32, "UpperBound", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  class ListEarthObservationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter that retrieves only jobs with a specific status.
    member status_equals : (AWS::SageMakerGeospatial::EarthObservationJobStatus | ::String), "StatusEquals", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobStatus

    # An optional value that specifies whether you want the results sorted
    # in `Ascending` or `Descending` order.
    member sort_order : (AWS::SageMakerGeospatial::SortOrder | ::String), "SortOrder", converter: AWS::SageMakerGeospatial::Converters::SortOrder

    # The parameter by which to sort the results.
    member sort_by : ::String, "SortBy"

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The total number of items to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status_equals="
      @status_equals.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", sort_by="
      @sort_by.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListEarthObservationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains summary information about the Earth Observation jobs.
    member earth_observation_job_summaries : ::Array(AWS::SageMakerGeospatial::ListEarthObservationJobOutputConfig), "EarthObservationJobSummaries", required: true

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " earth_observation_job_summaries="
      @earth_observation_job_summaries.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object containing information about the output file.
  class ListEarthObservationJobOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the list of the Earth Observation
    # jobs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The names of the Earth Observation jobs in the list.
    member name : ::String, "Name", required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The duration of the session, in seconds.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    # **Required.**
    # The status of the list of the Earth Observation jobs.
    member status : (AWS::SageMakerGeospatial::EarthObservationJobStatus | ::String), "Status", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobStatus, required: true

    # **Required.**
    # The operation type for an Earth Observation job.
    member operation_type : ::String, "OperationType", required: true

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListRasterDataCollectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The total number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListRasterDataCollectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains summary information about the raster data collection.
    member raster_data_collection_summaries : ::Array(AWS::SageMakerGeospatial::RasterDataCollectionMetadata), "RasterDataCollectionSummaries", required: true

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " raster_data_collection_summaries="
      @raster_data_collection_summaries.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListVectorEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter that retrieves only jobs with a specific status.
    member status_equals : ::String, "StatusEquals"

    # An optional value that specifies whether you want the results sorted
    # in `Ascending` or `Descending` order.
    member sort_order : (AWS::SageMakerGeospatial::SortOrder | ::String), "SortOrder", converter: AWS::SageMakerGeospatial::Converters::SortOrder

    # The parameter by which to sort the results.
    member sort_by : ::String, "SortBy"

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status_equals="
      @status_equals.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", sort_by="
      @sort_by.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListVectorEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains summary information about the Vector Enrichment jobs.
    member vector_enrichment_job_summaries : ::Array(AWS::SageMakerGeospatial::ListVectorEnrichmentJobOutputConfig), "VectorEnrichmentJobSummaries", required: true

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vector_enrichment_job_summaries="
      @vector_enrichment_job_summaries.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object containing information about the output file.
  class ListVectorEnrichmentJobOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the list of the Vector Enrichment
    # jobs.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The names of the Vector Enrichment jobs in the list.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the list of Vector Enrichment jobs.
    member type_ : (AWS::SageMakerGeospatial::VectorEnrichmentJobType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobType, required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The duration of the session, in seconds.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    # **Required.**
    # The status of the Vector Enrichment jobs list.
    member status : (AWS::SageMakerGeospatial::VectorEnrichmentJobStatus | ::String), "Status", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobStatus, required: true

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::LogicalOperator, LogicalOperator,
    {And, "AND", "AND"},
  )

  # The input structure for Map Matching operation type.
  class MapMatchingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field name for the data that describes the identifier representing
    # a collection of GPS points belonging to an individual trace.
    member id_attribute_name : ::String, "IdAttributeName", required: true

    # **Required.**
    # The name of the Y-attribute
    member y_attribute_name : ::String, "YAttributeName", required: true

    # **Required.**
    # The name of the X-attribute
    member x_attribute_name : ::String, "XAttributeName", required: true

    # **Required.**
    # The name of the timestamp attribute.
    member timestamp_attribute_name : ::String, "TimestampAttributeName", required: true

    define_shape_methods
  end

  # The structure representing Polygon Geometry based on the [GeoJson
  # spec](https://www.rfc-editor.org/rfc/rfc7946#section-3.1.6).
  class MultiPolygonGeometryInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The coordinates of the multipolygon geometry.
    member coordinates : ::Array(::Array(::Array(::Array(::Float64)))), "Coordinates", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " coordinates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents an arithmetic operation to compute spectral index.
  class Operation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the operation.
    member name : ::String, "Name", required: true

    # **Required.**
    # Textual representation of the math operation; Equation used to compute
    # the spectral index.
    member equation : ::String, "Equation", required: true

    # The type of the operation.
    member output_type : (AWS::SageMakerGeospatial::OutputType | ::String), "OutputType", converter: AWS::SageMakerGeospatial::Converters::OutputType

    define_shape_methods
  end

  # A single EarthObservationJob output band.
  class OutputBand
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the band.
    member band_name : ::String, "BandName", required: true

    # **Required.**
    # The datatype of the output band.
    member output_data_type : (AWS::SageMakerGeospatial::OutputType | ::String), "OutputDataType", converter: AWS::SageMakerGeospatial::Converters::OutputType, required: true

    define_shape_methods
  end

  # The response structure for an OutputConfig returned by an
  # ExportEarthObservationJob.
  class OutputConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Path to Amazon S3 storage location for the output configuration file.
    member s3_data : AWS::SageMakerGeospatial::ExportS3DataInput, "S3Data", required: true

    define_shape_methods
  end

  # OutputResolution Configuration indicating the target resolution for the
  # output of Resampling operation.
  class OutputResolutionResamplingInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User Defined Resolution for the output of Resampling operation defined
    # by value and unit.
    member user_defined : AWS::SageMakerGeospatial::UserDefined, "UserDefined", required: true

    define_shape_methods
  end

  # The input structure representing Output Resolution for Stacking
  # Operation.
  class OutputResolutionStackInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string value representing Predefined Output Resolution for a
    # stacking operation. Allowed values are `HIGHEST`, `LOWEST`, and
    # `AVERAGE`.
    member predefined : (AWS::SageMakerGeospatial::PredefinedResolution | ::String), "Predefined", converter: AWS::SageMakerGeospatial::Converters::PredefinedResolution

    # The structure representing User Output Resolution for a Stacking
    # operation defined as a value and unit.
    member user_defined : AWS::SageMakerGeospatial::UserDefined, "UserDefined"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::OutputType, OutputType,
    {Int32, "INT32", "INT32"},
    {Float32, "FLOAT32", "FLOAT32"},
    {Int16, "INT16", "INT16"},
    {Float64, "FLOAT64", "FLOAT64"},
    {Uint16, "UINT16", "UINT16"},
  )

  # The input structure for specifying Platform. Platform refers to the
  # unique name of the specific platform the instrument is attached to. For
  # satellites it is the name of the satellite, eg. landsat-8 (Landsat-8),
  # sentinel-2a.
  class PlatformInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the platform.
    member value : ::String, "Value", required: true

    # The ComparisonOperator to use with PlatformInput.
    member comparison_operator : (AWS::SageMakerGeospatial::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::SageMakerGeospatial::Converters::ComparisonOperator

    define_shape_methods
  end

  # The structure representing Polygon Geometry based on the [GeoJson
  # spec](https://www.rfc-editor.org/rfc/rfc7946#section-3.1.6).
  class PolygonGeometryInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Coordinates representing a Polygon based on the [GeoJson
    # spec](https://www.rfc-editor.org/rfc/rfc7946#section-3.1.6).
    member coordinates : ::Array(::Array(::Array(::Float64))), "Coordinates", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " coordinates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::PredefinedResolution, PredefinedResolution,
    {Highest, "HIGHEST", "HIGHEST"},
    {Lowest, "LOWEST", "LOWEST"},
    {Average, "AVERAGE", "AVERAGE"},
  )

  # Properties associated with the Item.
  class Properties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Estimate of cloud cover.
    member eo_cloud_cover : ::Float32, "EoCloudCover", converter: AWS::JSON::Float32Converter

    # The angle from the sensor between nadir (straight down) and the scene
    # center. Measured in degrees (0-90).
    member view_off_nadir : ::Float32, "ViewOffNadir", converter: AWS::JSON::Float32Converter

    # The sun azimuth angle. From the scene center point on the ground, this
    # is the angle between truth north and the sun. Measured clockwise in
    # degrees (0-360).
    member view_sun_azimuth : ::Float32, "ViewSunAzimuth", converter: AWS::JSON::Float32Converter

    # The sun elevation angle. The angle from the tangent of the scene
    # center point to the sun. Measured from the horizon in degrees
    # (-90-90). Negative values indicate the sun is below the horizon, e.g.
    # sun elevation of -10° means the data was captured during [nautical
    # twilight](https://www.timeanddate.com/astronomy/different-types-twilight.html).
    member view_sun_elevation : ::Float32, "ViewSunElevation", converter: AWS::JSON::Float32Converter

    # Platform property. Platform refers to the unique name of the specific
    # platform the instrument is attached to. For satellites it is the name
    # of the satellite, eg. landsat-8 (Landsat-8), sentinel-2a.
    member platform : ::String, "Platform"

    # Land cloud cover for Landsat Data Collection.
    member landsat_cloud_cover_land : ::Float32, "LandsatCloudCoverLand", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Represents a single searchable property to search on.
  module Property
    module Readers
      define_variant_readers(
        {as_eo_cloud_cover, Variants::EoCloudCover, AWS::SageMakerGeospatial::EoCloudCoverInput},
        {as_view_off_nadir, Variants::ViewOffNadir, AWS::SageMakerGeospatial::ViewOffNadirInput},
        {as_view_sun_azimuth, Variants::ViewSunAzimuth, AWS::SageMakerGeospatial::ViewSunAzimuthInput},
        {as_view_sun_elevation, Variants::ViewSunElevation, AWS::SageMakerGeospatial::ViewSunElevationInput},
        {as_platform, Variants::Platform, AWS::SageMakerGeospatial::PlatformInput},
        {as_landsat_cloud_cover_land, Variants::LandsatCloudCoverLand, AWS::SageMakerGeospatial::LandsatCloudCoverLandInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The structure representing EoCloudCover property filter containing a
      # lower bound and upper bound.
      class EoCloudCover
        getter value : AWS::SageMakerGeospatial::EoCloudCoverInput

        def initialize(@value : AWS::SageMakerGeospatial::EoCloudCoverInput)
        end

        include Readers
        override_variant_reader(as_eo_cloud_cover, AWS::SageMakerGeospatial::EoCloudCoverInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::EoCloudCoverInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structure representing ViewOffNadir property filter containing a
      # lower bound and upper bound.
      class ViewOffNadir
        getter value : AWS::SageMakerGeospatial::ViewOffNadirInput

        def initialize(@value : AWS::SageMakerGeospatial::ViewOffNadirInput)
        end

        include Readers
        override_variant_reader(as_view_off_nadir, AWS::SageMakerGeospatial::ViewOffNadirInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::ViewOffNadirInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structure representing ViewSunAzimuth property filter containing a
      # lower bound and upper bound.
      class ViewSunAzimuth
        getter value : AWS::SageMakerGeospatial::ViewSunAzimuthInput

        def initialize(@value : AWS::SageMakerGeospatial::ViewSunAzimuthInput)
        end

        include Readers
        override_variant_reader(as_view_sun_azimuth, AWS::SageMakerGeospatial::ViewSunAzimuthInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::ViewSunAzimuthInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structure representing ViewSunElevation property filter containing
      # a lower bound and upper bound.
      class ViewSunElevation
        getter value : AWS::SageMakerGeospatial::ViewSunElevationInput

        def initialize(@value : AWS::SageMakerGeospatial::ViewSunElevationInput)
        end

        include Readers
        override_variant_reader(as_view_sun_elevation, AWS::SageMakerGeospatial::ViewSunElevationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::ViewSunElevationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structure representing Platform property filter consisting of
      # value and comparison operator.
      class Platform
        getter value : AWS::SageMakerGeospatial::PlatformInput

        def initialize(@value : AWS::SageMakerGeospatial::PlatformInput)
        end

        include Readers
        override_variant_reader(as_platform, AWS::SageMakerGeospatial::PlatformInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::PlatformInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structure representing Land Cloud Cover property filter for
      # Landsat collection containing a lower bound and upper bound.
      class LandsatCloudCoverLand
        getter value : AWS::SageMakerGeospatial::LandsatCloudCoverLandInput

        def initialize(@value : AWS::SageMakerGeospatial::LandsatCloudCoverLandInput)
        end

        include Readers
        override_variant_reader(as_landsat_cloud_cover_land, AWS::SageMakerGeospatial::LandsatCloudCoverLandInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::LandsatCloudCoverLandInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EoCloudCover | Variants::ViewOffNadir | Variants::ViewSunAzimuth | Variants::ViewSunElevation | Variants::Platform | Variants::LandsatCloudCoverLand | Unknown

    define_variant_factories(
      {eo_cloud_cover, EoCloudCover, AWS::SageMakerGeospatial::EoCloudCoverInput},
      {view_off_nadir, ViewOffNadir, AWS::SageMakerGeospatial::ViewOffNadirInput},
      {view_sun_azimuth, ViewSunAzimuth, AWS::SageMakerGeospatial::ViewSunAzimuthInput},
      {view_sun_elevation, ViewSunElevation, AWS::SageMakerGeospatial::ViewSunElevationInput},
      {platform, Platform, AWS::SageMakerGeospatial::PlatformInput},
      {landsat_cloud_cover_land, LandsatCloudCoverLand, AWS::SageMakerGeospatial::LandsatCloudCoverLandInput},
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
                 when "EoCloudCover"          then Variants::EoCloudCover.new(pull)
                 when "ViewOffNadir"          then Variants::ViewOffNadir.new(pull)
                 when "ViewSunAzimuth"        then Variants::ViewSunAzimuth.new(pull)
                 when "ViewSunElevation"      then Variants::ViewSunElevation.new(pull)
                 when "Platform"              then Variants::Platform.new(pull)
                 when "LandsatCloudCoverLand" then Variants::LandsatCloudCoverLand.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Property",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Property",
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
              in Variants::EoCloudCover          then "EoCloudCover"
              in Variants::ViewOffNadir          then "ViewOffNadir"
              in Variants::ViewSunAzimuth        then "ViewSunAzimuth"
              in Variants::ViewSunElevation      then "ViewSunElevation"
              in Variants::Platform              then "Platform"
              in Variants::LandsatCloudCoverLand then "LandsatCloudCoverLand"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGeospatial::Property::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGeospatial::Property.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGeospatial::Property.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGeospatial::Property.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGeospatial::Property.to_json(__v, json) } }
        end
      end
    end
  end

  # The structure representing a single PropertyFilter.
  class PropertyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents a single property to match with when searching a raster
    # data collection.
    member property : AWS::SageMakerGeospatial::Property::Type, "Property", converter: AWS::SageMakerGeospatial::Property, required: true

    define_shape_methods
  end

  # A list of PropertyFilter objects.
  class PropertyFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of Property Filters.
    member properties : ::Array(AWS::SageMakerGeospatial::PropertyFilter), "Properties"

    # The Logical Operator used to combine the Property Filters.
    member logical_operator : (AWS::SageMakerGeospatial::LogicalOperator | ::String), "LogicalOperator", converter: AWS::SageMakerGeospatial::Converters::LogicalOperator

    define_shape_methods
  end

  # Response object containing details for a specific RasterDataCollection.
  class RasterDataCollectionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the raster data collection.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the raster data collection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of raster data collection.
    member type_ : (AWS::SageMakerGeospatial::DataCollectionType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::DataCollectionType, required: true

    # **Required.**
    # A description of the raster data collection.
    member description : ::String, "Description", required: true

    # **Required.**
    # The list of filters supported by the raster data collection.
    member supported_filters : ::Array(AWS::SageMakerGeospatial::Filter), "SupportedFilters", required: true

    # The description URL of the raster data collection.
    member description_page_url : ::String, "DescriptionPageUrl"

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The input structure for Raster Data Collection Query containing the Area
  # of Interest, TimeRange Filters, and Property Filters.
  class RasterDataCollectionQueryInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the raster data collection.
    member raster_data_collection_arn : ::String, "RasterDataCollectionArn", required: true

    # **Required.**
    # The TimeRange Filter used in the RasterDataCollection Query.
    member time_range_filter : AWS::SageMakerGeospatial::TimeRangeFilterInput, "TimeRangeFilter", required: true

    # The area of interest being queried for the raster data collection.
    member area_of_interest : AWS::SageMakerGeospatial::AreaOfInterest::Type, "AreaOfInterest", converter: AWS::SageMakerGeospatial::AreaOfInterest

    # The list of Property filters used in the Raster Data Collection Query.
    member property_filters : AWS::SageMakerGeospatial::PropertyFilters, "PropertyFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " raster_data_collection_arn="
      @raster_data_collection_arn.inspect(io)
      io << ", time_range_filter="
      io << "[REDACTED]"
      io << ", area_of_interest="
      io << "[REDACTED]"
      io << ", property_filters="
      @property_filters.inspect(io)
      io << ">"
    end
  end

  # The output structure contains the Raster Data Collection Query input
  # along with some additional metadata.
  class RasterDataCollectionQueryOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Raster Data Collection against which the search is
    # done.
    member raster_data_collection_arn : ::String, "RasterDataCollectionArn", required: true

    # **Required.**
    # The name of the raster data collection.
    member raster_data_collection_name : ::String, "RasterDataCollectionName", required: true

    # **Required.**
    # The TimeRange filter used in the search.
    member time_range_filter : AWS::SageMakerGeospatial::TimeRangeFilterOutput, "TimeRangeFilter", required: true

    # The Area of Interest used in the search.
    member area_of_interest : AWS::SageMakerGeospatial::AreaOfInterest::Type, "AreaOfInterest", converter: AWS::SageMakerGeospatial::AreaOfInterest

    # Property filters used in the search.
    member property_filters : AWS::SageMakerGeospatial::PropertyFilters, "PropertyFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " raster_data_collection_arn="
      @raster_data_collection_arn.inspect(io)
      io << ", raster_data_collection_name="
      @raster_data_collection_name.inspect(io)
      io << ", time_range_filter="
      io << "[REDACTED]"
      io << ", area_of_interest="
      io << "[REDACTED]"
      io << ", property_filters="
      @property_filters.inspect(io)
      io << ">"
    end
  end

  # This is a RasterDataCollectionQueryInput containing AreaOfInterest, Time
  # Range filter and Property filters.
  class RasterDataCollectionQueryWithBandFilterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The TimeRange Filter used in the search query.
    member time_range_filter : AWS::SageMakerGeospatial::TimeRangeFilterInput, "TimeRangeFilter", required: true

    # The Area of interest to be used in the search query.
    member area_of_interest : AWS::SageMakerGeospatial::AreaOfInterest::Type, "AreaOfInterest", converter: AWS::SageMakerGeospatial::AreaOfInterest

    # The Property Filters used in the search query.
    member property_filters : AWS::SageMakerGeospatial::PropertyFilters, "PropertyFilters"

    # The list of Bands to be displayed in the result for each item.
    member band_filter : ::Array(::String), "BandFilter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " time_range_filter="
      io << "[REDACTED]"
      io << ", area_of_interest="
      io << "[REDACTED]"
      io << ", property_filters="
      @property_filters.inspect(io)
      io << ", band_filter="
      @band_filter.inspect(io)
      io << ">"
    end
  end

  # The structure representing input for resampling operation.
  class ResamplingConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The structure representing output resolution (in target georeferenced
    # units) of the result of resampling operation.
    member output_resolution : AWS::SageMakerGeospatial::OutputResolutionResamplingInput, "OutputResolution", required: true

    # The name of the algorithm used for resampling.
    member algorithm_name : (AWS::SageMakerGeospatial::AlgorithmNameResampling | ::String), "AlgorithmName", converter: AWS::SageMakerGeospatial::Converters::AlgorithmNameResampling

    # Bands used in the operation. If no target bands are specified, it uses
    # all bands available in the input.
    member target_bands : ::Array(::String), "TargetBands"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Identifier of the resource that was not found.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The input structure for Reverse Geocoding operation type.
  class ReverseGeocodingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field name for the data that describes y-axis coordinate, eg.
    # latitude of a point.
    member y_attribute_name : ::String, "YAttributeName", required: true

    # **Required.**
    # The field name for the data that describes x-axis coordinate, eg.
    # longitude of a point.
    member x_attribute_name : ::String, "XAttributeName", required: true

    define_shape_methods
  end

  class SearchRasterDataCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the raster data collection.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # RasterDataCollectionQuery consisting of
    # [AreaOfInterest(AOI)](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_geospatial_AreaOfInterest.html),
    # [PropertyFilters](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_geospatial_PropertyFilter.html)
    # and
    # [TimeRangeFilterInput](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_geospatial_TimeRangeFilterInput.html)
    # used in
    # [SearchRasterDataCollection](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_geospatial_SearchRasterDataCollection.html).
    member raster_data_collection_query : AWS::SageMakerGeospatial::RasterDataCollectionQueryWithBandFilterInput, "RasterDataCollectionQuery", required: true

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", raster_data_collection_query="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchRasterDataCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Approximate number of results in the response.
    member approximate_result_count : ::Int32, "ApproximateResultCount", required: true

    # If the previous response was truncated, you receive this token. Use it
    # in your next request to receive the next set of results.
    member next_token : ::String, "NextToken"

    # List of items matching the Raster DataCollectionQuery.
    member items : ::Array(AWS::SageMakerGeospatial::ItemSource), "Items"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " approximate_result_count="
      @approximate_result_count.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Identifier of the resource affected.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # You have exceeded the service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::SortOrder, SortOrder,
    {Ascending, "ASCENDING", "ASCENDING"},
    {Descending, "DESCENDING", "DESCENDING"},
  )

  # The input structure for Stacking Operation.
  class StackConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The structure representing output resolution (in target georeferenced
    # units) of the result of stacking operation.
    member output_resolution : AWS::SageMakerGeospatial::OutputResolutionStackInput, "OutputResolution"

    # A list of bands to be stacked in the specified order. When the
    # parameter is not provided, all the available bands in the data
    # collection are stacked in the alphabetical order of their asset names.
    member target_bands : ::Array(::String), "TargetBands"

    define_shape_methods
  end

  class StartEarthObservationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Earth Observation job.
    member name : ::String, "Name", required: true

    # A unique token that guarantees that the call to this API is
    # idempotent.
    member client_token : ::String, "ClientToken"

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # **Required.**
    # Input configuration information for the Earth Observation job.
    member input_config : AWS::SageMakerGeospatial::InputConfigInput, "InputConfig", required: true

    # **Required.**
    # An object containing information about the job configuration.
    member job_config : AWS::SageMakerGeospatial::JobConfigInput::Type, "JobConfig", converter: AWS::SageMakerGeospatial::JobConfigInput, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", input_config="
      io << "[REDACTED]"
      io << ", job_config="
      @job_config.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class StartEarthObservationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Earth Observation job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Earth Observation job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The duration of the session, in seconds.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    # **Required.**
    # The status of the Earth Observation job.
    member status : (AWS::SageMakerGeospatial::EarthObservationJobStatus | ::String), "Status", converter: AWS::SageMakerGeospatial::Converters::EarthObservationJobStatus, required: true

    # **Required.**
    # An object containing information about the job configuration.
    member job_config : AWS::SageMakerGeospatial::JobConfigInput::Type, "JobConfig", converter: AWS::SageMakerGeospatial::JobConfigInput, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # Input configuration information for the Earth Observation job.
    member input_config : AWS::SageMakerGeospatial::InputConfigOutput, "InputConfig"

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", duration_in_seconds="
      @duration_in_seconds.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", job_config="
      @job_config.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", input_config="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class StartVectorEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Vector Enrichment job.
    member name : ::String, "Name", required: true

    # A unique token that guarantees that the call to this API is
    # idempotent.
    member client_token : ::String, "ClientToken"

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # **Required.**
    # Input configuration information for the Vector Enrichment job.
    member input_config : AWS::SageMakerGeospatial::VectorEnrichmentJobInputConfig, "InputConfig", required: true

    # **Required.**
    # An object containing information about the job configuration.
    member job_config : AWS::SageMakerGeospatial::VectorEnrichmentJobConfig::Type, "JobConfig", converter: AWS::SageMakerGeospatial::VectorEnrichmentJobConfig, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartVectorEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Vector Enrichment job.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of the Vector Enrichment job.
    member type_ : (AWS::SageMakerGeospatial::VectorEnrichmentJobType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobType, required: true

    # **Required.**
    # The creation time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The duration of the Vector Enrichment job, in seconds.
    member duration_in_seconds : ::Int32, "DurationInSeconds", required: true

    # **Required.**
    # The status of the Vector Enrichment job being started.
    member status : (AWS::SageMakerGeospatial::VectorEnrichmentJobStatus | ::String), "Status", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobStatus, required: true

    # **Required.**
    # Input configuration information for starting the Vector Enrichment
    # job.
    member input_config : AWS::SageMakerGeospatial::VectorEnrichmentJobInputConfig, "InputConfig", required: true

    # **Required.**
    # An object containing information about the job configuration.
    member job_config : AWS::SageMakerGeospatial::VectorEnrichmentJobConfig::Type, "JobConfig", converter: AWS::SageMakerGeospatial::VectorEnrichmentJobConfig, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that you specified for
    # the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class StopEarthObservationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Earth Observation job being
    # stopped.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class StopEarthObservationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopVectorEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Vector Enrichment job.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class StopVectorEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Each tag consists of a key and a value.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::TargetOptions, TargetOptions,
    {Input, "INPUT", "INPUT"},
    {Output, "OUTPUT", "OUTPUT"},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::TemporalStatistics, TemporalStatistics,
    {Mean, "MEAN", "MEAN"},
    {Median, "MEDIAN", "MEDIAN"},
    {StandardDeviation, "STANDARD_DEVIATION", "STANDARD_DEVIATION"},
  )

  # The structure representing the configuration for Temporal Statistics
  # operation.
  class TemporalStatisticsConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of the statistics method options.
    member statistics : ::Array((AWS::SageMakerGeospatial::TemporalStatistics | ::String)), "Statistics", converter: ::JSON::ArrayConverter(AWS::SageMakerGeospatial::Converters::TemporalStatistics), required: true

    # The input for the temporal statistics grouping by time frequency
    # option.
    member group_by : (AWS::SageMakerGeospatial::GroupBy | ::String), "GroupBy", converter: AWS::SageMakerGeospatial::Converters::GroupBy

    # The list of target band names for the temporal statistic to calculate.
    member target_bands : ::Array(::String), "TargetBands"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # The input for the time-range filter.
  class TimeRangeFilterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time for the time-range filter.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time for the time-range filter.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_time="
      io << "[REDACTED]"
      io << ", end_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The output structure of the time range filter.
  class TimeRangeFilterOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The starting time for the time range filter.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ending time for the time range filter.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_time="
      io << "[REDACTED]"
      io << ", end_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::Unit, Unit,
    {Meters, "METERS", "METERS"},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to untag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Keys of the tags you want to remove.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The output resolution (in target georeferenced units) of the result of
  # the operation
  class UserDefined
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value for output resolution of the result.
    member value : ::Float32, "Value", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The units for output resolution of the result.
    member unit : (AWS::SageMakerGeospatial::Unit | ::String), "Unit", converter: AWS::SageMakerGeospatial::Converters::Unit, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # It contains configs such as ReverseGeocodingConfig and MapMatchingConfig.
  module VectorEnrichmentJobConfig
    module Readers
      define_variant_readers(
        {as_reverse_geocoding_config, Variants::ReverseGeocodingConfig, AWS::SageMakerGeospatial::ReverseGeocodingConfig},
        {as_map_matching_config, Variants::MapMatchingConfig, AWS::SageMakerGeospatial::MapMatchingConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The input structure for Reverse Geocoding operation type.
      class ReverseGeocodingConfig
        getter value : AWS::SageMakerGeospatial::ReverseGeocodingConfig

        def initialize(@value : AWS::SageMakerGeospatial::ReverseGeocodingConfig)
        end

        include Readers
        override_variant_reader(as_reverse_geocoding_config, AWS::SageMakerGeospatial::ReverseGeocodingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::ReverseGeocodingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The input structure for Map Matching operation type.
      class MapMatchingConfig
        getter value : AWS::SageMakerGeospatial::MapMatchingConfig

        def initialize(@value : AWS::SageMakerGeospatial::MapMatchingConfig)
        end

        include Readers
        override_variant_reader(as_map_matching_config, AWS::SageMakerGeospatial::MapMatchingConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::MapMatchingConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ReverseGeocodingConfig | Variants::MapMatchingConfig | Unknown

    define_variant_factories(
      {reverse_geocoding_config, ReverseGeocodingConfig, AWS::SageMakerGeospatial::ReverseGeocodingConfig},
      {map_matching_config, MapMatchingConfig, AWS::SageMakerGeospatial::MapMatchingConfig},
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
                 when "ReverseGeocodingConfig" then Variants::ReverseGeocodingConfig.new(pull)
                 when "MapMatchingConfig"      then Variants::MapMatchingConfig.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VectorEnrichmentJobConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VectorEnrichmentJobConfig",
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
              in Variants::ReverseGeocodingConfig then "ReverseGeocodingConfig"
              in Variants::MapMatchingConfig      then "MapMatchingConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGeospatial::VectorEnrichmentJobConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGeospatial::VectorEnrichmentJobConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGeospatial::VectorEnrichmentJobConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGeospatial::VectorEnrichmentJobConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGeospatial::VectorEnrichmentJobConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The input structure for the data source that represents the storage type
  # of the input data objects.
  module VectorEnrichmentJobDataSourceConfigInput
    module Readers
      define_variant_readers(
        {as_s3_data, Variants::S3Data, AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The input structure for the Amazon S3 data that represents the Amazon
      # S3 location of the input data objects.
      class S3Data
        getter value : AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data

        def initialize(@value : AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data)
        end

        include Readers
        override_variant_reader(as_s3_data, AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Data | Unknown

    define_variant_factories(
      {s3_data, S3Data, AWS::SageMakerGeospatial::VectorEnrichmentJobS3Data},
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
                 when "S3Data" then Variants::S3Data.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VectorEnrichmentJobDataSourceConfigInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VectorEnrichmentJobDataSourceConfigInput",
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
              in Variants::S3Data then "S3Data"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput::Unknown"))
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
        pull.read_array { arr << ::AWS::SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::VectorEnrichmentJobDocumentType, VectorEnrichmentJobDocumentType,
    {Csv, "CSV", ""},
  )

  # VectorEnrichmentJob error details in response from
  # GetVectorEnrichmentJob.
  class VectorEnrichmentJobErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of error generated during the Vector Enrichment job.
    member error_type : (AWS::SageMakerGeospatial::VectorEnrichmentJobErrorType | ::String), "ErrorType", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobErrorType

    # A message that you define and then is processed and rendered by the
    # Vector Enrichment job when the error occurs.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::VectorEnrichmentJobErrorType, VectorEnrichmentJobErrorType,
    {ClientError, "CLIENT_ERROR", "CLIENT_ERROR"},
    {ServerError, "SERVER_ERROR", "SERVER_ERROR"},
  )

  # VectorEnrichmentJob export error details in response from
  # GetVectorEnrichmentJob.
  class VectorEnrichmentJobExportErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output error details for an Export operation on a Vector
    # Enrichment job.
    member type_ : (AWS::SageMakerGeospatial::VectorEnrichmentJobExportErrorType | ::String), "Type", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobExportErrorType

    # The message providing details about the errors generated during the
    # Vector Enrichment job.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::VectorEnrichmentJobExportErrorType, VectorEnrichmentJobExportErrorType,
    {ClientError, "CLIENT_ERROR", ""},
    {ServerError, "SERVER_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::VectorEnrichmentJobExportStatus, VectorEnrichmentJobExportStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # The input structure for the InputConfig in a VectorEnrichmentJob.
  class VectorEnrichmentJobInputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input structure that defines the data source file type.
    member document_type : (AWS::SageMakerGeospatial::VectorEnrichmentJobDocumentType | ::String), "DocumentType", converter: AWS::SageMakerGeospatial::Converters::VectorEnrichmentJobDocumentType, required: true

    # **Required.**
    # The input structure for the data source that represents the storage
    # type of the input data objects.
    member data_source_config : AWS::SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput::Type, "DataSourceConfig", converter: AWS::SageMakerGeospatial::VectorEnrichmentJobDataSourceConfigInput, required: true

    define_shape_methods
  end

  # The Amazon S3 data for the Vector Enrichment job.
  class VectorEnrichmentJobS3Data
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL to the Amazon S3 data for the Vector Enrichment job.
    member s3_uri : ::String, "S3Uri", required: true

    # The Key Management Service key ID for server-side encryption.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::VectorEnrichmentJobStatus, VectorEnrichmentJobStatus,
    {Initializing, "INITIALIZING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::VectorEnrichmentJobType, VectorEnrichmentJobType,
    {ReverseGeocoding, "REVERSE_GEOCODING", ""},
    {MapMatching, "MAP_MATCHING", ""},
  )

  # The input structure for specifying ViewOffNadir property filter.
  # ViewOffNadir refers to the angle from the sensor between nadir (straight
  # down) and the scene center. Measured in degrees (0-90).
  class ViewOffNadirInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum value for ViewOffNadir property filter. This filters items
    # having ViewOffNadir greater than or equal to this value.
    member lower_bound : ::Float32, "LowerBound", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The maximum value for ViewOffNadir property filter. This filters items
    # having ViewOffNadir lesser than or equal to this value.
    member upper_bound : ::Float32, "UpperBound", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # The input structure for specifying ViewSunAzimuth property filter.
  # ViewSunAzimuth refers to the Sun azimuth angle. From the scene center
  # point on the ground, this is the angle between truth north and the sun.
  # Measured clockwise in degrees (0-360).
  class ViewSunAzimuthInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum value for ViewSunAzimuth property filter. This filters
    # items having ViewSunAzimuth greater than or equal to this value.
    member lower_bound : ::Float32, "LowerBound", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The maximum value for ViewSunAzimuth property filter. This filters
    # items having ViewSunAzimuth lesser than or equal to this value.
    member upper_bound : ::Float32, "UpperBound", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # The input structure for specifying ViewSunElevation angle property
  # filter.
  class ViewSunElevationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The lower bound to view the sun elevation.
    member lower_bound : ::Float32, "LowerBound", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The upper bound to view the sun elevation.
    member upper_bound : ::Float32, "UpperBound", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerGeospatial::ZonalStatistics, ZonalStatistics,
    {Mean, "MEAN", "MEAN"},
    {Median, "MEDIAN", "MEDIAN"},
    {StandardDeviation, "STANDARD_DEVIATION", "STANDARD_DEVIATION"},
    {Max, "MAX", "MAX"},
    {Min, "MIN", "MIN"},
    {Sum, "SUM", "SUM"},
  )

  # The structure representing input configuration of ZonalStatistics
  # operation.
  class ZonalStatisticsConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 path pointing to the GeoJSON containing the polygonal
    # zones.
    member zone_s3_path : ::String, "ZoneS3Path", required: true

    # **Required.**
    # List of zonal statistics to compute.
    member statistics : ::Array((AWS::SageMakerGeospatial::ZonalStatistics | ::String)), "Statistics", converter: ::JSON::ArrayConverter(AWS::SageMakerGeospatial::Converters::ZonalStatistics), required: true

    # Bands used in the operation. If no target bands are specified, it uses
    # all bands available input.
    member target_bands : ::Array(::String), "TargetBands"

    # The Amazon Resource Name (ARN) or an ID of a Amazon Web Services Key
    # Management Service (Amazon Web Services KMS) key that Amazon SageMaker
    # uses to decrypt your output artifacts with Amazon S3 server-side
    # encryption. The SageMaker execution role must have
    # `kms:GenerateDataKey` permission.
    #
    # The `KmsKeyId` can be any of the following formats:
    #
    # - // KMS Key ID `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - // Amazon Resource Name (ARN) of a KMS Key `"arn:aws:kms:::key/"`
    #
    # For more information about key identifiers, see [Key identifiers
    # (KeyID)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id)
    # in the Amazon Web Services Key Management Service (Amazon Web Services
    # KMS) documentation.
    member zone_s3_path_kms_key_id : ::String, "ZoneS3PathKmsKeyId"

    define_shape_methods
  end
end
