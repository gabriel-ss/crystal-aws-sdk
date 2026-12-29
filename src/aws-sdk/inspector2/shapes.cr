require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Inspector2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  #
  # For `Enable`, you receive this error if you attempt to use a feature in
  # an unsupported Amazon Web Services Region.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An Amazon Web Services account within your environment that Amazon
  # Inspector has been enabled for.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon Web Services account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The status of Amazon Inspector for the account.
    member status : (AWS::Inspector2::Status | ::String), "status", converter: AWS::Inspector2::Converters::Status, required: true

    # **Required.**
    # Details of the status of Amazon Inspector scans by resource type.
    member resource_status : AWS::Inspector2::ResourceStatus, "resourceStatus", required: true

    define_shape_methods
  end

  # An object that contains details about an aggregation response based on
  # Amazon Web Services accounts.
  class AccountAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of finding.
    member finding_type : (AWS::Inspector2::AggregationFindingType | ::String), "findingType", converter: AWS::Inspector2::Converters::AggregationFindingType

    # The type of resource. For Google Cloud Platform (GCP) resources, the
    # resource type is `compute.googleapis.com/Instance`,
    # `cloudfunctions.googleapis.com/Function`, or
    # `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : (AWS::Inspector2::AggregationResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::AggregationResourceType

    # The sort order (ascending or descending).
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort by.
    member sort_by : (AWS::Inspector2::AccountSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::AccountSortBy

    define_shape_methods
  end

  # An aggregation of findings by Amazon Web Services account ID.
  class AccountAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId"

    # The number of findings by severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The number of findings that have an exploit available.
    member exploit_available_count : ::Int64, "exploitAvailableCount"

    # Details about the number of fixes.
    member fix_available_count : ::Int64, "fixAvailableCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AccountSortBy, AccountSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # An object with details the status of an Amazon Web Services account
  # within your Amazon Inspector environment.
  class AccountState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # An object detailing the status of Amazon Inspector for the account.
    member state : AWS::Inspector2::State, "state", required: true

    # **Required.**
    # An object detailing which resources Amazon Inspector is enabled to
    # scan for the account.
    member resource_state : AWS::Inspector2::ResourceState, "resourceState", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AggregationFindingType, AggregationFindingType,
    {NetworkReachability, "NETWORK_REACHABILITY", ""},
    {PackageVulnerability, "PACKAGE_VULNERABILITY", ""},
    {CodeVulnerability, "CODE_VULNERABILITY", ""},
  )

  # Contains details about an aggregation request.
  module AggregationRequest
    module Readers
      define_variant_readers(
        {as_account_aggregation, Variants::AccountAggregation, AWS::Inspector2::AccountAggregation},
        {as_ami_aggregation, Variants::AmiAggregation, AWS::Inspector2::AmiAggregation},
        {as_aws_ecr_container_aggregation, Variants::AwsEcrContainerAggregation, AWS::Inspector2::AwsEcrContainerAggregation},
        {as_ec2_instance_aggregation, Variants::Ec2InstanceAggregation, AWS::Inspector2::Ec2InstanceAggregation},
        {as_finding_type_aggregation, Variants::FindingTypeAggregation, AWS::Inspector2::FindingTypeAggregation},
        {as_image_layer_aggregation, Variants::ImageLayerAggregation, AWS::Inspector2::ImageLayerAggregation},
        {as_package_aggregation, Variants::PackageAggregation, AWS::Inspector2::PackageAggregation},
        {as_repository_aggregation, Variants::RepositoryAggregation, AWS::Inspector2::RepositoryAggregation},
        {as_title_aggregation, Variants::TitleAggregation, AWS::Inspector2::TitleAggregation},
        {as_lambda_layer_aggregation, Variants::LambdaLayerAggregation, AWS::Inspector2::LambdaLayerAggregation},
        {as_lambda_function_aggregation, Variants::LambdaFunctionAggregation, AWS::Inspector2::LambdaFunctionAggregation},
        {as_code_repository_aggregation, Variants::CodeRepositoryAggregation, AWS::Inspector2::CodeRepositoryAggregation},
        {as_vm_instance_aggregation, Variants::VmInstanceAggregation, AWS::Inspector2::VmInstanceAggregation},
        {as_container_image_aggregation, Variants::ContainerImageAggregation, AWS::Inspector2::ContainerImageAggregation},
        {as_serverless_function_aggregation, Variants::ServerlessFunctionAggregation, AWS::Inspector2::ServerlessFunctionAggregation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that contains details about an aggregation request based on
      # Amazon Web Services account IDs.
      class AccountAggregation
        getter value : AWS::Inspector2::AccountAggregation

        def initialize(@value : AWS::Inspector2::AccountAggregation)
        end

        include Readers
        override_variant_reader(as_account_aggregation, AWS::Inspector2::AccountAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AccountAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # Amazon Machine Images (AMIs).
      class AmiAggregation
        getter value : AWS::Inspector2::AmiAggregation

        def initialize(@value : AWS::Inspector2::AmiAggregation)
        end

        include Readers
        override_variant_reader(as_ami_aggregation, AWS::Inspector2::AmiAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AmiAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # Amazon ECR container images.
      class AwsEcrContainerAggregation
        getter value : AWS::Inspector2::AwsEcrContainerAggregation

        def initialize(@value : AWS::Inspector2::AwsEcrContainerAggregation)
        end

        include Readers
        override_variant_reader(as_aws_ecr_container_aggregation, AWS::Inspector2::AwsEcrContainerAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AwsEcrContainerAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # Amazon EC2 instances.
      class Ec2InstanceAggregation
        getter value : AWS::Inspector2::Ec2InstanceAggregation

        def initialize(@value : AWS::Inspector2::Ec2InstanceAggregation)
        end

        include Readers
        override_variant_reader(as_ec2_instance_aggregation, AWS::Inspector2::Ec2InstanceAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::Ec2InstanceAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # finding types.
      class FindingTypeAggregation
        getter value : AWS::Inspector2::FindingTypeAggregation

        def initialize(@value : AWS::Inspector2::FindingTypeAggregation)
        end

        include Readers
        override_variant_reader(as_finding_type_aggregation, AWS::Inspector2::FindingTypeAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::FindingTypeAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # container image layers.
      class ImageLayerAggregation
        getter value : AWS::Inspector2::ImageLayerAggregation

        def initialize(@value : AWS::Inspector2::ImageLayerAggregation)
        end

        include Readers
        override_variant_reader(as_image_layer_aggregation, AWS::Inspector2::ImageLayerAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::ImageLayerAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # operating system package type.
      class PackageAggregation
        getter value : AWS::Inspector2::PackageAggregation

        def initialize(@value : AWS::Inspector2::PackageAggregation)
        end

        include Readers
        override_variant_reader(as_package_aggregation, AWS::Inspector2::PackageAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::PackageAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # Amazon ECR repositories.
      class RepositoryAggregation
        getter value : AWS::Inspector2::RepositoryAggregation

        def initialize(@value : AWS::Inspector2::RepositoryAggregation)
        end

        include Readers
        override_variant_reader(as_repository_aggregation, AWS::Inspector2::RepositoryAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::RepositoryAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # finding title.
      class TitleAggregation
        getter value : AWS::Inspector2::TitleAggregation

        def initialize(@value : AWS::Inspector2::TitleAggregation)
        end

        include Readers
        override_variant_reader(as_title_aggregation, AWS::Inspector2::TitleAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::TitleAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Returns an object with findings aggregated by Amazon Web Services
      # Lambda layer.
      class LambdaLayerAggregation
        getter value : AWS::Inspector2::LambdaLayerAggregation

        def initialize(@value : AWS::Inspector2::LambdaLayerAggregation)
        end

        include Readers
        override_variant_reader(as_lambda_layer_aggregation, AWS::Inspector2::LambdaLayerAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::LambdaLayerAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Returns an object with findings aggregated by Amazon Web Services
      # Lambda function.
      class LambdaFunctionAggregation
        getter value : AWS::Inspector2::LambdaFunctionAggregation

        def initialize(@value : AWS::Inspector2::LambdaFunctionAggregation)
        end

        include Readers
        override_variant_reader(as_lambda_function_aggregation, AWS::Inspector2::LambdaFunctionAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::LambdaFunctionAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # code repositories.
      class CodeRepositoryAggregation
        getter value : AWS::Inspector2::CodeRepositoryAggregation

        def initialize(@value : AWS::Inspector2::CodeRepositoryAggregation)
        end

        include Readers
        override_variant_reader(as_code_repository_aggregation, AWS::Inspector2::CodeRepositoryAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::CodeRepositoryAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # virtual machine (VM) instances.
      class VmInstanceAggregation
        getter value : AWS::Inspector2::VmInstanceAggregation

        def initialize(@value : AWS::Inspector2::VmInstanceAggregation)
        end

        include Readers
        override_variant_reader(as_vm_instance_aggregation, AWS::Inspector2::VmInstanceAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::VmInstanceAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # container images.
      class ContainerImageAggregation
        getter value : AWS::Inspector2::ContainerImageAggregation

        def initialize(@value : AWS::Inspector2::ContainerImageAggregation)
        end

        include Readers
        override_variant_reader(as_container_image_aggregation, AWS::Inspector2::ContainerImageAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::ContainerImageAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation request based on
      # serverless functions.
      class ServerlessFunctionAggregation
        getter value : AWS::Inspector2::ServerlessFunctionAggregation

        def initialize(@value : AWS::Inspector2::ServerlessFunctionAggregation)
        end

        include Readers
        override_variant_reader(as_serverless_function_aggregation, AWS::Inspector2::ServerlessFunctionAggregation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::ServerlessFunctionAggregation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccountAggregation | Variants::AmiAggregation | Variants::AwsEcrContainerAggregation | Variants::Ec2InstanceAggregation | Variants::FindingTypeAggregation | Variants::ImageLayerAggregation | Variants::PackageAggregation | Variants::RepositoryAggregation | Variants::TitleAggregation | Variants::LambdaLayerAggregation | Variants::LambdaFunctionAggregation | Variants::CodeRepositoryAggregation | Variants::VmInstanceAggregation | Variants::ContainerImageAggregation | Variants::ServerlessFunctionAggregation | Unknown

    define_variant_factories(
      {account_aggregation, AccountAggregation, AWS::Inspector2::AccountAggregation},
      {ami_aggregation, AmiAggregation, AWS::Inspector2::AmiAggregation},
      {aws_ecr_container_aggregation, AwsEcrContainerAggregation, AWS::Inspector2::AwsEcrContainerAggregation},
      {ec2_instance_aggregation, Ec2InstanceAggregation, AWS::Inspector2::Ec2InstanceAggregation},
      {finding_type_aggregation, FindingTypeAggregation, AWS::Inspector2::FindingTypeAggregation},
      {image_layer_aggregation, ImageLayerAggregation, AWS::Inspector2::ImageLayerAggregation},
      {package_aggregation, PackageAggregation, AWS::Inspector2::PackageAggregation},
      {repository_aggregation, RepositoryAggregation, AWS::Inspector2::RepositoryAggregation},
      {title_aggregation, TitleAggregation, AWS::Inspector2::TitleAggregation},
      {lambda_layer_aggregation, LambdaLayerAggregation, AWS::Inspector2::LambdaLayerAggregation},
      {lambda_function_aggregation, LambdaFunctionAggregation, AWS::Inspector2::LambdaFunctionAggregation},
      {code_repository_aggregation, CodeRepositoryAggregation, AWS::Inspector2::CodeRepositoryAggregation},
      {vm_instance_aggregation, VmInstanceAggregation, AWS::Inspector2::VmInstanceAggregation},
      {container_image_aggregation, ContainerImageAggregation, AWS::Inspector2::ContainerImageAggregation},
      {serverless_function_aggregation, ServerlessFunctionAggregation, AWS::Inspector2::ServerlessFunctionAggregation},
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
                 when "accountAggregation"            then Variants::AccountAggregation.new(pull)
                 when "amiAggregation"                then Variants::AmiAggregation.new(pull)
                 when "awsEcrContainerAggregation"    then Variants::AwsEcrContainerAggregation.new(pull)
                 when "ec2InstanceAggregation"        then Variants::Ec2InstanceAggregation.new(pull)
                 when "findingTypeAggregation"        then Variants::FindingTypeAggregation.new(pull)
                 when "imageLayerAggregation"         then Variants::ImageLayerAggregation.new(pull)
                 when "packageAggregation"            then Variants::PackageAggregation.new(pull)
                 when "repositoryAggregation"         then Variants::RepositoryAggregation.new(pull)
                 when "titleAggregation"              then Variants::TitleAggregation.new(pull)
                 when "lambdaLayerAggregation"        then Variants::LambdaLayerAggregation.new(pull)
                 when "lambdaFunctionAggregation"     then Variants::LambdaFunctionAggregation.new(pull)
                 when "codeRepositoryAggregation"     then Variants::CodeRepositoryAggregation.new(pull)
                 when "vmInstanceAggregation"         then Variants::VmInstanceAggregation.new(pull)
                 when "containerImageAggregation"     then Variants::ContainerImageAggregation.new(pull)
                 when "serverlessFunctionAggregation" then Variants::ServerlessFunctionAggregation.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AggregationRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AggregationRequest",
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
              in Variants::AccountAggregation            then "accountAggregation"
              in Variants::AmiAggregation                then "amiAggregation"
              in Variants::AwsEcrContainerAggregation    then "awsEcrContainerAggregation"
              in Variants::Ec2InstanceAggregation        then "ec2InstanceAggregation"
              in Variants::FindingTypeAggregation        then "findingTypeAggregation"
              in Variants::ImageLayerAggregation         then "imageLayerAggregation"
              in Variants::PackageAggregation            then "packageAggregation"
              in Variants::RepositoryAggregation         then "repositoryAggregation"
              in Variants::TitleAggregation              then "titleAggregation"
              in Variants::LambdaLayerAggregation        then "lambdaLayerAggregation"
              in Variants::LambdaFunctionAggregation     then "lambdaFunctionAggregation"
              in Variants::CodeRepositoryAggregation     then "codeRepositoryAggregation"
              in Variants::VmInstanceAggregation         then "vmInstanceAggregation"
              in Variants::ContainerImageAggregation     then "containerImageAggregation"
              in Variants::ServerlessFunctionAggregation then "serverlessFunctionAggregation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::AggregationRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::AggregationRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::AggregationRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::AggregationRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::AggregationRequest.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AggregationResourceType, AggregationResourceType,
    {AwsEc2Instance, "AWS_EC2_INSTANCE", ""},
    {AwsEcrContainerImage, "AWS_ECR_CONTAINER_IMAGE", ""},
    {AwsLambdaFunction, "AWS_LAMBDA_FUNCTION", ""},
    {CodeRepository, "CODE_REPOSITORY", ""},
    {MicrosoftComputeVirtualMachines, "Microsoft.Compute/virtualMachines", ""},
    {MicrosoftContainerRegistryRegistryContainerImage, "Microsoft.ContainerRegistry/registry/containerImage", ""},
    {MicrosoftWebSites, "Microsoft.Web/sites", ""},
    {CloudfunctionsGoogleapisComFunction, "cloudfunctions.googleapis.com/Function", ""},
    {ComputeGoogleapisComInstance, "compute.googleapis.com/Instance", ""},
    {ArtifactregistryGoogleapisComDockerImage, "artifactregistry.googleapis.com/DockerImage", ""},
  )

  # A structure that contains details about the results of an aggregation
  # type.
  module AggregationResponse
    module Readers
      define_variant_readers(
        {as_account_aggregation, Variants::AccountAggregation, AWS::Inspector2::AccountAggregationResponse},
        {as_ami_aggregation, Variants::AmiAggregation, AWS::Inspector2::AmiAggregationResponse},
        {as_aws_ecr_container_aggregation, Variants::AwsEcrContainerAggregation, AWS::Inspector2::AwsEcrContainerAggregationResponse},
        {as_ec2_instance_aggregation, Variants::Ec2InstanceAggregation, AWS::Inspector2::Ec2InstanceAggregationResponse},
        {as_finding_type_aggregation, Variants::FindingTypeAggregation, AWS::Inspector2::FindingTypeAggregationResponse},
        {as_image_layer_aggregation, Variants::ImageLayerAggregation, AWS::Inspector2::ImageLayerAggregationResponse},
        {as_package_aggregation, Variants::PackageAggregation, AWS::Inspector2::PackageAggregationResponse},
        {as_repository_aggregation, Variants::RepositoryAggregation, AWS::Inspector2::RepositoryAggregationResponse},
        {as_title_aggregation, Variants::TitleAggregation, AWS::Inspector2::TitleAggregationResponse},
        {as_lambda_layer_aggregation, Variants::LambdaLayerAggregation, AWS::Inspector2::LambdaLayerAggregationResponse},
        {as_lambda_function_aggregation, Variants::LambdaFunctionAggregation, AWS::Inspector2::LambdaFunctionAggregationResponse},
        {as_code_repository_aggregation, Variants::CodeRepositoryAggregation, AWS::Inspector2::CodeRepositoryAggregationResponse},
        {as_vm_instance_aggregation, Variants::VmInstanceAggregation, AWS::Inspector2::VmInstanceAggregationResponse},
        {as_container_image_aggregation, Variants::ContainerImageAggregation, AWS::Inspector2::ContainerImageAggregationResponse},
        {as_serverless_function_aggregation, Variants::ServerlessFunctionAggregation, AWS::Inspector2::ServerlessFunctionAggregationResponse},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that contains details about an aggregation response based on
      # Amazon Web Services account IDs.
      class AccountAggregation
        getter value : AWS::Inspector2::AccountAggregationResponse

        def initialize(@value : AWS::Inspector2::AccountAggregationResponse)
        end

        include Readers
        override_variant_reader(as_account_aggregation, AWS::Inspector2::AccountAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AccountAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # Amazon Machine Images (AMIs).
      class AmiAggregation
        getter value : AWS::Inspector2::AmiAggregationResponse

        def initialize(@value : AWS::Inspector2::AmiAggregationResponse)
        end

        include Readers
        override_variant_reader(as_ami_aggregation, AWS::Inspector2::AmiAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AmiAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # Amazon ECR container images.
      class AwsEcrContainerAggregation
        getter value : AWS::Inspector2::AwsEcrContainerAggregationResponse

        def initialize(@value : AWS::Inspector2::AwsEcrContainerAggregationResponse)
        end

        include Readers
        override_variant_reader(as_aws_ecr_container_aggregation, AWS::Inspector2::AwsEcrContainerAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AwsEcrContainerAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # Amazon EC2 instances.
      class Ec2InstanceAggregation
        getter value : AWS::Inspector2::Ec2InstanceAggregationResponse

        def initialize(@value : AWS::Inspector2::Ec2InstanceAggregationResponse)
        end

        include Readers
        override_variant_reader(as_ec2_instance_aggregation, AWS::Inspector2::Ec2InstanceAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::Ec2InstanceAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # finding types.
      class FindingTypeAggregation
        getter value : AWS::Inspector2::FindingTypeAggregationResponse

        def initialize(@value : AWS::Inspector2::FindingTypeAggregationResponse)
        end

        include Readers
        override_variant_reader(as_finding_type_aggregation, AWS::Inspector2::FindingTypeAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::FindingTypeAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # container image layers.
      class ImageLayerAggregation
        getter value : AWS::Inspector2::ImageLayerAggregationResponse

        def initialize(@value : AWS::Inspector2::ImageLayerAggregationResponse)
        end

        include Readers
        override_variant_reader(as_image_layer_aggregation, AWS::Inspector2::ImageLayerAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::ImageLayerAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # operating system package type.
      class PackageAggregation
        getter value : AWS::Inspector2::PackageAggregationResponse

        def initialize(@value : AWS::Inspector2::PackageAggregationResponse)
        end

        include Readers
        override_variant_reader(as_package_aggregation, AWS::Inspector2::PackageAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::PackageAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # Amazon ECR repositories.
      class RepositoryAggregation
        getter value : AWS::Inspector2::RepositoryAggregationResponse

        def initialize(@value : AWS::Inspector2::RepositoryAggregationResponse)
        end

        include Readers
        override_variant_reader(as_repository_aggregation, AWS::Inspector2::RepositoryAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::RepositoryAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # finding title.
      class TitleAggregation
        getter value : AWS::Inspector2::TitleAggregationResponse

        def initialize(@value : AWS::Inspector2::TitleAggregationResponse)
        end

        include Readers
        override_variant_reader(as_title_aggregation, AWS::Inspector2::TitleAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::TitleAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An aggregation of findings by Amazon Web Services Lambda layer.
      class LambdaLayerAggregation
        getter value : AWS::Inspector2::LambdaLayerAggregationResponse

        def initialize(@value : AWS::Inspector2::LambdaLayerAggregationResponse)
        end

        include Readers
        override_variant_reader(as_lambda_layer_aggregation, AWS::Inspector2::LambdaLayerAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::LambdaLayerAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An aggregation of findings by Amazon Web Services Lambda function.
      class LambdaFunctionAggregation
        getter value : AWS::Inspector2::LambdaFunctionAggregationResponse

        def initialize(@value : AWS::Inspector2::LambdaFunctionAggregationResponse)
        end

        include Readers
        override_variant_reader(as_lambda_function_aggregation, AWS::Inspector2::LambdaFunctionAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::LambdaFunctionAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # code repositories.
      class CodeRepositoryAggregation
        getter value : AWS::Inspector2::CodeRepositoryAggregationResponse

        def initialize(@value : AWS::Inspector2::CodeRepositoryAggregationResponse)
        end

        include Readers
        override_variant_reader(as_code_repository_aggregation, AWS::Inspector2::CodeRepositoryAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::CodeRepositoryAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # VM instances.
      class VmInstanceAggregation
        getter value : AWS::Inspector2::VmInstanceAggregationResponse

        def initialize(@value : AWS::Inspector2::VmInstanceAggregationResponse)
        end

        include Readers
        override_variant_reader(as_vm_instance_aggregation, AWS::Inspector2::VmInstanceAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::VmInstanceAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # container images.
      class ContainerImageAggregation
        getter value : AWS::Inspector2::ContainerImageAggregationResponse

        def initialize(@value : AWS::Inspector2::ContainerImageAggregationResponse)
        end

        include Readers
        override_variant_reader(as_container_image_aggregation, AWS::Inspector2::ContainerImageAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::ContainerImageAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An object that contains details about an aggregation response based on
      # serverless functions.
      class ServerlessFunctionAggregation
        getter value : AWS::Inspector2::ServerlessFunctionAggregationResponse

        def initialize(@value : AWS::Inspector2::ServerlessFunctionAggregationResponse)
        end

        include Readers
        override_variant_reader(as_serverless_function_aggregation, AWS::Inspector2::ServerlessFunctionAggregationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::ServerlessFunctionAggregationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccountAggregation | Variants::AmiAggregation | Variants::AwsEcrContainerAggregation | Variants::Ec2InstanceAggregation | Variants::FindingTypeAggregation | Variants::ImageLayerAggregation | Variants::PackageAggregation | Variants::RepositoryAggregation | Variants::TitleAggregation | Variants::LambdaLayerAggregation | Variants::LambdaFunctionAggregation | Variants::CodeRepositoryAggregation | Variants::VmInstanceAggregation | Variants::ContainerImageAggregation | Variants::ServerlessFunctionAggregation | Unknown

    define_variant_factories(
      {account_aggregation, AccountAggregation, AWS::Inspector2::AccountAggregationResponse},
      {ami_aggregation, AmiAggregation, AWS::Inspector2::AmiAggregationResponse},
      {aws_ecr_container_aggregation, AwsEcrContainerAggregation, AWS::Inspector2::AwsEcrContainerAggregationResponse},
      {ec2_instance_aggregation, Ec2InstanceAggregation, AWS::Inspector2::Ec2InstanceAggregationResponse},
      {finding_type_aggregation, FindingTypeAggregation, AWS::Inspector2::FindingTypeAggregationResponse},
      {image_layer_aggregation, ImageLayerAggregation, AWS::Inspector2::ImageLayerAggregationResponse},
      {package_aggregation, PackageAggregation, AWS::Inspector2::PackageAggregationResponse},
      {repository_aggregation, RepositoryAggregation, AWS::Inspector2::RepositoryAggregationResponse},
      {title_aggregation, TitleAggregation, AWS::Inspector2::TitleAggregationResponse},
      {lambda_layer_aggregation, LambdaLayerAggregation, AWS::Inspector2::LambdaLayerAggregationResponse},
      {lambda_function_aggregation, LambdaFunctionAggregation, AWS::Inspector2::LambdaFunctionAggregationResponse},
      {code_repository_aggregation, CodeRepositoryAggregation, AWS::Inspector2::CodeRepositoryAggregationResponse},
      {vm_instance_aggregation, VmInstanceAggregation, AWS::Inspector2::VmInstanceAggregationResponse},
      {container_image_aggregation, ContainerImageAggregation, AWS::Inspector2::ContainerImageAggregationResponse},
      {serverless_function_aggregation, ServerlessFunctionAggregation, AWS::Inspector2::ServerlessFunctionAggregationResponse},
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
                 when "accountAggregation"            then Variants::AccountAggregation.new(pull)
                 when "amiAggregation"                then Variants::AmiAggregation.new(pull)
                 when "awsEcrContainerAggregation"    then Variants::AwsEcrContainerAggregation.new(pull)
                 when "ec2InstanceAggregation"        then Variants::Ec2InstanceAggregation.new(pull)
                 when "findingTypeAggregation"        then Variants::FindingTypeAggregation.new(pull)
                 when "imageLayerAggregation"         then Variants::ImageLayerAggregation.new(pull)
                 when "packageAggregation"            then Variants::PackageAggregation.new(pull)
                 when "repositoryAggregation"         then Variants::RepositoryAggregation.new(pull)
                 when "titleAggregation"              then Variants::TitleAggregation.new(pull)
                 when "lambdaLayerAggregation"        then Variants::LambdaLayerAggregation.new(pull)
                 when "lambdaFunctionAggregation"     then Variants::LambdaFunctionAggregation.new(pull)
                 when "codeRepositoryAggregation"     then Variants::CodeRepositoryAggregation.new(pull)
                 when "vmInstanceAggregation"         then Variants::VmInstanceAggregation.new(pull)
                 when "containerImageAggregation"     then Variants::ContainerImageAggregation.new(pull)
                 when "serverlessFunctionAggregation" then Variants::ServerlessFunctionAggregation.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AggregationResponse",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AggregationResponse",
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
              in Variants::AccountAggregation            then "accountAggregation"
              in Variants::AmiAggregation                then "amiAggregation"
              in Variants::AwsEcrContainerAggregation    then "awsEcrContainerAggregation"
              in Variants::Ec2InstanceAggregation        then "ec2InstanceAggregation"
              in Variants::FindingTypeAggregation        then "findingTypeAggregation"
              in Variants::ImageLayerAggregation         then "imageLayerAggregation"
              in Variants::PackageAggregation            then "packageAggregation"
              in Variants::RepositoryAggregation         then "repositoryAggregation"
              in Variants::TitleAggregation              then "titleAggregation"
              in Variants::LambdaLayerAggregation        then "lambdaLayerAggregation"
              in Variants::LambdaFunctionAggregation     then "lambdaFunctionAggregation"
              in Variants::CodeRepositoryAggregation     then "codeRepositoryAggregation"
              in Variants::VmInstanceAggregation         then "vmInstanceAggregation"
              in Variants::ContainerImageAggregation     then "containerImageAggregation"
              in Variants::ServerlessFunctionAggregation then "serverlessFunctionAggregation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::AggregationResponse::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::AggregationResponse.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::AggregationResponse.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::AggregationResponse.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::AggregationResponse.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AggregationType, AggregationType,
    {FindingType, "FINDING_TYPE", ""},
    {Package, "PACKAGE", ""},
    {Title, "TITLE", ""},
    {Repository, "REPOSITORY", ""},
    {Ami, "AMI", ""},
    {AwsEc2Instance, "AWS_EC2_INSTANCE", ""},
    {AwsEcrContainer, "AWS_ECR_CONTAINER", ""},
    {ImageLayer, "IMAGE_LAYER", ""},
    {Account, "ACCOUNT", ""},
    {AwsLambdaFunction, "AWS_LAMBDA_FUNCTION", ""},
    {LambdaLayer, "LAMBDA_LAYER", ""},
    {CodeRepository, "CODE_REPOSITORY", ""},
    {VmInstance, "VM_INSTANCE", ""},
    {ContainerImage, "CONTAINER_IMAGE", ""},
    {ServerlessFunction, "SERVERLESS_FUNCTION", ""},
  )

  # The details that define an aggregation based on Amazon machine images
  # (AMIs).
  class AmiAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of AMIs to aggregate findings for.
    member amis : ::Array(AWS::Inspector2::StringFilter), "amis"

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::AmiSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::AmiSortBy

    # The scan sources to filter the aggregation results by.
    member scan_sources : ::Array((AWS::Inspector2::ScanSource | ::String)), "scanSources", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::ScanSource)

    define_shape_methods
  end

  # A response that contains the results of a finding aggregation by AMI.
  class AmiAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the AMI that findings were aggregated for.
    member ami : ::String, "ami", required: true

    # The Amazon Web Services account ID for the AMI.
    member account_id : ::String, "accountId"

    # The cloud service provider associated with this Amazon Machine Image
    # (AMI) aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::Provider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::Provider

    # The cloud infrastructure partition associated with this AMI
    # aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    # The cloud Region associated with this AMI aggregation. The value
    # format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud organization ID for the AMI aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The cloud account ID for the AMI aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # An object that contains the count of matched findings per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The IDs of Amazon EC2 instances using this AMI.
    member affected_instances : ::Int64, "affectedInstances"

    # The source of the scan that generated the findings for the Amazon
    # Machine Image (AMI).
    member scan_source : (AWS::Inspector2::ScanSource | ::String), "scanSource", converter: AWS::Inspector2::Converters::ScanSource

    define_shape_methods
  end

  # The configuration that controls how Amazon Machine Images (AMIs) are
  # scanned for an account.
  class AmiConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan mode configuration that determines which AMIs are scanned.
    member scan_mode_configuration : AWS::Inspector2::AmiScanModeConfiguration, "scanModeConfiguration", required: true

    # Restricts scanning to AMIs that were last launched within the
    # specified duration.
    member last_launched_within : (AWS::Inspector2::AmiScanDuration | ::String), "lastLaunchedWithin", converter: AWS::Inspector2::Converters::AmiScanDuration

    # Restricts scanning to AMIs that were created within the specified
    # duration.
    member created_within : (AWS::Inspector2::AmiScanDuration | ::String), "createdWithin", converter: AWS::Inspector2::Converters::AmiScanDuration

    define_shape_methods
  end

  # The current state of the Amazon Machine Image (AMI) scan configuration
  # for an account.
  class AmiConfigurationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Restricts scanning to AMIs that were last launched within the
    # specified duration.
    member last_launched_within : (AWS::Inspector2::AmiScanDuration | ::String), "lastLaunchedWithin", converter: AWS::Inspector2::Converters::AmiScanDuration

    # Restricts scanning to AMIs that were created within the specified
    # duration.
    member created_within : (AWS::Inspector2::AmiScanDuration | ::String), "createdWithin", converter: AWS::Inspector2::Converters::AmiScanDuration

    # The scan mode configuration that determines which AMIs are scanned.
    member scan_mode_configuration : AWS::Inspector2::AmiScanModeConfiguration, "scanModeConfiguration"

    # The status of the AMI scan configuration.
    member status : (AWS::Inspector2::AmiConfigurationStatus | ::String), "status", converter: AWS::Inspector2::Converters::AmiConfigurationStatus

    # The date and time when the AMI scan configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AmiConfigurationStatus, AmiConfigurationStatus,
    {Success, "SUCCESS", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AmiScanDuration, AmiScanDuration,
    {Days180, "DAYS_180", ""},
    {Days90, "DAYS_90", ""},
    {Days60, "DAYS_60", ""},
    {Days30, "DAYS_30", ""},
    {Days14, "DAYS_14", ""},
    {Days7, "DAYS_7", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AmiScanMode, AmiScanMode,
    {ScanAll, "SCAN_ALL", ""},
    {TargetScanning, "TARGET_SCANNING", ""},
  )

  # The scan mode configuration that determines which Amazon Machine Images
  # (AMIs) are scanned.
  class AmiScanModeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan mode that determines whether all AMIs are scanned or only
    # those matching the specified tags.
    member scan_mode : (AWS::Inspector2::AmiScanMode | ::String), "scanMode", converter: AWS::Inspector2::Converters::AmiScanMode, required: true

    # The tag filters used to select which AMIs are scanned when using
    # targeted scanning.
    member tags : ::Array(AWS::Inspector2::AmiTagFilter), "tags"

    # Whether to exclude AMIs that are copies of other AMIs from scanning.
    member exclude_copied_amis : ::Bool, "excludeCopiedAmis"

    # Whether to exclude AMIs created by Amazon Data Lifecycle Manager (DLM)
    # backups from scanning.
    member exclude_backup_dlm_amis : ::Bool, "excludeBackupDlmAmis"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AmiSortBy, AmiSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
    {AffectedInstances, "AFFECTED_INSTANCES", ""},
  )

  # A filter that matches Amazon Machine Images (AMIs) by tag key and,
  # optionally, tag value.
  class AmiTagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key to match against an AMI's tags.
    member key : ::String, "key", required: true

    # The tag value to match against an AMI's tags. If omitted, the filter
    # matches on the tag key alone.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Architecture, Architecture,
    {X8664, "X86_64", ""},
    {Arm64, "ARM64", ""},
  )

  # Contains details about a request to associate a code repository with a
  # scan configuration.
  class AssociateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # **Required.**
    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource, required: true

    define_shape_methods
  end

  class AssociateMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the member account to be
    # associated.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  class AssociateMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the successfully associated
    # member account.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AssociationResultStatusCode, AssociationResultStatusCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {ScanConfigurationNotFound, "SCAN_CONFIGURATION_NOT_FOUND", ""},
    {InvalidInput, "INVALID_INPUT", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
  )

  # The Amazon Web Services Threat Intel Group (ATIG) details for a specific
  # vulnerability.
  class AtigData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time this vulnerability was first observed.
    member first_seen : ::Time, "firstSeen", converter: AWS::JSON::EpochSecondsConverter

    # The date and time this vulnerability was last observed.
    member last_seen : ::Time, "lastSeen", converter: AWS::JSON::EpochSecondsConverter

    # The commercial sectors this vulnerability targets.
    member targets : ::Array(::String), "targets"

    # The [MITRE ATT&CK](https://attack.mitre.org/) tactics, techniques, and
    # procedures (TTPs) associated with vulnerability.
    member ttps : ::Array(::String), "ttps"

    define_shape_methods
  end

  # Represents which scan types are automatically enabled for new members of
  # your Amazon Inspector organization.
  class AutoEnable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents whether Amazon EC2 scans are automatically enabled for new
    # members of your Amazon Inspector organization.
    member ec2 : ::Bool, "ec2", required: true

    # **Required.**
    # Represents whether Amazon ECR scans are automatically enabled for new
    # members of your Amazon Inspector organization.
    member ecr : ::Bool, "ecr", required: true

    # Represents whether Amazon Web Services Lambda standard scans are
    # automatically enabled for new members of your Amazon Inspector
    # organization.
    member lambda : ::Bool, "lambda"

    # Represents whether Lambda code scans are automatically enabled for new
    # members of your Amazon Inspector organization.
    member lambda_code : ::Bool, "lambdaCode"

    # Represents whether code repository scans are automatically enabled for
    # new members of your Amazon Inspector organization.
    member code_repository : ::Bool, "codeRepository"

    # Represents whether Amazon Machine Image (AMI) scans are automatically
    # enabled for new members of your Amazon Inspector organization.
    member ami : ::Bool, "ami"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AwsConfigConnectorArnComparison, AwsConfigConnectorArnComparison,
    {Equals, "EQUALS", ""},
  )

  # A filter that matches connectors by the ARN of the associated Amazon Web
  # Services Config connector.
  class AwsConfigConnectorArnFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison operator for the Amazon Web Services Config connector
    # ARN filter.
    member comparison : (AWS::Inspector2::AwsConfigConnectorArnComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::AwsConfigConnectorArnComparison, required: true

    # **Required.**
    # The Amazon Web Services Config connector ARN value to filter by.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Details of the Amazon EC2 instance involved in a finding.
  class AwsEc2InstanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the Amazon EC2 instance.
    member type_ : ::String, "type"

    # The image ID of the Amazon EC2 instance.
    member image_id : ::String, "imageId"

    # The IPv4 addresses of the Amazon EC2 instance.
    member ip_v4_addresses : ::Array(::String), "ipV4Addresses"

    # The IPv6 addresses of the Amazon EC2 instance.
    member ip_v6_addresses : ::Array(::String), "ipV6Addresses"

    # The name of the key pair used to launch the Amazon EC2 instance.
    member key_name : ::String, "keyName"

    # The IAM instance profile ARN of the Amazon EC2 instance.
    member iam_instance_profile_arn : ::String, "iamInstanceProfileArn"

    # The VPC ID of the Amazon EC2 instance.
    member vpc_id : ::String, "vpcId"

    # The subnet ID of the Amazon EC2 instance.
    member subnet_id : ::String, "subnetId"

    # The date and time the Amazon EC2 instance was launched at.
    member launched_at : ::Time, "launchedAt", converter: AWS::JSON::EpochSecondsConverter

    # The platform of the Amazon EC2 instance.
    member platform : ::String, "platform"

    define_shape_methods
  end

  # An aggregation of information about Amazon ECR containers.
  class AwsEcrContainerAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The container resource IDs.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The image SHA values.
    member image_shas : ::Array(AWS::Inspector2::StringFilter), "imageShas"

    # The container repositories.
    member repositories : ::Array(AWS::Inspector2::StringFilter), "repositories"

    # The architecture of the containers.
    member architectures : ::Array(AWS::Inspector2::StringFilter), "architectures"

    # The image tags.
    member image_tags : ::Array(AWS::Inspector2::StringFilter), "imageTags"

    # The sort order (ascending or descending).
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort by.
    member sort_by : (AWS::Inspector2::AwsEcrContainerSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::AwsEcrContainerSortBy

    # The last time an Amazon ECR image was used in an Amazon ECS task or
    # Amazon EKS pod.
    member last_in_use_at : ::Array(AWS::Inspector2::DateFilter), "lastInUseAt"

    # The number of Amazon ECS tasks or Amazon EKS pods where the Amazon ECR
    # container image is in use.
    member in_use_count : ::Array(AWS::Inspector2::NumberFilter), "inUseCount"

    define_shape_methods
  end

  # An aggregation of information about Amazon ECR containers.
  class AwsEcrContainerAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ID of the container.
    member resource_id : ::String, "resourceId", required: true

    # The SHA value of the container image.
    member image_sha : ::String, "imageSha"

    # The container repository.
    member repository : ::String, "repository"

    # The architecture of the container.
    member architecture : ::String, "architecture"

    # The container image stags.
    member image_tags : ::Array(::String), "imageTags"

    # The Amazon Web Services account ID of the account that owns the
    # container.
    member account_id : ::String, "accountId"

    # The number of finding by severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The last time an Amazon ECR image was used in an Amazon ECS task or
    # Amazon EKS pod.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of Amazon ECS tasks or Amazon EKS pods where the Amazon ECR
    # container image is in use.
    member in_use_count : ::Int64, "inUseCount"

    define_shape_methods
  end

  # The image details of the Amazon ECR container image.
  class AwsEcrContainerImageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository the Amazon ECR container image resides in.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The image hash of the Amazon ECR container image.
    member image_hash : ::String, "imageHash", required: true

    # **Required.**
    # The registry for the Amazon ECR container image.
    member registry : ::String, "registry", required: true

    # The image tags attached to the Amazon ECR container image.
    member image_tags : ::Array(::String), "imageTags"

    # The date and time the Amazon ECR container image was pushed.
    member pushed_at : ::Time, "pushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The image author of the Amazon ECR container image.
    member author : ::String, "author"

    # The architecture of the Amazon ECR container image.
    member architecture : ::String, "architecture"

    # The platform of the Amazon ECR container image.
    member platform : ::String, "platform"

    # The last time an Amazon ECR image was used in an Amazon ECS task or
    # Amazon EKS pod.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of Amazon ECS tasks or Amazon EKS pods where the Amazon ECR
    # container image is in use.
    member in_use_count : ::Int64, "inUseCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::AwsEcrContainerSortBy, AwsEcrContainerSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # Metadata about tasks where an image was in use.
  class AwsEcsMetadataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details group information for a task in a cluster.
    member details_group : ::String, "detailsGroup", required: true

    # **Required.**
    # The task definition ARN.
    member task_definition_arn : ::String, "taskDefinitionArn", required: true

    define_shape_methods
  end

  # The metadata for an Amazon EKS pod where an Amazon ECR image is in use.
  class AwsEksMetadataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The namespace for an Amazon EKS cluster.
    member namespace : ::String, "namespace"

    # The list of workloads.
    member workload_info_list : ::Array(AWS::Inspector2::AwsEksWorkloadInfo), "workloadInfoList"

    define_shape_methods
  end

  # Information about the workload.
  class AwsEksWorkloadInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workload.
    member name : ::String, "name", required: true

    # **Required.**
    # The workload type.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  # A summary of information about the Amazon Web Services Lambda function.
  class AwsLambdaFunctionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon Web Services Lambda function.
    member function_name : ::String, "functionName", required: true

    # **Required.**
    # The runtime environment for the Amazon Web Services Lambda function.
    member runtime : (AWS::Inspector2::Runtime | ::String), "runtime", converter: AWS::Inspector2::Converters::Runtime, required: true

    # **Required.**
    # The SHA256 hash of the Amazon Web Services Lambda function's
    # deployment package.
    member code_sha256 : ::String, "codeSha256", required: true

    # **Required.**
    # The version of the Amazon Web Services Lambda function.
    member version : ::String, "version", required: true

    # **Required.**
    # The Amazon Web Services Lambda function's execution role.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The Amazon Web Services Lambda function's
    # [layers](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # A Lambda function can have up to five layers.
    member layers : ::Array(::String), "layers"

    # The Amazon Web Services Lambda function's networking configuration.
    member vpc_config : AWS::Inspector2::LambdaVpcConfig, "vpcConfig"

    # The type of deployment package. Set to `Image` for container image and
    # set `Zip` for .zip file archive.
    member package_type : (AWS::Inspector2::PackageType | ::String), "packageType", converter: AWS::Inspector2::Converters::PackageType

    # The instruction set architecture that the Amazon Web Services Lambda
    # function supports. Architecture is a string array with one of the
    # valid values. The default architecture value is `x86_64`.
    member architectures : ::Array((AWS::Inspector2::Architecture | ::String)), "architectures", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::Architecture)

    # The date and time that a user last updated the configuration, in [ISO
    # 8601 format](https://www.iso.org/iso-8601-date-and-time-format.html)
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The Azure-specific configuration details for creating a connector,
  # including the Amazon Web Services Config connector association, scan
  # scope, and regions to scan.
  class AzureProviderDetailCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Web Services Config connector to associate with
    # this connector.
    member aws_config_connector_arn : ::String, "awsConfigConnectorArn", required: true

    # **Required.**
    # The scope configuration that defines which Azure resources to scan.
    member scope_configuration : AWS::Inspector2::AzureScopeConfigurationInput, "scopeConfiguration", required: true

    # **Required.**
    # The Azure regions to scan.
    member azure_regions : ::Array(::String), "azureRegions", required: true

    # Specifies whether to automatically install the VM scanner on connected
    # Azure resources. Defaults to `true`.
    member auto_install_vm_scanner : ::Bool, "autoInstallVMScanner", default: true

    define_shape_methods
  end

  # The Azure-specific configuration details for updating a connector,
  # including the scan scope and regions to scan.
  class AzureProviderDetailUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated Azure regions to scan.
    member azure_regions : ::Array(::String), "azureRegions"

    # The updated scope configuration that defines which Azure resources to
    # scan.
    member scope_configuration : AWS::Inspector2::AzureScopeConfigurationInput, "scopeConfiguration"

    # Specifies whether to automatically install the VM scanner on connected
    # Azure resources.
    member auto_install_vm_scanner : ::Bool, "autoInstallVMScanner"

    define_shape_methods
  end

  # The scope of Azure resources that Amazon Inspector scans, defined
  # separately for VM, container image, and serverless scanning. Returned as
  # part of a connector's configuration.
  class AzureScopeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scope configuration for VM scanning.
    member vm_scanning : AWS::Inspector2::ScopeConfiguration, "vmScanning"

    # The scope configuration for container image scanning.
    member container_image_scanning : AWS::Inspector2::ScopeConfiguration, "containerImageScanning"

    # The scope configuration for serverless scanning.
    member serverless_scanning : AWS::Inspector2::ScopeConfiguration, "serverlessScanning"

    define_shape_methods
  end

  # The scope of Azure resources to scan, defined separately for VM,
  # container image, and serverless scanning. Provide this when you create
  # or update an Azure connector.
  class AzureScopeConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scope configuration input for VM scanning.
    member vm_scanning : AWS::Inspector2::ScopeConfigurationInput, "vmScanning"

    # The scope configuration input for container image scanning.
    member container_image_scanning : AWS::Inspector2::ScopeConfigurationInput, "containerImageScanning"

    # The scope configuration input for serverless scanning.
    member serverless_scanning : AWS::Inspector2::ScopeConfigurationInput, "serverlessScanning"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more tags submitted as part of the request is not valid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  class BatchAssociateCodeSecurityScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of code repositories to associate with the specified scan
    # configuration.
    member associate_configuration_requests : ::Array(AWS::Inspector2::AssociateConfigurationRequest), "associateConfigurationRequests", required: true

    define_shape_methods
  end

  class BatchAssociateCodeSecurityScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of any code repositories that failed to be associated with the
    # scan configuration.
    member failed_associations : ::Array(AWS::Inspector2::FailedAssociationResult), "failedAssociations"

    # Details of code repositories that were successfully associated with
    # the scan configuration.
    member successful_associations : ::Array(AWS::Inspector2::SuccessfulAssociationResult), "successfulAssociations"

    define_shape_methods
  end

  class BatchDisassociateCodeSecurityScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of code repositories to disassociate from the specified scan
    # configuration.
    member disassociate_configuration_requests : ::Array(AWS::Inspector2::DisassociateConfigurationRequest), "disassociateConfigurationRequests", required: true

    define_shape_methods
  end

  class BatchDisassociateCodeSecurityScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of any code repositories that failed to be disassociated from
    # the scan configuration.
    member failed_associations : ::Array(AWS::Inspector2::FailedAssociationResult), "failedAssociations"

    # Details of code repositories that were successfully disassociated from
    # the scan configuration.
    member successful_associations : ::Array(AWS::Inspector2::SuccessfulAssociationResult), "successfulAssociations"

    define_shape_methods
  end

  class BatchGetAccountStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The 12-digit Amazon Web Services account IDs of the accounts to
    # retrieve Amazon Inspector status for.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class BatchGetAccountStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects that provide details on the status of Amazon
    # Inspector for each of the requested accounts.
    member accounts : ::Array(AWS::Inspector2::AccountState), "accounts", required: true

    # An array of objects detailing any accounts that failed to enable
    # Amazon Inspector and why.
    member failed_accounts : ::Array(AWS::Inspector2::FailedAccount), "failedAccounts"

    define_shape_methods
  end

  class BatchGetCodeSnippetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of finding ARNs for the findings you want to retrieve code
    # snippets from.
    member finding_arns : ::Array(::String), "findingArns", required: true

    define_shape_methods
  end

  class BatchGetCodeSnippetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retrieved code snippets associated with the provided finding ARNs.
    member code_snippet_results : ::Array(AWS::Inspector2::CodeSnippetResult), "codeSnippetResults"

    # Any errors Amazon Inspector encountered while trying to retrieve the
    # requested code snippets.
    member errors : ::Array(AWS::Inspector2::CodeSnippetError), "errors"

    define_shape_methods
  end

  class BatchGetFindingDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of finding ARNs.
    member finding_arns : ::Array(::String), "findingArns", required: true

    define_shape_methods
  end

  class BatchGetFindingDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A finding's vulnerability details.
    member finding_details : ::Array(AWS::Inspector2::FindingDetail), "findingDetails"

    # Error information for findings that details could not be returned for.
    member errors : ::Array(AWS::Inspector2::FindingDetailsError), "errors"

    define_shape_methods
  end

  class BatchGetFreeTrialInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account IDs to get free trial status for.
    member account_ids : ::Array(::String), "accountIds", required: true

    define_shape_methods
  end

  class BatchGetFreeTrialInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects that provide Amazon Inspector free trial details
    # for each of the requested accounts.
    member accounts : ::Array(AWS::Inspector2::FreeTrialAccountInfo), "accounts", required: true

    # **Required.**
    # An array of objects detailing any accounts that free trial data could
    # not be returned for.
    member failed_accounts : ::Array(AWS::Inspector2::FreeTrialInfoError), "failedAccounts", required: true

    define_shape_methods
  end

  class BatchGetMemberEc2DeepInspectionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifiers for the Amazon Web Services accounts to
    # retrieve Amazon Inspector deep inspection activation status for.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class BatchGetMemberEc2DeepInspectionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that provide details on the activation status of
    # Amazon Inspector deep inspection for each of the requested accounts.
    member account_ids : ::Array(AWS::Inspector2::MemberAccountEc2DeepInspectionStatusState), "accountIds"

    # An array of objects that provide details on any accounts that failed
    # to activate Amazon Inspector deep inspection and why.
    member failed_account_ids : ::Array(AWS::Inspector2::FailedMemberAccountEc2DeepInspectionStatusState), "failedAccountIds"

    define_shape_methods
  end

  class BatchUpdateMemberEc2DeepInspectionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifiers for the Amazon Web Services accounts to change
    # Amazon Inspector deep inspection status for.
    member account_ids : ::Array(AWS::Inspector2::MemberAccountEc2DeepInspectionStatus), "accountIds", required: true

    define_shape_methods
  end

  class BatchUpdateMemberEc2DeepInspectionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that provide details for each of the accounts that
    # Amazon Inspector deep inspection status was successfully changed for.
    member account_ids : ::Array(AWS::Inspector2::MemberAccountEc2DeepInspectionStatusState), "accountIds"

    # An array of objects that provide details for each of the accounts that
    # Amazon Inspector deep inspection status could not be successfully
    # changed for.
    member failed_account_ids : ::Array(AWS::Inspector2::FailedMemberAccountEc2DeepInspectionStatusState), "failedAccountIds"

    define_shape_methods
  end

  class CancelFindingsReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the report to be canceled.
    member report_id : ::String, "reportId", required: true

    define_shape_methods
  end

  class CancelFindingsReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the canceled report.
    member report_id : ::String, "reportId", required: true

    define_shape_methods
  end

  class CancelSbomExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The report ID of the SBOM export to cancel.
    member report_id : ::String, "reportId", required: true

    define_shape_methods
  end

  class CancelSbomExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The report ID of the canceled SBOM export.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  # A CIS check.
  class CisCheckAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scan ARN for the CIS check scan ARN.
    member scan_arn : ::String, "scanArn", required: true

    # The check ID for the CIS check.
    member check_id : ::String, "checkId"

    # The CIS check title.
    member title : ::String, "title"

    # The description for the CIS check.
    member check_description : ::String, "checkDescription"

    # The CIS check level.
    member level : (AWS::Inspector2::CisSecurityLevel | ::String), "level", converter: AWS::Inspector2::Converters::CisSecurityLevel

    # The account ID for the CIS check.
    member account_id : ::String, "accountId"

    # The CIS check status counts.
    member status_counts : AWS::Inspector2::StatusCounts, "statusCounts"

    # The CIS check platform.
    member platform : ::String, "platform"

    define_shape_methods
  end

  # The CIS date filter.
  class CisDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIS date filter's earliest scan start time.
    member earliest_scan_start_time : ::Time, "earliestScanStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The CIS date filter's latest scan start time.
    member latest_scan_start_time : ::Time, "latestScanStartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisFindingStatus, CisFindingStatus,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisFindingStatusComparison, CisFindingStatusComparison,
    {Equals, "EQUALS", ""},
  )

  # The CIS finding status filter.
  class CisFindingStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison value of the CIS finding status filter.
    member comparison : (AWS::Inspector2::CisFindingStatusComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisFindingStatusComparison, required: true

    # **Required.**
    # The value of the CIS finding status filter.
    member value : (AWS::Inspector2::CisFindingStatus | ::String), "value", converter: AWS::Inspector2::Converters::CisFindingStatus, required: true

    define_shape_methods
  end

  # The CIS number filter.
  class CisNumberFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIS number filter's upper inclusive.
    member upper_inclusive : ::Int32, "upperInclusive"

    # The CIS number filter's lower inclusive.
    member lower_inclusive : ::Int32, "lowerInclusive"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisReportFormat, CisReportFormat,
    {Pdf, "PDF", ""},
    {Csv, "CSV", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisReportStatus, CisReportStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisResultStatus, CisResultStatus,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisResultStatusComparison, CisResultStatusComparison,
    {Equals, "EQUALS", ""},
  )

  # The CIS result status filter.
  class CisResultStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison value of the CIS result status filter.
    member comparison : (AWS::Inspector2::CisResultStatusComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisResultStatusComparison, required: true

    # **Required.**
    # The value of the CIS result status filter.
    member value : (AWS::Inspector2::CisResultStatus | ::String), "value", converter: AWS::Inspector2::Converters::CisResultStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisRuleStatus, CisRuleStatus,
    {Failed, "FAILED", ""},
    {Passed, "PASSED", ""},
    {NotEvaluated, "NOT_EVALUATED", ""},
    {Informational, "INFORMATIONAL", ""},
    {Unknown, "UNKNOWN", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
    {Error, "ERROR", ""},
  )

  # The CIS scan.
  class CisScan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CIS scan's ARN.
    member scan_arn : ::String, "scanArn", required: true

    # **Required.**
    # The CIS scan's configuration ARN.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # The CIS scan's status.
    member status : (AWS::Inspector2::CisScanStatus | ::String), "status", converter: AWS::Inspector2::Converters::CisScanStatus

    # The the name of the scan configuration that's associated with this
    # scan.
    member scan_name : ::String, "scanName"

    # The CIS scan's date.
    member scan_date : ::Time, "scanDate", converter: AWS::JSON::EpochSecondsConverter

    # The CIS scan's failed checks.
    member failed_checks : ::Int32, "failedChecks"

    # The CIS scan's total checks.
    member total_checks : ::Int32, "totalChecks"

    # The CIS scan's targets.
    member targets : AWS::Inspector2::CisTargets, "targets"

    # The account or organization that schedules the CIS scan.
    member scheduled_by : ::String, "scheduledBy"

    # The security level for the CIS scan. Security level refers to the
    # Benchmark levels that CIS assigns to a profile.
    member security_level : (AWS::Inspector2::CisSecurityLevel | ::String), "securityLevel", converter: AWS::Inspector2::Converters::CisSecurityLevel

    define_shape_methods
  end

  # The CIS scan configuration.
  class CisScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CIS scan configuration's scan configuration ARN.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # The CIS scan configuration's owner ID.
    member owner_id : ::String, "ownerId"

    # The name of the CIS scan configuration.
    member scan_name : ::String, "scanName"

    # The CIS scan configuration's security level.
    member security_level : (AWS::Inspector2::CisSecurityLevel | ::String), "securityLevel", converter: AWS::Inspector2::Converters::CisSecurityLevel

    # The CIS scan configuration's schedule.
    member schedule : AWS::Inspector2::Schedule::Type, "schedule", converter: AWS::Inspector2::Schedule

    # The CIS scan configuration's targets.
    member targets : AWS::Inspector2::CisTargets, "targets"

    # The CIS scan configuration's tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisScanConfigurationsSortBy, CisScanConfigurationsSortBy,
    {ScanName, "SCAN_NAME", ""},
    {ScanConfigurationArn, "SCAN_CONFIGURATION_ARN", ""},
  )

  # The CIS scan result details.
  class CisScanResultDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CIS scan result details' scan ARN.
    member scan_arn : ::String, "scanArn", required: true

    # The CIS scan result details' account ID.
    member account_id : ::String, "accountId"

    # The CIS scan result details' target resource ID.
    member target_resource_id : ::String, "targetResourceId"

    # The CIS scan result details' platform.
    member platform : ::String, "platform"

    # The CIS scan result details' status.
    member status : (AWS::Inspector2::CisFindingStatus | ::String), "status", converter: AWS::Inspector2::Converters::CisFindingStatus

    # The CIS scan result details' status reason.
    member status_reason : ::String, "statusReason"

    # The CIS scan result details' check ID.
    member check_id : ::String, "checkId"

    # The CIS scan result details' title.
    member title : ::String, "title"

    # The account ID that's associated with the CIS scan result details.
    member check_description : ::String, "checkDescription"

    # The CIS scan result details' remediation.
    member remediation : ::String, "remediation"

    # The CIS scan result details' level.
    member level : (AWS::Inspector2::CisSecurityLevel | ::String), "level", converter: AWS::Inspector2::Converters::CisSecurityLevel

    # The CIS scan result details' finding ARN.
    member finding_arn : ::String, "findingArn"

    define_shape_methods
  end

  # The CIS scan result details filter criteria.
  class CisScanResultDetailsFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria's finding status filters.
    member finding_status_filters : ::Array(AWS::Inspector2::CisFindingStatusFilter), "findingStatusFilters"

    # The criteria's check ID filters.
    member check_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "checkIdFilters"

    # The criteria's title filters.
    member title_filters : ::Array(AWS::Inspector2::CisStringFilter), "titleFilters"

    # The criteria's security level filters. . Security level refers to the
    # Benchmark levels that CIS assigns to a profile.
    member security_level_filters : ::Array(AWS::Inspector2::CisSecurityLevelFilter), "securityLevelFilters"

    # The criteria's finding ARN filters.
    member finding_arn_filters : ::Array(AWS::Inspector2::CisStringFilter), "findingArnFilters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisScanResultDetailsSortBy, CisScanResultDetailsSortBy,
    {CheckId, "CHECK_ID", ""},
    {Status, "STATUS", ""},
  )

  # The scan results aggregated by checks filter criteria.
  class CisScanResultsAggregatedByChecksFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria's account ID filters.
    member account_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "accountIdFilters"

    # The criteria's check ID filters.
    member check_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "checkIdFilters"

    # The criteria's title filters.
    member title_filters : ::Array(AWS::Inspector2::CisStringFilter), "titleFilters"

    # The criteria's platform filters.
    member platform_filters : ::Array(AWS::Inspector2::CisStringFilter), "platformFilters"

    # The criteria's failed resources filters.
    member failed_resources_filters : ::Array(AWS::Inspector2::CisNumberFilter), "failedResourcesFilters"

    # The criteria's security level filters.
    member security_level_filters : ::Array(AWS::Inspector2::CisSecurityLevelFilter), "securityLevelFilters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisScanResultsAggregatedByChecksSortBy, CisScanResultsAggregatedByChecksSortBy,
    {CheckId, "CHECK_ID", ""},
    {Title, "TITLE", ""},
    {Platform, "PLATFORM", ""},
    {FailedCounts, "FAILED_COUNTS", ""},
    {SecurityLevel, "SECURITY_LEVEL", ""},
  )

  # The scan results aggregated by target resource filter criteria.
  class CisScanResultsAggregatedByTargetResourceFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria's account ID filters.
    member account_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "accountIdFilters"

    # The criteria's status filter.
    member status_filters : ::Array(AWS::Inspector2::CisResultStatusFilter), "statusFilters"

    # The criteria's check ID filters.
    member check_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "checkIdFilters"

    # The criteria's target resource ID filters.
    member target_resource_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "targetResourceIdFilters"

    # The criteria's target resource tag filters.
    member target_resource_tag_filters : ::Array(AWS::Inspector2::TagFilter), "targetResourceTagFilters"

    # The criteria's platform filters.
    member platform_filters : ::Array(AWS::Inspector2::CisStringFilter), "platformFilters"

    # The criteria's target status filters.
    member target_status_filters : ::Array(AWS::Inspector2::CisTargetStatusFilter), "targetStatusFilters"

    # The criteria's target status reason filters.
    member target_status_reason_filters : ::Array(AWS::Inspector2::CisTargetStatusReasonFilter), "targetStatusReasonFilters"

    # The criteria's failed checks filters.
    member failed_checks_filters : ::Array(AWS::Inspector2::CisNumberFilter), "failedChecksFilters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisScanResultsAggregatedByTargetResourceSortBy, CisScanResultsAggregatedByTargetResourceSortBy,
    {ResourceId, "RESOURCE_ID", ""},
    {FailedCounts, "FAILED_COUNTS", ""},
    {AccountId, "ACCOUNT_ID", ""},
    {Platform, "PLATFORM", ""},
    {TargetStatus, "TARGET_STATUS", ""},
    {TargetStatusReason, "TARGET_STATUS_REASON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisScanStatus, CisScanStatus,
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisScanStatusComparison, CisScanStatusComparison,
    {Equals, "EQUALS", ""},
  )

  # The CIS scan status filter.
  class CisScanStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter comparison value.
    member comparison : (AWS::Inspector2::CisScanStatusComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisScanStatusComparison, required: true

    # **Required.**
    # The filter value.
    member value : (AWS::Inspector2::CisScanStatus | ::String), "value", converter: AWS::Inspector2::Converters::CisScanStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisSecurityLevel, CisSecurityLevel,
    {Level1, "LEVEL_1", ""},
    {Level2, "LEVEL_2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisSecurityLevelComparison, CisSecurityLevelComparison,
    {Equals, "EQUALS", ""},
  )

  # The CIS security level filter. Security level refers to the Benchmark
  # levels that CIS assigns to a profile.
  class CisSecurityLevelFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CIS security filter comparison value.
    member comparison : (AWS::Inspector2::CisSecurityLevelComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisSecurityLevelComparison, required: true

    # **Required.**
    # The CIS security filter value.
    member value : (AWS::Inspector2::CisSecurityLevel | ::String), "value", converter: AWS::Inspector2::Converters::CisSecurityLevel, required: true

    define_shape_methods
  end

  # The CIS session message.
  class CisSessionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rule ID for the CIS session message.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The status of the CIS session message.
    member status : (AWS::Inspector2::CisRuleStatus | ::String), "status", converter: AWS::Inspector2::Converters::CisRuleStatus, required: true

    # **Required.**
    # The CIS rule details for the CIS session message.
    member cis_rule_details : ::Bytes, "cisRuleDetails", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisSortOrder, CisSortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisStringComparison, CisStringComparison,
    {Equals, "EQUALS", ""},
    {Prefix, "PREFIX", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # The CIS string filter.
  class CisStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison value of the CIS string filter.
    member comparison : (AWS::Inspector2::CisStringComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisStringComparison, required: true

    # **Required.**
    # The value of the CIS string filter.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The CIS target resource aggregation.
  class CisTargetResourceAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scan ARN for the CIS target resource.
    member scan_arn : ::String, "scanArn", required: true

    # The ID of the target resource.
    member target_resource_id : ::String, "targetResourceId"

    # The account ID for the CIS target resource.
    member account_id : ::String, "accountId"

    # The tag for the target resource.
    member target_resource_tags : ::Hash(::String, ::Array(::String)), "targetResourceTags"

    # The target resource status counts.
    member status_counts : AWS::Inspector2::StatusCounts, "statusCounts"

    # The platform for the CIS target resource.
    member platform : ::String, "platform"

    # The status of the target resource.
    member target_status : (AWS::Inspector2::CisTargetStatus | ::String), "targetStatus", converter: AWS::Inspector2::Converters::CisTargetStatus

    # The reason for the target resource.
    member target_status_reason : (AWS::Inspector2::CisTargetStatusReason | ::String), "targetStatusReason", converter: AWS::Inspector2::Converters::CisTargetStatusReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisTargetStatus, CisTargetStatus,
    {TimedOut, "TIMED_OUT", ""},
    {Cancelled, "CANCELLED", ""},
    {Completed, "COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisTargetStatusComparison, CisTargetStatusComparison,
    {Equals, "EQUALS", ""},
  )

  # The CIS target status filter.
  class CisTargetStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison value of the CIS target status filter.
    member comparison : (AWS::Inspector2::CisTargetStatusComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisTargetStatusComparison, required: true

    # **Required.**
    # The value of the CIS target status filter.
    member value : (AWS::Inspector2::CisTargetStatus | ::String), "value", converter: AWS::Inspector2::Converters::CisTargetStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CisTargetStatusReason, CisTargetStatusReason,
    {ScanInProgress, "SCAN_IN_PROGRESS", ""},
    {UnsupportedOs, "UNSUPPORTED_OS", ""},
    {SsmUnmanaged, "SSM_UNMANAGED", ""},
  )

  # The CIS target status reason filter.
  class CisTargetStatusReasonFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison value of the CIS target status reason filter.
    member comparison : (AWS::Inspector2::CisTargetStatusComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CisTargetStatusComparison, required: true

    # **Required.**
    # The value of the CIS target status reason filter.
    member value : (AWS::Inspector2::CisTargetStatusReason | ::String), "value", converter: AWS::Inspector2::Converters::CisTargetStatusReason, required: true

    define_shape_methods
  end

  # The CIS targets.
  class CisTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CIS target account ids.
    member account_ids : ::Array(::String), "accountIds"

    # The CIS target resource tags.
    member target_resource_tags : ::Hash(::String, ::Array(::String)), "targetResourceTags"

    define_shape_methods
  end

  # The Cybersecurity and Infrastructure Security Agency (CISA) details for
  # a specific vulnerability.
  class CisaData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time CISA added this vulnerability to their catalogue.
    member date_added : ::Time, "dateAdded", converter: AWS::JSON::EpochSecondsConverter

    # The date and time CISA expects a fix to have been provided
    # vulnerability.
    member date_due : ::Time, "dateDue", converter: AWS::JSON::EpochSecondsConverter

    # The remediation action recommended by CISA for this vulnerability.
    member action : ::String, "action"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CloudProvider, CloudProvider,
    {Aws, "AWS", ""},
    {Azure, "AZURE", ""},
    {Gcp, "GCP", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  # Details about the task or pod in the cluster.
  class ClusterDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The last timestamp when Amazon Inspector recorded the image in use in
    # the task or pod in the cluster.
    member last_in_use : ::Time, "lastInUse", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member cluster_metadata : AWS::Inspector2::ClusterMetadata::Type, "clusterMetadata", converter: AWS::Inspector2::ClusterMetadata, required: true

    # The number of tasks or pods where an image was running on the cluster.
    member running_unit_count : ::Int64, "runningUnitCount"

    # The number of tasks or pods where an image was stopped on the cluster
    # in the last 24 hours.
    member stopped_unit_count : ::Int64, "stoppedUnitCount"

    define_shape_methods
  end

  # The filter criteria to be used.
  class ClusterForImageFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource Id to be used in the filter criteria.
    member resource_id : ::String, "resourceId", required: true

    define_shape_methods
  end

  # Information about the cluster.
  class ClusterInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cluster ARN.
    member cluster_arn : ::String, "clusterArn", required: true

    # Details about the cluster.
    member cluster_details : ::Array(AWS::Inspector2::ClusterDetails), "clusterDetails"

    define_shape_methods
  end

  # The metadata for a cluster.
  module ClusterMetadata
    module Readers
      define_variant_readers(
        {as_aws_ecs_metadata_details, Variants::AwsEcsMetadataDetails, AWS::Inspector2::AwsEcsMetadataDetails},
        {as_aws_eks_metadata_details, Variants::AwsEksMetadataDetails, AWS::Inspector2::AwsEksMetadataDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details for an Amazon ECS cluster in the cluster metadata.
      class AwsEcsMetadataDetails
        getter value : AWS::Inspector2::AwsEcsMetadataDetails

        def initialize(@value : AWS::Inspector2::AwsEcsMetadataDetails)
        end

        include Readers
        override_variant_reader(as_aws_ecs_metadata_details, AWS::Inspector2::AwsEcsMetadataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AwsEcsMetadataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details for an Amazon EKS cluster in the cluster metadata.
      class AwsEksMetadataDetails
        getter value : AWS::Inspector2::AwsEksMetadataDetails

        def initialize(@value : AWS::Inspector2::AwsEksMetadataDetails)
        end

        include Readers
        override_variant_reader(as_aws_eks_metadata_details, AWS::Inspector2::AwsEksMetadataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AwsEksMetadataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AwsEcsMetadataDetails | Variants::AwsEksMetadataDetails | Unknown

    define_variant_factories(
      {aws_ecs_metadata_details, AwsEcsMetadataDetails, AWS::Inspector2::AwsEcsMetadataDetails},
      {aws_eks_metadata_details, AwsEksMetadataDetails, AWS::Inspector2::AwsEksMetadataDetails},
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
                 when "awsEcsMetadataDetails" then Variants::AwsEcsMetadataDetails.new(pull)
                 when "awsEksMetadataDetails" then Variants::AwsEksMetadataDetails.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ClusterMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ClusterMetadata",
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
              in Variants::AwsEcsMetadataDetails then "awsEcsMetadataDetails"
              in Variants::AwsEksMetadataDetails then "awsEksMetadataDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::ClusterMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::ClusterMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::ClusterMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::ClusterMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::ClusterMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information on where a code vulnerability is located in your
  # Lambda function.
  class CodeFilePath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the file the code vulnerability was found in.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # The file path to the code that a vulnerability was found in.
    member file_path : ::String, "filePath", required: true

    # **Required.**
    # The line number of the first line of code that a vulnerability was
    # found in.
    member start_line : ::Int32, "startLine", required: true

    # **Required.**
    # The line number of the last line of code that a vulnerability was
    # found in.
    member end_line : ::Int32, "endLine", required: true

    define_shape_methods
  end

  # Contains information on the lines of code associated with a code
  # snippet.
  class CodeLine
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content of a line of code
    member content : ::String, "content", required: true

    # **Required.**
    # The line number that a section of code is located at.
    member line_number : ::Int32, "lineNumber", required: true

    define_shape_methods
  end

  # The details that define an aggregation based on code repositories.
  class CodeRepositoryAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The project names to include in the aggregation results.
    member project_names : ::Array(AWS::Inspector2::StringFilter), "projectNames"

    # The repository provider types to include in the aggregation results.
    member provider_types : ::Array(AWS::Inspector2::StringFilter), "providerTypes"

    # The order to sort results by (ascending or descending) in the code
    # repository aggregation.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by in the code repository aggregation.
    member sort_by : (AWS::Inspector2::CodeRepositorySortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::CodeRepositorySortBy

    # The resource IDs to include in the aggregation results.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    define_shape_methods
  end

  # A response that contains the results of a finding aggregation by code
  # repository.
  class CodeRepositoryAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the projects associated with the code repository.
    member project_names : ::String, "projectNames", required: true

    # The type of repository provider for the code repository.
    member provider_type : ::String, "providerType"

    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The number of active findings that have an exploit available for the
    # code repository.
    member exploit_available_active_findings_count : ::Int64, "exploitAvailableActiveFindingsCount"

    # The number of active findings that have a fix available for the code
    # repository.
    member fix_available_active_findings_count : ::Int64, "fixAvailableActiveFindingsCount"

    # The Amazon Web Services account ID associated with the code
    # repository.
    member account_id : ::String, "accountId"

    # The resource ID of the code repository.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # Contains details about a code repository associated with a finding.
  class CodeRepositoryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the project in the code repository.
    member project_name : ::String, "projectName"

    # The Amazon Resource Name (ARN) of the code security integration
    # associated with the repository.
    member integration_arn : ::String, "integrationArn"

    # The type of repository provider (such as GitHub, GitLab, etc.).
    member provider_type : (AWS::Inspector2::CodeRepositoryProviderType | ::String), "providerType", converter: AWS::Inspector2::Converters::CodeRepositoryProviderType

    define_shape_methods
  end

  # Contains metadata information about a code repository that is being
  # scanned by Amazon Inspector.
  class CodeRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project in the code repository.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The type of repository provider (such as GitHub, GitLab, etc.).
    member provider_type : ::String, "providerType", required: true

    # **Required.**
    # The visibility setting of the repository (public or private).
    member provider_type_visibility : ::String, "providerTypeVisibility", required: true

    # The Amazon Resource Name (ARN) of the code security integration
    # associated with the repository.
    member integration_arn : ::String, "integrationArn"

    # The ID of the last commit that was scanned in the repository.
    member last_scanned_commit_id : ::String, "lastScannedCommitId"

    # The scan configuration settings applied to the code repository.
    member scan_configuration : AWS::Inspector2::ProjectCodeSecurityScanConfiguration, "scanConfiguration"

    # Information about on-demand scans performed on the repository.
    member on_demand_scan : AWS::Inspector2::CodeRepositoryOnDemandScan, "onDemandScan"

    define_shape_methods
  end

  # Contains information about on-demand scans performed on a code
  # repository.
  class CodeRepositoryOnDemandScan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the last commit that was scanned during an on-demand scan.
    member last_scanned_commit_id : ::String, "lastScannedCommitId"

    # The timestamp when the last on-demand scan was performed.
    member last_scan_at : ::Time, "lastScanAt", converter: AWS::JSON::EpochSecondsConverter

    member scan_status : AWS::Inspector2::ScanStatus, "scanStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CodeRepositoryProviderType, CodeRepositoryProviderType,
    {Github, "GITHUB", ""},
    {GitlabSelfManaged, "GITLAB_SELF_MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CodeRepositorySortBy, CodeRepositorySortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CodeScanStatus, CodeScanStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # A summary of information about a code security integration.
  class CodeSecurityIntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the code security integration.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The name of the code security integration.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of repository provider for the integration.
    member type_ : (AWS::Inspector2::IntegrationType | ::String), "type", converter: AWS::Inspector2::Converters::IntegrationType, required: true

    # **Required.**
    # The current status of the code security integration.
    member status : (AWS::Inspector2::IntegrationStatus | ::String), "status", converter: AWS::Inspector2::Converters::IntegrationStatus, required: true

    # **Required.**
    # The reason for the current status of the code security integration.
    member status_reason : ::String, "statusReason", required: true

    # **Required.**
    # The timestamp when the code security integration was created.
    member created_on : ::Time, "createdOn", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the code security integration was last updated.
    member last_update_on : ::Time, "lastUpdateOn", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The VPC configuration that Amazon Inspector uses to connect to a source
  # code repository provider that is hosted in a private network.
  class CodeSecurityIntegrationVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the VPC that Amazon Inspector connects through to reach the
    # repository provider.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The ID of the VPC endpoint used for the connection.
    member vpc_endpoint_id : ::String, "vpcEndpointId", required: true

    # The Amazon Resource Name (ARN) of the AWS CodeConnections host used
    # for the connection.
    member code_connections_host_arn : ::String, "codeConnectionsHostArn"

    # The IDs of the subnets used for the connection.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The IDs of the security groups used for the connection.
    member security_groups : ::Array(::String), "securityGroups"

    # The TLS certificate used to establish a trusted connection to the
    # repository provider.
    member tls_certificate : ::String, "tlsCertificate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vpc_id="
      @vpc_id.inspect(io)
      io << ", vpc_endpoint_id="
      @vpc_endpoint_id.inspect(io)
      io << ", code_connections_host_arn="
      @code_connections_host_arn.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_groups="
      @security_groups.inspect(io)
      io << ", tls_certificate="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies a specific resource in a code repository that will be scanned.
  module CodeSecurityResource
    module Readers
      define_variant_readers(
        {as_project_id, Variants::ProjectId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The unique identifier of the project in the code repository.
      class ProjectId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_project_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProjectId | Unknown

    define_variant_factories(
      {project_id, ProjectId, ::String},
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
                 when "projectId" then Variants::ProjectId.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CodeSecurityResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CodeSecurityResource",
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
              in Variants::ProjectId then "projectId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::CodeSecurityResource::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::CodeSecurityResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::CodeSecurityResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::CodeSecurityResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::CodeSecurityResource.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the configuration settings for code security scans.
  class CodeSecurityScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The categories of security rules to be applied during the scan.
    member rule_set_categories : ::Array((AWS::Inspector2::RuleSetCategory | ::String)), "ruleSetCategories", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::RuleSetCategory), required: true

    # Configuration settings for periodic scans that run on a scheduled
    # basis.
    member periodic_scan_configuration : AWS::Inspector2::PeriodicScanConfiguration, "periodicScanConfiguration"

    # Configuration settings for continuous integration scans that run
    # automatically when code changes are made.
    member continuous_integration_scan_configuration : AWS::Inspector2::ContinuousIntegrationScanConfiguration, "continuousIntegrationScanConfiguration"

    define_shape_methods
  end

  # A summary of an association between a code repository and a scan
  # configuration.
  class CodeSecurityScanConfigurationAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource

    define_shape_methods
  end

  # A summary of information about a code security scan configuration.
  class CodeSecurityScanConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # **Required.**
    # The name of the scan configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services account ID that owns the scan configuration.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # The categories of security rules applied during the scan.
    member rule_set_categories : ::Array((AWS::Inspector2::RuleSetCategory | ::String)), "ruleSetCategories", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::RuleSetCategory), required: true

    # The frequency at which periodic scans are performed.
    member periodic_scan_frequency : (AWS::Inspector2::PeriodicScanFrequency | ::String), "periodicScanFrequency", converter: AWS::Inspector2::Converters::PeriodicScanFrequency

    # The schedule expression for periodic scans, in cron format.
    member frequency_expression : ::String, "frequencyExpression"

    # The repository events that trigger continuous integration scans.
    member continuous_integration_scan_supported_events : ::Array((AWS::Inspector2::ContinuousIntegrationScanEvent | ::String)), "continuousIntegrationScanSupportedEvents", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::ContinuousIntegrationScanEvent)

    # The scope settings that define which repositories will be scanned. If
    # the `ScopeSetting` parameter is `ALL` the scan configuration applies
    # to all existing and future projects imported into Amazon Inspector.
    member scope_settings : AWS::Inspector2::ScopeSettings, "scopeSettings"

    define_shape_methods
  end

  # Contains information about any errors encountered while trying to
  # retrieve a code snippet.
  class CodeSnippetError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the finding that a code snippet couldn't be retrieved for.
    member finding_arn : ::String, "findingArn", required: true

    # **Required.**
    # The error code for the error that prevented a code snippet from being
    # retrieved.
    member error_code : (AWS::Inspector2::CodeSnippetErrorCode | ::String), "errorCode", converter: AWS::Inspector2::Converters::CodeSnippetErrorCode, required: true

    # **Required.**
    # The error message received when Amazon Inspector failed to retrieve a
    # code snippet.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CodeSnippetErrorCode, CodeSnippetErrorCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {CodeSnippetNotFound, "CODE_SNIPPET_NOT_FOUND", ""},
    {InvalidInput, "INVALID_INPUT", ""},
  )

  # Contains information on a code snippet retrieved by Amazon Inspector
  # from a code vulnerability finding.
  class CodeSnippetResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a finding that the code snippet is associated with.
    member finding_arn : ::String, "findingArn"

    # The line number of the first line of a code snippet.
    member start_line : ::Int32, "startLine"

    # The line number of the last line of a code snippet.
    member end_line : ::Int32, "endLine"

    # Contains information on the retrieved code snippet.
    member code_snippet : ::Array(AWS::Inspector2::CodeLine), "codeSnippet"

    # Details of a suggested code fix.
    member suggested_fixes : ::Array(AWS::Inspector2::SuggestedFix), "suggestedFixes"

    define_shape_methods
  end

  # Contains information on the code vulnerability identified in your Lambda
  # function.
  class CodeVulnerabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information on where the code vulnerability is located in
    # your code.
    member file_path : AWS::Inspector2::CodeFilePath, "filePath", required: true

    # **Required.**
    # The ID for the Amazon CodeGuru detector associated with the finding.
    # For more information on detectors see [Amazon CodeGuru Detector
    # Library](https://docs.aws.amazon.com/codeguru/detector-library).
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The name of the detector used to identify the code vulnerability. For
    # more information on detectors see [CodeGuru Detector
    # Library](https://docs.aws.amazon.com/codeguru/detector-library).
    member detector_name : ::String, "detectorName", required: true

    # **Required.**
    # The Common Weakness Enumeration (CWE) item associated with the
    # detected vulnerability.
    member cwes : ::Array(::String), "cwes", required: true

    # The detector tag associated with the vulnerability. Detector tags
    # group related vulnerabilities by common themes or tactics. For a list
    # of available tags by programming language, see [Java
    # tags](https://docs.aws.amazon.com/codeguru/detector-library/java/tags/),
    # or [Python
    # tags](https://docs.aws.amazon.com/codeguru/detector-library/python/tags/).
    member detector_tags : ::Array(::String), "detectorTags"

    # A URL containing supporting documentation about the code vulnerability
    # detected.
    member reference_urls : ::Array(::String), "referenceUrls"

    # The identifier for a rule that was used to detect the code
    # vulnerability.
    member rule_id : ::String, "ruleId"

    # The Amazon Resource Name (ARN) of the Lambda layer that the code
    # vulnerability was detected in.
    member source_lambda_layer_arn : ::String, "sourceLambdaLayerArn"

    define_shape_methods
  end

  # A compute platform.
  class ComputePlatform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The compute platform vendor.
    member vendor : ::String, "vendor"

    # The compute platform product.
    member product : ::String, "product"

    # The compute platform version.
    member version : ::String, "version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ConfigurationLevel, ConfigurationLevel,
    {Organization, "ORGANIZATION", ""},
    {Account, "ACCOUNT", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the conflicting resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the conflicting resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # A conflict occurred. This exception occurs when the same resource is
  # being modified by concurrent requests.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Describes a connector that links an external cloud provider to Amazon
  # Inspector for vulnerability scanning.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "connectorArn", required: true

    # **Required.**
    # The cloud provider for the connector.
    member provider : (AWS::Inspector2::ConnectorCloudProvider | ::String), "provider", converter: AWS::Inspector2::Converters::ConnectorCloudProvider, required: true

    # **Required.**
    # The date and time when the connector was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the connector was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the connector.
    member name : ::String, "name"

    # A description of the connector.
    member description : ::String, "description"

    # The enablement status of the connector, which indicates whether the
    # connector is active and scanning resources.
    member enablement_status : (AWS::Inspector2::EnablementStatus | ::String), "enablementStatus", converter: AWS::Inspector2::Converters::EnablementStatus

    # Additional information about the current enablement status of the
    # connector.
    member enablement_status_reason : ::String, "enablementStatusReason"

    # The health of the connector, which indicates whether Amazon Inspector
    # can reach and scan the connected resources.
    member health : AWS::Inspector2::ConnectorHealth, "health"

    # The Azure regions configured for the connector.
    member azure_regions : ::Array(::String), "azureRegions"

    # The ARN of the Amazon Web Services Config connector associated with
    # this connector.
    member aws_config_connector_arn : ::String, "awsConfigConnectorArn"

    # The Azure scope configuration for the connector.
    member scope_configuration : AWS::Inspector2::AzureScopeConfiguration, "scopeConfiguration"

    # The tags associated with the connector.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether the VM scanner is automatically installed on
    # connected resources.
    member auto_install_vm_scanner : ::Bool, "autoInstallVMScanner"

    # The Google Cloud Platform (GCP) locations configured for the
    # connector.
    member gcp_regions : ::Array(::String), "gcpRegions"

    # The Google Cloud Platform (GCP) scope configuration for the connector.
    member gcp_scope_configuration : AWS::Inspector2::GcpScopeConfiguration, "gcpScopeConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ConnectorArnComparison, ConnectorArnComparison,
    {Equals, "EQUALS", ""},
  )

  # A filter that matches connectors by connector ARN.
  class ConnectorArnFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison operator for the connector ARN filter.
    member comparison : (AWS::Inspector2::ConnectorArnComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::ConnectorArnComparison, required: true

    # **Required.**
    # The connector ARN value to filter by.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ConnectorCloudProvider, ConnectorCloudProvider,
    {Azure, "AZURE", ""},
    {Gcp, "GCP", ""},
  )

  # The container image scanning settings for a connector, including how
  # long pushed and pulled images continue to be rescanned for
  # vulnerabilities.
  class ConnectorContainerImageScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time after a container image is pushed to a repository
    # during which Amazon Inspector continues to rescan the image for
    # vulnerabilities. Valid values are `LIFETIME`, `DAYS_3`, `DAYS_7`,
    # `DAYS_14`, `DAYS_30`, `DAYS_60`, `DAYS_90`, and `DAYS_180`.
    member push_duration : (AWS::Inspector2::ContainerImageRescanDuration | ::String), "pushDuration", converter: AWS::Inspector2::Converters::ContainerImageRescanDuration

    # The amount of time after a container image is last pulled from a
    # repository during which Amazon Inspector continues to rescan the image
    # for vulnerabilities. Valid values are `DAYS_3`, `DAYS_7`, `DAYS_14`,
    # `DAYS_30`, `DAYS_60`, `DAYS_90`, and `DAYS_180`.
    member pull_duration : (AWS::Inspector2::ContainerImagePullDateRescanDuration | ::String), "pullDuration", converter: AWS::Inspector2::Converters::ContainerImagePullDateRescanDuration

    define_shape_methods
  end

  # Contains the filter criteria for narrowing the results returned by a
  # `ListConnectors` request. You can filter by connector ARN, Amazon Web
  # Services account ID, Amazon Web Services Config connector ARN, connector
  # type, or cloud provider.
  class ConnectorFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by connector ARNs.
    member connector_arns : ::Array(AWS::Inspector2::ConnectorArnFilter), "connectorArns"

    # Filter by Amazon Web Services account IDs.
    member accounts : ::Array(AWS::Inspector2::StringFilter), "accounts"

    # Filter by Amazon Web Services Config connector ARNs.
    member aws_config_connector_arns : ::Array(AWS::Inspector2::AwsConfigConnectorArnFilter), "awsConfigConnectorArns"

    # Filter by connector type.
    member connector_type : ::Array(AWS::Inspector2::ConnectorTypeFilter), "connectorType"

    # Filter by cloud provider.
    member provider : ::Array(AWS::Inspector2::ProviderFilter), "provider"

    define_shape_methods
  end

  # The health and connectivity status of a connector, including the last
  # time the status was checked and any diagnostic message. Returned as part
  # of the `Connector` structure.
  class ConnectorHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The health status of the connector.
    member connector_status : (AWS::Inspector2::ConnectorHealthStatus | ::String), "connectorStatus", converter: AWS::Inspector2::Converters::ConnectorHealthStatus, required: true

    # **Required.**
    # The date and time when the connector health was last checked.
    member last_checked_at : ::Time, "lastCheckedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A message providing additional details about the connector health
    # status.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ConnectorHealthStatus, ConnectorHealthStatus,
    {Connected, "CONNECTED", ""},
    {Degraded, "DEGRADED", ""},
    {FailedToConnect, "FAILED_TO_CONNECT", ""},
    {PendingAuthorization, "PENDING_AUTHORIZATION", ""},
    {PendingConfiguration, "PENDING_CONFIGURATION", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The scan settings that Amazon Inspector applies to resources discovered
  # through a connector.
  class ConnectorScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The container image scanning configuration, including push and pull
    # duration settings.
    member container_image_scanning : AWS::Inspector2::ConnectorContainerImageScanConfiguration, "containerImageScanning"

    define_shape_methods
  end

  # Represents a scan configuration and the connectors it applies to.
  # Returned in the results of a `ListConnectorScanConfigurations` request.
  class ConnectorScanConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Amazon Web Services Config connector.
    member aws_config_connector_arn : ::String, "awsConfigConnectorArn", required: true

    # **Required.**
    # The list of connector ARNs associated with this Amazon Web Services
    # Config connector.
    member connector_arns : ::Array(::String), "connectorArns", required: true

    # **Required.**
    # The scan configuration settings.
    member scan_configuration : AWS::Inspector2::ConnectorScanConfiguration, "scanConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ConnectorType, ConnectorType,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {ServiceLinked, "SERVICE_LINKED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ConnectorTypeComparison, ConnectorTypeComparison,
    {Equals, "EQUALS", ""},
  )

  # A filter that matches connectors by connector type.
  class ConnectorTypeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison operator for the connector type filter.
    member comparison : (AWS::Inspector2::ConnectorTypeComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::ConnectorTypeComparison, required: true

    # **Required.**
    # The connector type value to filter by.
    member value : (AWS::Inspector2::ConnectorType | ::String), "value", converter: AWS::Inspector2::Converters::ConnectorType, required: true

    define_shape_methods
  end

  # An aggregation of information about container images.
  class ContainerImageAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The resource IDs to aggregate findings for.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The image digests to aggregate findings for.
    member image_digests : ::Array(AWS::Inspector2::StringFilter), "imageDigests"

    # The image repositories to aggregate findings for.
    member repositories : ::Array(AWS::Inspector2::StringFilter), "repositories"

    # The image registries to aggregate findings for.
    member registries : ::Array(AWS::Inspector2::StringFilter), "registries"

    # The image architectures to aggregate findings for.
    member architectures : ::Array(AWS::Inspector2::StringFilter), "architectures"

    # The image tags to aggregate findings for.
    member image_tags : ::Array(AWS::Inspector2::StringFilter), "imageTags"

    # The cloud providers to aggregate findings for. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_providers : ::Array(AWS::Inspector2::StringFilter), "cloudProviders"

    # The cloud partitions to aggregate findings for. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partitions : ::Array(AWS::Inspector2::StringFilter), "cloudPartitions"

    # The cloud regions to aggregate findings for. The value format depends
    # on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_regions : ::Array(AWS::Inspector2::StringFilter), "cloudRegions"

    # The cloud organization IDs to aggregate findings for.
    member cloud_org_ids : ::Array(AWS::Inspector2::StringFilter), "cloudOrgIds"

    # The cloud account IDs to aggregate findings for.
    member cloud_account_ids : ::Array(AWS::Inspector2::StringFilter), "cloudAccountIds"

    # The last in-use timestamps to aggregate findings for.
    member last_in_use_at : ::Array(AWS::Inspector2::DateFilter), "lastInUseAt"

    # The in-use counts to aggregate findings for.
    member in_use_count : ::Array(AWS::Inspector2::NumberFilter), "inUseCount"

    # The order to sort results by. Valid values are `ASC` and `DESC`.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by. Specify a field name from the
    # aggregation response, such as `CRITICAL`, `HIGH`, or `ALL`.
    member sort_by : (AWS::Inspector2::ContainerImageSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::ContainerImageSortBy

    define_shape_methods
  end

  # A response that contains the results of a container image aggregation.
  class ContainerImageAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ID for the container image.
    member resource_id : ::String, "resourceId", required: true

    # The cloud service provider associated with this container image
    # aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::Provider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::Provider

    # The cloud account ID for the container image aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # The cloud infrastructure partition associated with this container
    # image aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    # The cloud Region associated with this container image aggregation. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud organization ID for the container image aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The image digest for the container image.
    member image_digest : ::String, "imageDigest"

    # The repository for the container image.
    member repository : ::String, "repository"

    # The registry for the container image.
    member registry : ::String, "registry"

    # The architecture of the container image.
    member architecture : ::String, "architecture"

    # The image tags attached to the container image.
    member image_tags : ::Array(::String), "imageTags"

    # The account ID associated with the container image.
    member account_id : ::String, "accountId"

    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The last time the container image was in use.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of times the container image is in use.
    member in_use_count : ::Int64, "inUseCount"

    # The number of active findings with an exploit available for the
    # container image.
    member exploit_available_active_findings_count : ::Int64, "exploitAvailableActiveFindingsCount"

    # The number of active findings with a fix available for the container
    # image.
    member fix_available_active_findings_count : ::Int64, "fixAvailableActiveFindingsCount"

    define_shape_methods
  end

  # Contains metadata about a container image associated with a covered
  # resource.
  class ContainerImageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags attached to the container image.
    member image_tags : ::Array(::String), "imageTags"

    # The date and time the container image was pulled.
    member image_pulled_at : ::Time, "imagePulledAt", converter: AWS::JSON::EpochSecondsConverter

    # The last time the container image was in use.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of times the container image is in use.
    member in_use_count : ::Int64, "inUseCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ContainerImagePullDateRescanDuration, ContainerImagePullDateRescanDuration,
    {Days3, "DAYS_3", ""},
    {Days7, "DAYS_7", ""},
    {Days14, "DAYS_14", ""},
    {Days30, "DAYS_30", ""},
    {Days60, "DAYS_60", ""},
    {Days90, "DAYS_90", ""},
    {Days180, "DAYS_180", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ContainerImageRescanDuration, ContainerImageRescanDuration,
    {Lifetime, "LIFETIME", ""},
    {Days3, "DAYS_3", ""},
    {Days7, "DAYS_7", ""},
    {Days30, "DAYS_30", ""},
    {Days180, "DAYS_180", ""},
    {Days14, "DAYS_14", ""},
    {Days60, "DAYS_60", ""},
    {Days90, "DAYS_90", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ContainerImageSortBy, ContainerImageSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # Contains metadata about a container registry associated with a covered
  # resource.
  class ContainerRegistryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container registry.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains metadata about a container repository associated with a covered
  # resource.
  class ContainerRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container repository.
    member name : ::String, "name"

    # The scan frequency for the container repository.
    member scan_frequency : ::String, "scanFrequency"

    define_shape_methods
  end

  # Configuration settings for continuous integration scans that run
  # automatically when code changes are made.
  class ContinuousIntegrationScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The repository events that trigger continuous integration scans, such
    # as pull requests or commits.
    member supported_events : ::Array((AWS::Inspector2::ContinuousIntegrationScanEvent | ::String)), "supportedEvents", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::ContinuousIntegrationScanEvent), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ContinuousIntegrationScanEvent, ContinuousIntegrationScanEvent,
    {PullRequest, "PULL_REQUEST", ""},
    {Push, "PUSH", ""},
  )

  # a structure that contains information on the count of resources within a
  # group.
  class Counts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resources.
    member count : ::Int64, "count", default: 0_i64

    # The key associated with this group
    member group_key : (AWS::Inspector2::GroupKey | ::String), "groupKey", converter: AWS::Inspector2::Converters::GroupKey

    define_shape_methods
  end

  # Contains details of a coverage date filter.
  class CoverageDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A timestamp representing the start of the time period to filter
    # results by.
    member start_inclusive : ::Time, "startInclusive", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp representing the end of the time period to filter results
    # by.
    member end_inclusive : ::Time, "endInclusive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A structure that identifies filter criteria for `GetCoverageStatistics`.
  class CoverageFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scan status code to filter on. Valid values are:
    # `ValidationException`, `InternalServerException`,
    # `ResourceNotFoundException`, `BadRequestException`, and
    # `ThrottlingException`.
    member scan_status_code : ::Array(AWS::Inspector2::CoverageStringFilter), "scanStatusCode"

    # The scan status reason to filter on.
    member scan_status_reason : ::Array(AWS::Inspector2::CoverageStringFilter), "scanStatusReason"

    # An array of Amazon Web Services account IDs to return coverage
    # statistics for.
    member account_id : ::Array(AWS::Inspector2::CoverageStringFilter), "accountId"

    # An array of Amazon Web Services resource IDs to return coverage
    # statistics for.
    member resource_id : ::Array(AWS::Inspector2::CoverageStringFilter), "resourceId"

    # An array of resource types to return coverage statistics for. Valid
    # values:
    #
    # - Amazon Web Services – `AWS_EC2_INSTANCE`, `AWS_LAMBDA_FUNCTION`,
    #   `AWS_ECR_CONTAINER_IMAGE`, `AWS_ECR_REPOSITORY`, `MACHINE_IMAGE`,
    #   `CODE_REPOSITORY`, or `AWS_ACCOUNT`.
    # - Microsoft Azure – `Microsoft.Compute/virtualMachines`,
    #   `Microsoft.ContainerRegistry/registries`,
    #   `Microsoft.ContainerRegistry/registry/containerRepository`,
    #   `Microsoft.ContainerRegistry/registry/containerImage`, or
    #   `Microsoft.Web/sites`.
    # - Google Cloud Platform (GCP) – `compute.googleapis.com/Instance`,
    #   `cloudfunctions.googleapis.com/Function`,
    #   `artifactregistry.googleapis.com/Repository`, or
    #   `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : ::Array(AWS::Inspector2::CoverageStringFilter), "resourceType"

    # An array of Amazon Inspector scan types to return coverage statistics
    # for.
    member scan_type : ::Array(AWS::Inspector2::CoverageStringFilter), "scanType"

    # The Amazon ECR repository name to filter on.
    member ecr_repository_name : ::Array(AWS::Inspector2::CoverageStringFilter), "ecrRepositoryName"

    # The Amazon ECR image tags to filter on.
    member ecr_image_tags : ::Array(AWS::Inspector2::CoverageStringFilter), "ecrImageTags"

    # The Amazon EC2 instance tags to filter on.
    member ec2_instance_tags : ::Array(AWS::Inspector2::CoverageMapFilter), "ec2InstanceTags"

    # Returns coverage statistics for Amazon Web Services Lambda functions
    # filtered by function names.
    member lambda_function_name : ::Array(AWS::Inspector2::CoverageStringFilter), "lambdaFunctionName"

    # Returns coverage statistics for Amazon Web Services Lambda functions
    # filtered by tag.
    member lambda_function_tags : ::Array(AWS::Inspector2::CoverageMapFilter), "lambdaFunctionTags"

    # Returns coverage statistics for Amazon Web Services Lambda functions
    # filtered by runtime.
    member lambda_function_runtime : ::Array(AWS::Inspector2::CoverageStringFilter), "lambdaFunctionRuntime"

    # The machine image tags to filter coverage results by.
    member machine_image_tags : ::Array(AWS::Inspector2::CoverageMapFilter), "machineImageTags"

    # Filters Amazon Web Services resources based on whether Amazon
    # Inspector has checked them for vulnerabilities within the specified
    # time range.
    member last_scanned_at : ::Array(AWS::Inspector2::CoverageDateFilter), "lastScannedAt"

    # The filter to search for Amazon EC2 instance coverage by scan mode.
    # Valid values are `EC2_SSM_AGENT_BASED`, `EC2_AGENTLESS`, and
    # `EC2_INSPECTOR_AGENT_BASED`.
    member scan_mode : ::Array(AWS::Inspector2::CoverageStringFilter), "scanMode"

    # The date an image was last pulled at.
    member image_pulled_at : ::Array(AWS::Inspector2::CoverageDateFilter), "imagePulledAt"

    # The Amazon ECR image that was last in use.
    member ecr_image_last_in_use_at : ::Array(AWS::Inspector2::CoverageDateFilter), "ecrImageLastInUseAt"

    # The number of Amazon ECR images in use.
    member ecr_image_in_use_count : ::Array(AWS::Inspector2::CoverageNumberFilter), "ecrImageInUseCount"

    # Filter criteria for code repositories based on project name.
    member code_repository_project_name : ::Array(AWS::Inspector2::CoverageStringFilter), "codeRepositoryProjectName"

    # Filter criteria for code repositories based on provider type (such as
    # GitHub, GitLab, etc.).
    member code_repository_provider_type : ::Array(AWS::Inspector2::CoverageStringFilter), "codeRepositoryProviderType"

    # Filter criteria for code repositories based on visibility setting
    # (public or private).
    member code_repository_provider_type_visibility : ::Array(AWS::Inspector2::CoverageStringFilter), "codeRepositoryProviderTypeVisibility"

    # Filter criteria for code repositories based on the ID of the last
    # scanned commit.
    member last_scanned_commit_id : ::Array(AWS::Inspector2::CoverageStringFilter), "lastScannedCommitId"

    # The cloud provider to filter coverage results by. Valid values:
    #
    # - `AWS` – Amazon Web Services resources.
    # - `AZURE` – Microsoft Azure resources.
    # - `GCP` – Google Cloud Platform (GCP) resources.
    member cloud_provider : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudProvider"

    # The cloud provider account ID to filter coverage results by. The value
    # format depends on the cloud provider:
    #
    # - An Amazon Web Services account ID.
    # - An Azure subscription ID.
    # - A Google Cloud Platform (GCP) project ID, such as `my-project`.
    member cloud_provider_account_id : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudProviderAccountId"

    # The cloud provider region to filter coverage results by. The value
    # format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_provider_region : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudProviderRegion"

    # The cloud VM instance tags to filter coverage results by.
    member cloud_vm_instance_tags : ::Array(AWS::Inspector2::CoverageMapFilter), "cloudVmInstanceTags"

    # The cloud container image tags to filter coverage results by.
    member cloud_container_image_tags : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudContainerImageTags"

    # The cloud container repository name to filter coverage results by.
    member cloud_container_repository_name : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudContainerRepositoryName"

    # The cloud container registry name to filter coverage results by.
    member cloud_container_registry_name : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudContainerRegistryName"

    # The cloud serverless function name to filter coverage results by.
    member cloud_serverless_function_name : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudServerlessFunctionName"

    # The cloud serverless function runtime to filter coverage results by.
    member cloud_serverless_function_runtime : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudServerlessFunctionRuntime"

    # The cloud serverless function tags to filter coverage results by.
    member cloud_serverless_function_tags : ::Array(AWS::Inspector2::CoverageMapFilter), "cloudServerlessFunctionTags"

    # The cloud provider organization ID to filter coverage results by. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services Organizations organization ID.
    # - An Azure tenant ID.
    # - A numeric Google Cloud Platform (GCP) organization ID.
    member cloud_provider_org_id : ::Array(AWS::Inspector2::CoverageStringFilter), "cloudProviderOrgId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CoverageMapComparison, CoverageMapComparison,
    {Equals, "EQUALS", ""},
  )

  # Contains details of a coverage map filter.
  class CoverageMapFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to compare coverage on.
    member comparison : (AWS::Inspector2::CoverageMapComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CoverageMapComparison, required: true

    # **Required.**
    # The tag key associated with the coverage map filter.
    member key : ::String, "key", required: true

    # The tag value associated with the coverage map filter.
    member value : ::String, "value"

    define_shape_methods
  end

  # The coverage number to be used in the filter.
  class CoverageNumberFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The upper inclusive for the coverage number.>
    member upper_inclusive : ::Int64, "upperInclusive"

    # The lower inclusive for the coverage number.
    member lower_inclusive : ::Int64, "lowerInclusive"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CoverageResourceType, CoverageResourceType,
    {AwsEc2Instance, "AWS_EC2_INSTANCE", ""},
    {AwsEcrContainerImage, "AWS_ECR_CONTAINER_IMAGE", ""},
    {AwsEcrRepository, "AWS_ECR_REPOSITORY", ""},
    {AwsLambdaFunction, "AWS_LAMBDA_FUNCTION", ""},
    {CodeRepository, "CODE_REPOSITORY", ""},
    {MicrosoftComputeVirtualMachines, "Microsoft.Compute/virtualMachines", ""},
    {MicrosoftContainerRegistryRegistryContainerImage, "Microsoft.ContainerRegistry/registry/containerImage", ""},
    {MicrosoftContainerRegistryRegistryContainerRepository, "Microsoft.ContainerRegistry/registry/containerRepository", ""},
    {MicrosoftWebSites, "Microsoft.Web/sites", ""},
    {MicrosoftContainerRegistryRegistries, "Microsoft.ContainerRegistry/registries", ""},
    {MachineImage, "MACHINE_IMAGE", ""},
    {CloudfunctionsGoogleapisComFunction, "cloudfunctions.googleapis.com/Function", ""},
    {ComputeGoogleapisComInstance, "compute.googleapis.com/Instance", ""},
    {ArtifactregistryGoogleapisComRepository, "artifactregistry.googleapis.com/Repository", ""},
    {ArtifactregistryGoogleapisComDockerImage, "artifactregistry.googleapis.com/DockerImage", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::CoverageStringComparison, CoverageStringComparison,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # Contains details of a coverage string filter.
  class CoverageStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to compare strings on.
    member comparison : (AWS::Inspector2::CoverageStringComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::CoverageStringComparison, required: true

    # **Required.**
    # The value to compare strings on.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # An object that contains details about a resource covered by Amazon
  # Inspector.
  class CoveredResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the covered resource. Valid values:
    #
    # - Amazon Web Services – `AWS_EC2_INSTANCE`, `AWS_LAMBDA_FUNCTION`,
    #   `AWS_ECR_CONTAINER_IMAGE`, `AWS_ECR_REPOSITORY`, `MACHINE_IMAGE`,
    #   `CODE_REPOSITORY`, or `AWS_ACCOUNT`.
    # - Microsoft Azure – `Microsoft.Compute/virtualMachines`,
    #   `Microsoft.ContainerRegistry/registries`,
    #   `Microsoft.ContainerRegistry/registry/containerRepository`,
    #   `Microsoft.ContainerRegistry/registry/containerImage`, or
    #   `Microsoft.Web/sites`.
    # - Google Cloud Platform (GCP) – `compute.googleapis.com/Instance`,
    #   `cloudfunctions.googleapis.com/Function`,
    #   `artifactregistry.googleapis.com/Repository`, or
    #   `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : (AWS::Inspector2::CoverageResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::CoverageResourceType, required: true

    # **Required.**
    # The ID of the covered resource.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Web Services account ID of the covered resource.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Amazon Inspector scan type covering the resource.
    member scan_type : (AWS::Inspector2::ScanType | ::String), "scanType", converter: AWS::Inspector2::Converters::ScanType, required: true

    # The status of the scan covering the resource.
    member scan_status : AWS::Inspector2::ScanStatus, "scanStatus"

    # An object that contains details about the metadata.
    member resource_metadata : AWS::Inspector2::ResourceScanMetadata, "resourceMetadata"

    # The date and time the resource was last checked for vulnerabilities.
    member last_scanned_at : ::Time, "lastScannedAt", converter: AWS::JSON::EpochSecondsConverter

    # The scan method that is applied to the instance.
    member scan_mode : (AWS::Inspector2::ScanMode | ::String), "scanMode", converter: AWS::Inspector2::Converters::ScanMode

    # The cloud provider of the covered resource. Valid values:
    #
    # - `AWS` – Amazon Web Services resources.
    # - `AZURE` – Microsoft Azure resources.
    # - `GCP` – Google Cloud Platform (GCP) resources.
    member provider : (AWS::Inspector2::Provider | ::String), "provider", converter: AWS::Inspector2::Converters::Provider

    # The cloud provider account ID of the covered resource. The value
    # format depends on the cloud provider:
    #
    # - An Amazon Web Services account ID.
    # - An Azure subscription ID.
    # - A Google Cloud Platform (GCP) project ID, such as `my-project`.
    member provider_account_id : ::String, "providerAccountId"

    # The cloud provider organization ID of the covered resource. The value
    # format depends on the cloud provider:
    #
    # - An Amazon Web Services Organizations organization ID.
    # - An Azure tenant ID.
    # - A numeric Google Cloud Platform (GCP) organization ID.
    member provider_org_id : ::String, "providerOrgId"

    # The cloud provider region of the covered resource. The value format
    # depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member provider_region : ::String, "providerRegion"

    # The cloud provider partition of the covered resource.
    member provider_partition : ::String, "providerPartition"

    define_shape_methods
  end

  class CreateCisScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan name for the CIS scan configuration.
    member scan_name : ::String, "scanName", required: true

    # **Required.**
    # The security level for the CIS scan configuration. Security level
    # refers to the Benchmark levels that CIS assigns to a profile.
    member security_level : (AWS::Inspector2::CisSecurityLevel | ::String), "securityLevel", converter: AWS::Inspector2::Converters::CisSecurityLevel, required: true

    # **Required.**
    # The schedule for the CIS scan configuration.
    member schedule : AWS::Inspector2::Schedule::Type, "schedule", converter: AWS::Inspector2::Schedule, required: true

    # **Required.**
    # The targets for the CIS scan configuration.
    member targets : AWS::Inspector2::CreateCisTargets, "targets", required: true

    # The tags for the CIS scan configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCisScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scan configuration ARN for the CIS scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn"

    define_shape_methods
  end

  # Creates CIS targets.
  class CreateCisTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CIS target account ids.
    member account_ids : ::Array(::String), "accountIds", required: true

    # **Required.**
    # The CIS target resource tags.
    member target_resource_tags : ::Hash(::String, ::Array(::String)), "targetResourceTags", required: true

    define_shape_methods
  end

  class CreateCodeSecurityIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the code security integration.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of repository provider for the integration.
    member type_ : (AWS::Inspector2::IntegrationType | ::String), "type", converter: AWS::Inspector2::Converters::IntegrationType, required: true

    # The integration details specific to the repository provider type.
    member details : AWS::Inspector2::CreateIntegrationDetail::Type, "details", converter: AWS::Inspector2::CreateIntegrationDetail

    # The tags to apply to the code security integration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateCodeSecurityIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created code security
    # integration.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The current status of the code security integration.
    member status : (AWS::Inspector2::IntegrationStatus | ::String), "status", converter: AWS::Inspector2::Converters::IntegrationStatus, required: true

    # The URL used to authorize the integration with the repository
    # provider.
    member authorization_url : ::String, "authorizationUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_arn="
      @integration_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", authorization_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCodeSecurityScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scan configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # The security level for the scan configuration.
    member level : (AWS::Inspector2::ConfigurationLevel | ::String), "level", converter: AWS::Inspector2::Converters::ConfigurationLevel, required: true

    # **Required.**
    # The configuration settings for the code security scan.
    member configuration : AWS::Inspector2::CodeSecurityScanConfiguration, "configuration", required: true

    # The scope settings that define which repositories will be scanned.
    # Include this parameter to create a default scan configuration.
    # Otherwise Amazon Inspector creates a general scan configuration.
    #
    # A default scan configuration automatically applies to all existing and
    # future projects imported into Amazon Inspector. Use the
    # `BatchAssociateCodeSecurityScanConfiguration` operation to associate a
    # general scan configuration with projects.
    member scope_settings : AWS::Inspector2::ScopeSettings, "scopeSettings"

    # The tags to apply to the scan configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCodeSecurityScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    define_shape_methods
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, the service ignores the request but does not return
    # an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the connector.
    member name : ::String, "name", required: true

    # **Required.**
    # The cloud provider for the connector.
    member provider : (AWS::Inspector2::ConnectorCloudProvider | ::String), "provider", converter: AWS::Inspector2::Converters::ConnectorCloudProvider, required: true

    # A description of the connector.
    member description : ::String, "description"

    # **Required.**
    # The provider-specific configuration details for the connector.
    member provider_detail : AWS::Inspector2::ProviderDetailCreate::Type, "providerDetail", converter: AWS::Inspector2::ProviderDetailCreate, required: true

    # The tags to apply to the connector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created connector.
    member connector_arn : ::String, "connectorArn", required: true

    define_shape_methods
  end

  class CreateFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the action that is to be applied to the findings that match
    # the filter.
    member action : (AWS::Inspector2::FilterAction | ::String), "action", converter: AWS::Inspector2::Converters::FilterAction, required: true

    # **Required.**
    # Defines the criteria to be used in the filter for querying findings.
    member filter_criteria : AWS::Inspector2::FilterCriteria, "filterCriteria", required: true

    # **Required.**
    # The name of the filter. Minimum length of 3. Maximum length of 64.
    # Valid characters include alphanumeric characters, dot (.), underscore
    # (_), and dash (-). Spaces are not allowed.
    member name : ::String, "name", required: true

    # A description of the filter.
    member description : ::String, "description"

    # A list of tags for the filter.
    member tags : ::Hash(::String, ::String), "tags"

    # The reason for creating the filter.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class CreateFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the successfully created filter.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateFindingsReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format to generate the report in.
    member report_format : (AWS::Inspector2::ReportFormat | ::String), "reportFormat", converter: AWS::Inspector2::Converters::ReportFormat, required: true

    # **Required.**
    # The Amazon S3 export destination for the report.
    member s3_destination : AWS::Inspector2::Destination, "s3Destination", required: true

    # The filter criteria to apply to the results of the finding report.
    member filter_criteria : AWS::Inspector2::FilterCriteria, "filterCriteria"

    define_shape_methods
  end

  class CreateFindingsReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the report.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  # Contains the details required to create an integration with a GitHub
  # Enterprise Server instance.
  class CreateGitHubEnterpriseIntegrationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the GitHub Enterprise Server instance.
    member instance_url : ::String, "instanceUrl", required: true

    # The VPC configuration used to connect to the GitHub Enterprise Server
    # instance in a private network. For publicly accessible instances, omit
    # this field.
    member vpc_configuration : AWS::Inspector2::CodeSecurityIntegrationVpcConfiguration, "vpcConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_url="
      io << "[REDACTED]"
      io << ", vpc_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details required to create an integration with a self-managed
  # GitLab instance.
  class CreateGitLabSelfManagedIntegrationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the self-managed GitLab instance.
    member instance_url : ::String, "instanceUrl", required: true

    # **Required.**
    # The personal access token used to authenticate with the self-managed
    # GitLab instance.
    member access_token : ::String, "accessToken", required: true

    # The VPC configuration used to connect to the self-managed GitLab
    # instance in a private network. For publicly accessible instances, omit
    # this field.
    member vpc_configuration : AWS::Inspector2::CodeSecurityIntegrationVpcConfiguration, "vpcConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_url="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", vpc_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details required to create a code security integration with a
  # specific repository provider.
  module CreateIntegrationDetail
    module Readers
      define_variant_readers(
        {as_gitlab_self_managed, Variants::GitlabSelfManaged, AWS::Inspector2::CreateGitLabSelfManagedIntegrationDetail},
        {as_github_enterprise, Variants::GithubEnterprise, AWS::Inspector2::CreateGitHubEnterpriseIntegrationDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details specific to creating an integration with a self-managed GitLab
      # instance.
      class GitlabSelfManaged
        getter value : AWS::Inspector2::CreateGitLabSelfManagedIntegrationDetail

        def initialize(@value : AWS::Inspector2::CreateGitLabSelfManagedIntegrationDetail)
        end

        include Readers
        override_variant_reader(as_gitlab_self_managed, AWS::Inspector2::CreateGitLabSelfManagedIntegrationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::CreateGitLabSelfManagedIntegrationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details specific to creating an integration with a GitHub Enterprise
      # Server instance.
      class GithubEnterprise
        getter value : AWS::Inspector2::CreateGitHubEnterpriseIntegrationDetail

        def initialize(@value : AWS::Inspector2::CreateGitHubEnterpriseIntegrationDetail)
        end

        include Readers
        override_variant_reader(as_github_enterprise, AWS::Inspector2::CreateGitHubEnterpriseIntegrationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::CreateGitHubEnterpriseIntegrationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitlabSelfManaged | Variants::GithubEnterprise | Unknown

    define_variant_factories(
      {gitlab_self_managed, GitlabSelfManaged, AWS::Inspector2::CreateGitLabSelfManagedIntegrationDetail},
      {github_enterprise, GithubEnterprise, AWS::Inspector2::CreateGitHubEnterpriseIntegrationDetail},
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
                 when "gitlabSelfManaged" then Variants::GitlabSelfManaged.new(pull)
                 when "githubEnterprise"  then Variants::GithubEnterprise.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CreateIntegrationDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CreateIntegrationDetail",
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
              in Variants::GitlabSelfManaged then "gitlabSelfManaged"
              in Variants::GithubEnterprise  then "githubEnterprise"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::CreateIntegrationDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::CreateIntegrationDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::CreateIntegrationDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::CreateIntegrationDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::CreateIntegrationDetail.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateSbomExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The resource filter criteria for the software bill of materials (SBOM)
    # report.
    member resource_filter_criteria : AWS::Inspector2::ResourceFilterCriteria, "resourceFilterCriteria"

    # **Required.**
    # The output format for the software bill of materials (SBOM) report.
    member report_format : (AWS::Inspector2::SbomReportFormat | ::String), "reportFormat", converter: AWS::Inspector2::Converters::SbomReportFormat, required: true

    # **Required.**
    # Contains details of the Amazon S3 bucket and KMS key used to export
    # findings.
    member s3_destination : AWS::Inspector2::Destination, "s3Destination", required: true

    define_shape_methods
  end

  class CreateSbomExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The report ID for the software bill of materials (SBOM) report.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Currency, Currency,
    {Usd, "USD", ""},
  )

  # The Common Vulnerability Scoring System (CVSS) version 2 details for the
  # vulnerability.
  class Cvss2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CVSS v2 base score for the vulnerability.
    member base_score : ::Float64, "baseScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The scoring vector associated with the CVSS v2 score.
    member scoring_vector : ::String, "scoringVector"

    define_shape_methods
  end

  # The Common Vulnerability Scoring System (CVSS) version 3 details for the
  # vulnerability.
  class Cvss3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CVSS v3 base score for the vulnerability.
    member base_score : ::Float64, "baseScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The scoring vector associated with the CVSS v3 score.
    member scoring_vector : ::String, "scoringVector"

    define_shape_methods
  end

  # The Common Vulnerability Scoring System (CVSS) version 4 details for the
  # vulnerability.
  class Cvss4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base CVSS v4 score for the vulnerability finding, which rates the
    # severity of the vulnerability on a scale from 0 to 10.
    member base_score : ::Float64, "baseScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The CVSS v4 scoring vector, which contains the metrics and
    # measurements that were used to calculate the base score.
    member scoring_vector : ::String, "scoringVector"

    define_shape_methods
  end

  # The CVSS score for a finding.
  class CvssScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The base CVSS score used for the finding.
    member base_score : ::Float64, "baseScore", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The vector string of the CVSS score.
    member scoring_vector : ::String, "scoringVector", required: true

    # **Required.**
    # The version of CVSS used for the score.
    member version : ::String, "version", required: true

    # **Required.**
    # The source of the CVSS score.
    member source : ::String, "source", required: true

    define_shape_methods
  end

  # Details on adjustments Amazon Inspector made to the CVSS score for a
  # finding.
  class CvssScoreAdjustment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric used to adjust the CVSS score.
    member metric : ::String, "metric", required: true

    # **Required.**
    # The reason the CVSS score has been adjustment.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  # Information about the CVSS score.
  class CvssScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source for the CVSS score.
    member score_source : ::String, "scoreSource", required: true

    # **Required.**
    # The CVSS version used in scoring.
    member version : ::String, "version", required: true

    # **Required.**
    # The CVSS score.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The vector for the CVSS score.
    member scoring_vector : ::String, "scoringVector", required: true

    # The source of the CVSS data.
    member cvss_source : ::String, "cvssSource"

    # An object that contains details about adjustment Amazon Inspector made
    # to the CVSS score.
    member adjustments : ::Array(AWS::Inspector2::CvssScoreAdjustment), "adjustments"

    define_shape_methods
  end

  # A daily schedule.
  class DailySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The schedule start time.
    member start_time : AWS::Inspector2::Time, "startTime", required: true

    define_shape_methods
  end

  # Contains details on the time range used to filter findings.
  class DateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A timestamp representing the start of the time period filtered on.
    member start_inclusive : ::Time, "startInclusive", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp representing the end of the time period filtered on.
    member end_inclusive : ::Time, "endInclusive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Day, Day,
    {Sun, "SUN", ""},
    {Mon, "MON", ""},
    {Tue, "TUE", ""},
    {Wed, "WED", ""},
    {Thu, "THU", ""},
    {Fri, "FRI", ""},
    {Sat, "SAT", ""},
  )

  # Details of the Amazon Inspector delegated administrator for your
  # organization.
  class DelegatedAdmin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID of the Amazon Inspector delegated
    # administrator for your organization.
    member account_id : ::String, "accountId"

    # The status of the Amazon Inspector delegated administrator.
    member relationship_status : (AWS::Inspector2::RelationshipStatus | ::String), "relationshipStatus", converter: AWS::Inspector2::Converters::RelationshipStatus

    define_shape_methods
  end

  # Details of the Amazon Inspector delegated administrator for your
  # organization.
  class DelegatedAdminAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID of the Amazon Inspector delegated
    # administrator for your organization.
    member account_id : ::String, "accountId"

    # The status of the Amazon Inspector delegated administrator.
    member status : (AWS::Inspector2::DelegatedAdminStatus | ::String), "status", converter: AWS::Inspector2::Converters::DelegatedAdminStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::DelegatedAdminStatus, DelegatedAdminStatus,
    {Enabled, "ENABLED", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
  )

  class DeleteCisScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CIS scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteCisScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CIS scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteCodeSecurityIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the code security integration to
    # delete.
    member integration_arn : ::String, "integrationArn", required: true

    define_shape_methods
  end

  class DeleteCodeSecurityIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted code security
    # integration.
    member integration_arn : ::String, "integrationArn"

    define_shape_methods
  end

  class DeleteCodeSecurityScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration to delete.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteCodeSecurityScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn"

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector to delete.
    member connector_arn : ::String, "connectorArn", required: true

    define_shape_methods
  end

  class DeleteConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of the filter to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the filter that has been deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DescribeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scan types are automatically enabled for new members of your
    # organization.
    member auto_enable : AWS::Inspector2::AutoEnable, "autoEnable"

    # Represents whether your organization has reached the maximum Amazon
    # Web Services account limit for Amazon Inspector.
    member max_account_limit_reached : ::Bool, "maxAccountLimitReached"

    define_shape_methods
  end

  # Contains details of the Amazon S3 bucket and KMS key used to export
  # findings.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket to export findings to.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The ARN of the KMS key used to encrypt data when exporting findings.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    # The prefix that the findings will be written under.
    member key_prefix : ::String, "keyPrefix"

    # The Amazon Web Services account ID of the expected owner of the Amazon
    # S3 bucket. If the actual bucket owner does not match, the export
    # request fails.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  class DisableDelegatedAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the current Amazon Inspector
    # delegated administrator.
    member delegated_admin_account_id : ::String, "delegatedAdminAccountId", required: true

    define_shape_methods
  end

  class DisableDelegatedAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the successfully disabled
    # delegated administrator.
    member delegated_admin_account_id : ::String, "delegatedAdminAccountId", required: true

    define_shape_methods
  end

  class DisableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of account IDs you want to disable Amazon Inspector scans
    # for.
    member account_ids : ::Array(::String), "accountIds"

    # The resource scan types you want to disable.
    member resource_types : ::Array((AWS::Inspector2::ResourceScanType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::ResourceScanType)

    define_shape_methods
  end

  class DisableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information on the accounts that have had Amazon Inspector scans
    # successfully disabled. Details are provided for each account.
    member accounts : ::Array(AWS::Inspector2::Account), "accounts", required: true

    # Information on any accounts for which Amazon Inspector scans could not
    # be disabled. Details are provided for each account.
    member failed_accounts : ::Array(AWS::Inspector2::FailedAccount), "failedAccounts"

    define_shape_methods
  end

  # Contains details about a request to disassociate a code repository from
  # a scan configuration.
  class DisassociateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration to
    # disassociate from a code repository.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # **Required.**
    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource, required: true

    define_shape_methods
  end

  class DisassociateMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the member account to
    # disassociate.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  class DisassociateMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the successfully disassociated
    # member.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Enables agent-based scanning, which scans instances that are not managed
  # by SSM.
  class Ec2Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan method that is applied to the instance.
    member scan_mode : (AWS::Inspector2::Ec2ScanMode | ::String), "scanMode", converter: AWS::Inspector2::Converters::Ec2ScanMode, required: true

    # Whether to activate Amazon Inspector VM scanner for Amazon EC2
    # scanning.
    member activate_vm_scanner : ::Bool, "activateVMScanner"

    define_shape_methods
  end

  # Details about the state of the EC2 scan configuration for your
  # environment.
  class Ec2ConfigurationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the state of the Amazon EC2 scan
    # mode.
    member scan_mode_state : AWS::Inspector2::Ec2ScanModeState, "scanModeState"

    # An object that contains details about the state of the Amazon
    # Inspector VM scanner.
    member vm_scanner_state : AWS::Inspector2::VMScannerState, "vmScannerState"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Ec2DeepInspectionStatus, Ec2DeepInspectionStatus,
    {Activated, "ACTIVATED", ""},
    {Deactivated, "DEACTIVATED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  # The details that define an aggregation based on Amazon EC2 instances.
  class Ec2InstanceAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AMI IDs associated with the Amazon EC2 instances to aggregate
    # findings for.
    member amis : ::Array(AWS::Inspector2::StringFilter), "amis"

    # The operating system types to aggregate findings for. Valid values
    # must be uppercase and underscore separated, examples are
    # `ORACLE_LINUX_7` and `ALPINE_LINUX_3_8`.
    member operating_systems : ::Array(AWS::Inspector2::StringFilter), "operatingSystems"

    # The Amazon EC2 instance IDs to aggregate findings for.
    member instance_ids : ::Array(AWS::Inspector2::StringFilter), "instanceIds"

    # The Amazon EC2 instance tags to aggregate findings for.
    member instance_tags : ::Array(AWS::Inspector2::MapFilter), "instanceTags"

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::Ec2InstanceSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::Ec2InstanceSortBy

    define_shape_methods
  end

  # A response that contains the results of a finding aggregation by Amazon
  # EC2 instance.
  class Ec2InstanceAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EC2 instance ID.
    member instance_id : ::String, "instanceId", required: true

    # The Amazon Machine Image (AMI) of the Amazon EC2 instance.
    member ami : ::String, "ami"

    # The operating system of the Amazon EC2 instance.
    member operating_system : ::String, "operatingSystem"

    # The tags attached to the instance.
    member instance_tags : ::Hash(::String, ::String), "instanceTags"

    # The Amazon Web Services account for the Amazon EC2 instance.
    member account_id : ::String, "accountId"

    # An object that contains the count of matched findings per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The number of network findings for the Amazon EC2 instance.
    member network_findings : ::Int64, "networkFindings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Ec2InstanceSortBy, Ec2InstanceSortBy,
    {NetworkFindings, "NETWORK_FINDINGS", ""},
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # Meta data details of an Amazon EC2 instance.
  class Ec2Metadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags attached to the instance.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the Amazon Machine Image (AMI) used to launch the instance.
    member ami_id : ::String, "amiId"

    # The platform of the instance.
    member platform : (AWS::Inspector2::Ec2Platform | ::String), "platform", converter: AWS::Inspector2::Converters::Ec2Platform

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Ec2Platform, Ec2Platform,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
    {Unknown, "UNKNOWN", ""},
    {Macos, "MACOS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Ec2ScanMode, Ec2ScanMode,
    {Ec2SsmAgentBased, "EC2_SSM_AGENT_BASED", ""},
    {Ec2Hybrid, "EC2_HYBRID", ""},
  )

  # The state of your Amazon EC2 scan mode configuration.
  class Ec2ScanModeState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scan method that is applied to the instance.
    member scan_mode : (AWS::Inspector2::Ec2ScanMode | ::String), "scanMode", converter: AWS::Inspector2::Converters::Ec2ScanMode

    # The status of the Amazon EC2 scan mode setting.
    member scan_mode_status : (AWS::Inspector2::Ec2ScanModeStatus | ::String), "scanModeStatus", converter: AWS::Inspector2::Converters::Ec2ScanModeStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Ec2ScanModeStatus, Ec2ScanModeStatus,
    {Success, "SUCCESS", ""},
    {Pending, "PENDING", ""},
  )

  # Details about the ECR automated re-scan duration setting for your
  # environment.
  class EcrConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The rescan duration configured for image push date.
    member rescan_duration : (AWS::Inspector2::EcrRescanDuration | ::String), "rescanDuration", converter: AWS::Inspector2::Converters::EcrRescanDuration, required: true

    # The rescan duration configured for image pull date.
    member pull_date_rescan_duration : (AWS::Inspector2::EcrPullDateRescanDuration | ::String), "pullDateRescanDuration", converter: AWS::Inspector2::Converters::EcrPullDateRescanDuration

    # The pull date for the re-scan mode.
    member pull_date_rescan_mode : (AWS::Inspector2::EcrPullDateRescanMode | ::String), "pullDateRescanMode", converter: AWS::Inspector2::Converters::EcrPullDateRescanMode

    define_shape_methods
  end

  # Details about the state of the ECR scans for your environment.
  class EcrConfigurationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the state of the ECR re-scan
    # settings.
    member rescan_duration_state : AWS::Inspector2::EcrRescanDurationState, "rescanDurationState"

    define_shape_methods
  end

  # Information on the Amazon ECR image metadata associated with a finding.
  class EcrContainerImageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags associated with the Amazon ECR image metadata.
    member tags : ::Array(::String), "tags"

    # The date an image was last pulled at.
    member image_pulled_at : ::Time, "imagePulledAt", converter: AWS::JSON::EpochSecondsConverter

    # The last time an Amazon ECR image was used in an Amazon ECS task or
    # Amazon EKS pod.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of Amazon ECS tasks or Amazon EKS pods where the Amazon ECR
    # container image is in use.
    member in_use_count : ::Int64, "inUseCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::EcrPullDateRescanDuration, EcrPullDateRescanDuration,
    {Days14, "DAYS_14", ""},
    {Days30, "DAYS_30", ""},
    {Days60, "DAYS_60", ""},
    {Days90, "DAYS_90", ""},
    {Days180, "DAYS_180", ""},
    {Days3, "DAYS_3", ""},
    {Days7, "DAYS_7", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::EcrPullDateRescanMode, EcrPullDateRescanMode,
    {LastPullDate, "LAST_PULL_DATE", ""},
    {LastInUseAt, "LAST_IN_USE_AT", ""},
  )

  # Information on the Amazon ECR repository metadata associated with a
  # finding.
  class EcrRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon ECR repository.
    member name : ::String, "name"

    # The frequency of scans.
    member scan_frequency : (AWS::Inspector2::EcrScanFrequency | ::String), "scanFrequency", converter: AWS::Inspector2::Converters::EcrScanFrequency

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::EcrRescanDuration, EcrRescanDuration,
    {Lifetime, "LIFETIME", ""},
    {Days30, "DAYS_30", ""},
    {Days180, "DAYS_180", ""},
    {Days14, "DAYS_14", ""},
    {Days60, "DAYS_60", ""},
    {Days90, "DAYS_90", ""},
    {Days3, "DAYS_3", ""},
    {Days7, "DAYS_7", ""},
  )

  # Details about the state of your ECR re-scan duration settings. The ECR
  # re-scan duration defines how long an ECR image will be actively scanned
  # by Amazon Inspector. When the number of days since an image was last
  # pushed exceeds the duration configured for image pull date, and the
  # duration configured for image pull date, the monitoring state of that
  # image becomes `inactive` and all associated findings are scheduled for
  # closure.
  class EcrRescanDurationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rescan duration configured for image push date.
    member rescan_duration : (AWS::Inspector2::EcrRescanDuration | ::String), "rescanDuration", converter: AWS::Inspector2::Converters::EcrRescanDuration

    # The status of changes to the ECR automated re-scan duration.
    member status : (AWS::Inspector2::EcrRescanDurationStatus | ::String), "status", converter: AWS::Inspector2::Converters::EcrRescanDurationStatus

    # A timestamp representing when the last time the ECR scan duration
    # setting was changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The rescan duration configured for image pull date.
    member pull_date_rescan_duration : (AWS::Inspector2::EcrPullDateRescanDuration | ::String), "pullDateRescanDuration", converter: AWS::Inspector2::Converters::EcrPullDateRescanDuration

    # The pull date for the re-scan mode.
    member pull_date_rescan_mode : (AWS::Inspector2::EcrPullDateRescanMode | ::String), "pullDateRescanMode", converter: AWS::Inspector2::Converters::EcrPullDateRescanMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::EcrRescanDurationStatus, EcrRescanDurationStatus,
    {Success, "SUCCESS", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::EcrScanFrequency, EcrScanFrequency,
    {Manual, "MANUAL", ""},
    {ScanOnPush, "SCAN_ON_PUSH", ""},
    {ContinuousScan, "CONTINUOUS_SCAN", ""},
  )

  class EnableDelegatedAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the Amazon Inspector delegated
    # administrator.
    member delegated_admin_account_id : ::String, "delegatedAdminAccountId", required: true

    # The idempotency token for the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class EnableDelegatedAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID of the successfully Amazon
    # Inspector delegated administrator.
    member delegated_admin_account_id : ::String, "delegatedAdminAccountId", required: true

    define_shape_methods
  end

  class EnableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource scan types you want to enable.
    member resource_types : ::Array((AWS::Inspector2::ResourceScanType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::ResourceScanType), required: true

    # A list of account IDs you want to enable Amazon Inspector scans for.
    member account_ids : ::Array(::String), "accountIds"

    # The idempotency token for the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class EnableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information on the accounts that have had Amazon Inspector scans
    # successfully enabled. Details are provided for each account.
    member accounts : ::Array(AWS::Inspector2::Account), "accounts", required: true

    # Information on any accounts for which Amazon Inspector scans could not
    # be enabled. Details are provided for each account.
    member failed_accounts : ::Array(AWS::Inspector2::FailedAccount), "failedAccounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::EnablementStatus, EnablementStatus,
    {Enabled, "ENABLED", ""},
    {PendingEnablement, "PENDING_ENABLEMENT", ""},
    {FailedToEnable, "FAILED_TO_ENABLE", ""},
    {PendingUpdate, "PENDING_UPDATE", ""},
    {FailedToUpdate, "FAILED_TO_UPDATE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleted, "DELETED", ""},
    {FailedToDelete, "FAILED_TO_DELETE", ""},
  )

  # Details about the Exploit Prediction Scoring System (EPSS) score.
  class Epss
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Exploit Prediction Scoring System (EPSS) score.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Details about the Exploit Prediction Scoring System (EPSS) score for a
  # finding.
  class EpssDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EPSS score.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ErrorCode, ErrorCode,
    {AlreadyEnabled, "ALREADY_ENABLED", ""},
    {EnableInProgress, "ENABLE_IN_PROGRESS", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
    {SuspendInProgress, "SUSPEND_IN_PROGRESS", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {SsmUnavailable, "SSM_UNAVAILABLE", ""},
    {SsmThrottled, "SSM_THROTTLED", ""},
    {EventbridgeUnavailable, "EVENTBRIDGE_UNAVAILABLE", ""},
    {EventbridgeThrottled, "EVENTBRIDGE_THROTTLED", ""},
    {ResourceScanNotDisabled, "RESOURCE_SCAN_NOT_DISABLED", ""},
    {DisassociateAllMembers, "DISASSOCIATE_ALL_MEMBERS", ""},
    {AccountIsIsolated, "ACCOUNT_IS_ISOLATED", ""},
    {Ec2SsmResourceDataSyncLimitExceeded, "EC2_SSM_RESOURCE_DATA_SYNC_LIMIT_EXCEEDED", ""},
    {Ec2SsmAssociationVersionLimitExceeded, "EC2_SSM_ASSOCIATION_VERSION_LIMIT_EXCEEDED", ""},
    {BlockedByOrganizationPolicy, "BLOCKED_BY_ORGANIZATION_POLICY", ""},
  )

  # Details of the evidence for a vulnerability identified in a finding.
  class Evidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The evidence rule.
    member evidence_rule : ::String, "evidenceRule"

    # The evidence details.
    member evidence_detail : ::String, "evidenceDetail"

    # The evidence severity.
    member severity : ::String, "severity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ExploitAvailable, ExploitAvailable,
    {Yes, "YES", ""},
    {No, "NO", ""},
  )

  # Contains information on when this exploit was observed.
  class ExploitObserved
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date an time when the exploit was last seen.
    member last_seen : ::Time, "lastSeen", converter: AWS::JSON::EpochSecondsConverter

    # The date an time when the exploit was first seen.
    member first_seen : ::Time, "firstSeen", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details of an exploit available for a finding discovered in your
  # environment.
  class ExploitabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time of the last exploit associated with a finding
    # discovered in your environment.
    member last_known_exploit_at : ::Time, "lastKnownExploitAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ExternalReportStatus, ExternalReportStatus,
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  # An object with details on why an account failed to enable Amazon
  # Inspector.
  class FailedAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The error code explaining why the account failed to enable Amazon
    # Inspector.
    member error_code : (AWS::Inspector2::ErrorCode | ::String), "errorCode", converter: AWS::Inspector2::Converters::ErrorCode, required: true

    # **Required.**
    # The error message received when the account failed to enable Amazon
    # Inspector.
    member error_message : ::String, "errorMessage", required: true

    # The status of Amazon Inspector for the account.
    member status : (AWS::Inspector2::Status | ::String), "status", converter: AWS::Inspector2::Converters::Status

    # An object detailing which resources Amazon Inspector is enabled to
    # scan for the account.
    member resource_status : AWS::Inspector2::ResourceStatus, "resourceStatus"

    define_shape_methods
  end

  # Details about a failed attempt to associate or disassociate a code
  # repository with a scan configuration.
  class FailedAssociationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the scan configuration that failed
    # to be associated or disassociated.
    member scan_configuration_arn : ::String, "scanConfigurationArn"

    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource

    # The status code indicating why the association or disassociation
    # failed.
    member status_code : (AWS::Inspector2::AssociationResultStatusCode | ::String), "statusCode", converter: AWS::Inspector2::Converters::AssociationResultStatusCode

    # A message explaining why the association or disassociation failed.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # An object that contains details about a member account in your
  # organization that failed to activate Amazon Inspector deep inspection.
  class FailedMemberAccountEc2DeepInspectionStatusState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Amazon Web Services account of the
    # organization member that failed to activate Amazon Inspector deep
    # inspection.
    member account_id : ::String, "accountId", required: true

    # The status of EC2 scanning in the account that failed to activate
    # Amazon Inspector deep inspection.
    member ec2_scan_status : (AWS::Inspector2::Status | ::String), "ec2ScanStatus", converter: AWS::Inspector2::Converters::Status

    # The error message explaining why the account failed to activate Amazon
    # Inspector deep inspection.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Details about a filter.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) associated with this filter.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Web Services account ID of the account that created the
    # filter.
    member owner_id : ::String, "ownerId", required: true

    # **Required.**
    # The name of the filter.
    member name : ::String, "name", required: true

    # **Required.**
    # Details on the filter criteria associated with this filter.
    member criteria : AWS::Inspector2::FilterCriteria, "criteria", required: true

    # **Required.**
    # The action that is to be applied to the findings that match the
    # filter.
    member action : (AWS::Inspector2::FilterAction | ::String), "action", converter: AWS::Inspector2::Converters::FilterAction, required: true

    # **Required.**
    # The date and time this filter was created at.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the filter was last updated at.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the filter.
    member description : ::String, "description"

    # The reason for the filter.
    member reason : ::String, "reason"

    # The tags attached to the filter.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FilterAction, FilterAction,
    {None, "NONE", ""},
    {Suppress, "SUPPRESS", ""},
  )

  # Details on the criteria used to define the filter.
  class FilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details on the finding ARNs used to filter findings.
    member finding_arn : ::Array(AWS::Inspector2::StringFilter), "findingArn"

    # Details of the Amazon Web Services account IDs used to filter
    # findings.
    member aws_account_id : ::Array(AWS::Inspector2::StringFilter), "awsAccountId"

    # Details on the finding types used to filter findings.
    member finding_type : ::Array(AWS::Inspector2::StringFilter), "findingType"

    # Details on the severity used to filter findings.
    member severity : ::Array(AWS::Inspector2::StringFilter), "severity"

    # Details on the date and time a finding was first seen used to filter
    # findings.
    member first_observed_at : ::Array(AWS::Inspector2::DateFilter), "firstObservedAt"

    # Details on the date and time a finding was last seen used to filter
    # findings.
    member last_observed_at : ::Array(AWS::Inspector2::DateFilter), "lastObservedAt"

    # Details on the date and time a finding was last updated at used to
    # filter findings.
    member updated_at : ::Array(AWS::Inspector2::DateFilter), "updatedAt"

    # Details on the finding status types used to filter findings.
    member finding_status : ::Array(AWS::Inspector2::StringFilter), "findingStatus"

    # Details on the finding title used to filter findings.
    member title : ::Array(AWS::Inspector2::StringFilter), "title"

    # The Amazon Inspector score to filter on.
    member inspector_score : ::Array(AWS::Inspector2::NumberFilter), "inspectorScore"

    # Details on the resource types used to filter findings. For Google
    # Cloud Platform (GCP) resources, the resource type is
    # `compute.googleapis.com/Instance`,
    # `cloudfunctions.googleapis.com/Function`, or
    # `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : ::Array(AWS::Inspector2::StringFilter), "resourceType"

    # Details on the resource IDs used to filter findings.
    member resource_id : ::Array(AWS::Inspector2::StringFilter), "resourceId"

    # Details on the resource tags used to filter findings.
    member resource_tags : ::Array(AWS::Inspector2::MapFilter), "resourceTags"

    # Details of the Amazon EC2 instance image IDs used to filter findings.
    member ec2_instance_image_id : ::Array(AWS::Inspector2::StringFilter), "ec2InstanceImageId"

    # Details of the Amazon EC2 instance VPC IDs used to filter findings.
    member ec2_instance_vpc_id : ::Array(AWS::Inspector2::StringFilter), "ec2InstanceVpcId"

    # Details of the Amazon EC2 instance subnet IDs used to filter findings.
    member ec2_instance_subnet_id : ::Array(AWS::Inspector2::StringFilter), "ec2InstanceSubnetId"

    # Details on the Amazon ECR image push date and time used to filter
    # findings.
    member ecr_image_pushed_at : ::Array(AWS::Inspector2::DateFilter), "ecrImagePushedAt"

    # Details of the Amazon ECR image architecture types used to filter
    # findings.
    member ecr_image_architecture : ::Array(AWS::Inspector2::StringFilter), "ecrImageArchitecture"

    # Details on the Amazon ECR registry used to filter findings.
    member ecr_image_registry : ::Array(AWS::Inspector2::StringFilter), "ecrImageRegistry"

    # Details on the name of the Amazon ECR repository used to filter
    # findings.
    member ecr_image_repository_name : ::Array(AWS::Inspector2::StringFilter), "ecrImageRepositoryName"

    # The tags attached to the Amazon ECR container image.
    member ecr_image_tags : ::Array(AWS::Inspector2::StringFilter), "ecrImageTags"

    # Details of the Amazon ECR image hashes used to filter findings.
    member ecr_image_hash : ::Array(AWS::Inspector2::StringFilter), "ecrImageHash"

    # Filter criteria indicating when an Amazon ECR image was last used in
    # an Amazon ECS cluster task or Amazon EKS cluster pod.
    member ecr_image_last_in_use_at : ::Array(AWS::Inspector2::DateFilter), "ecrImageLastInUseAt"

    # Filter criteria indicating when details for an Amazon ECR image
    # include when an Amazon ECR image is in use.
    member ecr_image_in_use_count : ::Array(AWS::Inspector2::NumberFilter), "ecrImageInUseCount"

    # Details on the port ranges used to filter findings.
    member port_range : ::Array(AWS::Inspector2::PortRangeFilter), "portRange"

    # Details on network protocol used to filter findings.
    member network_protocol : ::Array(AWS::Inspector2::StringFilter), "networkProtocol"

    # Details of the component IDs used to filter findings.
    member component_id : ::Array(AWS::Inspector2::StringFilter), "componentId"

    # Details of the component types used to filter findings.
    member component_type : ::Array(AWS::Inspector2::StringFilter), "componentType"

    # Details on the vulnerability ID used to filter findings.
    member vulnerability_id : ::Array(AWS::Inspector2::StringFilter), "vulnerabilityId"

    # Details on the vulnerability type used to filter findings.
    member vulnerability_source : ::Array(AWS::Inspector2::StringFilter), "vulnerabilitySource"

    # Details on the vendor severity used to filter findings.
    member vendor_severity : ::Array(AWS::Inspector2::StringFilter), "vendorSeverity"

    # Details on the vulnerable packages used to filter findings.
    member vulnerable_packages : ::Array(AWS::Inspector2::PackageFilter), "vulnerablePackages"

    # Details on the related vulnerabilities used to filter findings.
    member related_vulnerabilities : ::Array(AWS::Inspector2::StringFilter), "relatedVulnerabilities"

    # Details on whether a fix is available through a version update. This
    # value can be `YES`, `NO`, or `PARTIAL`. A `PARTIAL` fix means that
    # some, but not all, of the packages identified in the finding have
    # fixes available through updated versions.
    member fix_available : ::Array(AWS::Inspector2::StringFilter), "fixAvailable"

    # Filters the list of Amazon Web Services Lambda functions by the name
    # of the function.
    member lambda_function_name : ::Array(AWS::Inspector2::StringFilter), "lambdaFunctionName"

    # Filters the list of Amazon Web Services Lambda functions by the
    # function's
    # [layers](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # A Lambda function can have up to five layers.
    member lambda_function_layers : ::Array(AWS::Inspector2::StringFilter), "lambdaFunctionLayers"

    # Filters the list of Amazon Web Services Lambda functions by the
    # runtime environment for the Lambda function.
    member lambda_function_runtime : ::Array(AWS::Inspector2::StringFilter), "lambdaFunctionRuntime"

    # Filters the list of Amazon Web Services Lambda functions by the date
    # and time that a user last updated the configuration, in [ISO 8601
    # format](https://www.iso.org/iso-8601-date-and-time-format.html)
    member lambda_function_last_modified_at : ::Array(AWS::Inspector2::DateFilter), "lambdaFunctionLastModifiedAt"

    # Filters the list of Amazon Web Services Lambda functions by execution
    # role.
    member lambda_function_execution_role_arn : ::Array(AWS::Inspector2::StringFilter), "lambdaFunctionExecutionRoleArn"

    # Filters the list of Amazon Web Services Lambda findings by the
    # availability of exploits.
    member exploit_available : ::Array(AWS::Inspector2::StringFilter), "exploitAvailable"

    # The name of the detector used to identify a code vulnerability in a
    # Lambda function used to filter findings.
    member code_vulnerability_detector_name : ::Array(AWS::Inspector2::StringFilter), "codeVulnerabilityDetectorName"

    # The detector type tag associated with the vulnerability used to filter
    # findings. Detector tags group related vulnerabilities by common themes
    # or tactics. For a list of available tags by programming language, see
    # [Java
    # tags](https://docs.aws.amazon.com/codeguru/detector-library/java/tags/),
    # or [Python
    # tags](https://docs.aws.amazon.com/codeguru/detector-library/python/tags/).
    member code_vulnerability_detector_tags : ::Array(AWS::Inspector2::StringFilter), "codeVulnerabilityDetectorTags"

    # The file path to the file in a Lambda function that contains a code
    # vulnerability used to filter findings.
    member code_vulnerability_file_path : ::Array(AWS::Inspector2::StringFilter), "codeVulnerabilityFilePath"

    # The EPSS score used to filter findings.
    member epss_score : ::Array(AWS::Inspector2::NumberFilter), "epssScore"

    # Filter criteria for findings based on the project name in a code
    # repository.
    member code_repository_project_name : ::Array(AWS::Inspector2::StringFilter), "codeRepositoryProjectName"

    # Filter criteria for findings based on the repository provider type
    # (such as GitHub, GitLab, etc.).
    member code_repository_provider_type : ::Array(AWS::Inspector2::StringFilter), "codeRepositoryProviderType"

    # The ID of the Amazon Machine Image (AMI) used to filter findings.
    member machine_image_id : ::Array(AWS::Inspector2::StringFilter), "machineImageId"

    # The name of the Amazon Machine Image (AMI) used to filter findings.
    member machine_image_name : ::Array(AWS::Inspector2::StringFilter), "machineImageName"

    # The ID of the Amazon Web Services account that owns the Amazon Machine
    # Image (AMI) used to filter findings.
    member machine_image_owner_account_id : ::Array(AWS::Inspector2::StringFilter), "machineImageOwnerAccountId"

    # The platform of the Amazon Machine Image (AMI) used to filter
    # findings.
    member machine_image_platform : ::Array(AWS::Inspector2::StringFilter), "machineImagePlatform"

    # Filter criteria for the cloud provider.
    member cloud_provider : ::Array(AWS::Inspector2::StringFilter), "cloudProvider"

    # Filter criteria for the cloud provider region.
    member cloud_provider_region : ::Array(AWS::Inspector2::StringFilter), "cloudProviderRegion"

    # Filter criteria for the cloud provider account ID.
    member cloud_provider_account_id : ::Array(AWS::Inspector2::StringFilter), "cloudProviderAccountId"

    # Filter criteria for the cloud provider organization ID.
    member cloud_provider_org_id : ::Array(AWS::Inspector2::StringFilter), "cloudProviderOrgId"

    # Filter criteria for the image reference of a VM instance.
    member cloud_vm_image_reference : ::Array(AWS::Inspector2::StringFilter), "cloudVmImageReference"

    # Filter criteria for the network ID of a VM instance.
    member cloud_vm_network_id : ::Array(AWS::Inspector2::StringFilter), "cloudVmNetworkId"

    # Filter criteria for the subnet IDs of a VM instance.
    member cloud_vm_subnet_ids : ::Array(AWS::Inspector2::StringFilter), "cloudVmSubnetIds"

    # Filter criteria for the repository name of a container image.
    member cloud_image_repository_name : ::Array(AWS::Inspector2::StringFilter), "cloudImageRepositoryName"

    # Filter criteria for the registry of a container image.
    member cloud_image_registry : ::Array(AWS::Inspector2::StringFilter), "cloudImageRegistry"

    # Filter criteria for the digest of a container image.
    member cloud_image_digest : ::Array(AWS::Inspector2::StringFilter), "cloudImageDigest"

    # Filter criteria for the tags of a container image.
    member cloud_image_tags : ::Array(AWS::Inspector2::StringFilter), "cloudImageTags"

    # Filter criteria for when a container image was pushed.
    member cloud_image_pushed_at : ::Array(AWS::Inspector2::DateFilter), "cloudImagePushedAt"

    # Filter criteria for the architecture of a container image.
    member cloud_image_architecture : ::Array(AWS::Inspector2::StringFilter), "cloudImageArchitecture"

    # Filter criteria for the last time a container image was in use.
    member cloud_image_last_in_use_at : ::Array(AWS::Inspector2::DateFilter), "cloudImageLastInUseAt"

    # Filter criteria for the in-use count of a container image.
    member cloud_image_in_use_count : ::Array(AWS::Inspector2::NumberFilter), "cloudImageInUseCount"

    # Filter criteria for the name of a serverless function.
    member cloud_serverless_function_name : ::Array(AWS::Inspector2::StringFilter), "cloudServerlessFunctionName"

    # Filter criteria for the runtime of a serverless function.
    member cloud_serverless_function_runtime : ::Array(AWS::Inspector2::StringFilter), "cloudServerlessFunctionRuntime"

    # Filter criteria for when a serverless function was last modified.
    member cloud_serverless_function_last_modified_at : ::Array(AWS::Inspector2::DateFilter), "cloudServerlessFunctionLastModifiedAt"

    # Filter criteria for the execution role of a serverless function.
    member cloud_serverless_function_execution_role : ::Array(AWS::Inspector2::StringFilter), "cloudServerlessFunctionExecutionRole"

    define_shape_methods
  end

  # Details about an Amazon Inspector finding.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the finding.
    member finding_arn : ::String, "findingArn", required: true

    # **Required.**
    # The Amazon Web Services account ID associated with the finding.
    member aws_account_id : ::String, "awsAccountId", required: true

    # **Required.**
    # The type of the finding. The `type` value determines the valid values
    # for `resource` in your request. For more information, see [Finding
    # types](https://docs.aws.amazon.com/inspector/latest/user/findings-types.html)
    # in the Amazon Inspector user guide.
    member type_ : (AWS::Inspector2::FindingType | ::String), "type", converter: AWS::Inspector2::Converters::FindingType, required: true

    # **Required.**
    # The description of the finding.
    member description : ::String, "description", required: true

    # **Required.**
    # An object that contains the details about how to remediate a finding.
    member remediation : AWS::Inspector2::Remediation, "remediation", required: true

    # **Required.**
    # The severity of the finding. `UNTRIAGED` applies to
    # `PACKAGE_VULNERABILITY` type findings that the vendor has not assigned
    # a severity yet. For more information, see [Severity levels for
    # findings](https://docs.aws.amazon.com/inspector/latest/user/findings-understanding-severity.html)
    # in the Amazon Inspector user guide.
    member severity : (AWS::Inspector2::Severity | ::String), "severity", converter: AWS::Inspector2::Converters::Severity, required: true

    # **Required.**
    # The date and time that the finding was first observed.
    member first_observed_at : ::Time, "firstObservedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the finding was last observed. This timestamp for
    # this field remains unchanged until a finding is updated.
    member last_observed_at : ::Time, "lastObservedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the finding.
    member status : (AWS::Inspector2::FindingStatus | ::String), "status", converter: AWS::Inspector2::Converters::FindingStatus, required: true

    # **Required.**
    # Contains information on the resources involved in a finding. The
    # `resource` value determines the valid values for `type` in your
    # request. For more information, see [Finding
    # types](https://docs.aws.amazon.com/inspector/latest/user/findings-types.html)
    # in the Amazon Inspector user guide.
    member resources : ::Array(AWS::Inspector2::Resource), "resources", required: true

    # The title of the finding.
    member title : ::String, "title"

    # The date and time the finding was last updated at.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Inspector score given to the finding.
    member inspector_score : ::Float64, "inspectorScore", converter: AWS::JSON::Float64Converter

    # An object that contains details of the Amazon Inspector score.
    member inspector_score_details : AWS::Inspector2::InspectorScoreDetails, "inspectorScoreDetails"

    # An object that contains the details of a network reachability finding.
    member network_reachability_details : AWS::Inspector2::NetworkReachabilityDetails, "networkReachabilityDetails"

    # An object that contains the details of a package vulnerability
    # finding.
    member package_vulnerability_details : AWS::Inspector2::PackageVulnerabilityDetails, "packageVulnerabilityDetails"

    # Details on whether a fix is available through a version update. This
    # value can be `YES`, `NO`, or `PARTIAL`. A `PARTIAL` fix means that
    # some, but not all, of the packages identified in the finding have
    # fixes available through updated versions.
    member fix_available : (AWS::Inspector2::FixAvailable | ::String), "fixAvailable", converter: AWS::Inspector2::Converters::FixAvailable

    # If a finding discovered in your environment has an exploit available.
    member exploit_available : (AWS::Inspector2::ExploitAvailable | ::String), "exploitAvailable", converter: AWS::Inspector2::Converters::ExploitAvailable

    # The details of an exploit available for a finding discovered in your
    # environment.
    member exploitability_details : AWS::Inspector2::ExploitabilityDetails, "exploitabilityDetails"

    # Details about the code vulnerability identified in a Lambda function
    # used to filter findings.
    member code_vulnerability_details : AWS::Inspector2::CodeVulnerabilityDetails, "codeVulnerabilityDetails"

    # The finding's EPSS score.
    member epss : AWS::Inspector2::EpssDetails, "epss"

    define_shape_methods
  end

  # Details of the vulnerability identified in a finding.
  class FindingDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The finding ARN that the vulnerability details are associated with.
    member finding_arn : ::String, "findingArn"

    # The Cybersecurity and Infrastructure Security Agency (CISA) details
    # for a specific vulnerability.
    member cisa_data : AWS::Inspector2::CisaData, "cisaData"

    # The risk score of the vulnerability.
    member risk_score : ::Int32, "riskScore"

    # Information on the evidence of the vulnerability.
    member evidences : ::Array(AWS::Inspector2::Evidence), "evidences"

    # The MITRE adversary tactics, techniques, or procedures (TTPs)
    # associated with the vulnerability.
    member ttps : ::Array(::String), "ttps"

    # The known malware tools or kits that can exploit the vulnerability.
    member tools : ::Array(::String), "tools"

    # Contains information on when this exploit was observed.
    member exploit_observed : AWS::Inspector2::ExploitObserved, "exploitObserved"

    # The reference URLs for the vulnerability data.
    member reference_urls : ::Array(::String), "referenceUrls"

    # The Common Weakness Enumerations (CWEs) associated with the
    # vulnerability.
    member cwes : ::Array(::String), "cwes"

    # The Exploit Prediction Scoring System (EPSS) score of the
    # vulnerability.
    member epss_score : ::Float64, "epssScore", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Details about an error encountered when trying to return vulnerability
  # data for a finding.
  class FindingDetailsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The finding ARN that returned an error.
    member finding_arn : ::String, "findingArn", required: true

    # **Required.**
    # The error code.
    member error_code : (AWS::Inspector2::FindingDetailsErrorCode | ::String), "errorCode", converter: AWS::Inspector2::Converters::FindingDetailsErrorCode, required: true

    # **Required.**
    # The error message.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FindingDetailsErrorCode, FindingDetailsErrorCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {FindingDetailsNotFound, "FINDING_DETAILS_NOT_FOUND", ""},
    {InvalidInput, "INVALID_INPUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FindingStatus, FindingStatus,
    {Active, "ACTIVE", ""},
    {Suppressed, "SUPPRESSED", ""},
    {Closed, "CLOSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FindingType, FindingType,
    {NetworkReachability, "NETWORK_REACHABILITY", ""},
    {PackageVulnerability, "PACKAGE_VULNERABILITY", ""},
    {CodeVulnerability, "CODE_VULNERABILITY", ""},
  )

  # The details that define an aggregation based on finding type.
  class FindingTypeAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The finding type to aggregate.
    member finding_type : (AWS::Inspector2::AggregationFindingType | ::String), "findingType", converter: AWS::Inspector2::Converters::AggregationFindingType

    # The resource type to aggregate. For Google Cloud Platform (GCP)
    # resources, the resource type is `compute.googleapis.com/Instance`,
    # `cloudfunctions.googleapis.com/Function`, or
    # `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : (AWS::Inspector2::AggregationResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::AggregationResourceType

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::FindingTypeSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::FindingTypeSortBy

    define_shape_methods
  end

  # A response that contains the results of a finding type aggregation.
  class FindingTypeAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account associated with the
    # findings.
    member account_id : ::String, "accountId"

    # The value to sort results by.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The number of findings that have an exploit available.
    member exploit_available_count : ::Int64, "exploitAvailableCount"

    # Details about the number of fixes.
    member fix_available_count : ::Int64, "fixAvailableCount"

    # The cloud service provider associated with this finding type
    # aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : ::String, "cloudProvider"

    # The cloud account ID for the finding type aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # The cloud organization ID for the finding type aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The cloud Region associated with this finding type aggregation. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud infrastructure partition associated with this finding type
    # aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FindingTypeSortBy, FindingTypeSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FixAvailable, FixAvailable,
    {Yes, "YES", ""},
    {No, "NO", ""},
    {Partial, "PARTIAL", ""},
  )

  # Information about the Amazon Inspector free trial for an account.
  class FreeTrialAccountInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account associated with the Amazon Inspector free trial
    # information.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # Contains information about the Amazon Inspector free trial for an
    # account.
    member free_trial_info : ::Array(AWS::Inspector2::FreeTrialInfo), "freeTrialInfo", required: true

    define_shape_methods
  end

  # An object that contains information about the Amazon Inspector free
  # trial for an account.
  class FreeTrialInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of scan covered by the Amazon Inspector free trail.
    member type_ : (AWS::Inspector2::FreeTrialType | ::String), "type", converter: AWS::Inspector2::Converters::FreeTrialType, required: true

    # **Required.**
    # The date and time that the Amazon Inspector free trail started for a
    # given account.
    member start : ::Time, "start", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the Amazon Inspector free trail ends for a
    # given account.
    member end_ : ::Time, "end", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The order to sort results by.
    member status : (AWS::Inspector2::FreeTrialStatus | ::String), "status", converter: AWS::Inspector2::Converters::FreeTrialStatus, required: true

    # The cloud provider associated with the free trial information. Valid
    # values:
    #
    # - `AWS` – Amazon Web Services resources.
    # - `AZURE` – Microsoft Azure resources.
    # - `GCP` – Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::CloudProvider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::CloudProvider

    define_shape_methods
  end

  # Information about an error received while accessing free trail data for
  # an account.
  class FreeTrialInfoError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account associated with the Amazon Inspector free trial
    # information.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::Inspector2::FreeTrialInfoErrorCode | ::String), "code", converter: AWS::Inspector2::Converters::FreeTrialInfoErrorCode, required: true

    # **Required.**
    # The error message returned.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FreeTrialInfoErrorCode, FreeTrialInfoErrorCode,
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FreeTrialStatus, FreeTrialStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::FreeTrialType, FreeTrialType,
    {Ec2, "EC2", ""},
    {Ecr, "ECR", ""},
    {Lambda, "LAMBDA", ""},
    {LambdaCode, "LAMBDA_CODE", ""},
    {CodeRepository, "CODE_REPOSITORY", ""},
    {Vm, "VM", ""},
    {ContainerImage, "CONTAINER_IMAGE", ""},
    {ServerlessFunction, "SERVERLESS_FUNCTION", ""},
    {MachineImage, "MACHINE_IMAGE", ""},
  )

  # The scope of Google Cloud Platform (GCP) resources that Amazon Inspector
  # scans for a single scanning type, including the scope level, the
  # targeted resources, and the current state.
  class GcpCapabilityScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of scope: `ORGANIZATION`, which scans all projects in the GCP
    # organization, or `PROJECT`, which scans only the specified GCP
    # projects.
    member scope_type : (AWS::Inspector2::ScopeType | ::String), "scopeType", converter: AWS::Inspector2::Converters::ScopeType, required: true

    # The GCP project IDs to scan when `scopeType` is `PROJECT`. Not used
    # when `scopeType` is `ORGANIZATION`. Amazon Inspector scans the
    # organization of the Amazon Web Services Config connector.
    member scope_values : ::Array(::String), "scopeValues"

    # The current state of the scope configuration.
    member state : (AWS::Inspector2::ScopeState | ::String), "state", converter: AWS::Inspector2::Converters::ScopeState

    # The reason for the current state of the scope configuration.
    member state_reason : ::String, "stateReason"

    define_shape_methods
  end

  # The scope of Google Cloud Platform (GCP) resources to scan for a single
  # scanning type. Provide this as part of a `GcpScopeConfigurationInput`
  # when you create or update a connector.
  class GcpCapabilityScopeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of scope: `ORGANIZATION`, which scans all projects in the GCP
    # organization, or `PROJECT`, which scans only the specified GCP
    # projects.
    member scope_type : (AWS::Inspector2::ScopeType | ::String), "scopeType", converter: AWS::Inspector2::Converters::ScopeType, required: true

    # The GCP project IDs to scan. Required when `scopeType` is `PROJECT`.
    # Don't specify scope values when `scopeType` is `ORGANIZATION`. Amazon
    # Inspector scans the organization of the Amazon Web Services Config
    # connector.
    member scope_values : ::Array(::String), "scopeValues"

    define_shape_methods
  end

  # The configuration details specific to Google Cloud Platform (GCP) for
  # creating a connector, including the Amazon Web Services Config connector
  # association, scan scope, and locations to scan.
  class GcpProviderDetailCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Web Services Config connector to associate with
    # this connector.
    member aws_config_connector_arn : ::String, "awsConfigConnectorArn", required: true

    # **Required.**
    # The scope configuration that defines which GCP resources to scan.
    member scope_configuration : AWS::Inspector2::GcpScopeConfigurationInput, "scopeConfiguration", required: true

    # **Required.**
    # The GCP locations to scan, such as regions, zones, multi-regions, or
    # dual-regions. Specify `ALL` to scan all locations.
    member gcp_regions : ::Array(::String), "gcpRegions", required: true

    # Specifies whether to automatically install the VM scanner on connected
    # GCP resources. Defaults to `true`.
    member auto_install_vm_scanner : ::Bool, "autoInstallVMScanner", default: true

    define_shape_methods
  end

  # The configuration details specific to Google Cloud Platform (GCP) for
  # updating a connector, including the scan scope and locations to scan.
  class GcpProviderDetailUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated GCP locations to scan, such as regions, zones,
    # multi-regions, or dual-regions. Specify `ALL` to scan all locations.
    member gcp_regions : ::Array(::String), "gcpRegions"

    # The updated scope configuration that defines which GCP resources to
    # scan.
    member scope_configuration : AWS::Inspector2::GcpScopeConfigurationInput, "scopeConfiguration"

    # Specifies whether to automatically install the VM scanner on connected
    # GCP resources.
    member auto_install_vm_scanner : ::Bool, "autoInstallVMScanner"

    define_shape_methods
  end

  # The scope of Google Cloud Platform (GCP) resources that Amazon Inspector
  # scans, defined separately for VM, container image, and serverless
  # scanning. Returned as part of a connector's configuration.
  class GcpScopeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scope configuration for VM scanning.
    member vm_scanning : AWS::Inspector2::GcpCapabilityScope, "vmScanning"

    # The scope configuration for container image scanning.
    member container_image_scanning : AWS::Inspector2::GcpCapabilityScope, "containerImageScanning"

    # The scope configuration for serverless scanning.
    member serverless_scanning : AWS::Inspector2::GcpCapabilityScope, "serverlessScanning"

    define_shape_methods
  end

  # The scope of Google Cloud Platform (GCP) resources to scan, defined
  # separately for VM, container image, and serverless scanning. Provide
  # this when you create or update a GCP connector.
  class GcpScopeConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scope configuration input for VM scanning.
    member vm_scanning : AWS::Inspector2::GcpCapabilityScopeInput, "vmScanning"

    # The scope configuration input for container image scanning.
    member container_image_scanning : AWS::Inspector2::GcpCapabilityScopeInput, "containerImageScanning"

    # The scope configuration input for serverless scanning.
    member serverless_scanning : AWS::Inspector2::GcpCapabilityScopeInput, "serverlessScanning"

    define_shape_methods
  end

  class GetCisScanReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan ARN.
    member scan_arn : ::String, "scanArn", required: true

    # The target accounts.
    member target_accounts : ::Array(::String), "targetAccounts"

    # The format of the report. Valid values are `PDF` and `CSV`. If no
    # value is specified, the report format defaults to `PDF`.
    member report_format : (AWS::Inspector2::CisReportFormat | ::String), "reportFormat", converter: AWS::Inspector2::Converters::CisReportFormat

    define_shape_methods
  end

  class GetCisScanReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL where a PDF or CSV of the CIS scan report can be downloaded.
    member url : ::String, "url"

    # The status.
    member status : (AWS::Inspector2::CisReportStatus | ::String), "status", converter: AWS::Inspector2::Converters::CisReportStatus

    define_shape_methods
  end

  class GetCisScanResultDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan ARN.
    member scan_arn : ::String, "scanArn", required: true

    # **Required.**
    # The target resource ID.
    member target_resource_id : ::String, "targetResourceId", required: true

    # **Required.**
    # The account ID.
    member account_id : ::String, "accountId", required: true

    # The filter criteria.
    member filter_criteria : AWS::Inspector2::CisScanResultDetailsFilterCriteria, "filterCriteria"

    # The sort by order.
    member sort_by : (AWS::Inspector2::CisScanResultDetailsSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::CisScanResultDetailsSortBy

    # The sort order.
    member sort_order : (AWS::Inspector2::CisSortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::CisSortOrder

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of CIS scan result details to be returned in a
    # single page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetCisScanResultDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scan result details.
    member scan_result_details : ::Array(AWS::Inspector2::CisScanResultDetails), "scanResultDetails"

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetClustersForImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource Id for the Amazon ECR image.
    member filter : AWS::Inspector2::ClusterForImageFilterCriteria, "filter", required: true

    # The maximum number of results to be returned in a single page of
    # results.
    member max_results : ::Int32, "maxResults"

    # The pagination token from a previous request used to retrieve the next
    # page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetClustersForImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unit of work inside of a cluster, which can include metadata about
    # the cluster.
    member cluster : ::Array(AWS::Inspector2::ClusterInformation), "cluster", required: true

    # The pagination token from a previous request used to retrieve the next
    # page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetCodeSecurityIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the code security integration to
    # retrieve.
    member integration_arn : ::String, "integrationArn", required: true

    # The tags associated with the code security integration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetCodeSecurityIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the code security integration.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The name of the code security integration.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of repository provider for the integration.
    member type_ : (AWS::Inspector2::IntegrationType | ::String), "type", converter: AWS::Inspector2::Converters::IntegrationType, required: true

    # **Required.**
    # The current status of the code security integration.
    member status : (AWS::Inspector2::IntegrationStatus | ::String), "status", converter: AWS::Inspector2::Converters::IntegrationStatus, required: true

    # **Required.**
    # The reason for the current status of the code security integration.
    member status_reason : ::String, "statusReason", required: true

    # **Required.**
    # The timestamp when the code security integration was created.
    member created_on : ::Time, "createdOn", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the code security integration was last updated.
    member last_update_on : ::Time, "lastUpdateOn", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The URL used to authorize the integration with the repository
    # provider. This is only returned if reauthorization is required to fix
    # a connection issue. Otherwise, it is null.
    member authorization_url : ::String, "authorizationUrl"

    # The VPC configuration associated with the integration, if it connects
    # to a repository provider in a private network.
    member vpc_configuration : AWS::Inspector2::CodeSecurityIntegrationVpcConfiguration, "vpcConfiguration"

    # The URL of the self-managed GitLab or GitHub Enterprise Server
    # instance associated with the integration.
    member instance_url : ::String, "instanceUrl"

    # The tags associated with the code security integration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_arn="
      @integration_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", created_on="
      @created_on.inspect(io)
      io << ", last_update_on="
      @last_update_on.inspect(io)
      io << ", authorization_url="
      io << "[REDACTED]"
      io << ", vpc_configuration="
      io << "[REDACTED]"
      io << ", instance_url="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetCodeSecurityScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration to retrieve.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    define_shape_methods
  end

  class GetCodeSecurityScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn"

    # The name of the scan configuration.
    member name : ::String, "name"

    # The configuration settings for the code security scan.
    member configuration : AWS::Inspector2::CodeSecurityScanConfiguration, "configuration"

    # The security level for the scan configuration.
    member level : (AWS::Inspector2::ConfigurationLevel | ::String), "level", converter: AWS::Inspector2::Converters::ConfigurationLevel

    # The scope settings that define which repositories will be scanned. If
    # the `ScopeSetting` parameter is `ALL` the scan configuration applies
    # to all existing and future projects imported into Amazon Inspector.
    member scope_settings : AWS::Inspector2::ScopeSettings, "scopeSettings"

    # The timestamp when the scan configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the scan configuration was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags associated with the scan configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetCodeSecurityScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource identifier for the code repository that was scanned.
    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource, required: true

    # **Required.**
    # The unique identifier of the scan to retrieve.
    member scan_id : ::String, "scanId", required: true

    define_shape_methods
  end

  class GetCodeSecurityScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the scan.
    member scan_id : ::String, "scanId"

    # The resource identifier for the code repository that was scanned.
    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource

    # The Amazon Web Services account ID associated with the scan.
    member account_id : ::String, "accountId"

    # The current status of the scan.
    member status : (AWS::Inspector2::CodeScanStatus | ::String), "status", converter: AWS::Inspector2::Converters::CodeScanStatus

    # The reason for the current status of the scan.
    member status_reason : ::String, "statusReason"

    # The timestamp when the scan was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the scan was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the last commit that was scanned. This is only
    # returned if the scan was successful or skipped.
    member last_commit_id : ::String, "lastCommitId"

    define_shape_methods
  end

  class GetConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The 12-digit Amazon Web Services account ID of the member account
    # whose scan configuration you want to retrieve. When specified, you
    # must be the delegated administrator for this member account. If not
    # specified, the operation returns your own configuration.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  class GetConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies how the ECR automated re-scan duration is currently
    # configured for your environment.
    member ecr_configuration : AWS::Inspector2::EcrConfigurationState, "ecrConfiguration"

    # Specifies how the Amazon EC2 automated scan mode is currently
    # configured for your environment.
    member ec2_configuration : AWS::Inspector2::Ec2ConfigurationState, "ec2Configuration"

    # The current state of the Amazon Machine Image (AMI) scan configuration
    # for the account.
    member ami_configuration : AWS::Inspector2::AmiConfigurationState, "amiConfiguration"

    define_shape_methods
  end

  class GetDelegatedAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDelegatedAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID of the Amazon Inspector delegated
    # administrator.
    member delegated_admin : AWS::Inspector2::DelegatedAdmin, "delegatedAdmin"

    define_shape_methods
  end

  class GetEc2DeepInspectionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetEc2DeepInspectionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Inspector deep inspection custom paths for your account.
    member package_paths : ::Array(::String), "packagePaths"

    # The Amazon Inspector deep inspection custom paths for your
    # organization.
    member org_package_paths : ::Array(::String), "orgPackagePaths"

    # The activation status of Amazon Inspector deep inspection in your
    # account.
    member status : (AWS::Inspector2::Ec2DeepInspectionStatus | ::String), "status", converter: AWS::Inspector2::Converters::Ec2DeepInspectionStatus

    # An error message explaining why Amazon Inspector deep inspection
    # configurations could not be retrieved for your account.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class GetEncryptionKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan type the key encrypts.
    member scan_type : (AWS::Inspector2::ScanType | ::String), "scanType", converter: AWS::Inspector2::Converters::ScanType, ignore_serialize: true, required: true, http: {location: :query, wire: "scanType"}

    # **Required.**
    # The resource type the key encrypts.
    member resource_type : (AWS::Inspector2::ResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  class GetEncryptionKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A kms key ID.
    member kms_key_id : ::String, "kmsKeyId", required: true

    define_shape_methods
  end

  class GetFindingsReportStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the report to retrieve the status of.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  class GetFindingsReportStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the report.
    member report_id : ::String, "reportId"

    # The status of the report.
    member status : (AWS::Inspector2::ExternalReportStatus | ::String), "status", converter: AWS::Inspector2::Converters::ExternalReportStatus

    # The error code of the report.
    member error_code : (AWS::Inspector2::ReportingErrorCode | ::String), "errorCode", converter: AWS::Inspector2::Converters::ReportingErrorCode

    # The error message of the report.
    member error_message : ::String, "errorMessage"

    # The destination of the report.
    member destination : AWS::Inspector2::Destination, "destination"

    # The filter criteria associated with the report.
    member filter_criteria : AWS::Inspector2::FilterCriteria, "filterCriteria"

    define_shape_methods
  end

  class GetMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the member account to retrieve
    # information on.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  class GetMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the retrieved member account.
    member member : AWS::Inspector2::Member, "member"

    define_shape_methods
  end

  class GetOnDemandScanStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource whose on-demand scan status is being requested.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The unique identifier of the on-demand scan whose status is being
    # requested.
    member scan_id : ::String, "scanId", required: true

    # **Required.**
    # The type of the resource whose on-demand scan status is being
    # requested.
    member resource_type : (AWS::Inspector2::OnDemandResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::OnDemandResourceType, required: true

    define_shape_methods
  end

  class GetOnDemandScanStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the on-demand scan.
    member scan_id : ::String, "scanId", required: true

    # **Required.**
    # The ID of the resource that was scanned.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The type of the resource that was scanned.
    member resource_type : (AWS::Inspector2::OnDemandResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::OnDemandResourceType, required: true

    # **Required.**
    # The current status of the on-demand scan.
    member scan_status : (AWS::Inspector2::OnDemandScanStatus | ::String), "scanStatus", converter: AWS::Inspector2::Converters::OnDemandScanStatus, required: true

    # **Required.**
    # The date and time, in ISO 8601 format, when the on-demand scan
    # started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reason associated with the current on-demand scan status.
    member scan_status_reason : (AWS::Inspector2::OnDemandScanStatusReason | ::String), "scanStatusReason", converter: AWS::Inspector2::Converters::OnDemandScanStatusReason

    # The date and time, in ISO 8601 format, when the on-demand scan
    # completed. This field is absent if the scan has not completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetSbomExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The report ID of the SBOM export to get details for.
    member report_id : ::String, "reportId", required: true

    define_shape_methods
  end

  class GetSbomExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The report ID of the software bill of materials (SBOM) report.
    member report_id : ::String, "reportId"

    # The format of the software bill of materials (SBOM) report.
    member format : (AWS::Inspector2::SbomReportFormat | ::String), "format", converter: AWS::Inspector2::Converters::SbomReportFormat

    # The status of the software bill of materials (SBOM) report.
    member status : (AWS::Inspector2::ExternalReportStatus | ::String), "status", converter: AWS::Inspector2::Converters::ExternalReportStatus

    # An error code.
    member error_code : (AWS::Inspector2::ReportingErrorCode | ::String), "errorCode", converter: AWS::Inspector2::Converters::ReportingErrorCode

    # An error message.
    member error_message : ::String, "errorMessage"

    # Contains details of the Amazon S3 bucket and KMS key used to export
    # findings
    member s3_destination : AWS::Inspector2::Destination, "s3Destination"

    # Contains details about the resource filter criteria used for the
    # software bill of materials (SBOM) report.
    member filter_criteria : AWS::Inspector2::ResourceFilterCriteria, "filterCriteria"

    define_shape_methods
  end

  # Contains the details required to register the GitHub App on the GitHub
  # Enterprise Server instance.
  class GitHubEnterpriseServerAppRegistrationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The manifest code used to register the GitHub App on the GitHub
    # Enterprise Server instance.
    member manifest_code : ::String, "manifestCode", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " manifest_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::GroupKey, GroupKey,
    {ScanStatusCode, "SCAN_STATUS_CODE", ""},
    {ScanStatusReason, "SCAN_STATUS_REASON", ""},
    {AccountId, "ACCOUNT_ID", ""},
    {ResourceType, "RESOURCE_TYPE", ""},
    {EcrRepositoryName, "ECR_REPOSITORY_NAME", ""},
    {Provider, "PROVIDER", ""},
    {ProviderAccountId, "PROVIDER_ACCOUNT_ID", ""},
    {ProviderRegion, "PROVIDER_REGION", ""},
    {ProviderOrgId, "PROVIDER_ORG_ID", ""},
  )

  # Contains details about a container image involved in a finding.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository the container image resides in.
    member repository_name : ::String, "repositoryName"

    # The registry for the container image.
    member registry : ::String, "registry"

    # The image tags attached to the container image.
    member image_tags : ::Array(::String), "imageTags"

    # The image digest of the container image.
    member image_digest : ::String, "imageDigest"

    # The date and time the container image was pushed.
    member pushed_at : ::Time, "pushedAt", converter: AWS::JSON::EpochSecondsConverter

    # The architecture of the container image.
    member architecture : ::String, "architecture"

    # The author of the container image.
    member author : ::String, "author"

    # The number of times the container image is in use.
    member in_use_count : ::Int64, "inUseCount"

    # The last time the container image was in use.
    member last_in_use_at : ::Time, "lastInUseAt", converter: AWS::JSON::EpochSecondsConverter

    # The platform of the container image.
    member platform : ::String, "platform"

    define_shape_methods
  end

  # The details that define an aggregation based on container image layers.
  class ImageLayerAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The repository associated with the container image hosting the layers.
    member repositories : ::Array(AWS::Inspector2::StringFilter), "repositories"

    # The ID of the container image layer.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The hashes associated with the layers.
    member layer_hashes : ::Array(AWS::Inspector2::StringFilter), "layerHashes"

    # The cloud providers to aggregate findings for. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_providers : ::Array(AWS::Inspector2::StringFilter), "cloudProviders"

    # The cloud account IDs to aggregate findings for.
    member cloud_account_ids : ::Array(AWS::Inspector2::StringFilter), "cloudAccountIds"

    # The cloud organization IDs to aggregate findings for.
    member cloud_org_ids : ::Array(AWS::Inspector2::StringFilter), "cloudOrgIds"

    # The cloud regions to aggregate findings for. The value format depends
    # on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_regions : ::Array(AWS::Inspector2::StringFilter), "cloudRegions"

    # The cloud partitions to aggregate findings for. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partitions : ::Array(AWS::Inspector2::StringFilter), "cloudPartitions"

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::ImageLayerSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::ImageLayerSortBy

    define_shape_methods
  end

  # A response that contains the results of a finding aggregation by image
  # layer.
  class ImageLayerAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository the layer resides in.
    member repository : ::String, "repository", required: true

    # **Required.**
    # The resource ID of the container image layer.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The layer hash.
    member layer_hash : ::String, "layerHash", required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the container
    # image hosting the layer image.
    member account_id : ::String, "accountId", required: true

    # The cloud service provider associated with this image layer
    # aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : ::String, "cloudProvider"

    # The cloud account ID for the image layer aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # The cloud organization ID for the image layer aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The cloud Region associated with this image layer aggregation. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud infrastructure partition associated with this image layer
    # aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    # An object that represents the count of matched findings per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ImageLayerSortBy, ImageLayerSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # The inheritance behavior for a scan-type configuration. Used with
  # `UpdateConfigurationInheritance` to reset a member account's
  # configuration to inherit from the delegated administrator. The only
  # valid value is `INHERIT_FROM_ADMIN`, which resets the member account's
  # configuration so that it inherits scan settings from the delegated
  # administrator.
  ::AWS::Core.define_aws_enum(::AWS::Inspector2::InheritanceMode, InheritanceMode,
    {InheritFromAdmin, "INHERIT_FROM_ADMIN", ""},
  )

  # Information about the Amazon Inspector score given to a finding.
  class InspectorScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the CVSS score given to a
    # finding.
    member adjusted_cvss : AWS::Inspector2::CvssScoreDetails, "adjustedCvss"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::IntegrationStatus, IntegrationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Disabling, "DISABLING", ""},
    {EstablishingConnectionInProgress, "ESTABLISHING_CONNECTION_IN_PROGRESS", ""},
    {EstablishingConnectionCompleted, "ESTABLISHING_CONNECTION_COMPLETED", ""},
    {EstablishingConnectionFailed, "ESTABLISHING_CONNECTION_FAILED", ""},
    {PendingManifestCode, "PENDING_MANIFEST_CODE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::IntegrationType, IntegrationType,
    {GitlabSelfManaged, "GITLAB_SELF_MANAGED", ""},
    {Github, "GITHUB", ""},
    {GithubEnterpriseServer, "GITHUB_ENTERPRISE_SERVER", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request has failed due to an internal failure of the Amazon
  # Inspector service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # The details that define a findings aggregation based on Amazon Web
  # Services Lambda functions.
  class LambdaFunctionAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The resource IDs to include in the aggregation results.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The Amazon Web Services Lambda function names to include in the
    # aggregation results.
    member function_names : ::Array(AWS::Inspector2::StringFilter), "functionNames"

    # Returns findings aggregated by Amazon Web Services Lambda function
    # runtime environments.
    member runtimes : ::Array(AWS::Inspector2::StringFilter), "runtimes"

    # The tags to include in the aggregation results.
    member function_tags : ::Array(AWS::Inspector2::MapFilter), "functionTags"

    # The order to use for sorting the results.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The finding severity to use for sorting the results.
    member sort_by : (AWS::Inspector2::LambdaFunctionSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::LambdaFunctionSortBy

    define_shape_methods
  end

  # A response that contains the results of an Amazon Web Services Lambda
  # function finding aggregation.
  class LambdaFunctionAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource IDs included in the aggregation results.
    member resource_id : ::String, "resourceId", required: true

    # The Amazon Web Services Lambda function names included in the
    # aggregation results.
    member function_name : ::String, "functionName"

    # The runtimes included in the aggregation results.
    member runtime : ::String, "runtime"

    # The tags included in the aggregation results.
    member lambda_tags : ::Hash(::String, ::String), "lambdaTags"

    # The ID of the Amazon Web Services account that owns the Amazon Web
    # Services Lambda function.
    member account_id : ::String, "accountId"

    # An object that contains the counts of aggregated finding per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The date that the Amazon Web Services Lambda function included in the
    # aggregation results was last changed.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The Amazon Web Services Lambda function metadata.
  class LambdaFunctionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource tags on an Amazon Web Services Lambda function.
    member function_tags : ::Hash(::String, ::String), "functionTags"

    # The layers for an Amazon Web Services Lambda function. A Lambda
    # function can have up to five layers.
    member layers : ::Array(::String), "layers"

    # The name of a function.
    member function_name : ::String, "functionName"

    # An Amazon Web Services Lambda function's runtime.
    member runtime : (AWS::Inspector2::Runtime | ::String), "runtime", converter: AWS::Inspector2::Converters::Runtime

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::LambdaFunctionSortBy, LambdaFunctionSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # The details that define a findings aggregation based on an Amazon Web
  # Services Lambda function's layers.
  class LambdaLayerAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The names of the Amazon Web Services Lambda functions associated with
    # the layers.
    member function_names : ::Array(AWS::Inspector2::StringFilter), "functionNames"

    # The resource IDs for the Amazon Web Services Lambda function layers.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Lambda
    # function layer.
    member layer_arns : ::Array(AWS::Inspector2::StringFilter), "layerArns"

    # The order to use for sorting the results.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The finding severity to use for sorting the results.
    member sort_by : (AWS::Inspector2::LambdaLayerSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::LambdaLayerSortBy

    define_shape_methods
  end

  # A response that contains the results of an Amazon Web Services Lambda
  # function layer finding aggregation.
  class LambdaLayerAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the Amazon Web Services Lambda functions associated with
    # the layers.
    member function_name : ::String, "functionName", required: true

    # **Required.**
    # The Resource ID of the Amazon Web Services Lambda function layer.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Lambda
    # function layer.
    member layer_arn : ::String, "layerArn", required: true

    # **Required.**
    # The account ID of the Amazon Web Services Lambda function layer.
    member account_id : ::String, "accountId", required: true

    # An object that contains the counts of aggregated finding per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::LambdaLayerSortBy, LambdaLayerSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  # The VPC security groups and subnets that are attached to an Amazon Web
  # Services Lambda function. For more information, see [VPC
  # Settings](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
  class LambdaVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of VPC subnet IDs.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The VPC security groups and subnets that are attached to an Amazon Web
    # Services Lambda function. For more information, see [VPC
    # Settings](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    define_shape_methods
  end

  class ListAccountPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The service scan type to check permissions for.
    member service : (AWS::Inspector2::Service | ::String), "service", converter: AWS::Inspector2::Converters::Service

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the NextToken value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAccountPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details on the permissions an account has to configure Amazon
    # Inspector.
    member permissions : ::Array(AWS::Inspector2::Permission), "permissions", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A list of CIS scan configurations filter criteria.
  class ListCisScanConfigurationsFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of scan name filters.
    member scan_name_filters : ::Array(AWS::Inspector2::CisStringFilter), "scanNameFilters"

    # The list of target resource tag filters.
    member target_resource_tag_filters : ::Array(AWS::Inspector2::TagFilter), "targetResourceTagFilters"

    # The list of scan configuration ARN filters.
    member scan_configuration_arn_filters : ::Array(AWS::Inspector2::CisStringFilter), "scanConfigurationArnFilters"

    define_shape_methods
  end

  class ListCisScanConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIS scan configuration filter criteria.
    member filter_criteria : AWS::Inspector2::ListCisScanConfigurationsFilterCriteria, "filterCriteria"

    # The CIS scan configuration sort by order.
    member sort_by : (AWS::Inspector2::CisScanConfigurationsSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::CisScanConfigurationsSortBy

    # The CIS scan configuration sort order order.
    member sort_order : (AWS::Inspector2::CisSortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::CisSortOrder

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of CIS scan configurations to be returned in a
    # single page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCisScanConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CIS scan configuration scan configurations.
    member scan_configurations : ::Array(AWS::Inspector2::CisScanConfiguration), "scanConfigurations"

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCisScanResultsAggregatedByChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan ARN.
    member scan_arn : ::String, "scanArn", required: true

    # The filter criteria.
    member filter_criteria : AWS::Inspector2::CisScanResultsAggregatedByChecksFilterCriteria, "filterCriteria"

    # The sort by order.
    member sort_by : (AWS::Inspector2::CisScanResultsAggregatedByChecksSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::CisScanResultsAggregatedByChecksSortBy

    # The sort order.
    member sort_order : (AWS::Inspector2::CisSortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::CisSortOrder

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of scan results aggregated by checks to be returned
    # in a single page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCisScanResultsAggregatedByChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The check aggregations.
    member check_aggregations : ::Array(AWS::Inspector2::CisCheckAggregation), "checkAggregations"

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCisScanResultsAggregatedByTargetResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan ARN.
    member scan_arn : ::String, "scanArn", required: true

    # The filter criteria.
    member filter_criteria : AWS::Inspector2::CisScanResultsAggregatedByTargetResourceFilterCriteria, "filterCriteria"

    # The sort by order.
    member sort_by : (AWS::Inspector2::CisScanResultsAggregatedByTargetResourceSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::CisScanResultsAggregatedByTargetResourceSortBy

    # The sort order.
    member sort_order : (AWS::Inspector2::CisSortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::CisSortOrder

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of scan results aggregated by a target resource to
    # be returned in a single page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCisScanResultsAggregatedByTargetResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource aggregations.
    member target_resource_aggregations : ::Array(AWS::Inspector2::CisTargetResourceAggregation), "targetResourceAggregations"

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ListCisScansDetailLevel, ListCisScansDetailLevel,
    {Organization, "ORGANIZATION", ""},
    {Member, "MEMBER", ""},
  )

  # A list of CIS scans filter criteria.
  class ListCisScansFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of scan name filters.
    member scan_name_filters : ::Array(AWS::Inspector2::CisStringFilter), "scanNameFilters"

    # The list of target resource tag filters.
    member target_resource_tag_filters : ::Array(AWS::Inspector2::TagFilter), "targetResourceTagFilters"

    # The list of target resource ID filters.
    member target_resource_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "targetResourceIdFilters"

    # The list of scan status filters.
    member scan_status_filters : ::Array(AWS::Inspector2::CisScanStatusFilter), "scanStatusFilters"

    # The list of scan at filters.
    member scan_at_filters : ::Array(AWS::Inspector2::CisDateFilter), "scanAtFilters"

    # The list of scan configuration ARN filters.
    member scan_configuration_arn_filters : ::Array(AWS::Inspector2::CisStringFilter), "scanConfigurationArnFilters"

    # The list of scan ARN filters.
    member scan_arn_filters : ::Array(AWS::Inspector2::CisStringFilter), "scanArnFilters"

    # The list of scheduled by filters.
    member scheduled_by_filters : ::Array(AWS::Inspector2::CisStringFilter), "scheduledByFilters"

    # The list of failed checks filters.
    member failed_checks_filters : ::Array(AWS::Inspector2::CisNumberFilter), "failedChecksFilters"

    # The list of target account ID filters.
    member target_account_id_filters : ::Array(AWS::Inspector2::CisStringFilter), "targetAccountIdFilters"

    define_shape_methods
  end

  class ListCisScansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIS scan filter criteria.
    member filter_criteria : AWS::Inspector2::ListCisScansFilterCriteria, "filterCriteria"

    # The detail applied to the CIS scan.
    member detail_level : (AWS::Inspector2::ListCisScansDetailLevel | ::String), "detailLevel", converter: AWS::Inspector2::Converters::ListCisScansDetailLevel

    # The CIS scans sort by order.
    member sort_by : (AWS::Inspector2::ListCisScansSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::ListCisScansSortBy

    # The CIS scans sort order.
    member sort_order : (AWS::Inspector2::CisSortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::CisSortOrder

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to be returned.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCisScansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CIS scans.
    member scans : ::Array(AWS::Inspector2::CisScan), "scans"

    # The pagination token from a previous request that's used to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ListCisScansSortBy, ListCisScansSortBy,
    {Status, "STATUS", ""},
    {ScheduledBy, "SCHEDULED_BY", ""},
    {ScanStartDate, "SCAN_START_DATE", ""},
    {FailedChecks, "FAILED_CHECKS", ""},
  )

  class ListCodeSecurityIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the NextToken value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCodeSecurityIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of code security integration summaries.
    member integrations : ::Array(AWS::Inspector2::CodeSecurityIntegrationSummary), "integrations"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the NextToken value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCodeSecurityScanConfigurationAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration to list
    # associations for.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in the response. If your
    # request would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCodeSecurityScanConfigurationAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of associations between code repositories and scan
    # configurations.
    member associations : ::Array(AWS::Inspector2::CodeSecurityScanConfigurationAssociationSummary), "associations"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCodeSecurityScanConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the NextToken value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCodeSecurityScanConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of code security scan configuration summaries.
    member configurations : ::Array(AWS::Inspector2::CodeSecurityScanConfigurationSummary), "configurations"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the NextToken value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectorScanConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of Amazon Web Services Config connector ARNs to filter
    # results.
    member aws_config_connector_arns : ::Array(::String), "awsConfigConnectorArns"

    # The maximum number of results to return in a single call. Valid range
    # is 1 to 50. To retrieve the remaining results, make another request
    # with the `nextToken` value returned from this request.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results. Set this value to null for the
    # first request. For subsequent calls, use the `nextToken` value
    # returned from the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_config_connector_arns="
      @aws_config_connector_arns.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListConnectorScanConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of scan configuration items.
    member scan_configurations : ::Array(AWS::Inspector2::ConnectorScanConfigurationItem), "scanConfigurations", required: true

    # A pagination token. If this value is not null, there are additional
    # results available. Use this token in the `nextToken` parameter of a
    # subsequent request to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " scan_configurations="
      @scan_configurations.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another request with the `nextToken` value
    # returned from this request.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results. Set this value to null for the
    # first request. For subsequent calls, use the `nextToken` value
    # returned from the previous request.
    member next_token : ::String, "nextToken"

    # The filter criteria to apply to the list of connectors.
    member filter_criteria : AWS::Inspector2::ConnectorFilterCriteria, "filterCriteria"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", filter_criteria="
      @filter_criteria.inspect(io)
      io << ">"
    end
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of connectors.
    member items : ::Array(AWS::Inspector2::Connector), "items", required: true

    # A pagination token. If this value is not null, there are additional
    # results available. Use this token in the `nextToken` parameter of a
    # subsequent request to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      @items.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListCoverageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    # An object that contains details on the filters to apply to the
    # coverage data for your environment.
    member filter_criteria : AWS::Inspector2::CoverageFilterCriteria, "filterCriteria"

    define_shape_methods
  end

  class ListCoverageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    # An object that contains details on the covered resources in your
    # environment.
    member covered_resources : ::Array(AWS::Inspector2::CoveredResource), "coveredResources"

    define_shape_methods
  end

  class ListCoverageStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains details on the filters to apply to the
    # coverage data for your environment.
    member filter_criteria : AWS::Inspector2::CoverageFilterCriteria, "filterCriteria"

    # The value to group the results by. For multi-cloud resources, use
    # `PROVIDER`, `PROVIDER_ACCOUNT_ID` (Azure subscription ID or Google
    # Cloud Platform (GCP) project ID), `PROVIDER_ORG_ID` (Azure tenant ID
    # or Google Cloud Platform (GCP) organization ID), or `PROVIDER_REGION`.
    member group_by : (AWS::Inspector2::GroupKey | ::String), "groupBy", converter: AWS::Inspector2::Converters::GroupKey

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCoverageStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number for all groups.
    member total_counts : ::Int64, "totalCounts", required: true

    # An array with the number for each group.
    member counts_by_group : ::Array(AWS::Inspector2::Counts), "countsByGroup"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDelegatedAdminAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDelegatedAdminAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the Amazon Inspector delegated administrator of your
    # organization.
    member delegated_admin_accounts : ::Array(AWS::Inspector2::DelegatedAdminAccount), "delegatedAdminAccounts"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFiltersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon resource number (ARN) of the filter.
    member arns : ::Array(::String), "arns"

    # The action the filter applies to matched findings.
    member action : (AWS::Inspector2::FilterAction | ::String), "action", converter: AWS::Inspector2::Converters::FilterAction

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFiltersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details on the filters associated with your account.
    member filters : ::Array(AWS::Inspector2::Filter), "filters", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingAggregationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the aggregation request.
    member aggregation_type : (AWS::Inspector2::AggregationType | ::String), "aggregationType", converter: AWS::Inspector2::Converters::AggregationType, required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # The Amazon Web Services account IDs to retrieve finding aggregation
    # data for.
    member account_ids : ::Array(AWS::Inspector2::StringFilter), "accountIds"

    # Details of the aggregation request that is used to filter your
    # aggregation results.
    member aggregation_request : AWS::Inspector2::AggregationRequest::Type, "aggregationRequest", converter: AWS::Inspector2::AggregationRequest

    define_shape_methods
  end

  class ListFindingAggregationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of aggregation to perform.
    member aggregation_type : (AWS::Inspector2::AggregationType | ::String), "aggregationType", converter: AWS::Inspector2::Converters::AggregationType, required: true

    # Objects that contain the results of an aggregation operation.
    member responses : ::Array(AWS::Inspector2::AggregationResponse::Type), "responses", converter: AWS::Inspector2::AggregationResponse::JSONArrayConverter

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    # Details on the filters to apply to your finding results.
    member filter_criteria : AWS::Inspector2::FilterCriteria, "filterCriteria"

    # Details on the sort criteria to apply to your finding results.
    member sort_criteria : AWS::Inspector2::SortCriteria, "sortCriteria"

    define_shape_methods
  end

  class ListFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    # Contains details on the findings in your environment.
    member findings : ::Array(AWS::Inspector2::Finding), "findings"

    define_shape_methods
  end

  class ListMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to list only currently associated members if `True`
    # or to list all members within the organization if `False`.
    member only_associated : ::Bool, "onlyAssociated"

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details for each member account.
    member members : ::Array(AWS::Inspector2::Member), "members"

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOnDemandScansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource whose on-demand scans are being listed.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The type of the resource whose on-demand scans are being listed.
    member resource_type : (AWS::Inspector2::OnDemandResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::OnDemandResourceType, required: true

    # The maximum number of results to return in a single page of the
    # response.
    member max_results : ::Int32, "maxResults"

    # A pagination token from a previous response used to retrieve the next
    # page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOnDemandScansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of on-demand scans that match the request.
    member items : ::Array(AWS::Inspector2::OnDemandScan), "items", required: true

    # A pagination token to use in a subsequent request to retrieve the next
    # page of results. This field is absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource number (ARN) of the resource to list tags of.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListUsageTotalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results the response can return. If your request
    # would return more than the maximum the response will return a
    # `nextToken` value, use this value when you call the action again to
    # get the remaining results.
    member max_results : ::Int32, "maxResults"

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. If your response returns more than the
    # `maxResults` maximum value it will also return a `nextToken` value.
    # For subsequent calls, use the `nextToken` value returned from the
    # previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken"

    # The Amazon Web Services account IDs to retrieve usage totals for.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class ListUsageTotalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    # An object with details on the total usage for the requested account.
    member totals : ::Array(AWS::Inspector2::UsageTotal), "totals"

    define_shape_methods
  end

  # Contains details about an Amazon Machine Image (AMI) that Amazon
  # Inspector scanned directly.
  class MachineImageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the machine image, for example `ami-0abcdef1234567890`.
    member machine_image_id : ::String, "machineImageId", required: true

    # The name of the machine image.
    member name : ::String, "name"

    # The ID of the account that owns the machine image.
    member owner_account_id : ::String, "ownerAccountId"

    # The operating system platform of the machine image.
    member platform : ::String, "platform"

    # The CPU architecture of the machine image, for example `x86_64` or
    # `arm64`.
    member architecture : (AWS::Inspector2::Architecture | ::String), "architecture", converter: AWS::Inspector2::Converters::Architecture

    # The date and time that the machine image was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The state of the machine image, for example `available`, `pending`, or
    # `deregistered`.
    member state : ::String, "state"

    # Indicates whether the machine image is shared publicly.
    member is_public : ::Bool, "isPublic"

    # The root device type of the machine image, either `ebs` or
    # `instance-store`.
    member root_device_type : ::String, "rootDeviceType"

    # The virtualization type of the machine image, either `hvm` or
    # `paravirtual`.
    member virtualization_type : ::String, "virtualizationType"

    # The ID of the Amazon EC2 instance that the machine image was created
    # from, if available.
    member source_resource_id : ::String, "sourceResourceId"

    define_shape_methods
  end

  # Contains metadata about a machine image associated with a covered
  # resource.
  class MachineImageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the machine image.
    member tags : ::Hash(::String, ::String), "tags"

    # The platform of the machine image.
    member platform : (AWS::Inspector2::MachineImagePlatform | ::String), "platform", converter: AWS::Inspector2::Converters::MachineImagePlatform

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::MachineImagePlatform, MachineImagePlatform,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::MapComparison, MapComparison,
    {Equals, "EQUALS", ""},
  )

  # An object that describes details of a map filter.
  class MapFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use when comparing values in the filter.
    member comparison : (AWS::Inspector2::MapComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::MapComparison, required: true

    # **Required.**
    # The tag key used in the filter.
    member key : ::String, "key", required: true

    # The tag value used in the filter.
    member value : ::String, "value"

    define_shape_methods
  end

  # Details on a member account in your organization.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID of the member account.
    member account_id : ::String, "accountId"

    # The status of the member account.
    member relationship_status : (AWS::Inspector2::RelationshipStatus | ::String), "relationshipStatus", converter: AWS::Inspector2::Converters::RelationshipStatus

    # The Amazon Web Services account ID of the Amazon Inspector delegated
    # administrator for this member account.
    member delegated_admin_account_id : ::String, "delegatedAdminAccountId"

    # A timestamp showing when the status of this member was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that contains details about the status of Amazon Inspector
  # deep inspection for a member account in your organization.
  class MemberAccountEc2DeepInspectionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Web Services account of the
    # organization member.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # Whether Amazon Inspector deep inspection is active in the account. If
    # `TRUE` Amazon Inspector deep inspection is active, if `FALSE` it is
    # not active.
    member activate_deep_inspection : ::Bool, "activateDeepInspection", required: true

    define_shape_methods
  end

  # An object that contains details about the state of Amazon Inspector deep
  # inspection for a member account.
  class MemberAccountEc2DeepInspectionStatusState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Amazon Web Services account of the
    # organization member
    member account_id : ::String, "accountId", required: true

    # The state of Amazon Inspector deep inspection in the member account.
    member status : (AWS::Inspector2::Ec2DeepInspectionStatus | ::String), "status", converter: AWS::Inspector2::Converters::Ec2DeepInspectionStatus

    # The error message explaining why the account failed to activate Amazon
    # Inspector deep inspection.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # A monthly schedule.
  class MonthlySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The monthly schedule's start time.
    member start_time : AWS::Inspector2::Time, "startTime", required: true

    # **Required.**
    # The monthly schedule's day.
    member day : (AWS::Inspector2::Day | ::String), "day", converter: AWS::Inspector2::Converters::Day, required: true

    define_shape_methods
  end

  # Information on the network path associated with a finding.
  class NetworkPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details on the steps in the network path.
    member steps : ::Array(AWS::Inspector2::Step), "steps"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::NetworkProtocol, NetworkProtocol,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  # Contains the details of a network reachability finding.
  class NetworkReachabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains details about the open port range associated
    # with a finding.
    member open_port_range : AWS::Inspector2::PortRange, "openPortRange", required: true

    # **Required.**
    # The protocol associated with a finding.
    member protocol : (AWS::Inspector2::NetworkProtocol | ::String), "protocol", converter: AWS::Inspector2::Converters::NetworkProtocol, required: true

    # **Required.**
    # An object that contains details about a network path associated with a
    # finding.
    member network_path : AWS::Inspector2::NetworkPath, "networkPath", required: true

    define_shape_methods
  end

  # An object that describes the details of a number filter.
  class NumberFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The highest number to be included in the filter.
    member upper_inclusive : ::Float64, "upperInclusive", converter: AWS::JSON::Float64Converter

    # The lowest number to be included in the filter.
    member lower_inclusive : ::Float64, "lowerInclusive", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::OnDemandResourceType, OnDemandResourceType,
    {Ami, "AMI", ""},
  )

  # Details of a single on-demand scan of a resource.
  class OnDemandScan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the on-demand scan.
    member scan_id : ::String, "scanId", required: true

    # **Required.**
    # The ID of the resource that was scanned.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The type of the resource that was scanned.
    member resource_type : (AWS::Inspector2::OnDemandResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::OnDemandResourceType, required: true

    # **Required.**
    # The current status of the on-demand scan.
    member scan_status : (AWS::Inspector2::OnDemandScanStatus | ::String), "scanStatus", converter: AWS::Inspector2::Converters::OnDemandScanStatus, required: true

    # **Required.**
    # The date and time, in ISO 8601 format, when the on-demand scan
    # started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reason associated with the current on-demand scan status.
    member scan_status_reason : (AWS::Inspector2::OnDemandScanStatusReason | ::String), "scanStatusReason", converter: AWS::Inspector2::Converters::OnDemandScanStatusReason

    # The date and time, in ISO 8601 format, when the on-demand scan
    # completed. This field is absent if the scan has not completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::OnDemandScanStatus, OnDemandScanStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::OnDemandScanStatusReason, OnDemandScanStatusReason,
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {StorageLimitExceeded, "STORAGE_LIMIT_EXCEEDED", ""},
    {ExtractionCollectionTimeLimitExceeded, "EXTRACTION_COLLECTION_TIME_LIMIT_EXCEEDED", ""},
    {UnsupportedOs, "UNSUPPORTED_OS", ""},
    {ResourceTerminated, "RESOURCE_TERMINATED", ""},
  )

  # A one time schedule.
  class OneTimeSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Operation, Operation,
    {EnableScanning, "ENABLE_SCANNING", ""},
    {DisableScanning, "DISABLE_SCANNING", ""},
    {EnableRepository, "ENABLE_REPOSITORY", ""},
    {DisableRepository, "DISABLE_REPOSITORY", ""},
  )

  # The details that define an aggregation based on operating system package
  # type.
  class PackageAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The names of packages to aggregate findings on.
    member package_names : ::Array(AWS::Inspector2::StringFilter), "packageNames"

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::PackageSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::PackageSortBy

    define_shape_methods
  end

  # A response that contains the results of a finding aggregation by image
  # layer.
  class PackageAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the operating system package.
    member package_name : ::String, "packageName", required: true

    # The ID of the Amazon Web Services account associated with the
    # findings.
    member account_id : ::String, "accountId"

    # An object that contains the count of matched findings per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  # Contains information on the details of a package filter.
  class PackageFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains details on the name of the package to filter
    # on.
    member name : AWS::Inspector2::StringFilter, "name"

    # The package version to filter on.
    member version : AWS::Inspector2::StringFilter, "version"

    # An object that contains details on the package epoch to filter on.
    member epoch : AWS::Inspector2::NumberFilter, "epoch"

    # An object that contains details on the package release to filter on.
    member release : AWS::Inspector2::StringFilter, "release"

    # An object that contains details on the package architecture type to
    # filter on.
    member architecture : AWS::Inspector2::StringFilter, "architecture"

    # An object that contains details on the source layer hash to filter on.
    member source_layer_hash : AWS::Inspector2::StringFilter, "sourceLayerHash"

    # An object that describes the details of a string filter.
    member source_lambda_layer_arn : AWS::Inspector2::StringFilter, "sourceLambdaLayerArn"

    # An object that contains details on the package file path to filter on.
    member file_path : AWS::Inspector2::StringFilter, "filePath"

    # An object that contains details on the runtime reachability status of
    # the package to filter on. For more information, see [Understanding
    # runtime
    # reachability](https://docs.aws.amazon.com/inspector/latest/user/findings-understanding-runtime-reachability.html)
    # in the Amazon Inspector user guide.
    member runtime_reachability : AWS::Inspector2::RuntimeReachabilityFilter, "runtimeReachability"

    # An object that contains details on the runtime reachability reason of
    # the package to filter on. For more information, see [Understanding
    # runtime
    # reachability](https://docs.aws.amazon.com/inspector/latest/user/findings-understanding-runtime-reachability.html)
    # in the Amazon Inspector user guide.
    member runtime_reachability_reason : AWS::Inspector2::RuntimeReachabilityReasonFilter, "runtimeReachabilityReason"

    # An object that contains details on the package URL (purl) qualifier to
    # filter on.
    member purl_qualifier : AWS::Inspector2::PurlQualifierFilter, "purlQualifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::PackageManager, PackageManager,
    {Bundler, "BUNDLER", ""},
    {Cargo, "CARGO", ""},
    {Composer, "COMPOSER", ""},
    {Npm, "NPM", ""},
    {Nuget, "NUGET", ""},
    {Pipenv, "PIPENV", ""},
    {Poetry, "POETRY", ""},
    {Yarn, "YARN", ""},
    {Gobinary, "GOBINARY", ""},
    {Gomod, "GOMOD", ""},
    {Jar, "JAR", ""},
    {Os, "OS", ""},
    {Pip, "PIP", ""},
    {Pythonpkg, "PYTHONPKG", ""},
    {Nodepkg, "NODEPKG", ""},
    {Pom, "POM", ""},
    {Gemspec, "GEMSPEC", ""},
    {DotnetCore, "DOTNET_CORE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::PackageSortBy, PackageSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::PackageType, PackageType,
    {Image, "IMAGE", ""},
    {Zip, "ZIP", ""},
  )

  # Information about a package vulnerability finding.
  class PackageVulnerabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID given to this vulnerability.
    member vulnerability_id : ::String, "vulnerabilityId", required: true

    # **Required.**
    # The source of the vulnerability information.
    member source : ::String, "source", required: true

    # The packages impacted by this vulnerability.
    member vulnerable_packages : ::Array(AWS::Inspector2::VulnerablePackage), "vulnerablePackages"

    # An object that contains details about the CVSS score of a finding.
    member cvss : ::Array(AWS::Inspector2::CvssScore), "cvss"

    # One or more vulnerabilities related to the one identified in this
    # finding.
    member related_vulnerabilities : ::Array(::String), "relatedVulnerabilities"

    # A URL to the source of the vulnerability information.
    member source_url : ::String, "sourceUrl"

    # The severity the vendor has given to this vulnerability type.
    member vendor_severity : ::String, "vendorSeverity"

    # The date and time that this vulnerability was first added to the
    # vendor's database.
    member vendor_created_at : ::Time, "vendorCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the vendor last updated this vulnerability in their
    # database.
    member vendor_updated_at : ::Time, "vendorUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # One or more URLs that contain details about this vulnerability type.
    member reference_urls : ::Array(::String), "referenceUrls"

    define_shape_methods
  end

  # Configuration settings for periodic scans that run on a scheduled basis.
  class PeriodicScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The frequency at which periodic scans are performed (such as weekly or
    # monthly).
    #
    # If you don't provide the `frequencyExpression` Amazon Inspector
    # chooses day for the scan to run. If you provide the
    # `frequencyExpression`, the schedule must match the specified
    # `frequency`.
    member frequency : (AWS::Inspector2::PeriodicScanFrequency | ::String), "frequency", converter: AWS::Inspector2::Converters::PeriodicScanFrequency

    # The schedule expression for periodic scans, in cron format.
    member frequency_expression : ::String, "frequencyExpression"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::PeriodicScanFrequency, PeriodicScanFrequency,
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
    {Never, "NEVER", ""},
  )

  # Contains information on the permissions an account has within Amazon
  # Inspector.
  class Permission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The services that the permissions allow an account to perform the
    # given operations for.
    member service : (AWS::Inspector2::Service | ::String), "service", converter: AWS::Inspector2::Converters::Service, required: true

    # **Required.**
    # The operations that can be performed with the given permissions.
    member operation : (AWS::Inspector2::Operation | ::String), "operation", converter: AWS::Inspector2::Converters::Operation, required: true

    define_shape_methods
  end

  # Details about the port range associated with a finding.
  class PortRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning port in a port range.
    member begin_ : ::Int32, "begin", required: true

    # **Required.**
    # The ending port in a port range.
    member end_ : ::Int32, "end", required: true

    define_shape_methods
  end

  # An object that describes the details of a port range filter.
  class PortRangeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The port number the port range begins at.
    member begin_inclusive : ::Int32, "beginInclusive"

    # The port number the port range ends at.
    member end_inclusive : ::Int32, "endInclusive"

    define_shape_methods
  end

  # Contains the scan configuration settings applied to a specific project
  # in a code repository.
  class ProjectCodeSecurityScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The periodic scan configurations applied to the project.
    member periodic_scan_configurations : ::Array(AWS::Inspector2::ProjectPeriodicScanConfiguration), "periodicScanConfigurations"

    # The continuous integration scan configurations applied to the project.
    member continuous_integration_scan_configurations : ::Array(AWS::Inspector2::ProjectContinuousIntegrationScanConfiguration), "continuousIntegrationScanConfigurations"

    define_shape_methods
  end

  # Contains the continuous integration scan configuration settings applied
  # to a specific project.
  class ProjectContinuousIntegrationScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository event that triggers continuous integration scans for
    # the project.
    member supported_event : (AWS::Inspector2::ContinuousIntegrationScanEvent | ::String), "supportedEvent", converter: AWS::Inspector2::Converters::ContinuousIntegrationScanEvent

    # The categories of security rules applied during continuous integration
    # scans for the project.
    member rule_set_categories : ::Array((AWS::Inspector2::RuleSetCategory | ::String)), "ruleSetCategories", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::RuleSetCategory)

    define_shape_methods
  end

  # Contains the periodic scan configuration settings applied to a specific
  # project.
  class ProjectPeriodicScanConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schedule expression for periodic scans, in cron format, applied to
    # the project.
    member frequency_expression : ::String, "frequencyExpression"

    # The categories of security rules applied during periodic scans for the
    # project.
    member rule_set_categories : ::Array((AWS::Inspector2::RuleSetCategory | ::String)), "ruleSetCategories", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::RuleSetCategory)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ProjectSelectionScope, ProjectSelectionScope,
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Provider, Provider,
    {Aws, "AWS", ""},
    {Azure, "AZURE", ""},
    {Gcp, "GCP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ProviderComparison, ProviderComparison,
    {Equals, "EQUALS", ""},
  )

  # The provider-specific configuration details for creating a connector.
  module ProviderDetailCreate
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::Inspector2::AzureProviderDetailCreate},
        {as_gcp, Variants::Gcp, AWS::Inspector2::GcpProviderDetailCreate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Azure-specific details for creating a connector.
      class Azure
        getter value : AWS::Inspector2::AzureProviderDetailCreate

        def initialize(@value : AWS::Inspector2::AzureProviderDetailCreate)
        end

        include Readers
        override_variant_reader(as_azure, AWS::Inspector2::AzureProviderDetailCreate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AzureProviderDetailCreate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details specific to Google Cloud Platform (GCP) for creating a
      # connector.
      class Gcp
        getter value : AWS::Inspector2::GcpProviderDetailCreate

        def initialize(@value : AWS::Inspector2::GcpProviderDetailCreate)
        end

        include Readers
        override_variant_reader(as_gcp, AWS::Inspector2::GcpProviderDetailCreate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::GcpProviderDetailCreate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Variants::Gcp | Unknown

    define_variant_factories(
      {azure, Azure, AWS::Inspector2::AzureProviderDetailCreate},
      {gcp, Gcp, AWS::Inspector2::GcpProviderDetailCreate},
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
                 when "azure" then Variants::Azure.new(pull)
                 when "gcp"   then Variants::Gcp.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderDetailCreate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderDetailCreate",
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
              in Variants::Azure then "azure"
              in Variants::Gcp   then "gcp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::ProviderDetailCreate::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::ProviderDetailCreate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::ProviderDetailCreate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::ProviderDetailCreate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::ProviderDetailCreate.to_json(__v, json) } }
        end
      end
    end
  end

  # The provider-specific configuration details for updating a connector.
  module ProviderDetailUpdate
    module Readers
      define_variant_readers(
        {as_azure, Variants::Azure, AWS::Inspector2::AzureProviderDetailUpdate},
        {as_gcp, Variants::Gcp, AWS::Inspector2::GcpProviderDetailUpdate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Azure-specific details for updating a connector.
      class Azure
        getter value : AWS::Inspector2::AzureProviderDetailUpdate

        def initialize(@value : AWS::Inspector2::AzureProviderDetailUpdate)
        end

        include Readers
        override_variant_reader(as_azure, AWS::Inspector2::AzureProviderDetailUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::AzureProviderDetailUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details specific to Google Cloud Platform (GCP) for updating a
      # connector.
      class Gcp
        getter value : AWS::Inspector2::GcpProviderDetailUpdate

        def initialize(@value : AWS::Inspector2::GcpProviderDetailUpdate)
        end

        include Readers
        override_variant_reader(as_gcp, AWS::Inspector2::GcpProviderDetailUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::GcpProviderDetailUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Azure | Variants::Gcp | Unknown

    define_variant_factories(
      {azure, Azure, AWS::Inspector2::AzureProviderDetailUpdate},
      {gcp, Gcp, AWS::Inspector2::GcpProviderDetailUpdate},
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
                 when "azure" then Variants::Azure.new(pull)
                 when "gcp"   then Variants::Gcp.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderDetailUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderDetailUpdate",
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
              in Variants::Azure then "azure"
              in Variants::Gcp   then "gcp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::ProviderDetailUpdate::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::ProviderDetailUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::ProviderDetailUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::ProviderDetailUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::ProviderDetailUpdate.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter that matches connectors by cloud provider.
  class ProviderFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison operator for the provider filter.
    member comparison : (AWS::Inspector2::ProviderComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::ProviderComparison, required: true

    # **Required.**
    # The cloud provider value to filter by.
    member value : (AWS::Inspector2::ConnectorCloudProvider | ::String), "value", converter: AWS::Inspector2::Converters::ConnectorCloudProvider, required: true

    define_shape_methods
  end

  # An object that describes the details of a package URL (purl) qualifier
  # filter.
  class PurlQualifierFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use when comparing values in the filter.
    member comparison : (AWS::Inspector2::MapComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::MapComparison, required: true

    # **Required.**
    # The package URL (purl) qualifier key to filter on.
    member key : (AWS::Inspector2::PurlQualifierKey | ::String), "key", converter: AWS::Inspector2::Converters::PurlQualifierKey, required: true

    # The package URL (purl) qualifier value to filter on.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::PurlQualifierKey, PurlQualifierKey,
    {Arch, "arch", ""},
    {Collector, "collector", ""},
    {DevDependency, "dev_dependency", ""},
    {Distro, "distro", ""},
    {Epoch, "epoch", ""},
    {GoToolchain, "go_toolchain", ""},
    {Hardened, "hardened", ""},
    {Private, "private", ""},
    {RustToolchain, "rust_toolchain", ""},
    {Scope, "scope", ""},
    {SkipChromiumDownload, "skip_chromium_download", ""},
    {Source, "source", ""},
    {Stream, "stream", ""},
    {TransitiveDependency, "transitive_dependency", ""},
    {Unresolved, "unresolved", ""},
    {Vendor, "vendor", ""},
  )

  # Details about the recommended course of action to remediate the finding.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommended course of action to remediate the finding.
    member text : ::String, "text"

    # The URL address to the CVE remediation recommendations.
    member url : ::String, "Url"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::RelationshipStatus, RelationshipStatus,
    {Created, "CREATED", ""},
    {Invited, "INVITED", ""},
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {Removed, "REMOVED", ""},
    {Resigned, "RESIGNED", ""},
    {Deleted, "DELETED", ""},
    {EmailVerificationInProgress, "EMAIL_VERIFICATION_IN_PROGRESS", ""},
    {EmailVerificationFailed, "EMAIL_VERIFICATION_FAILED", ""},
    {RegionDisabled, "REGION_DISABLED", ""},
    {AccountSuspended, "ACCOUNT_SUSPENDED", ""},
    {CannotCreateDetectorInOrgMaster, "CANNOT_CREATE_DETECTOR_IN_ORG_MASTER", ""},
  )

  # Information on how to remediate a finding.
  class Remediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the recommended course of
    # action to remediate the finding.
    member recommendation : AWS::Inspector2::Recommendation, "recommendation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ReportFormat, ReportFormat,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ReportingErrorCode, ReportingErrorCode,
    {InternalError, "INTERNAL_ERROR", ""},
    {InvalidPermissions, "INVALID_PERMISSIONS", ""},
    {NoFindingsFound, "NO_FINDINGS_FOUND", ""},
    {BucketNotFound, "BUCKET_NOT_FOUND", ""},
    {IncompatibleBucketRegion, "INCOMPATIBLE_BUCKET_REGION", ""},
    {MalformedKmsKey, "MALFORMED_KMS_KEY", ""},
  )

  # The details that define an aggregation based on repository.
  class RepositoryAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The names of repositories to aggregate findings on.
    member repositories : ::Array(AWS::Inspector2::StringFilter), "repositories"

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::RepositorySortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::RepositorySortBy

    define_shape_methods
  end

  # A response that contains details on the results of a finding aggregation
  # by repository.
  class RepositoryAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository associated with the findings.
    member repository : ::String, "repository", required: true

    # The ID of the Amazon Web Services account associated with the
    # findings.
    member account_id : ::String, "accountId"

    # The cloud service provider associated with this repository
    # aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::Provider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::Provider

    # The cloud infrastructure partition associated with this repository
    # aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    # The cloud Region associated with this repository aggregation. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud organization ID for the repository aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The cloud account ID for the repository aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # An object that represent the count of matched findings per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The number of container images impacted by the findings.
    member affected_images : ::Int64, "affectedImages"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::RepositorySortBy, RepositorySortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
    {AffectedImages, "AFFECTED_IMAGES", ""},
  )

  class ResetEncryptionKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scan type the key encrypts.
    member scan_type : (AWS::Inspector2::ScanType | ::String), "scanType", converter: AWS::Inspector2::Converters::ScanType, required: true

    # **Required.**
    # The resource type the key encrypts.
    member resource_type : (AWS::Inspector2::ResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::ResourceType, required: true

    define_shape_methods
  end

  class ResetEncryptionKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about the resource involved in a finding.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of resource.
    member type_ : (AWS::Inspector2::ResourceType | ::String), "type", converter: AWS::Inspector2::Converters::ResourceType, required: true

    # **Required.**
    # The ID of the resource.
    member id : ::String, "id", required: true

    # The partition of the resource.
    member partition : ::String, "partition"

    # The Amazon Web Services Region the impacted resource is located in.
    member region : ::String, "region"

    # The tags attached to the resource.
    member tags : ::Hash(::String, ::String), "tags"

    # An object that contains details about the resource involved in a
    # finding.
    member details : AWS::Inspector2::ResourceDetails, "details"

    # The cloud provider of the resource. Valid values:
    #
    # - `AWS` – Amazon Web Services resources.
    # - `AZURE` – Microsoft Azure resources.
    # - `GCP` – Google Cloud Platform (GCP) resources.
    member provider : (AWS::Inspector2::Provider | ::String), "provider", converter: AWS::Inspector2::Converters::Provider

    # The cloud provider account ID of the resource. The value format
    # depends on the cloud provider:
    #
    # - An Amazon Web Services account ID.
    # - An Azure subscription ID.
    # - A Google Cloud Platform (GCP) project ID, such as `my-project`.
    member provider_account_id : ::String, "providerAccountId"

    # The cloud provider organization ID of the resource. The value format
    # depends on the cloud provider:
    #
    # - An Amazon Web Services Organizations organization ID.
    # - An Azure tenant ID.
    # - A numeric Google Cloud Platform (GCP) organization ID.
    member provider_org_id : ::String, "providerOrgId"

    define_shape_methods
  end

  # Contains details about the resource involved in the finding.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the Amazon EC2 instance involved
    # in the finding.
    member aws_ec2_instance : AWS::Inspector2::AwsEc2InstanceDetails, "awsEc2Instance"

    # An object that contains details about the Amazon ECR container image
    # involved in the finding.
    member aws_ecr_container_image : AWS::Inspector2::AwsEcrContainerImageDetails, "awsEcrContainerImage"

    # A summary of the information about an Amazon Web Services Lambda
    # function affected by a finding.
    member aws_lambda_function : AWS::Inspector2::AwsLambdaFunctionDetails, "awsLambdaFunction"

    # Contains details about a code repository resource associated with a
    # finding.
    member code_repository : AWS::Inspector2::CodeRepositoryDetails, "codeRepository"

    # An object that contains details about the Amazon Machine Image (AMI)
    # involved in the finding.
    member machine_image : AWS::Inspector2::MachineImageDetails, "machineImage"

    # An object that contains details about a VM instance involved in the
    # finding.
    member vm : AWS::Inspector2::Vm, "vm"

    # An object that contains details about a container image involved in
    # the finding.
    member image : AWS::Inspector2::Image, "image"

    # An object that contains details about a serverless function involved
    # in the finding.
    member serverless_function : AWS::Inspector2::ServerlessFunction, "serverlessFunction"

    define_shape_methods
  end

  # The resource filter criteria for a Software bill of materials (SBOM)
  # report.
  class ResourceFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account IDs used as resource filter criteria.
    member account_id : ::Array(AWS::Inspector2::ResourceStringFilter), "accountId"

    # The resource IDs used as resource filter criteria.
    member resource_id : ::Array(AWS::Inspector2::ResourceStringFilter), "resourceId"

    # The resource types used as resource filter criteria. Valid values:
    #
    # - Amazon Web Services – `AWS_EC2_INSTANCE`,
    #   `AWS_ECR_CONTAINER_IMAGE`, `AWS_LAMBDA_FUNCTION`, or
    #   `MACHINE_IMAGE`.
    # - Microsoft Azure – `Microsoft.Compute/virtualMachines`,
    #   `Microsoft.ContainerRegistry/registry/containerImage`, or
    #   `Microsoft.Web/sites`.
    # - Google Cloud Platform (GCP) – `compute.googleapis.com/Instance`,
    #   `cloudfunctions.googleapis.com/Function`, or
    #   `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : ::Array(AWS::Inspector2::ResourceStringFilter), "resourceType"

    # The ECR repository names used as resource filter criteria.
    member ecr_repository_name : ::Array(AWS::Inspector2::ResourceStringFilter), "ecrRepositoryName"

    # The Amazon Web Services Lambda function name used as resource filter
    # criteria.
    member lambda_function_name : ::Array(AWS::Inspector2::ResourceStringFilter), "lambdaFunctionName"

    # The ECR image tags used as resource filter criteria.
    member ecr_image_tags : ::Array(AWS::Inspector2::ResourceStringFilter), "ecrImageTags"

    # The EC2 instance tags used as resource filter criteria.
    member ec2_instance_tags : ::Array(AWS::Inspector2::ResourceMapFilter), "ec2InstanceTags"

    # The Amazon Web Services Lambda function tags used as resource filter
    # criteria.
    member lambda_function_tags : ::Array(AWS::Inspector2::ResourceMapFilter), "lambdaFunctionTags"

    # The cloud providers used as resource filter criteria. Valid values:
    #
    # - `AWS` – Amazon Web Services resources.
    # - `AZURE` – Microsoft Azure resources.
    # - `GCP` – Google Cloud Platform (GCP) resources.
    member cloud_provider : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudProvider"

    # The cloud provider account IDs used as resource filter criteria. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services account ID.
    # - An Azure subscription ID.
    # - A Google Cloud Platform (GCP) project ID.
    member cloud_provider_account_id : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudProviderAccountId"

    # The cloud provider organization IDs used as resource filter criteria.
    # The value format depends on the cloud provider:
    #
    # - An Amazon Web Services Organizations organization ID.
    # - An Azure tenant ID.
    # - A Google Cloud Platform (GCP) organization ID.
    member cloud_provider_org_id : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudProviderOrgId"

    # The cloud provider regions used as resource filter criteria. The value
    # format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_provider_region : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudProviderRegion"

    # The cloud VM instance tags used as resource filter criteria.
    member cloud_vm_instance_tags : ::Array(AWS::Inspector2::ResourceMapFilter), "cloudVmInstanceTags"

    # The cloud container image tags used as resource filter criteria.
    member cloud_container_image_tags : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudContainerImageTags"

    # The cloud container repository names used as resource filter criteria.
    member cloud_container_repository_name : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudContainerRepositoryName"

    # The cloud container registry names used as resource filter criteria.
    member cloud_container_registry_name : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudContainerRegistryName"

    # The cloud serverless function names used as resource filter criteria.
    member cloud_serverless_function_name : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudServerlessFunctionName"

    # The cloud serverless function runtimes used as resource filter
    # criteria.
    member cloud_serverless_function_runtime : ::Array(AWS::Inspector2::ResourceStringFilter), "cloudServerlessFunctionRuntime"

    # The cloud serverless function tags used as resource filter criteria.
    member cloud_serverless_function_tags : ::Array(AWS::Inspector2::ResourceMapFilter), "cloudServerlessFunctionTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ResourceMapComparison, ResourceMapComparison,
    {Equals, "EQUALS", ""},
  )

  # A resource map filter for a software bill of material report.
  class ResourceMapFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter's comparison.
    member comparison : (AWS::Inspector2::ResourceMapComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::ResourceMapComparison, required: true

    # **Required.**
    # The filter's key.
    member key : ::String, "key", required: true

    # The filter's value.
    member value : ::String, "value"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation tried to access an invalid resource. Make sure the
  # resource is specified correctly.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object that contains details about the metadata for an Amazon ECR
  # resource.
  class ResourceScanMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains details about the repository an Amazon ECR
    # image resides in.
    member ecr_repository : AWS::Inspector2::EcrRepositoryMetadata, "ecrRepository"

    # An object that contains details about the container metadata for an
    # Amazon ECR image.
    member ecr_image : AWS::Inspector2::EcrContainerImageMetadata, "ecrImage"

    # An object that contains metadata details for an Amazon EC2 instance.
    member ec2 : AWS::Inspector2::Ec2Metadata, "ec2"

    # An object that contains metadata details for an Amazon Web Services
    # Lambda function.
    member lambda_function : AWS::Inspector2::LambdaFunctionMetadata, "lambdaFunction"

    # Contains metadata about scan coverage for a code repository resource.
    member code_repository : AWS::Inspector2::CodeRepositoryMetadata, "codeRepository"

    # The VM instance metadata associated with a covered resource.
    member vm_instance : AWS::Inspector2::VmInstanceMetadata, "vmInstance"

    # The container image metadata associated with a covered resource.
    member container_image : AWS::Inspector2::ContainerImageMetadata, "containerImage"

    # The container repository metadata associated with a covered resource.
    member container_repository : AWS::Inspector2::ContainerRepositoryMetadata, "containerRepository"

    # The container registry metadata associated with a covered resource.
    member container_registry : AWS::Inspector2::ContainerRegistryMetadata, "containerRegistry"

    # The serverless function metadata associated with a covered resource.
    member serverless_function : AWS::Inspector2::ServerlessFunctionMetadata, "serverlessFunction"

    # The machine image metadata associated with a covered resource.
    member machine_image : AWS::Inspector2::MachineImageMetadata, "machineImage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ResourceScanType, ResourceScanType,
    {Ec2, "EC2", ""},
    {Ecr, "ECR", ""},
    {Lambda, "LAMBDA", ""},
    {LambdaCode, "LAMBDA_CODE", ""},
    {CodeRepository, "CODE_REPOSITORY", ""},
  )

  # Details the state of Amazon Inspector for each resource type Amazon
  # Inspector scans.
  class ResourceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object detailing the state of Amazon Inspector scanning for Amazon
    # EC2 resources.
    member ec2 : AWS::Inspector2::State, "ec2", required: true

    # **Required.**
    # An object detailing the state of Amazon Inspector scanning for Amazon
    # ECR resources.
    member ecr : AWS::Inspector2::State, "ecr", required: true

    # An object that described the state of Amazon Inspector scans for an
    # account.
    member lambda : AWS::Inspector2::State, "lambda"

    # An object that described the state of Amazon Inspector scans for an
    # account.
    member lambda_code : AWS::Inspector2::State, "lambdaCode"

    member code_repository : AWS::Inspector2::State, "codeRepository"

    member ami : AWS::Inspector2::State, "ami"

    define_shape_methods
  end

  # Details the status of Amazon Inspector for each resource type Amazon
  # Inspector scans.
  class ResourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of Amazon Inspector scanning for Amazon EC2 resources.
    member ec2 : (AWS::Inspector2::Status | ::String), "ec2", converter: AWS::Inspector2::Converters::Status, required: true

    # **Required.**
    # The status of Amazon Inspector scanning for Amazon ECR resources.
    member ecr : (AWS::Inspector2::Status | ::String), "ecr", converter: AWS::Inspector2::Converters::Status, required: true

    # The status of Amazon Inspector scanning for Amazon Web Services Lambda
    # function.
    member lambda : (AWS::Inspector2::Status | ::String), "lambda", converter: AWS::Inspector2::Converters::Status

    # The status of Amazon Inspector scanning for custom application code
    # for Amazon Web Services Lambda functions.
    member lambda_code : (AWS::Inspector2::Status | ::String), "lambdaCode", converter: AWS::Inspector2::Converters::Status

    # The status of Amazon Inspector scanning for code repositories.
    member code_repository : (AWS::Inspector2::Status | ::String), "codeRepository", converter: AWS::Inspector2::Converters::Status

    # The status of Amazon Machine Image (AMI) scanning for the account.
    member ami : (AWS::Inspector2::Status | ::String), "ami", converter: AWS::Inspector2::Converters::Status

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ResourceStringComparison, ResourceStringComparison,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # A resource string filter for a software bill of materials report.
  class ResourceStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter's comparison.
    member comparison : (AWS::Inspector2::ResourceStringComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::ResourceStringComparison, required: true

    # **Required.**
    # The filter's value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ResourceType, ResourceType,
    {AwsEc2Instance, "AWS_EC2_INSTANCE", ""},
    {AwsEcrContainerImage, "AWS_ECR_CONTAINER_IMAGE", ""},
    {AwsEcrRepository, "AWS_ECR_REPOSITORY", ""},
    {AwsLambdaFunction, "AWS_LAMBDA_FUNCTION", ""},
    {CodeRepository, "CODE_REPOSITORY", ""},
    {MicrosoftComputeVirtualMachines, "Microsoft.Compute/virtualMachines", ""},
    {MicrosoftContainerRegistryRegistryContainerImage, "Microsoft.ContainerRegistry/registry/containerImage", ""},
    {MicrosoftWebSites, "Microsoft.Web/sites", ""},
    {MachineImage, "MACHINE_IMAGE", ""},
    {CloudfunctionsGoogleapisComFunction, "cloudfunctions.googleapis.com/Function", ""},
    {ComputeGoogleapisComInstance, "compute.googleapis.com/Instance", ""},
    {ArtifactregistryGoogleapisComDockerImage, "artifactregistry.googleapis.com/DockerImage", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::RuleSetCategory, RuleSetCategory,
    {Sast, "SAST", ""},
    {Iac, "IAC", ""},
    {Sca, "SCA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Runtime, Runtime,
    {Nodejs, "NODEJS", ""},
    {Nodejs12X, "NODEJS_12_X", ""},
    {Nodejs14X, "NODEJS_14_X", ""},
    {Nodejs16X, "NODEJS_16_X", ""},
    {Java8, "JAVA_8", ""},
    {Java8Al2, "JAVA_8_AL2", ""},
    {Java11, "JAVA_11", ""},
    {Python37, "PYTHON_3_7", ""},
    {Python38, "PYTHON_3_8", ""},
    {Python39, "PYTHON_3_9", ""},
    {Unsupported, "UNSUPPORTED", ""},
    {Nodejs18X, "NODEJS_18_X", ""},
    {Go1X, "GO_1_X", ""},
    {Java17, "JAVA_17", ""},
    {Python310, "PYTHON_3_10", ""},
    {Python311, "PYTHON_3_11", ""},
    {Dotnetcore31, "DOTNETCORE_3_1", ""},
    {Dotnet6, "DOTNET_6", ""},
    {Dotnet7, "DOTNET_7", ""},
    {Ruby27, "RUBY_2_7", ""},
    {Ruby32, "RUBY_3_2", ""},
    {Dotnet10, "DOTNET_10", ""},
    {Nodejs24X, "NODEJS_24_X", ""},
    {Nodejs22X, "NODEJS_22_X", ""},
    {Java21, "JAVA_21", ""},
    {Java25, "JAVA_25", ""},
    {Python312, "PYTHON_3_12", ""},
    {Python313, "PYTHON_3_13", ""},
    {Python314, "PYTHON_3_14", ""},
    {Ruby33, "RUBY_3_3", ""},
    {Dotnet8, "DOTNET_8", ""},
    {Nodejs20X, "NODEJS_20_X", ""},
    {Nodejs26X, "NODEJS_26_X", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::RuntimeReachability, RuntimeReachability,
    {Reachable, "REACHABLE", ""},
    {NotReachable, "NOT_REACHABLE", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::RuntimeReachabilityComparison, RuntimeReachabilityComparison,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # An object that describes the details of a runtime reachability filter.
  class RuntimeReachabilityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use when comparing values in the filter.
    member comparison : (AWS::Inspector2::RuntimeReachabilityComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::RuntimeReachabilityComparison, required: true

    # **Required.**
    # The runtime reachability status to filter on.
    member value : (AWS::Inspector2::RuntimeReachability | ::String), "value", converter: AWS::Inspector2::Converters::RuntimeReachability, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::RuntimeReachabilityReason, RuntimeReachabilityReason,
    {PackageInDockerfileWorkloadPath, "PACKAGE_IN_DOCKERFILE_WORKLOAD_PATH", ""},
    {PackageNotInDockerfileWorkloadPath, "PACKAGE_NOT_IN_DOCKERFILE_WORKLOAD_PATH", ""},
    {ProcessObservedInEc2Runtime, "PROCESS_OBSERVED_IN_EC2_RUNTIME", ""},
    {ProcessNotObservedInEc2Runtime, "PROCESS_NOT_OBSERVED_IN_EC2_RUNTIME", ""},
  )

  # An object that describes the details of a runtime reachability reason
  # filter.
  class RuntimeReachabilityReasonFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use when comparing values in the filter.
    member comparison : (AWS::Inspector2::RuntimeReachabilityComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::RuntimeReachabilityComparison, required: true

    # **Required.**
    # The runtime reachability reason to filter on.
    member value : (AWS::Inspector2::RuntimeReachabilityReason | ::String), "value", converter: AWS::Inspector2::Converters::RuntimeReachabilityReason, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::SbomReportFormat, SbomReportFormat,
    {Cyclonedx14, "CYCLONEDX_1_4", ""},
    {Spdx23, "SPDX_2_3", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScanMode, ScanMode,
    {Ec2SsmAgentBased, "EC2_SSM_AGENT_BASED", ""},
    {Ec2Agentless, "EC2_AGENTLESS", ""},
    {Ec2InspectorAgentBased, "EC2_INSPECTOR_AGENT_BASED", ""},
    {VmInspectorAgentBased, "VM_INSPECTOR_AGENT_BASED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScanSource, ScanSource,
    {InstanceScan, "INSTANCE_SCAN", ""},
    {MachineImageScan, "MACHINE_IMAGE_SCAN", ""},
  )

  # The status of the scan.
  class ScanStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status code of the scan.
    member status_code : (AWS::Inspector2::ScanStatusCode | ::String), "statusCode", converter: AWS::Inspector2::Converters::ScanStatusCode, required: true

    # **Required.**
    # The scan status. Possible return values and descriptions are:
    #
    # `ACCESS_DENIED` - Resource access policy restricting Amazon Inspector
    # access. Please update the IAM policy.
    #
    # `ACCESS_DENIED_TO_ENCRYPTION_KEY` - The KMS key policy doesn't allow
    # Amazon Inspector access. Update the key policy.
    #
    # `DEEP_INSPECTION_COLLECTION_TIME_LIMIT_EXCEEDED` - Amazon Inspector
    # failed to extract the package inventory because the package collection
    # time exceeding the maximum threshold of 15 minutes.
    #
    # `DEEP_INSPECTION_DAILY_SSM_INVENTORY_LIMIT_EXCEEDED` - The SSM agent
    # couldn't send inventory to Amazon Inspector because the SSM quota for
    # Inventory data collected per instance per day has already been reached
    # for this instance.
    #
    # `DEEP_INSPECTION_NO_INVENTORY` - The Amazon Inspector plugin hasn't
    # yet been able to collect an inventory of packages for this instance.
    # This is usually the result of a pending scan, however, if this status
    # persists after 6 hours, use SSM to ensure that the required Amazon
    # Inspector associations exist and are running for the instance.
    #
    # `DEEP_INSPECTION_PACKAGE_COLLECTION_LIMIT_EXCEEDED` - The instance has
    # exceeded the 5000 package limit for Amazon Inspector Deep inspection.
    # To resume Deep inspection for this instance you can try to adjust the
    # custom paths associated with the account.
    #
    # `EC2_INSTANCE_STOPPED` - This EC2 instance is in a stopped state,
    # therefore, Amazon Inspector will pause scanning. The existing findings
    # will continue to exist until the instance is terminated. Once the
    # instance is re-started, Inspector will automatically start scanning
    # the instance again. Please note that you will not be charged for this
    # instance while it's in a stopped state.
    #
    # `EXCLUDED_BY_TAG` - This resource was not scanned because it has been
    # excluded by a tag.
    #
    # `IMAGE_SIZE_EXCEEDED` - Reserved for future use.
    #
    # `INTEGRATION_CONNNECTION_LOST` - Amazon Inspector couldn't communicate
    # with the source code management platform.
    #
    # `INTERNAL_ERROR` - Amazon Inspector has encountered an internal error
    # for this resource. Amazon Inspector service will automatically resolve
    # the issue and resume the scanning. No action required from the user.
    #
    # `INVALID_ARTIFACT` - Amazon Inspector couldn't scan this resource
    # because its artifact is malformed and couldn't be safely extracted.
    #
    # `NO_INVENTORY` - Amazon Inspector couldn't find software application
    # inventory to scan for vulnerabilities. This might be caused due to
    # required Amazon Inspector associations being deleted or failing to run
    # on your resource. Please verify the status of
    # `InspectorInventoryCollection-do-not-delete` association in the SSM
    # console for the resource. Additionally, you can verify the instance's
    # inventory in the SSM Fleet Manager console.
    #
    # `NO_RESOURCES_FOUND` - Reserved for future use.
    #
    # `NO_SCAN_CONFIGURATION_ASSOCIATED` - The code repository resource
    # doesn't have an associated scan configuration.
    #
    # `PENDING_DISABLE` - This resource is pending cleanup during
    # disablement. The customer will not be billed while a resource is in
    # the pending disable status.
    #
    # `PENDING_INITIAL_SCAN` - This resource has been identified for
    # scanning, results will be available soon.
    #
    # `RESOURCE_TERMINATED` - This resource has been terminated. The
    # findings and coverage associated with this resource are in the process
    # of being cleaned up.
    #
    # `SCAN_ELIGIBILITY_EXPIRED` - The configured scan duration has lapsed
    # for this image.
    #
    # `SCAN_FREQUENCY_MANUAL` - This image will not be covered by Amazon
    # Inspector due to the repository scan frequency configuration.
    #
    # `SCAN_FREQUENCY_SCAN_ON_PUSH` - This image will be scanned one time
    # and will not new findings because of the scan frequency configuration.
    #
    # `SCAN_IN_PROGRESS` - The resource is currently being scanned.
    #
    # `STALE_INVENTORY` - Amazon Inspector wasn't able to collect an updated
    # software application inventory in the last 7 days. Please confirm the
    # required Amazon Inspector associations still exist and you can still
    # see an updated inventory in the SSM console.
    #
    # `SUCCESSFUL` - The scan was successful.
    #
    # `UNMANAGED_EC2_INSTANCE` - The EC2 instance is not managed by SSM,
    # please use the following SSM automation to remediate the issue:
    # [https://docs.aws.amazon.com/systems-manager-automation-runbooks/latest/userguide/automation-awssupport-troubleshoot-managed-instance.html](https://docs.aws.amazon.com/systems-manager-automation-runbooks/latest/userguide/automation-awssupport-troubleshoot-managed-instance.html).
    # Once the instance becomes managed by SSM, Inspector will automatically
    # begin scanning this instance.
    #
    # `UNSUPPORTED_CODE_ARTIFACTS` - The function was not scanned because it
    # has an unsupported code artifacts.
    #
    # `UNSUPPORTED_CONFIG_FILE` - Reserved for future use.
    #
    # `UNSUPPORTED_LANGUAGE` - The scan was unsuccessful because the
    # repository contains files in an unsupported programming language.
    #
    # `UNSUPPORTED_MEDIA_TYPE`- The ECR image has an unsupported media type.
    #
    # `UNSUPPORTED_OS` - Amazon Inspector does not support this OS,
    # architecture, or image manifest type at this time. To see a complete
    # list of supported operating systems see:
    # [https://docs.aws.amazon.com/inspector/latest/user/supported.html](
    # https://docs.aws.amazon.com/inspector/latest/user/supported.html).
    #
    # `UNSUPPORTED_RUNTIME` - The function was not scanned because it has an
    # unsupported runtime. To see a complete list of supported runtimes see:
    # [https://docs.aws.amazon.com/inspector/latest/user/supported.html](
    # https://docs.aws.amazon.com/inspector/latest/user/supported.html).
    #
    # `IMAGE_ARCHIVED` - This image has been archived in Amazon ECR and is
    # no longer available for scanning in Amazon Inspector.
    member reason : (AWS::Inspector2::ScanStatusReason | ::String), "reason", converter: AWS::Inspector2::Converters::ScanStatusReason, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScanStatusCode, ScanStatusCode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScanStatusReason, ScanStatusReason,
    {PendingInitialScan, "PENDING_INITIAL_SCAN", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {UnmanagedEc2Instance, "UNMANAGED_EC2_INSTANCE", ""},
    {UnsupportedOs, "UNSUPPORTED_OS", ""},
    {ScanEligibilityExpired, "SCAN_ELIGIBILITY_EXPIRED", ""},
    {ResourceTerminated, "RESOURCE_TERMINATED", ""},
    {Successful, "SUCCESSFUL", ""},
    {NoResourcesFound, "NO_RESOURCES_FOUND", ""},
    {ImageSizeExceeded, "IMAGE_SIZE_EXCEEDED", ""},
    {ScanFrequencyManual, "SCAN_FREQUENCY_MANUAL", ""},
    {ScanFrequencyScanOnPush, "SCAN_FREQUENCY_SCAN_ON_PUSH", ""},
    {Ec2InstanceStopped, "EC2_INSTANCE_STOPPED", ""},
    {PendingDisable, "PENDING_DISABLE", ""},
    {NoInventory, "NO_INVENTORY", ""},
    {StaleInventory, "STALE_INVENTORY", ""},
    {ExcludedByTag, "EXCLUDED_BY_TAG", ""},
    {UnsupportedRuntime, "UNSUPPORTED_RUNTIME", ""},
    {UnsupportedMediaType, "UNSUPPORTED_MEDIA_TYPE", ""},
    {UnsupportedConfigFile, "UNSUPPORTED_CONFIG_FILE", ""},
    {DeepInspectionPackageCollectionLimitExceeded, "DEEP_INSPECTION_PACKAGE_COLLECTION_LIMIT_EXCEEDED", ""},
    {DeepInspectionDailySsmInventoryLimitExceeded, "DEEP_INSPECTION_DAILY_SSM_INVENTORY_LIMIT_EXCEEDED", ""},
    {DeepInspectionCollectionTimeLimitExceeded, "DEEP_INSPECTION_COLLECTION_TIME_LIMIT_EXCEEDED", ""},
    {DeepInspectionNoInventory, "DEEP_INSPECTION_NO_INVENTORY", ""},
    {AgentlessInstanceStorageLimitExceeded, "AGENTLESS_INSTANCE_STORAGE_LIMIT_EXCEEDED", ""},
    {AgentlessInstanceCollectionTimeLimitExceeded, "AGENTLESS_INSTANCE_COLLECTION_TIME_LIMIT_EXCEEDED", ""},
    {PendingRevivalScan, "PENDING_REVIVAL_SCAN", ""},
    {IntegrationConnectionLost, "INTEGRATION_CONNECTION_LOST", ""},
    {AccessDeniedToEncryptionKey, "ACCESS_DENIED_TO_ENCRYPTION_KEY", ""},
    {UnsupportedLanguage, "UNSUPPORTED_LANGUAGE", ""},
    {NoScanConfigurationAssociated, "NO_SCAN_CONFIGURATION_ASSOCIATED", ""},
    {ScanInProgress, "SCAN_IN_PROGRESS", ""},
    {ImageArchived, "IMAGE_ARCHIVED", ""},
    {UnsupportedCodeArtifacts, "UNSUPPORTED_CODE_ARTIFACTS", ""},
    {ResourceUnmanaged, "RESOURCE_UNMANAGED", ""},
    {ResourceStopped, "RESOURCE_STOPPED", ""},
    {ExtractionCollectionTimeLimitExceeded, "EXTRACTION_COLLECTION_TIME_LIMIT_EXCEEDED", ""},
    {StorageLimitExceeded, "STORAGE_LIMIT_EXCEEDED", ""},
    {InvalidArtifact, "INVALID_ARTIFACT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScanType, ScanType,
    {Network, "NETWORK", ""},
    {Package, "PACKAGE", ""},
    {Code, "CODE", ""},
  )

  # A schedule.
  module Schedule
    module Readers
      define_variant_readers(
        {as_one_time, Variants::OneTime, AWS::Inspector2::OneTimeSchedule},
        {as_daily, Variants::Daily, AWS::Inspector2::DailySchedule},
        {as_weekly, Variants::Weekly, AWS::Inspector2::WeeklySchedule},
        {as_monthly, Variants::Monthly, AWS::Inspector2::MonthlySchedule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The schedule's one time.
      class OneTime
        getter value : AWS::Inspector2::OneTimeSchedule

        def initialize(@value : AWS::Inspector2::OneTimeSchedule)
        end

        include Readers
        override_variant_reader(as_one_time, AWS::Inspector2::OneTimeSchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::OneTimeSchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The schedule's daily.
      class Daily
        getter value : AWS::Inspector2::DailySchedule

        def initialize(@value : AWS::Inspector2::DailySchedule)
        end

        include Readers
        override_variant_reader(as_daily, AWS::Inspector2::DailySchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::DailySchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The schedule's weekly.
      class Weekly
        getter value : AWS::Inspector2::WeeklySchedule

        def initialize(@value : AWS::Inspector2::WeeklySchedule)
        end

        include Readers
        override_variant_reader(as_weekly, AWS::Inspector2::WeeklySchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::WeeklySchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The schedule's monthly.
      class Monthly
        getter value : AWS::Inspector2::MonthlySchedule

        def initialize(@value : AWS::Inspector2::MonthlySchedule)
        end

        include Readers
        override_variant_reader(as_monthly, AWS::Inspector2::MonthlySchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::MonthlySchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OneTime | Variants::Daily | Variants::Weekly | Variants::Monthly | Unknown

    define_variant_factories(
      {one_time, OneTime, AWS::Inspector2::OneTimeSchedule},
      {daily, Daily, AWS::Inspector2::DailySchedule},
      {weekly, Weekly, AWS::Inspector2::WeeklySchedule},
      {monthly, Monthly, AWS::Inspector2::MonthlySchedule},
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
                 when "oneTime" then Variants::OneTime.new(pull)
                 when "daily"   then Variants::Daily.new(pull)
                 when "weekly"  then Variants::Weekly.new(pull)
                 when "monthly" then Variants::Monthly.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Schedule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Schedule",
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
              in Variants::OneTime then "oneTime"
              in Variants::Daily   then "daily"
              in Variants::Weekly  then "weekly"
              in Variants::Monthly then "monthly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::Schedule::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::Schedule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::Schedule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::Schedule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::Schedule.to_json(__v, json) } }
        end
      end
    end
  end

  # The scope of resources that Amazon Inspector scans for a single scanning
  # type, including the scope level, the targeted resources, and the current
  # state.
  class ScopeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of scope. Valid values are `TENANT`, which scans all
    # resources in the Azure tenant, and `SUBSCRIPTION`, which scans only
    # the resources in the specified Azure subscriptions.
    member scope_type : (AWS::Inspector2::ScopeType | ::String), "scopeType", converter: AWS::Inspector2::Converters::ScopeType, required: true

    # The list of scope values. For subscription-level scope, these are
    # Azure subscription IDs.
    member scope_values : ::Array(::String), "scopeValues"

    # The current state of the scope configuration.
    member state : (AWS::Inspector2::ScopeState | ::String), "state", converter: AWS::Inspector2::Converters::ScopeState

    # The reason for the current state of the scope configuration.
    member state_reason : ::String, "stateReason"

    define_shape_methods
  end

  # The scope of resources to scan for a single scanning type. Provide this
  # as part of an `AzureScopeConfigurationInput` when you create or update a
  # connector.
  class ScopeConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of scope: `TENANT`, which scans all resources in the Azure
    # tenant, or `SUBSCRIPTION`, which scans only the resources in the
    # specified Azure subscriptions.
    member scope_type : (AWS::Inspector2::ScopeType | ::String), "scopeType", converter: AWS::Inspector2::Converters::ScopeType, required: true

    # The list of scope values. For subscription-level scope, these are
    # Azure subscription IDs.
    member scope_values : ::Array(::String), "scopeValues"

    define_shape_methods
  end

  # Defines the scope of repositories to be included in code security scans.
  class ScopeSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scope of projects to be selected for scanning within the
    # integrated repositories. Setting the value to `ALL` applies the scope
    # settings to all existing and future projects imported into Amazon
    # Inspector.
    member project_selection_scope : (AWS::Inspector2::ProjectSelectionScope | ::String), "projectSelectionScope", converter: AWS::Inspector2::Converters::ProjectSelectionScope

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScopeState, ScopeState,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {Error, "ERROR", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ScopeType, ScopeType,
    {Tenant, "TENANT", ""},
    {Subscription, "SUBSCRIPTION", ""},
    {Organization, "ORGANIZATION", ""},
    {Project, "PROJECT", ""},
  )

  # Details on the criteria used to define the filter for a vulnerability
  # search.
  class SearchVulnerabilitiesFilterCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs for specific vulnerabilities.
    member vulnerability_ids : ::Array(::String), "vulnerabilityIds", required: true

    define_shape_methods
  end

  class SearchVulnerabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The criteria used to filter the results of a vulnerability search.
    member filter_criteria : AWS::Inspector2::SearchVulnerabilitiesFilterCriteria, "filterCriteria", required: true

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request to a list action. For subsequent calls, use the `NextToken`
    # value returned from the previous request to continue listing results
    # after the first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchVulnerabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the listed vulnerability.
    member vulnerabilities : ::Array(AWS::Inspector2::Vulnerability), "vulnerabilities", required: true

    # The pagination parameter to be used on the next list operation to
    # retrieve more items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SendCisSessionHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the scan job.
    member scan_job_id : ::String, "scanJobId", required: true

    # **Required.**
    # The unique token that identifies the CIS session.
    member session_token : ::String, "sessionToken", required: true

    define_shape_methods
  end

  class SendCisSessionHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendCisSessionTelemetryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the scan job.
    member scan_job_id : ::String, "scanJobId", required: true

    # **Required.**
    # The unique token that identifies the CIS session.
    member session_token : ::String, "sessionToken", required: true

    # **Required.**
    # The CIS session telemetry messages.
    member messages : ::Array(AWS::Inspector2::CisSessionMessage), "messages", required: true

    define_shape_methods
  end

  class SendCisSessionTelemetryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains details about a serverless function involved in a finding.
  class ServerlessFunction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the serverless function.
    member serverless_function_name : ::String, "serverlessFunctionName"

    # The runtime of the serverless function.
    member runtime : ::String, "runtime"

    # The version of the serverless function.
    member version : ::String, "version"

    # The code digest of the serverless function.
    member code_digest : ::String, "codeDigest"

    # The date and time the serverless function was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The network ID associated with the serverless function.
    member network_id : ::String, "networkId"

    # The subnet IDs associated with the serverless function.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security group IDs associated with the serverless function.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The execution role of the serverless function.
    member execution_role : ::String, "executionRole"

    # The package type of the serverless function.
    member package_type : (AWS::Inspector2::PackageType | ::String), "packageType", converter: AWS::Inspector2::Converters::PackageType

    # The architectures of the serverless function.
    member architectures : ::Array((AWS::Inspector2::Architecture | ::String)), "architectures", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::Architecture)

    # The layers of the serverless function.
    member layers : ::Array(::String), "layers"

    define_shape_methods
  end

  # An aggregation of information about serverless functions.
  class ServerlessFunctionAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The resource IDs to aggregate findings for.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The function names to aggregate findings for.
    member function_names : ::Array(AWS::Inspector2::StringFilter), "functionNames"

    # The runtimes to aggregate findings for.
    member runtimes : ::Array(AWS::Inspector2::StringFilter), "runtimes"

    # The function tags to aggregate findings for.
    member function_tags : ::Array(AWS::Inspector2::MapFilter), "functionTags"

    # The cloud providers to aggregate findings for. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_providers : ::Array(AWS::Inspector2::StringFilter), "cloudProviders"

    # The cloud partitions to aggregate findings for. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partitions : ::Array(AWS::Inspector2::StringFilter), "cloudPartitions"

    # The cloud regions to aggregate findings for. The value format depends
    # on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_regions : ::Array(AWS::Inspector2::StringFilter), "cloudRegions"

    # The cloud organization IDs to aggregate findings for.
    member cloud_org_ids : ::Array(AWS::Inspector2::StringFilter), "cloudOrgIds"

    # The cloud account IDs to aggregate findings for.
    member cloud_account_ids : ::Array(AWS::Inspector2::StringFilter), "cloudAccountIds"

    # The order to sort results by. Valid values are `ASC` and `DESC`.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by. Specify a field name from the
    # aggregation response, such as `CRITICAL`, `HIGH`, or `ALL`.
    member sort_by : (AWS::Inspector2::ServerlessFunctionSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::ServerlessFunctionSortBy

    define_shape_methods
  end

  # A response that contains the results of a serverless function
  # aggregation.
  class ServerlessFunctionAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ID for the serverless function.
    member resource_id : ::String, "resourceId", required: true

    # The cloud service provider associated with this serverless function
    # aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::Provider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::Provider

    # The cloud account ID for the serverless function aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # The cloud infrastructure partition associated with this serverless
    # function aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    # The cloud Region associated with this serverless function aggregation.
    # The value format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud organization ID for the serverless function aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The name of the serverless function.
    member function_name : ::String, "functionName"

    # The runtime of the serverless function.
    member runtime : ::String, "runtime"

    # The tags attached to the serverless function.
    member tags : ::Hash(::String, ::String), "tags"

    # The account ID associated with the serverless function.
    member account_id : ::String, "accountId"

    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The date and time the serverless function was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of active findings with an exploit available for the
    # serverless function.
    member exploit_available_active_findings_count : ::Int64, "exploitAvailableActiveFindingsCount"

    # The number of active findings with a fix available for the serverless
    # function.
    member fix_available_active_findings_count : ::Int64, "fixAvailableActiveFindingsCount"

    define_shape_methods
  end

  # Contains metadata about a serverless function associated with a covered
  # resource.
  class ServerlessFunctionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the serverless function.
    member serverless_function_name : ::String, "serverlessFunctionName"

    # The runtime of the serverless function.
    member runtime : ::String, "runtime"

    # The tags associated with the serverless function.
    member function_tags : ::Hash(::String, ::String), "functionTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ServerlessFunctionSortBy, ServerlessFunctionSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Service, Service,
    {Ec2, "EC2", ""},
    {Ecr, "ECR", ""},
    {Lambda, "LAMBDA", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that exceeds a service quota.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # You have exceeded your service quota. To perform the requested action,
  # remove some of the relevant resources, or use Service Quotas to request
  # a service quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Severity, Severity,
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
    {Untriaged, "UNTRIAGED", ""},
  )

  # An object that contains the counts of aggregated finding per severity.
  class SeverityCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total count of findings from all severities.
    member all : ::Int64, "all"

    # The total count of medium severity findings.
    member medium : ::Int64, "medium"

    # The total count of high severity findings.
    member high : ::Int64, "high"

    # The total count of critical severity findings.
    member critical : ::Int64, "critical"

    # The total count of low severity findings.
    member low : ::Int64, "low"

    # The total count of informational severity findings.
    member informational : ::Int64, "informational"

    # The total count of untriaged findings.
    member untriaged : ::Int64, "untriaged"

    define_shape_methods
  end

  # Details about the criteria used to sort finding results.
  class SortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The finding detail field by which results are sorted.
    member field : (AWS::Inspector2::SortField | ::String), "field", converter: AWS::Inspector2::Converters::SortField, required: true

    # **Required.**
    # The order by which findings are sorted.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::SortField, SortField,
    {AwsAccountId, "AWS_ACCOUNT_ID", ""},
    {FindingType, "FINDING_TYPE", ""},
    {Severity, "SEVERITY", ""},
    {FirstObservedAt, "FIRST_OBSERVED_AT", ""},
    {LastObservedAt, "LAST_OBSERVED_AT", ""},
    {FindingStatus, "FINDING_STATUS", ""},
    {ResourceType, "RESOURCE_TYPE", ""},
    {EcrImagePushedAt, "ECR_IMAGE_PUSHED_AT", ""},
    {EcrImageRepositoryName, "ECR_IMAGE_REPOSITORY_NAME", ""},
    {EcrImageRegistry, "ECR_IMAGE_REGISTRY", ""},
    {NetworkProtocol, "NETWORK_PROTOCOL", ""},
    {ComponentType, "COMPONENT_TYPE", ""},
    {VulnerabilityId, "VULNERABILITY_ID", ""},
    {VulnerabilitySource, "VULNERABILITY_SOURCE", ""},
    {InspectorScore, "INSPECTOR_SCORE", ""},
    {VendorSeverity, "VENDOR_SEVERITY", ""},
    {EpssScore, "EPSS_SCORE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # The start CIS session message.
  class StartCisSessionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique token that identifies the CIS session.
    member session_token : ::String, "sessionToken", required: true

    define_shape_methods
  end

  class StartCisSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the scan job.
    member scan_job_id : ::String, "scanJobId", required: true

    # **Required.**
    # The start CIS session message.
    member message : AWS::Inspector2::StartCisSessionMessage, "message", required: true

    define_shape_methods
  end

  class StartCisSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartCodeSecurityScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The resource identifier for the code repository to scan.
    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCodeSecurityScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the initiated scan.
    member scan_id : ::String, "scanId"

    # The current status of the initiated scan.
    member status : (AWS::Inspector2::CodeScanStatus | ::String), "status", converter: AWS::Inspector2::Converters::CodeScanStatus

    define_shape_methods
  end

  class StartOnDemandScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to scan on demand.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The type of the resource to scan on demand.
    member resource_type : (AWS::Inspector2::OnDemandResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::OnDemandResourceType, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartOnDemandScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the on-demand scan that was started.
    member scan_id : ::String, "scanId", required: true

    define_shape_methods
  end

  # An object that described the state of Amazon Inspector scans for an
  # account.
  class State
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of Amazon Inspector for the account.
    member status : (AWS::Inspector2::Status | ::String), "status", converter: AWS::Inspector2::Converters::Status, required: true

    # **Required.**
    # The error code explaining why the account failed to enable Amazon
    # Inspector.
    member error_code : (AWS::Inspector2::ErrorCode | ::String), "errorCode", converter: AWS::Inspector2::Converters::ErrorCode, required: true

    # **Required.**
    # The error message received when the account failed to enable Amazon
    # Inspector.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::Status, Status,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
    {Suspending, "SUSPENDING", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # The status counts.
  class StatusCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of checks that failed.
    member failed : ::Int32, "failed"

    # The number of checks that were skipped.
    member skipped : ::Int32, "skipped"

    # The number of checks that passed.
    member passed : ::Int32, "passed"

    define_shape_methods
  end

  # Details about the step associated with a finding.
  class Step
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The component ID.
    member component_id : ::String, "componentId", required: true

    # **Required.**
    # The component type.
    member component_type : ::String, "componentType", required: true

    # The component ARN. The ARN can be null and is not displayed in the
    # Amazon Web Services console.
    member component_arn : ::String, "componentArn"

    define_shape_methods
  end

  # The stop CIS message progress.
  class StopCisMessageProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The progress' total checks.
    member total_checks : ::Int32, "totalChecks", default: 0

    # The progress' successful checks.
    member successful_checks : ::Int32, "successfulChecks", default: 0

    # The progress' failed checks.
    member failed_checks : ::Int32, "failedChecks", default: 0

    # The progress' not evaluated checks.
    member not_evaluated_checks : ::Int32, "notEvaluatedChecks", default: 0

    # The progress' unknown checks.
    member unknown_checks : ::Int32, "unknownChecks", default: 0

    # The progress' not applicable checks.
    member not_applicable_checks : ::Int32, "notApplicableChecks", default: 0

    # The progress' informational checks.
    member informational_checks : ::Int32, "informationalChecks", default: 0

    # The progress' error checks.
    member error_checks : ::Int32, "errorChecks", default: 0

    define_shape_methods
  end

  # The stop CIS session message.
  class StopCisSessionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the message.
    member status : (AWS::Inspector2::StopCisSessionStatus | ::String), "status", converter: AWS::Inspector2::Converters::StopCisSessionStatus, required: true

    # **Required.**
    # The progress of the message.
    member progress : AWS::Inspector2::StopCisMessageProgress, "progress", required: true

    # The reason for the message.
    member reason : ::String, "reason"

    # The message compute platform.
    member compute_platform : AWS::Inspector2::ComputePlatform, "computePlatform"

    # The message benchmark version.
    member benchmark_version : ::String, "benchmarkVersion"

    # The message benchmark profile.
    member benchmark_profile : ::String, "benchmarkProfile"

    define_shape_methods
  end

  class StopCisSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the scan job.
    member scan_job_id : ::String, "scanJobId", required: true

    # **Required.**
    # The unique token that identifies the CIS session.
    member session_token : ::String, "sessionToken", required: true

    # **Required.**
    # The stop CIS session message.
    member message : AWS::Inspector2::StopCisSessionMessage, "message", required: true

    define_shape_methods
  end

  class StopCisSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::StopCisSessionStatus, StopCisSessionStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {Interrupted, "INTERRUPTED", ""},
    {UnsupportedOs, "UNSUPPORTED_OS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::StringComparison, StringComparison,
    {Equals, "EQUALS", ""},
    {Prefix, "PREFIX", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # An object that describes the details of a string filter.
  class StringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use when comparing values in the filter.
    member comparison : (AWS::Inspector2::StringComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::StringComparison, required: true

    # **Required.**
    # The value to filter on.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Details about a successful association or disassociation between a code
  # repository and a scan configuration.
  class SuccessfulAssociationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the scan configuration that was
    # successfully associated or disassociated.
    member scan_configuration_arn : ::String, "scanConfigurationArn"

    member resource : AWS::Inspector2::CodeSecurityResource::Type, "resource", converter: AWS::Inspector2::CodeSecurityResource

    define_shape_methods
  end

  # A suggested fix for a vulnerability in your Lambda function code.
  class SuggestedFix
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fix's description.
    member description : ::String, "description"

    # The fix's code.
    member code : ::String, "code"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::TagComparison, TagComparison,
    {Equals, "EQUALS", ""},
  )

  # The tag filter.
  class TagFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag filter comparison value.
    member comparison : (AWS::Inspector2::TagComparison | ::String), "comparison", converter: AWS::Inspector2::Converters::TagComparison, required: true

    # **Required.**
    # The tag filter key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag filter value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to apply a tag to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to be added to a resource.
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
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # The time.
  class Time
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The time of day in 24-hour format (00:00).
    member time_of_day : ::String, "timeOfDay", required: true

    # **Required.**
    # The timezone.
    member timezone : ::String, "timezone", required: true

    define_shape_methods
  end

  # The details that define an aggregation based on finding title.
  class TitleAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The finding titles to aggregate on.
    member titles : ::Array(AWS::Inspector2::StringFilter), "titles"

    # The vulnerability IDs of the findings.
    member vulnerability_ids : ::Array(AWS::Inspector2::StringFilter), "vulnerabilityIds"

    # The resource type to aggregate on. For Google Cloud Platform (GCP)
    # resources, the resource type is `compute.googleapis.com/Instance`,
    # `cloudfunctions.googleapis.com/Function`, or
    # `artifactregistry.googleapis.com/DockerImage`.
    member resource_type : (AWS::Inspector2::AggregationResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::AggregationResourceType

    # The type of finding to aggregate on.
    member finding_type : (AWS::Inspector2::AggregationFindingType | ::String), "findingType", converter: AWS::Inspector2::Converters::AggregationFindingType

    # The order to sort results by.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by.
    member sort_by : (AWS::Inspector2::TitleSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::TitleSortBy

    define_shape_methods
  end

  # A response that contains details on the results of a finding aggregation
  # by title.
  class TitleAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title that the findings were aggregated on.
    member title : ::String, "title", required: true

    # The vulnerability ID of the finding.
    member vulnerability_id : ::String, "vulnerabilityId"

    # The ID of the Amazon Web Services account associated with the
    # findings.
    member account_id : ::String, "accountId"

    # An object that represent the count of matched findings per severity.
    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::TitleSortBy, TitleSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCisScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CIS scan configuration ARN.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # The scan name for the CIS scan configuration.
    member scan_name : ::String, "scanName"

    # The security level for the CIS scan configuration. Security level
    # refers to the Benchmark levels that CIS assigns to a profile.
    member security_level : (AWS::Inspector2::CisSecurityLevel | ::String), "securityLevel", converter: AWS::Inspector2::Converters::CisSecurityLevel

    # The schedule for the CIS scan configuration.
    member schedule : AWS::Inspector2::Schedule::Type, "schedule", converter: AWS::Inspector2::Schedule

    # The targets for the CIS scan configuration.
    member targets : AWS::Inspector2::UpdateCisTargets, "targets"

    define_shape_methods
  end

  class UpdateCisScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CIS scan configuration ARN.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    define_shape_methods
  end

  # Updates CIS targets.
  class UpdateCisTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target account ids.
    member account_ids : ::Array(::String), "accountIds"

    # The target resource tags.
    member target_resource_tags : ::Hash(::String, ::Array(::String)), "targetResourceTags"

    define_shape_methods
  end

  class UpdateCodeSecurityIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the code security integration to
    # update.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The updated integration details specific to the repository provider
    # type.
    member details : AWS::Inspector2::UpdateIntegrationDetails::Type, "details", converter: AWS::Inspector2::UpdateIntegrationDetails, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_arn="
      @integration_arn.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCodeSecurityIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated code security
    # integration.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The current status of the updated code security integration.
    member status : (AWS::Inspector2::IntegrationStatus | ::String), "status", converter: AWS::Inspector2::Converters::IntegrationStatus, required: true

    define_shape_methods
  end

  class UpdateCodeSecurityScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the scan configuration to update.
    member scan_configuration_arn : ::String, "scanConfigurationArn", required: true

    # **Required.**
    # The updated configuration settings for the code security scan.
    member configuration : AWS::Inspector2::CodeSecurityScanConfiguration, "configuration", required: true

    define_shape_methods
  end

  class UpdateCodeSecurityScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated scan configuration.
    member scan_configuration_arn : ::String, "scanConfigurationArn"

    define_shape_methods
  end

  # The per-scan-type inheritance reset settings for the
  # `UpdateConfiguration` operation. Each member is independently optional.
  # Including a member in this structure resets that scan type's
  # configuration to inherit from the delegated administrator.
  class UpdateConfigurationInheritance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The inheritance mode for Amazon EC2 scan configuration. Set to
    # `INHERIT_FROM_ADMIN` to reset the member account's Amazon EC2 scan
    # configuration to inherit from the delegated administrator. If omitted,
    # the member account's existing Amazon EC2 scan configuration is not
    # changed.
    member ec2_configuration : (AWS::Inspector2::InheritanceMode | ::String), "ec2Configuration", converter: AWS::Inspector2::Converters::InheritanceMode

    # The inheritance mode for Amazon ECR scan configuration. Set to
    # `INHERIT_FROM_ADMIN` to reset the member account's Amazon ECR scan
    # configuration to inherit from the delegated administrator. If omitted,
    # the member account's existing Amazon ECR scan configuration is not
    # changed.
    member ecr_configuration : (AWS::Inspector2::InheritanceMode | ::String), "ecrConfiguration", converter: AWS::Inspector2::Converters::InheritanceMode

    member ami_configuration : (AWS::Inspector2::InheritanceMode | ::String), "amiConfiguration", converter: AWS::Inspector2::Converters::InheritanceMode

    define_shape_methods
  end

  class UpdateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The 12-digit Amazon Web Services account ID of the member account
    # whose scan configuration you want to update. When specified, you must
    # be the delegated administrator for this member account. If not
    # specified, the operation updates your own configuration and propagates
    # changes to any member accounts that have not been individually
    # configured.
    member account_id : ::String, "accountId"

    # Specifies how the ECR automated re-scan will be updated for your
    # environment.
    member ecr_configuration : AWS::Inspector2::EcrConfiguration, "ecrConfiguration"

    # Specifies how the Amazon EC2 automated scan will be updated for your
    # environment.
    member ec2_configuration : AWS::Inspector2::Ec2Configuration, "ec2Configuration"

    # The Amazon Machine Image (AMI) scan configuration to apply to the
    # account.
    member ami_configuration : AWS::Inspector2::AmiConfiguration, "amiConfiguration"

    # Specifies which scan-type configurations to reset to the delegated
    # administrator's inherited values for the targeted member account. Each
    # member of this structure is independently optional. When specified,
    # `ec2Configuration` and `ecrConfiguration` must be absent, and
    # `accountId` must also be present. Only `INHERIT_FROM_ADMIN` is valid
    # for each member. If not specified, the operation uses the
    # `ec2Configuration` and `ecrConfiguration` parameters instead.
    member update_configuration_inheritance : AWS::Inspector2::UpdateConfigurationInheritance, "updateConfigurationInheritance"

    define_shape_methods
  end

  class UpdateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector to update.
    member connector_arn : ::String, "connectorArn", required: true

    # The updated description of the connector.
    member description : ::String, "description"

    # The updated provider-specific configuration details for the connector.
    member provider_detail : AWS::Inspector2::ProviderDetailUpdate::Type, "providerDetail", converter: AWS::Inspector2::ProviderDetailUpdate

    define_shape_methods
  end

  class UpdateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated connector.
    member connector_arn : ::String, "connectorArn"

    define_shape_methods
  end

  class UpdateConnectorScanConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Web Services Config connector.
    member aws_config_connector_arn : ::String, "awsConfigConnectorArn", required: true

    # **Required.**
    # The scan configuration settings to apply.
    member scan_configuration : AWS::Inspector2::ConnectorScanConfiguration, "scanConfiguration", required: true

    define_shape_methods
  end

  class UpdateConnectorScanConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEc2DeepInspectionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify `TRUE` to activate Amazon Inspector deep inspection in your
    # account, or `FALSE` to deactivate. Member accounts in an organization
    # cannot deactivate deep inspection, instead the delegated administrator
    # for the organization can deactivate a member account using
    # [BatchUpdateMemberEc2DeepInspectionStatus](https://docs.aws.amazon.com/inspector/v2/APIReference/API_BatchUpdateMemberEc2DeepInspectionStatus.html).
    member activate_deep_inspection : ::Bool, "activateDeepInspection"

    # The Amazon Inspector deep inspection custom paths you are adding for
    # your account.
    member package_paths : ::Array(::String), "packagePaths"

    define_shape_methods
  end

  class UpdateEc2DeepInspectionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current Amazon Inspector deep inspection custom paths for your
    # account.
    member package_paths : ::Array(::String), "packagePaths"

    # The current Amazon Inspector deep inspection custom paths for the
    # organization.
    member org_package_paths : ::Array(::String), "orgPackagePaths"

    # The status of Amazon Inspector deep inspection in your account.
    member status : (AWS::Inspector2::Ec2DeepInspectionStatus | ::String), "status", converter: AWS::Inspector2::Converters::Ec2DeepInspectionStatus

    # An error message explaining why new Amazon Inspector deep inspection
    # custom paths could not be added.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class UpdateEncryptionKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A KMS key ID for the encryption key.
    member kms_key_id : ::String, "kmsKeyId", required: true

    # **Required.**
    # The scan type for the encryption key.
    member scan_type : (AWS::Inspector2::ScanType | ::String), "scanType", converter: AWS::Inspector2::Converters::ScanType, required: true

    # **Required.**
    # The resource type for the encryption key.
    member resource_type : (AWS::Inspector2::ResourceType | ::String), "resourceType", converter: AWS::Inspector2::Converters::ResourceType, required: true

    define_shape_methods
  end

  class UpdateEncryptionKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) of the filter to update.
    member filter_arn : ::String, "filterArn", required: true

    # Specifies the action that is to be applied to the findings that match
    # the filter.
    member action : (AWS::Inspector2::FilterAction | ::String), "action", converter: AWS::Inspector2::Converters::FilterAction

    # A description of the filter.
    member description : ::String, "description"

    # Defines the criteria to be update in the filter.
    member filter_criteria : AWS::Inspector2::FilterCriteria, "filterCriteria"

    # The name of the filter.
    member name : ::String, "name"

    # The reason the filter was updated.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class UpdateFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Number (ARN) of the successfully updated filter.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Contains the details required to complete the GitHub App installation
  # for a GitHub Enterprise Server integration.
  class UpdateGitHubEnterpriseServerAppInstallationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization code received from GitHub Enterprise Server.
    member code : ::String, "code", required: true

    # **Required.**
    # The installation ID of the GitHub App associated with the integration.
    member installation_id : ::String, "installationId", required: true

    # The PKCE state token used to validate the authorization request.
    member state_token : ::String, "stateToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", installation_id="
      @installation_id.inspect(io)
      io << ", state_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the details required to update an integration with a GitHub
  # Enterprise Server instance. Provide one of the following, depending on the
  # step of the setup flow.
  module UpdateGitHubEnterpriseServerIntegrationDetail
    module Readers
      define_variant_readers(
        {as_app_installation, Variants::AppInstallation, AWS::Inspector2::UpdateGitHubEnterpriseServerAppInstallationDetail},
        {as_app_registration, Variants::AppRegistration, AWS::Inspector2::GitHubEnterpriseServerAppRegistrationDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details for completing the GitHub App installation step of the GitHub
      # Enterprise Server integration.
      class AppInstallation
        getter value : AWS::Inspector2::UpdateGitHubEnterpriseServerAppInstallationDetail

        def initialize(@value : AWS::Inspector2::UpdateGitHubEnterpriseServerAppInstallationDetail)
        end

        include Readers
        override_variant_reader(as_app_installation, AWS::Inspector2::UpdateGitHubEnterpriseServerAppInstallationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::UpdateGitHubEnterpriseServerAppInstallationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details for completing the GitHub App manifest registration step of
      # the GitHub Enterprise Server integration.
      class AppRegistration
        getter value : AWS::Inspector2::GitHubEnterpriseServerAppRegistrationDetail

        def initialize(@value : AWS::Inspector2::GitHubEnterpriseServerAppRegistrationDetail)
        end

        include Readers
        override_variant_reader(as_app_registration, AWS::Inspector2::GitHubEnterpriseServerAppRegistrationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::GitHubEnterpriseServerAppRegistrationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AppInstallation | Variants::AppRegistration | Unknown

    define_variant_factories(
      {app_installation, AppInstallation, AWS::Inspector2::UpdateGitHubEnterpriseServerAppInstallationDetail},
      {app_registration, AppRegistration, AWS::Inspector2::GitHubEnterpriseServerAppRegistrationDetail},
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
                 when "appInstallation" then Variants::AppInstallation.new(pull)
                 when "appRegistration" then Variants::AppRegistration.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateGitHubEnterpriseServerIntegrationDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateGitHubEnterpriseServerIntegrationDetail",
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
              in Variants::AppInstallation then "appInstallation"
              in Variants::AppRegistration then "appRegistration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details required to update an integration with GitHub.
  class UpdateGitHubIntegrationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization code received from GitHub to update the integration.
    member code : ::String, "code", required: true

    # **Required.**
    # The installation ID of the GitHub App associated with the integration.
    member installation_id : ::String, "installationId", required: true

    # The PKCE state token used to validate the authorization request.
    member state_token : ::String, "stateToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", installation_id="
      @installation_id.inspect(io)
      io << ", state_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details required to update an integration with a self-managed
  # GitLab instance.
  class UpdateGitLabSelfManagedIntegrationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization code received from the self-managed GitLab instance
    # to update the integration.
    member auth_code : ::String, "authCode", required: true

    # The PKCE state token used to validate the authorization request.
    member state_token : ::String, "stateToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_code="
      io << "[REDACTED]"
      io << ", state_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details required to update a code security integration with a
  # specific repository provider.
  module UpdateIntegrationDetails
    module Readers
      define_variant_readers(
        {as_gitlab_self_managed, Variants::GitlabSelfManaged, AWS::Inspector2::UpdateGitLabSelfManagedIntegrationDetail},
        {as_github, Variants::Github, AWS::Inspector2::UpdateGitHubIntegrationDetail},
        {as_github_enterprise_server, Variants::GithubEnterpriseServer, AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details specific to updating an integration with a self-managed GitLab
      # instance.
      class GitlabSelfManaged
        getter value : AWS::Inspector2::UpdateGitLabSelfManagedIntegrationDetail

        def initialize(@value : AWS::Inspector2::UpdateGitLabSelfManagedIntegrationDetail)
        end

        include Readers
        override_variant_reader(as_gitlab_self_managed, AWS::Inspector2::UpdateGitLabSelfManagedIntegrationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::UpdateGitLabSelfManagedIntegrationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details specific to updating an integration with GitHub.
      class Github
        getter value : AWS::Inspector2::UpdateGitHubIntegrationDetail

        def initialize(@value : AWS::Inspector2::UpdateGitHubIntegrationDetail)
        end

        include Readers
        override_variant_reader(as_github, AWS::Inspector2::UpdateGitHubIntegrationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::UpdateGitHubIntegrationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details specific to updating an integration with a GitHub Enterprise
      # Server instance.
      class GithubEnterpriseServer
        getter value : AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail::Type

        def initialize(@value : AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail::Type)
        end

        include Readers
        override_variant_reader(as_github_enterprise_server, AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail.to_json(value, json)
        end
      end
    end

    alias Type = Variants::GitlabSelfManaged | Variants::Github | Variants::GithubEnterpriseServer | Unknown

    define_variant_factories(
      {gitlab_self_managed, GitlabSelfManaged, AWS::Inspector2::UpdateGitLabSelfManagedIntegrationDetail},
      {github, Github, AWS::Inspector2::UpdateGitHubIntegrationDetail},
      {github_enterprise_server, GithubEnterpriseServer, AWS::Inspector2::UpdateGitHubEnterpriseServerIntegrationDetail::Type},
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
                 when "gitlabSelfManaged"      then Variants::GitlabSelfManaged.new(pull)
                 when "github"                 then Variants::Github.new(pull)
                 when "githubEnterpriseServer" then Variants::GithubEnterpriseServer.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateIntegrationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateIntegrationDetails",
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
              in Variants::GitlabSelfManaged      then "gitlabSelfManaged"
              in Variants::Github                 then "github"
              in Variants::GithubEnterpriseServer then "githubEnterpriseServer"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Inspector2::UpdateIntegrationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Inspector2::UpdateIntegrationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Inspector2::UpdateIntegrationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Inspector2::UpdateIntegrationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Inspector2::UpdateIntegrationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdateOrgEc2DeepInspectionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Inspector deep inspection custom paths you are adding for
    # your organization.
    member org_package_paths : ::Array(::String), "orgPackagePaths", required: true

    define_shape_methods
  end

  class UpdateOrgEc2DeepInspectionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines which scan types are enabled automatically for new members of
    # your Amazon Inspector organization.
    member auto_enable : AWS::Inspector2::AutoEnable, "autoEnable", required: true

    define_shape_methods
  end

  class UpdateOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated status of scan types automatically enabled for new members
    # of your Amazon Inspector organization.
    member auto_enable : AWS::Inspector2::AutoEnable, "autoEnable", required: true

    define_shape_methods
  end

  # Contains usage information about the cost of Amazon Inspector operation.
  class Usage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of scan. Valid values:
    #
    # - Amazon Web Services – `EC2_INSTANCE_HOURS`,
    #   `EC2_AGENTLESS_INSTANCE_HOURS`, `EC2_AMI_HOURS`,
    #   `EC2_AMI_ONE_SHOT_SCAN`, `ECR_INITIAL_SCAN`, `ECR_RESCAN`,
    #   `LAMBDA_FUNCTION_HOURS`, `LAMBDA_FUNCTION_CODE_HOURS`,
    #   `CODE_REPOSITORY_SAST`, `CODE_REPOSITORY_IAC`, or
    #   `CODE_REPOSITORY_SCA`.
    # - Microsoft Azure – `AZURE_VM_AGENT_BASED_INSTANCE_HOURS`,
    #   `AZURE_CONTAINER_IMAGE_INITIAL_SCAN`,
    #   `AZURE_CONTAINER_IMAGE_RESCAN`, or
    #   `AZURE_SERVERLESS_FUNCTION_HOURS`.
    # - Google Cloud Platform (GCP) – `GCP_VM_AGENT_BASED_INSTANCE_HOURS`,
    #   `GCP_CONTAINER_IMAGE_INITIAL_SCAN`, `GCP_CONTAINER_IMAGE_RESCAN`, or
    #   `GCP_CLOUD_RUN_HOURS` (Cloud Run functions).
    member type_ : (AWS::Inspector2::UsageType | ::String), "type", converter: AWS::Inspector2::Converters::UsageType

    # The total of usage.
    member total : ::Float64, "total", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly cost of Amazon Inspector.
    member estimated_monthly_cost : ::Float64, "estimatedMonthlyCost", default: 0.0, converter: AWS::JSON::Float64Converter

    # The currency type used when calculating usage data.
    member currency : (AWS::Inspector2::Currency | ::String), "currency", converter: AWS::Inspector2::Converters::Currency

    # The cloud provider associated with the usage information. Valid
    # values:
    #
    # - `AWS` – Amazon Web Services resources.
    # - `AZURE` – Microsoft Azure resources.
    # - `GCP` – Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::CloudProvider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::CloudProvider

    define_shape_methods
  end

  # The total of usage for an account ID.
  class UsageTotal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID of the account that usage data was retrieved for.
    member account_id : ::String, "accountId"

    # An object representing the total usage for an account.
    member usage : ::Array(AWS::Inspector2::Usage), "usage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::UsageType, UsageType,
    {Ec2InstanceHours, "EC2_INSTANCE_HOURS", ""},
    {EcrInitialScan, "ECR_INITIAL_SCAN", ""},
    {EcrRescan, "ECR_RESCAN", ""},
    {LambdaFunctionHours, "LAMBDA_FUNCTION_HOURS", ""},
    {LambdaFunctionCodeHours, "LAMBDA_FUNCTION_CODE_HOURS", ""},
    {CodeRepositorySast, "CODE_REPOSITORY_SAST", ""},
    {CodeRepositoryIac, "CODE_REPOSITORY_IAC", ""},
    {CodeRepositorySca, "CODE_REPOSITORY_SCA", ""},
    {Ec2AgentlessInstanceHours, "EC2_AGENTLESS_INSTANCE_HOURS", ""},
    {AzureContainerImageInitialScan, "AZURE_CONTAINER_IMAGE_INITIAL_SCAN", ""},
    {AzureContainerImageRescan, "AZURE_CONTAINER_IMAGE_RESCAN", ""},
    {AzureVmAgentBasedInstanceHours, "AZURE_VM_AGENT_BASED_INSTANCE_HOURS", ""},
    {AzureServerlessFunctionHours, "AZURE_SERVERLESS_FUNCTION_HOURS", ""},
    {Ec2AmiHours, "EC2_AMI_HOURS", ""},
    {Ec2AmiOneShotScan, "EC2_AMI_ONE_SHOT_SCAN", ""},
    {GcpVmAgentBasedInstanceHours, "GCP_VM_AGENT_BASED_INSTANCE_HOURS", ""},
    {GcpCloudRunHours, "GCP_CLOUD_RUN_HOURS", ""},
    {GcpContainerImageInitialScan, "GCP_CONTAINER_IMAGE_INITIAL_SCAN", ""},
    {GcpContainerImageRescan, "GCP_CONTAINER_IMAGE_RESCAN", ""},
  )

  # The state of the Amazon Inspector VM scanner.
  class VMScannerState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the VM scanner is activated.
    member activated : ::Bool, "activated"

    # The date and time the VM scanner was activated.
    member activated_at : ::Time, "activatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the VM scanner.
    member status : (AWS::Inspector2::VMScannerStatus | ::String), "status", converter: AWS::Inspector2::Converters::VMScannerStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::VMScannerStatus, VMScannerStatus,
    {Success, "SUCCESS", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::Inspector2::ValidationExceptionReason | ::String), "reason", converter: AWS::Inspector2::Converters::ValidationExceptionReason

    # The fields that failed validation.
    member fields : ::Array(AWS::Inspector2::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The request has failed validation due to missing required fields or
  # having invalid inputs.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # An object that describes a validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the validation exception.
    member name : ::String, "name", required: true

    # **Required.**
    # The validation exception message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  # Contains details about a VM instance involved in a finding.
  class Vm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the VM instance.
    member type_ : ::String, "type"

    # The name of the VM instance.
    member vm_name : ::String, "vmName"

    # The image reference of the VM instance.
    member vm_image_reference : ::String, "vmImageReference"

    # The IPv4 addresses of the VM instance.
    member ip_v4_addresses : ::Array(::String), "ipV4Addresses"

    # The IPv6 addresses of the VM instance.
    member ip_v6_addresses : ::Array(::String), "ipV6Addresses"

    # The network ID associated with the VM instance.
    member network_id : ::String, "networkId"

    # The subnet IDs of the VM instance.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security group IDs associated with the VM instance.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The date and time the VM instance was launched.
    member launched_at : ::Time, "launchedAt", converter: AWS::JSON::EpochSecondsConverter

    # The platform of the VM instance.
    member platform : ::String, "platform"

    # The execution role of the VM instance.
    member execution_role : ::String, "executionRole"

    # The key name associated with the VM instance.
    member key_name : ::String, "keyName"

    define_shape_methods
  end

  # An aggregation of information about VM instances.
  class VmInstanceAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The resource IDs to aggregate findings for.
    member resource_ids : ::Array(AWS::Inspector2::StringFilter), "resourceIds"

    # The operating systems to aggregate findings for.
    member operating_systems : ::Array(AWS::Inspector2::StringFilter), "operatingSystems"

    # The instance tags to aggregate findings for.
    member instance_tags : ::Array(AWS::Inspector2::MapFilter), "instanceTags"

    # The VM image references to aggregate findings for.
    member vm_image_references : ::Array(AWS::Inspector2::StringFilter), "vmImageReferences"

    # The cloud providers to aggregate findings for. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_providers : ::Array(AWS::Inspector2::StringFilter), "cloudProviders"

    # The cloud partitions to aggregate findings for. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partitions : ::Array(AWS::Inspector2::StringFilter), "cloudPartitions"

    # The cloud regions to aggregate findings for. The value format depends
    # on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_regions : ::Array(AWS::Inspector2::StringFilter), "cloudRegions"

    # The cloud organization IDs to aggregate findings for.
    member cloud_org_ids : ::Array(AWS::Inspector2::StringFilter), "cloudOrgIds"

    # The cloud account IDs to aggregate findings for.
    member cloud_account_ids : ::Array(AWS::Inspector2::StringFilter), "cloudAccountIds"

    # The order to sort results by. Valid values are `ASC` and `DESC`.
    member sort_order : (AWS::Inspector2::SortOrder | ::String), "sortOrder", converter: AWS::Inspector2::Converters::SortOrder

    # The value to sort results by. Specify a field name from the
    # aggregation response, such as `CRITICAL`, `HIGH`, `ALL`, or
    # `NETWORK_FINDINGS`.
    member sort_by : (AWS::Inspector2::VmInstanceSortBy | ::String), "sortBy", converter: AWS::Inspector2::Converters::VmInstanceSortBy

    define_shape_methods
  end

  # A response that contains the results of a VM instance aggregation.
  class VmInstanceAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ID for the VM instance.
    member resource_id : ::String, "resourceId", required: true

    # The cloud service provider associated with this VM instance
    # aggregation. Valid values:
    #
    # - `AWS` – Findings from Amazon Web Services resources.
    # - `AZURE` – Findings from Microsoft Azure resources.
    # - `GCP` – Findings from Google Cloud Platform (GCP) resources.
    member cloud_provider : (AWS::Inspector2::Provider | ::String), "cloudProvider", converter: AWS::Inspector2::Converters::Provider

    # The cloud account ID for the VM instance aggregation.
    member cloud_account_id : ::String, "cloudAccountId"

    # The cloud infrastructure partition associated with this VM instance
    # aggregation. Valid values:
    #
    # - `aws` – Amazon Web Services commercial Regions.
    # - `aws-cn` – Amazon Web Services China Regions.
    # - `aws-us-gov` – Amazon Web Services GovCloud (US) Regions.
    # - `AzureCloud` – Azure commercial Regions.
    member cloud_partition : ::String, "cloudPartition"

    # The cloud Region associated with this VM instance aggregation. The
    # value format depends on the cloud provider:
    #
    # - An Amazon Web Services Region, such as `us-east-1`.
    # - An Azure region, such as `eastus`.
    # - A Google Cloud Platform (GCP) location, such as the region
    #   `us-central1` or the zone `us-central1-a`.
    member cloud_region : ::String, "cloudRegion"

    # The cloud organization ID for the VM instance aggregation.
    member cloud_org_id : ::String, "cloudOrgId"

    # The VM image reference for the VM instance.
    member vm_image_reference : ::String, "vmImageReference"

    # The operating system of the VM instance.
    member operating_system : ::String, "operatingSystem"

    # The tags attached to the VM instance.
    member tags : ::Hash(::String, ::String), "tags"

    # The account ID associated with the VM instance.
    member account_id : ::String, "accountId"

    member severity_counts : AWS::Inspector2::SeverityCounts, "severityCounts"

    # The number of network findings for the VM instance. This field applies
    # only to Amazon Web Services resources.
    member network_findings : ::Int64, "networkFindings"

    # The number of active findings with an exploit available for the VM
    # instance.
    member exploit_available_active_findings_count : ::Int64, "exploitAvailableActiveFindingsCount"

    # The number of active findings with a fix available for the VM
    # instance.
    member fix_available_active_findings_count : ::Int64, "fixAvailableActiveFindingsCount"

    define_shape_methods
  end

  # Contains metadata about a virtual machine (VM) instance associated with
  # a covered resource.
  class VmInstanceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the VM instance.
    member tags : ::Hash(::String, ::String), "tags"

    # The platform of the VM instance.
    member platform : (AWS::Inspector2::VmPlatform | ::String), "platform", converter: AWS::Inspector2::Converters::VmPlatform

    # The inventory hash of the VM instance.
    member inventory_hash : ::String, "inventoryHash"

    # The image reference of the VM instance.
    member vm_image_reference : ::String, "vmImageReference"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::VmInstanceSortBy, VmInstanceSortBy,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {All, "ALL", ""},
    {NetworkFindings, "NETWORK_FINDINGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::VmPlatform, VmPlatform,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Contains details about a specific vulnerability Amazon Inspector can
  # detect.
  class Vulnerability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the specific vulnerability.
    member id : ::String, "id", required: true

    # The Common Weakness Enumeration (CWE) associated with the
    # vulnerability.
    member cwes : ::Array(::String), "cwes"

    # An object that contains the Cybersecurity and Infrastructure Security
    # Agency (CISA) details for the vulnerability.
    member cisa_data : AWS::Inspector2::CisaData, "cisaData"

    # The source of the vulnerability information. Possible results are
    # `RHEL`, `AMAZON_CVE`, `DEBIAN` or `NVD`.
    member source : (AWS::Inspector2::VulnerabilitySource | ::String), "source", converter: AWS::Inspector2::Converters::VulnerabilitySource

    # A description of the vulnerability.
    member description : ::String, "description"

    # An object that contains information about the Amazon Web Services
    # Threat Intel Group (ATIG) details for the vulnerability.
    member atig_data : AWS::Inspector2::AtigData, "atigData"

    # The severity assigned by the vendor.
    member vendor_severity : ::String, "vendorSeverity"

    # An object that contains the Common Vulnerability Scoring System (CVSS)
    # Version 4 details for the vulnerability.
    member cvss4 : AWS::Inspector2::Cvss4, "cvss4"

    # An object that contains the Common Vulnerability Scoring System (CVSS)
    # Version 3 details for the vulnerability.
    member cvss3 : AWS::Inspector2::Cvss3, "cvss3"

    # A list of related vulnerabilities.
    member related_vulnerabilities : ::Array(::String), "relatedVulnerabilities"

    # An object that contains the Common Vulnerability Scoring System (CVSS)
    # Version 2 details for the vulnerability.
    member cvss2 : AWS::Inspector2::Cvss2, "cvss2"

    # The date and time when the vendor created this vulnerability.
    member vendor_created_at : ::Time, "vendorCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the vendor last updated this vulnerability.
    member vendor_updated_at : ::Time, "vendorUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A link to the official source material for this vulnerability.
    member source_url : ::String, "sourceUrl"

    # Links to various resources with more information on this
    # vulnerability.
    member reference_urls : ::Array(::String), "referenceUrls"

    # An object that contains details on when the exploit was observed.
    member exploit_observed : AWS::Inspector2::ExploitObserved, "exploitObserved"

    # Platforms that the vulnerability can be detected on.
    member detection_platforms : ::Array(::String), "detectionPlatforms"

    # An object that contains the Exploit Prediction Scoring System (EPSS)
    # score for a vulnerability.
    member epss : AWS::Inspector2::Epss, "epss"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector2::VulnerabilitySource, VulnerabilitySource,
    {Nvd, "NVD", ""},
  )

  # Information on the vulnerable package identified by a finding.
  class VulnerablePackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vulnerable package.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the vulnerable package.
    member version : ::String, "version", required: true

    # The source layer hash of the vulnerable package.
    member source_layer_hash : ::String, "sourceLayerHash"

    # The epoch of the vulnerable package.
    member epoch : ::Int32, "epoch", default: 0

    # The release of the vulnerable package.
    member release : ::String, "release"

    # The architecture of the vulnerable package.
    member arch : ::String, "arch"

    # The package manager of the vulnerable package.
    member package_manager : (AWS::Inspector2::PackageManager | ::String), "packageManager", converter: AWS::Inspector2::Converters::PackageManager

    # The file path of the vulnerable package.
    member file_path : ::String, "filePath"

    # The version of the package that contains the vulnerability fix.
    member fixed_in_version : ::String, "fixedInVersion"

    # The code to run in your environment to update packages with a fix
    # available.
    member remediation : ::String, "remediation"

    # The Amazon Resource Number (ARN) of the Amazon Web Services Lambda
    # function affected by a finding.
    member source_lambda_layer_arn : ::String, "sourceLambdaLayerArn"

    # The runtime reachability status of the vulnerable package. For more
    # information, see [Understanding runtime
    # reachability](https://docs.aws.amazon.com/inspector/latest/user/findings-understanding-runtime-reachability.html)
    # in the Amazon Inspector user guide.
    member runtime_reachability : (AWS::Inspector2::RuntimeReachability | ::String), "runtimeReachability", converter: AWS::Inspector2::Converters::RuntimeReachability

    # The reason for the runtime reachability status of the vulnerable
    # package. For more information, see [Understanding runtime
    # reachability](https://docs.aws.amazon.com/inspector/latest/user/findings-understanding-runtime-reachability.html)
    # in the Amazon Inspector user guide.
    member runtime_reachability_reason : (AWS::Inspector2::RuntimeReachabilityReason | ::String), "runtimeReachabilityReason", converter: AWS::Inspector2::Converters::RuntimeReachabilityReason

    # The package URL (purl) of the vulnerable package.
    member purl : ::String, "purl"

    define_shape_methods
  end

  # A weekly schedule.
  class WeeklySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The weekly schedule's start time.
    member start_time : AWS::Inspector2::Time, "startTime", required: true

    # **Required.**
    # The weekly schedule's days.
    member days : ::Array((AWS::Inspector2::Day | ::String)), "days", converter: ::JSON::ArrayConverter(AWS::Inspector2::Converters::Day), required: true

    define_shape_methods
  end
end
