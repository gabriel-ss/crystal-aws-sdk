require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Continuum
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permission to perform this action. Verify that your IAM
  # policy includes the required permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A software package implicated by a finding.
  class AffectedPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The package name.
    member name : ::String, "name", required: true

    # The affected version.
    member version : ::String, "version"

    # The earliest version that resolves the issue, when one is known.
    member fixed_in_version : ::String, "fixedInVersion"

    # The package Manager.
    member package_manager : ::String, "packageManager"

    define_shape_methods
  end

  # HTTP method recorded on an exploit artifact.
  #
  # An enum rather than a pattern-constrained string: callers branch on the
  # method, so the full set belongs in the generated SDKs. A producer value
  # outside this set omits the exploit artifact rather than surfacing an
  # unmodeled method.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ArtifactHttpMethod, ArtifactHttpMethod,
    {Get, "GET", ""},
    {Head, "HEAD", ""},
    {Post, "POST", ""},
    {Put, "PUT", ""},
    {Patch, "PATCH", ""},
    {Delete, "DELETE", ""},
    {Options, "OPTIONS", ""},
  )

  # Specifies the Collector ARN and data-access role to associate with this
  # Environment.
  class AssociateCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector Data Access Role.
    member collector_data_access_role_arn : ::String, "collectorDataAccessRoleArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the Environment and the Collector associated by this request.
  class AssociateCollectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The associated Collector.
    member associated_collector : AWS::Continuum::AssociatedCollector, "associatedCollector", required: true

    define_shape_methods
  end

  # The associated Collector.
  class AssociatedCollector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    define_shape_methods
  end

  # The associated Environment.
  class AssociatedEnvironment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::EnvironmentStatus | ::String), "status", converter: AWS::Continuum::Converters::EnvironmentStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Input for deleting multiple pentests.
  class BatchDeletePentestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of pentest IDs to delete.
    member pentest_ids : ::Array(::String), "pentestIds", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Output for the BatchDeletePentests operation.
  class BatchDeletePentestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of successfully deleted pentests.
    member deleted : ::Array(AWS::Continuum::Pentest), "deleted"

    # List of pentests that could not be deleted and the reasons for
    # failure.
    member failed : ::Array(AWS::Continuum::DeletePentestFailure), "failed"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deleted="
      io << "[REDACTED]"
      io << ", failed="
      @failed.inspect(io)
      io << ">"
    end
  end

  # Input for BatchGetPentestFindings operation.
  class BatchGetPentestFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # List of finding IDs to retrieve.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentestFindings operation.
  class BatchGetPentestFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of successfully retrieved findings.
    member findings : ::Array(AWS::Continuum::PentestFinding), "findings"

    # List of finding IDs that could not be found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " findings="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for retrieving multiple tasks by their IDs for a pentest job.
  class BatchGetPentestJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # List of task IDs to retrieve.
    member task_ids : ::Array(::String), "taskIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentestJobTasks operation.
  class BatchGetPentestJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of successfully retrieved tasks.
    member tasks : ::Array(AWS::Continuum::PentestTask), "tasks"

    # List of task IDs that could not be found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for BatchGetPentestJobs operation.
  class BatchGetPentestJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of pentest job IDs to retrieve.
    member pentest_job_ids : ::Array(::String), "pentestJobIds", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentestJobs operation.
  class BatchGetPentestJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of successfully retrieved pentests jobs.
    member pentest_jobs : ::Array(AWS::Continuum::PentestJob), "pentestJobs"

    # List of pentest job IDs that could not be found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_jobs="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for batch getting pentest threat model runs.
  class BatchGetPentestThreatModelRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of pentest threat model run identifiers to retrieve.
    member pentest_threat_model_run_ids : ::Array(::String), "pentestThreatModelRunIds", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Output for batch getting pentest threat model runs.
  class BatchGetPentestThreatModelRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of pentest threat model runs that were found.
    member pentest_threat_model_runs : ::Array(AWS::Continuum::PentestThreatModelRun), "pentestThreatModelRuns", required: true

    # The list of pentest threat model run identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_threat_model_runs="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for batch getting threats.
  class BatchGetPentestThreatsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of threat IDs to retrieve.
    member threat_ids : ::Array(::String), "threatIds", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Output for batch getting threats.
  class BatchGetPentestThreatsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of threats that were found.
    member threats : ::Array(AWS::Continuum::PentestThreat), "threats", required: true

    # The list of threat identifiers that were not found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threats="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for retrieving multiple pentests by their IDs.
  class BatchGetPentestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of pentest IDs to retrieve.
    member pentest_ids : ::Array(::String), "pentestIds", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    define_shape_methods
  end

  # Output for the BatchGetPentests operation.
  class BatchGetPentestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of successfully retrieved pentests.
    member pentests : ::Array(AWS::Continuum::Pentest), "pentests"

    # List of pentest IDs that could not be found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentests="
      io << "[REDACTED]"
      io << ", not_found="
      @not_found.inspect(io)
      io << ">"
    end
  end

  # Input for batch retrieving target domains.
  class BatchGetTargetDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of target domain IDs to retrieve.
    member target_domain_ids : ::Array(::String), "targetDomainIds", required: true

    define_shape_methods
  end

  # Output for the BatchGetTargetDomains operation.
  class BatchGetTargetDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of retrieved target domains.
    member target_domains : ::Array(AWS::Continuum::TargetDomain), "targetDomains"

    # List of target domain IDs that could not be found.
    member not_found : ::Array(::String), "notFound"

    define_shape_methods
  end

  # The code Configuration Details.
  class CodeConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Collector data access configuration returned for an environment.
    member collector_details : AWS::Continuum::CollectorDetails, "collectorDetails"

    # GA source configuration for code and customer-authored context.
    member source_configuration : AWS::Continuum::EnvironmentSourceConfiguration, "sourceConfiguration"

    # Environment-level operating policy.
    member environment_configuration : AWS::Continuum::EnvironmentConfiguration, "environmentConfiguration"

    # The latest Scan.
    member latest_scan : AWS::Continuum::CodeScanSummary, "latestScan"

    define_shape_methods
  end

  # The code Scan Data.
  class CodeScanData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the scan Run.
    member scan_run_id : ::String, "scanRunId", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::ScanStatus | ::String), "status", converter: AWS::Continuum::Converters::ScanStatus, required: true

    # **Required.**
    # The origin.
    member origin : (AWS::Continuum::ScanOrigin | ::String), "origin", converter: AWS::Continuum::Converters::ScanOrigin, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The completed At.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    # The failure Message.
    member failure_message : ::String, "failureMessage"

    # The failure Stage.
    member failure_stage : (AWS::Continuum::ScanFailureStage | ::String), "failureStage", converter: AWS::Continuum::Converters::ScanFailureStage

    define_shape_methods
  end

  # The code Scan Summary.
  class CodeScanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the scan Run.
    member scan_run_id : ::String, "scanRunId", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::ScanStatus | ::String), "status", converter: AWS::Continuum::Converters::ScanStatus, required: true

    # **Required.**
    # The origin.
    member origin : (AWS::Continuum::ScanOrigin | ::String), "origin", converter: AWS::Continuum::Converters::ScanOrigin, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The completed At.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    # The failure Message.
    member failure_message : ::String, "failureMessage"

    # The failure Stage.
    member failure_stage : (AWS::Continuum::ScanFailureStage | ::String), "failureStage", converter: AWS::Continuum::Converters::ScanFailureStage

    define_shape_methods
  end

  # The historical code source selected for a finding or issue. This is
  # provenance, not the environment's current configuration. The referenced
  # integration may have been removed.
  class CodeSourceRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The integration that supplied this repository when its source was
    # pinned.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The provider that supplied this repository.
    member provider : (AWS::Continuum::CodeSourceRepositoryProvider | ::String), "provider", converter: AWS::Continuum::Converters::CodeSourceRepositoryProvider, required: true

    # **Required.**
    # GitHub owner/repo, GitLab full project path, or S3 logical archive
    # name.
    member repository : ::String, "repository", required: true

    # **Required.**
    # The Build workspace directory used in workspace-qualified code paths.
    member workspace_name : ::String, "workspaceName", required: true

    # Optional pinned GitHub or GitLab commit captured from the verified
    # manifest when the finding is pinned or released, then inherited by its
    # issue. Absent for S3 and for older or backfilled records whose
    # manifest has expired or did not record a commit. Read operations never
    # fetch the manifest. The repository can be known even when this member
    # is absent.
    member commit_sha : ::String, "commitSha"

    # Optional pinned GitHub or GitLab branch captured with the finding's
    # source. Absent for S3 and for older or backfilled records whose
    # manifest has expired or did not record a branch. Read operations never
    # fetch the manifest.
    member branch : ::String, "branch"

    define_shape_methods
  end

  # The provider that supplied the historical code source.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::CodeSourceRepositoryProvider, CodeSourceRepositoryProvider,
    {Github, "GITHUB", ""},
    {Gitlab, "GITLAB", ""},
    {S3, "S3", ""},
  )

  # Collector data access configuration returned for an environment.
  class CollectorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the collector Data Access Role.
    member collector_data_access_role_arn : ::String, "collectorDataAccessRoleArn"

    define_shape_methods
  end

  # The lifecycle status of a Collector.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::CollectorStatus, CollectorStatus,
    {Active, "ACTIVE", "The Collector is available for reads, updates, and associations."},
    {PendingDeletion, "PENDING_DELETION", "Deletion has started. New Collectors for the same account and Region\nremain blocked until cleanup completes and the record is removed."},
  )

  # The collector Summary.
  class CollectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    # **Required.**
    # The type.
    member type_ : (AWS::Continuum::CollectorType | ::String), "type", converter: AWS::Continuum::Converters::CollectorType, required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::CollectorStatus | ::String), "status", converter: AWS::Continuum::Converters::CollectorStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The source collected by a Collector. Additional kinds can be added as
  # they become supported; recorder provisioning remains a service detail.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::CollectorType, CollectorType,
    {AwsCollector, "AWS_COLLECTOR", "Collect AWS resource configuration."},
  )

  # A single condition: a signal, an operator, and a value. The service
  # checks that the operator and value are valid for the signal when the
  # policy is created or updated.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The package attribute that the condition tests.
    member signal : (AWS::Continuum::Signal | ::String), "signal", converter: AWS::Continuum::Converters::Signal, required: true

    # **Required.**
    # How the signal is compared with the value.
    member operator : (AWS::Continuum::Operator | ::String), "operator", converter: AWS::Continuum::Converters::Operator, required: true

    # The value to compare the signal with. Omit it for the PRESENT
    # operator, which takes no value.
    member value : AWS::Continuum::ConditionValue::Type, "value", converter: AWS::Continuum::ConditionValue

    define_shape_methods
  end

  # The value of a condition. Specify exactly one member, matching the signal
  # and operator: `packageIdentity` for PACKAGE_IDENTITY with MATCHES,
  # `severity` for INSPECTOR_SEVERITY with AT_LEAST, EQUALS, or NOT_EQUALS,
  # and `stringSet` for INSPECTOR_SEVERITY with IN. No signal takes
  # `stringValue`.
  module ConditionValue
    module Readers
      define_variant_readers(
        {as_package_identity, Variants::PackageIdentity, AWS::Continuum::PackageIdentity},
        {as_severity, Variants::Severity, (AWS::Continuum::InspectorSeverity | ::String)},
        {as_string_value, Variants::StringValue, ::String},
        {as_string_set, Variants::StringSet, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The package to match, for the PACKAGE_IDENTITY signal.
      class PackageIdentity
        getter value : AWS::Continuum::PackageIdentity

        def initialize(@value : AWS::Continuum::PackageIdentity)
        end

        include Readers
        override_variant_reader(as_package_identity, AWS::Continuum::PackageIdentity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PackageIdentity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon Inspector severity, for the INSPECTOR_SEVERITY signal.
      class Severity
        getter value : (AWS::Continuum::InspectorSeverity | ::String)

        def initialize(@value : (AWS::Continuum::InspectorSeverity | ::String))
        end

        include Readers
        override_variant_reader(as_severity, (AWS::Continuum::InspectorSeverity | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::Converters::InspectorSeverity.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Continuum::Converters::InspectorSeverity.to_json(value, json)
        end
      end

      # A single string value. No signal accepts it, so a condition that sets
      # `stringValue` returns `ValidationException`. For one severity, use
      # `severity`.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A set of up to 20 values, for the IN operator.
      class StringSet
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_set, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PackageIdentity | Variants::Severity | Variants::StringValue | Variants::StringSet | Unknown

    define_variant_factories(
      {package_identity, PackageIdentity, AWS::Continuum::PackageIdentity},
      {severity, Severity, (AWS::Continuum::InspectorSeverity | ::String)},
      {string_value, StringValue, ::String},
      {string_set, StringSet, ::Array(::String)},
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
                 when "packageIdentity" then Variants::PackageIdentity.new(pull)
                 when "severity"        then Variants::Severity.new(pull)
                 when "stringValue"     then Variants::StringValue.new(pull)
                 when "stringSet"       then Variants::StringSet.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConditionValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConditionValue",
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
              in Variants::PackageIdentity then "packageIdentity"
              in Variants::Severity        then "severity"
              in Variants::StringValue     then "stringValue"
              in Variants::StringSet       then "stringSet"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::ConditionValue::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::ConditionValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::ConditionValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::ConditionValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::ConditionValue.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. Check the
  # state of the resource and try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The create Code Configuration.
  class CreateCodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # GA source configuration for code and customer-authored context.
    member source_configuration : AWS::Continuum::EnvironmentSourceConfiguration, "sourceConfiguration"

    # Environment-level operating policy.
    member environment_configuration : AWS::Continuum::EnvironmentConfiguration, "environmentConfiguration"

    define_shape_methods
  end

  # Specifies the environment and the finding document to ingest.
  class CreateCodeFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The ocsf Document.
    member ocsf_document : ::AWS::Document, "ocsfDocument", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the identifier, ARN, title, and initial status of the newly
  # ingested finding.
  class CreateCodeFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the finding.
    member finding_arn : ::String, "findingArn", required: true

    # **Required.**
    # The title.
    member title : ::String, "title", required: true

    # **Required.**
    # The lifecycle status of a finding as it moves through Continuum's
    # processing pipeline. CONFIRMED, DISCARDED, and NOT_PURSUED are
    # terminal states. A CONFIRMED finding is associated with an issue,
    # which owns the subsequent remediation lifecycle. The finding's own
    # status doesn't change after that.
    member status : (AWS::Continuum::FindingStatus | ::String), "status", converter: AWS::Continuum::Converters::FindingStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class CreateCodeScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCodeScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scan.
    member scan : AWS::Continuum::CodeScanSummary, "scan", required: true

    define_shape_methods
  end

  # Creates a Collector for the authenticated caller.
  class CreateCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type.
    member type_ : (AWS::Continuum::CollectorType | ::String), "type", converter: AWS::Continuum::Converters::CollectorType

    # The kubernetes Cluster Role.
    member kubernetes_cluster_role : AWS::Continuum::KubernetesClusterRoleConfiguration, "k8ClusterRole"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # Tags to add to the Collector when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", kubernetes_cluster_role="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains the identifier and ARN of the newly created Collector.
  class CreateCollectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    # **Required.**
    # The type.
    member type_ : (AWS::Continuum::CollectorType | ::String), "type", converter: AWS::Continuum::Converters::CollectorType, required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::CollectorStatus | ::String), "status", converter: AWS::Continuum::Converters::CollectorStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags on the Collector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The create Environment Configuration.
  class CreateEnvironmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The code Configuration.
    member code_configuration : AWS::Continuum::CreateCodeConfiguration, "codeConfiguration"

    # Configuration for pentesting. An empty object is rejected.
    member pentest_configuration : AWS::Continuum::PentestConfigurationInput, "pentestConfiguration"

    define_shape_methods
  end

  # Specifies the name and type-specific configuration of the new
  # environment. Source and operating-policy settings belong to
  # configuration.codeConfiguration. Pentest settings belong to
  # configuration.pentestConfiguration.
  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # The configuration.
    member configuration : AWS::Continuum::CreateEnvironmentConfiguration, "configuration"

    # Tags to add to the environment when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains the identifier and ARN of the newly created environment.
  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::EnvironmentStatus | ::String), "status", converter: AWS::Continuum::Converters::EnvironmentStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags on the environment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Specifies the provider configuration and name for the new integration.
  class CreateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # Provider-specific configuration. Exactly one union member is set.
    member provider_configuration : AWS::Continuum::ProviderConfiguration::Type, "providerConfiguration", converter: AWS::Continuum::ProviderConfiguration, required: true

    # Identifies a customer managed KMS key. On create, accepts a key ID,
    # key ARN, alias name, or alias ARN. On read, the service returns the
    # resolved key ARN.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags on a resource, as a map of tag keys to tag values. A resource
    # carries at most 50 tags of your own, plus up to 3
    # `aws:cloudformation:` tags when a CloudFormation stack creates it.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provider_configuration="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains the original identifier, ARN, and creation time of the new or
  # replayed integration. A replay can refer to an integration that has
  # since been deleted.
  class CreateIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a Continuum integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # ARN of a Continuum integration, of the form
    # `arn:{partition}:continuum:{region}:{account}:integrations/{integrationId}`.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Identifies a customer managed KMS key. On create, accepts a key ID,
    # key ARN, alias name, or alias ARN. On read, the service returns the
    # resolved key ARN.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags on a resource, as a map of tag keys to tag values. A resource
    # carries at most 50 tags of your own, plus up to 3
    # `aws:cloudformation:` tags when a CloudFormation stack creates it.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for `CreatePackageDecision`.
  class CreatePackageDecisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The package URL (purl) of the package version to evaluate, such as
    # `pkg:npm/lodash@4.17.21`.
    member purl : ::String, "purl", required: true

    # Idempotency token. Generated SDKs fill it automatically. Within one
    # hour, the same token with the same parameters returns the original
    # decision, and the same token with different parameters returns
    # ValidationException. Requests without a token are rejected with
    # ValidationException.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for `CreatePackageDecision`.
  class CreatePackageDecisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the decision. Use it with GetPackageDecision and
    # ListDecisionEvidence.
    member decision_id : ::String, "decisionId", required: true

    # **Required.**
    # The package URL (purl) that was evaluated, as accepted by the service.
    member canonical_purl : ::String, "canonicalPurl", required: true

    # **Required.**
    # The result of policy evaluation: DENY when the malicious-package
    # baseline or a deny rule matched and no policy exception suppressed it,
    # otherwise ALLOW.
    member evaluated_action : (AWS::Continuum::PackageAction | ::String), "evaluatedAction", converter: AWS::Continuum::Converters::PackageAction, required: true

    # **Required.**
    # The action to take. It differs from evaluatedAction only when
    # enforcementMode is AUDIT: evaluatedAction is then DENY and
    # enforcementAction is ALLOW.
    member enforcement_action : (AWS::Continuum::PackageAction | ::String), "enforcementAction", converter: AWS::Continuum::Converters::PackageAction, required: true

    # **Required.**
    # The strongest enforcement mode among matches that a policy exception
    # didn't suppress: ENFORCE for the malicious-package baseline or an
    # enforced rule, AUDIT for an audit-mode rule. NONE when there is no
    # such match, including when policy exceptions suppressed every match.
    member enforcement_mode : (AWS::Continuum::EnforcementMode | ::String), "enforcementMode", converter: AWS::Continuum::Converters::EnforcementMode, required: true

    # **Required.**
    # Why the decision was made.
    member reason : (AWS::Continuum::DecisionReason | ::String), "reason", converter: AWS::Continuum::Converters::DecisionReason, required: true

    define_shape_methods
  end

  # Input for creating a new penetration test.
  class CreatePentestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Title of the penetration test.
    member title : ::String, "title", required: true

    # Assets to be tested during the penetration test.
    member assets : AWS::Continuum::PentestAssets, "assets"

    # A list of risk types excluded from the pentest execution.
    member exclude_risk_types : ::Array((AWS::Continuum::PentestRiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestRiskType)

    # Service role ARN for accessing customer resources.
    member service_role : ::String, "serviceRole"

    # CloudWatch log group and stream prefix where pentest execution logs
    # are stored.
    member log_config : AWS::Continuum::PentestCloudWatchLog, "logConfig"

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # Configuration for network traffic filtering.
    member network_traffic_config : AWS::Continuum::PentestNetworkTrafficConfig, "networkTrafficConfig"

    # Strategy for code remediation on findings.
    member code_remediation_strategy : (AWS::Continuum::PentestCodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::Continuum::Converters::PentestCodeRemediationStrategy

    # Strategy for threat modeling when the pentest runs.
    member threat_modeling_strategy : (AWS::Continuum::PentestThreatModelingStrategy | ::String), "threatModelingStrategy", converter: AWS::Continuum::Converters::PentestThreatModelingStrategy

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::Continuum::PentestCleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::Continuum::Converters::PentestCleanUpStrategy

    # List of managed skills to disable for this pentest.
    member disable_managed_skills : ::Array((AWS::Continuum::PentestSkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestSkillType)

    # VPC configuration that the security testing environment accesses.
    member vpc_config : AWS::Continuum::PentestVpcConfig, "vpcConfig"

    # Max billable agent-hours for jobs created from this pentest.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", network_traffic_config="
      io << "[REDACTED]"
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", threat_modeling_strategy="
      @threat_modeling_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ">"
    end
  end

  # Output for the CreatePentest operation.
  class CreatePentestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the created pentest.
    member pentest_id : ::String, "pentestId"

    # Title of the created pentest.
    member title : ::String, "title"

    # Timestamp when the pentest was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Assets to be tested in the created pentest.
    member assets : AWS::Continuum::PentestAssets, "assets"

    # A list of risk types excluded from the pentest execution.
    member exclude_risk_types : ::Array((AWS::Continuum::PentestRiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestRiskType)

    # CloudWatch log group and stream prefix where pentest execution logs
    # are stored.
    member log_config : AWS::Continuum::PentestCloudWatchLog, "logConfig"

    # Service role ARN for accessing customer resources.
    member service_role : ::String, "serviceRole"

    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId"

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::Continuum::PentestCleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::Continuum::Converters::PentestCleanUpStrategy

    # Max billable agent-hours for jobs created from this pentest.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ">"
    end
  end

  # Input for `CreateSupplyChainPolicyException`.
  class CreateSupplyChainPolicyExceptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The exception to create: the policy and rules it suppresses, the
    # package it applies to, a justification, and an expiry time.
    member exception : AWS::Continuum::SupplyChainPolicyException, "exception", required: true

    # Tags to add to the policy exception when it's created.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token. Generated SDKs fill it automatically. Within one
    # hour, the same token with the same exception returns the exception it
    # created. The same token with a different exception, or after that
    # exception was deleted, returns ConflictException. Tags are not
    # compared, and a repeated create leaves the exception's tags unchanged.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for `CreateSupplyChainPolicyException`.
  class CreateSupplyChainPolicyExceptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Opaque identifier generated by the service.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy exception.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The policy exception as stored.
    member exception : AWS::Continuum::SupplyChainPolicyException, "exception", required: true

    # **Required.**
    # Computed from expiresAt at read time.
    member status : (AWS::Continuum::ExceptionStatus | ::String), "status", converter: AWS::Continuum::Converters::ExceptionStatus, required: true

    # **Required.**
    # The time the policy exception was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy exception was last updated. Equal to createdAt for
    # a new exception.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags on the policy exception.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for `CreateSupplyChainPolicy`.
  class CreateSupplyChainPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy to create: its name, description, and rules.
    member policy : AWS::Continuum::SupplyChainPolicy, "policy", required: true

    # Tags to add to the policy when it's created.
    member tags : ::Hash(::String, ::String), "tags"

    # Idempotency token. Generated SDKs fill it automatically. Within one
    # hour, the same token with the same policy returns the policy it
    # created. The same token with a different policy, or after that policy
    # was deleted, returns ConflictException. Tags are not compared, and a
    # repeated create leaves the policy's tags unchanged.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for `CreateSupplyChainPolicy`.
  class CreateSupplyChainPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Opaque identifier generated by the service.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The policy as stored.
    member policy : AWS::Continuum::SupplyChainPolicy, "policy", required: true

    # **Required.**
    # The time the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy was last updated. Equal to createdAt for a new
    # policy.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags on the policy.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for creating a new target domain.
  class CreateTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Domain name of the target domain.
    member target_domain_name : ::String, "targetDomainName", required: true

    # **Required.**
    # Verification method for the target domain.
    member verification_method : (AWS::Continuum::DomainVerificationMethod | ::String), "verificationMethod", converter: AWS::Continuum::Converters::DomainVerificationMethod, required: true

    # Tags to add to the target domain when it's created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Output for the CreateTargetDomain operation.
  class CreateTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the created target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # Name of the created target domain.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # Current verification status of the registered target domain.
    member verification_status : (AWS::Continuum::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::Continuum::Converters::TargetDomainStatus, required: true

    # Reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    # Verification details to verify registered target domain.
    member verification_details : AWS::Continuum::TargetDomainVerificationDetails, "verificationDetails"

    # Timestamp when the target domain was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the target domain was last successfully verified.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # One item of evidence recorded for a decision. Exactly one member is set.
  module DecisionEvidence
    module Readers
      define_variant_readers(
        {as_mandatory_baseline, Variants::MandatoryBaseline, AWS::Continuum::MandatoryBaselineEvidence},
        {as_policy_rule_match, Variants::PolicyRuleMatch, AWS::Continuum::PolicyRuleMatchEvidence},
        {as_policy_exception, Variants::PolicyException, AWS::Continuum::PolicyExceptionEvidence},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The service-managed malicious-package baseline matched the package.
      class MandatoryBaseline
        getter value : AWS::Continuum::MandatoryBaselineEvidence

        def initialize(@value : AWS::Continuum::MandatoryBaselineEvidence)
        end

        include Readers
        override_variant_reader(as_mandatory_baseline, AWS::Continuum::MandatoryBaselineEvidence)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::MandatoryBaselineEvidence.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A rule in one of your policies matched the package.
      class PolicyRuleMatch
        getter value : AWS::Continuum::PolicyRuleMatchEvidence

        def initialize(@value : AWS::Continuum::PolicyRuleMatchEvidence)
        end

        include Readers
        override_variant_reader(as_policy_rule_match, AWS::Continuum::PolicyRuleMatchEvidence)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PolicyRuleMatchEvidence.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A policy exception suppressed one or more matching rules.
      class PolicyException
        getter value : AWS::Continuum::PolicyExceptionEvidence

        def initialize(@value : AWS::Continuum::PolicyExceptionEvidence)
        end

        include Readers
        override_variant_reader(as_policy_exception, AWS::Continuum::PolicyExceptionEvidence)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PolicyExceptionEvidence.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MandatoryBaseline | Variants::PolicyRuleMatch | Variants::PolicyException | Unknown

    define_variant_factories(
      {mandatory_baseline, MandatoryBaseline, AWS::Continuum::MandatoryBaselineEvidence},
      {policy_rule_match, PolicyRuleMatch, AWS::Continuum::PolicyRuleMatchEvidence},
      {policy_exception, PolicyException, AWS::Continuum::PolicyExceptionEvidence},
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
                 when "mandatoryBaseline" then Variants::MandatoryBaseline.new(pull)
                 when "policyRuleMatch"   then Variants::PolicyRuleMatch.new(pull)
                 when "policyException"   then Variants::PolicyException.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DecisionEvidence",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DecisionEvidence",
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
              in Variants::MandatoryBaseline then "mandatoryBaseline"
              in Variants::PolicyRuleMatch   then "policyRuleMatch"
              in Variants::PolicyException   then "policyException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::DecisionEvidence::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::DecisionEvidence.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::DecisionEvidence.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::DecisionEvidence.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::DecisionEvidence.to_json(__v, json) } }
        end
      end
    end
  end

  # Why a decision was made.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::DecisionReason, DecisionReason,
    {NoDenyMatch, "NO_DENY_MATCH", "No baseline or deny rule match applied to the package: nothing matched, or\npolicy exceptions suppressed every match."},
    {MaliciousPackage, "MALICIOUS_PACKAGE", "The service-managed malicious-package baseline matched the package and no\npolicy exception suppressed it."},
    {PolicyRuleMatched, "POLICY_RULE_MATCHED", "A rule in one of your policies matched the package and no policy exception\nsuppressed it."},
  )

  # Specifies the Collector to delete.
  class DeleteCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collectorId"}

    define_shape_methods
  end

  # Specifies the environment to delete.
  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    define_shape_methods
  end

  # Specifies the integration to delete.
  class DeleteIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the integration.
    member integration_id : ::String, "integrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "integrationId"}

    define_shape_methods
  end

  # Information about a failed pentest deletion attempt.
  class DeletePentestFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the pentest that failed to delete.
    member pentest_id : ::String, "pentestId"

    # Reason for the deletion failure.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Input for `DeleteSupplyChainPolicyException`.
  class DeleteSupplyChainPolicyExceptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the policy exception to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Input for `DeleteSupplyChainPolicy`.
  class DeleteSupplyChainPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the policy to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Input for deleting a target domain.
  class DeleteTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the target domain to delete.
    member target_domain_id : ::String, "targetDomainId", ignore_serialize: true, required: true, http: {location: :label, wire: "targetDomainId"}

    define_shape_methods
  end

  # Output for the DeleteTargetDomain operation.
  class DeleteTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier of the deleted target domain.
    member target_domain_id : ::String, "targetDomainId"

    define_shape_methods
  end

  # The state of a delivered pull or merge request, as Continuum last read
  # it from GitHub or GitLab. Continuum reads it again each time a scan of
  # the environment is queued.
  class DeliveredChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the pull or merge request is still open, was merged, or was
    # closed without being merged.
    member state : (AWS::Continuum::DeliveredChangeRequestState | ::String), "state", converter: AWS::Continuum::Converters::DeliveredChangeRequestState, required: true

    # **Required.**
    # When Continuum last read it from the provider.
    member checked_at : ::Time, "checkedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When it was merged. Present only when `state` is MERGED and the
    # provider reported the time.
    member merged_at : ::Time, "mergedAt", converter: AWS::JSON::DateTimeStringConverter

    # When it was closed, merged or not. Absent while it is open.
    member closed_at : ::Time, "closedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The state of a delivered pull or merge request.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::DeliveredChangeRequestState, DeliveredChangeRequestState,
    {Open, "OPEN", "Open and waiting for review."},
    {Merged, "MERGED", "Merged."},
    {Closed, "CLOSED", "Closed without being merged."},
  )

  # Cause of a PATCH delivery's current state. Stored on
  # DeliveryState.reason and summarized on IssuePatchDelivery for failed and
  # skipped deliveries. These are outcomes of one delivery lifecycle, not
  # shared operation error enums. The two existing skip-code wire values are
  # retained for compatibility.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::DeliveryReason, DeliveryReason,
    {ArtifactReadFailed, "ARTIFACT_READ_FAILED", ""},
    {ArtifactSourceMismatch, "ARTIFACT_SOURCE_MISMATCH", ""},
    {ArtifactSourceMissing, "ARTIFACT_SOURCE_MISSING", ""},
    {BuildNotFound, "BUILD_NOT_FOUND", ""},
    {BuildReadFailed, "BUILD_READ_FAILED", ""},
    {BuildResultScopeMismatch, "BUILD_RESULT_SCOPE_MISMATCH", ""},
    {DeliveryNotConfigured, "DELIVERY_NOT_CONFIGURED", ""},
    {DeliverySourceKindChanged, "DELIVERY_SOURCE_KIND_CHANGED", ""},
    {DuplicateLogicalRepository, "DUPLICATE_LOGICAL_REPOSITORY", ""},
    {DuplicateOrInvalidRepository, "DUPLICATE_OR_INVALID_REPOSITORY", ""},
    {EnvironmentDeleted, "ENVIRONMENT_DELETED", ""},
    {EnvironmentNotActive, "ENVIRONMENT_NOT_ACTIVE", ""},
    {EnvironmentNotFound, "ENVIRONMENT_NOT_FOUND", ""},
    {EnvironmentReadFailed, "ENVIRONMENT_READ_FAILED", ""},
    {S3AccessDenied, "S3_ACCESS_DENIED", ""},
    {S3SourcePrefixOverlap, "S3_SOURCE_PREFIX_OVERLAP", ""},
    {SourceIntegrationUnresolved, "SOURCE_INTEGRATION_UNRESOLVED", ""},
    {SourceIntegrationReadFailed, "SOURCE_INTEGRATION_READ_FAILED", ""},
    {SourceIntegrationInvalid, "SOURCE_INTEGRATION_INVALID", ""},
    {SourceIntegrationChanged, "SOURCE_INTEGRATION_CHANGED", ""},
    {ExportCredentialsMissing, "EXPORT_CREDENTIALS_MISSING", ""},
    {ExportCredentialExpiryInvalid, "EXPORT_CREDENTIAL_EXPIRY_INVALID", ""},
    {ExportDestinationInvalid, "EXPORT_DESTINATION_INVALID", ""},
    {ExportExistingObjectMismatch, "EXPORT_EXISTING_OBJECT_MISMATCH", ""},
    {ExportPutFailed, "EXPORT_PUT_FAILED", ""},
    {ExportReconciliationReadFailed, "EXPORT_RECONCILIATION_READ_FAILED", ""},
    {ExportRoleAssumptionFailed, "EXPORT_ROLE_ASSUMPTION_FAILED", ""},
    {GithubAccessDenied, "GITHUB_ACCESS_DENIED", ""},
    {GithubBaseNotFound, "GITHUB_BASE_NOT_FOUND", "The pinned Build commit or one of its trees is no longer readable."},
    {GithubBranchConflict, "GITHUB_BRANCH_CONFLICT", "The deterministic delivery branch or its pull request names different\ncontent."},
    {GithubNotFound, "GITHUB_NOT_FOUND", ""},
    {GithubRateLimited, "GITHUB_RATE_LIMITED", ""},
    {GithubRepositoryChanged, "GITHUB_REPOSITORY_CHANGED", ""},
    {GithubRepositoryNotFound, "GITHUB_REPOSITORY_NOT_FOUND", ""},
    {GithubRequestFailed, "GITHUB_REQUEST_FAILED", ""},
    {GithubRequestRejected, "GITHUB_REQUEST_REJECTED", ""},
    {GithubResponseInvalid, "GITHUB_RESPONSE_INVALID", ""},
    {GreenAttemptNotSuccessful, "GREEN_ATTEMPT_NOT_SUCCESSFUL", "The GREEN attempt that staged the patch ended without PatchDelivered, or a\nlater attempt superseded it."},
    {GreenCompletionNotObserved, "GREEN_COMPLETION_NOT_OBSERVED", "The staging GREEN attempt never completed within the delivery wait bound."},
    {PatchNotSelected, "PATCH_NOT_SELECTED", "The GREEN attempt completed with PATCH_STAGED and did not select this\npatch."},
    {IncompleteSourceReference, "INCOMPLETE_SOURCE_REFERENCE", ""},
    {InvalidArchiveDigest, "INVALID_ARCHIVE_DIGEST", ""},
    {InvalidArtifactSource, "INVALID_ARTIFACT_SOURCE", ""},
    {InvalidCompletedManifest, "INVALID_COMPLETED_MANIFEST", ""},
    {InvalidExportReceipt, "INVALID_EXPORT_RECEIPT", ""},
    {InvalidGithubProvenance, "INVALID_GITHUB_PROVENANCE", ""},
    {InvalidS3Destination, "INVALID_S3_DESTINATION", ""},
    {InvalidServiceReceipt, "INVALID_SERVICE_RECEIPT", ""},
    {InvalidSourceInventory, "INVALID_SOURCE_INVENTORY", ""},
    {InvalidSourceManifest, "INVALID_SOURCE_MANIFEST", ""},
    {InvalidSourceReference, "INVALID_SOURCE_REFERENCE", ""},
    {IssueIntegrityFailure, "ISSUE_INTEGRITY_FAILURE", ""},
    {IssueNotFound, "ISSUE_NOT_FOUND", ""},
    {ManifestInventoryMismatch, "MANIFEST_INVENTORY_MISMATCH", ""},
    {ManifestProvenanceChanged, "MANIFEST_PROVENANCE_CHANGED", ""},
    {ManifestRepositorySetMismatch, "MANIFEST_REPOSITORY_SET_MISMATCH", ""},
    {ManifestScopeOrVersionMismatch, "MANIFEST_SCOPE_OR_VERSION_MISMATCH", ""},
    {MissingBuildResult, "MISSING_BUILD_RESULT", ""},
    {MissingCompletedManifest, "MISSING_COMPLETED_MANIFEST", ""},
    {MissingResultDigest, "MISSING_RESULT_DIGEST", ""},
    {MissingSourceManifest, "MISSING_SOURCE_MANIFEST", ""},
    {MissingSourceTarget, "MISSING_SOURCE_TARGET", ""},
    {PatchNotApplicable, "PATCH_NOT_APPLICABLE", "A hunk does not match the exact pinned file bytes it was generated\nagainst."},
    {PatchStorageIdentityMissing, "PATCH_STORAGE_IDENTITY_MISSING", ""},
    {PatchUnsupported, "PATCH_UNSUPPORTED", "Rename, mode change, binary content, workflow file, unsafe path, or a\nsymlink or submodule at a patched path."},
    {PublicationOutcomeUnknownAfterRetryLimit, "PUBLICATION_OUTCOME_UNKNOWN_AFTER_RETRY_LIMIT", ""},
    {PublisherDeadlineExceeded, "PUBLISHER_DEADLINE_EXCEEDED", ""},
    {ResultCompletedManifestMismatch, "RESULT_COMPLETED_MANIFEST_MISMATCH", ""},
    {ResultSourceBindingMismatch, "RESULT_SOURCE_BINDING_MISMATCH", ""},
    {ServiceCopyDigestMismatch, "SERVICE_COPY_DIGEST_MISMATCH", ""},
    {ServiceObjectReadFailed, "SERVICE_OBJECT_READ_FAILED", ""},
    {ServiceObjectTooLarge, "SERVICE_OBJECT_TOO_LARGE", ""},
    {ServiceReceiptOutsideIssue, "SERVICE_RECEIPT_OUTSIDE_ISSUE", ""},
    {SourceObjectDigestMismatch, "SOURCE_OBJECT_DIGEST_MISMATCH", ""},
    {SourceReferenceOutsideBuild, "SOURCE_REFERENCE_OUTSIDE_BUILD", ""},
    {SourceTargetBuildMismatch, "SOURCE_TARGET_BUILD_MISMATCH", ""},
    {UnknownRepository, "UNKNOWN_REPOSITORY", ""},
    {UnknownSourceProvider, "UNKNOWN_SOURCE_PROVIDER", ""},
    {UnsupportedEnvironmentSchema, "UNSUPPORTED_ENVIRONMENT_SCHEMA", ""},
    {GithubDestinationNotEnabled, "github_destination_not_enabled", ""},
    {PatchCreationPolicyDisabled, "patch_creation_policy_disabled", ""},
    {GithubAccessLost, "GITHUB_ACCESS_LOST", "Continuum's GitHub App installation no longer has access to the\nrepository."},
    {GithubInstallationNotFound, "GITHUB_INSTALLATION_NOT_FOUND", "Miyu reported that the GitHub App installation no longer exists."},
    {GitlabAccessDenied, "GITLAB_ACCESS_DENIED", ""},
    {GitlabBaseNotFound, "GITLAB_BASE_NOT_FOUND", ""},
    {GitlabBranchConflict, "GITLAB_BRANCH_CONFLICT", ""},
    {GitlabBranchProtected, "GITLAB_BRANCH_PROTECTED", "A protected-branch rule of the project covers the delivery branch, whose\npipelines would get protected CI/CD variables and runners."},
    {GitlabNotFound, "GITLAB_NOT_FOUND", ""},
    {GitlabProjectChanged, "GITLAB_PROJECT_CHANGED", ""},
    {GitlabProjectNotFound, "GITLAB_PROJECT_NOT_FOUND", ""},
    {GitlabRateLimited, "GITLAB_RATE_LIMITED", ""},
    {GitlabRequestFailed, "GITLAB_REQUEST_FAILED", ""},
    {GitlabRequestRejected, "GITLAB_REQUEST_REJECTED", ""},
    {GitlabResponseInvalid, "GITLAB_RESPONSE_INVALID", ""},
    {InvalidGitlabProvenance, "INVALID_GITLAB_PROVENANCE", ""},
    {GitlabDestinationNotEnabled, "gitlab_destination_not_enabled", ""},
    {GithubBranchCreationRefused, "GITHUB_BRANCH_CREATION_REFUSED", "GitHub refused to create the branch used to deliver the patch."},
  )

  ::AWS::Core.define_aws_enum(::AWS::Continuum::DeliveryStatus, DeliveryStatus,
    {Pending, "PENDING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
    {Abandoned, "ABANDONED", "Retry budget exhausted after a retryable failure; no automatic retry\nremains."},
  )

  # The conditions of a rule. All of them must be true for the rule to
  # match.
  class DenyWhen
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The conditions, from 1 to 20. All of them must be true for the rule to
    # match.
    member all_of : ::Array(AWS::Continuum::Condition), "allOf", required: true

    define_shape_methods
  end

  # The destination Target.
  module DestinationTarget
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Continuum::S3Target},
        {as_github, Variants::Github, AWS::Continuum::GitHubTarget},
        {as_gitlab, Variants::Gitlab, AWS::Continuum::GitLabTarget},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The s3.
      class S3
        getter value : AWS::Continuum::S3Target

        def initialize(@value : AWS::Continuum::S3Target)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Continuum::S3Target)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::S3Target.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The github.
      class Github
        getter value : AWS::Continuum::GitHubTarget

        def initialize(@value : AWS::Continuum::GitHubTarget)
        end

        include Readers
        override_variant_reader(as_github, AWS::Continuum::GitHubTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::GitHubTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitLab project the patch is delivered to, including the merge
      # request once it is opened.
      class Gitlab
        getter value : AWS::Continuum::GitLabTarget

        def initialize(@value : AWS::Continuum::GitLabTarget)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::Continuum::GitLabTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::GitLabTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Github | Variants::Gitlab | Unknown

    define_variant_factories(
      {s3, S3, AWS::Continuum::S3Target},
      {github, Github, AWS::Continuum::GitHubTarget},
      {gitlab, Gitlab, AWS::Continuum::GitLabTarget},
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
                 when "s3"     then Variants::S3.new(pull)
                 when "github" then Variants::Github.new(pull)
                 when "gitlab" then Variants::Gitlab.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationTarget",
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
              in Variants::S3     then "s3"
              in Variants::Github then "github"
              in Variants::Gitlab then "gitlab"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::DestinationTarget::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::DestinationTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::DestinationTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::DestinationTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::DestinationTarget.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the Collector to disassociate from this Environment.
  class DisassociateCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    define_shape_methods
  end

  # The method used to verify ownership of a target domain.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::DomainVerificationMethod, DomainVerificationMethod,
    {DnsTxt, "DNS_TXT", ""},
    {HttpRoute, "HTTP_ROUTE", ""},
    {PrivateVpc, "PRIVATE_VPC", ""},
  )

  # The enforcement mode that applied to a decision.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::EnforcementMode, EnforcementMode,
    {None, "NONE", "No match applied: nothing matched, or policy exceptions suppressed every\nmatch."},
    {Audit, "AUDIT", "An audit-mode rule matched and no policy exception suppressed it. The\nmatch is recorded and the package is allowed."},
    {Enforce, "ENFORCE", "The malicious-package baseline or an enforced rule matched, and no policy\nexception suppressed it. The package is denied."},
  )

  # Environment-level operating policy.
  class EnvironmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Network policy for agent execution.
    member network : AWS::Continuum::EnvironmentNetworkConfiguration, "network"

    # The scan Frequency.
    member scan_frequency : ::String, "scanFrequency"

    # The patch Creation Policy.
    member patch_creation_policy : (AWS::Continuum::PatchCreationPolicy | ::String), "patchCreationPolicy", converter: AWS::Continuum::Converters::PatchCreationPolicy

    # Which findings Continuum pursues, by the severity reported when the
    # finding is created. Defaults to COMPREHENSIVE.
    member focus_mode : (AWS::Continuum::FocusMode | ::String), "focusMode", converter: AWS::Continuum::Converters::FocusMode

    # Caps the new issues each scan may start. Absent, or maxIssuesPerScan
    # 0, means no cap. A change takes effect at the next scan.
    member issue_budget : AWS::Continuum::IssueBudget, "issueBudget"

    define_shape_methods
  end

  # The environment Configuration Details.
  class EnvironmentConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code Configuration.
    member code_configuration : AWS::Continuum::CodeConfigurationDetails, "codeConfiguration"

    # The environment's pentest configuration. Omitted when the environment
    # has no pentest configuration.
    member pentest_configuration : AWS::Continuum::PentestConfigurationDetails, "pentestConfiguration"

    define_shape_methods
  end

  # The environment List Entry.
  class EnvironmentListEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::EnvironmentStatus | ::String), "status", converter: AWS::Continuum::Converters::EnvironmentStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Network policy for agent execution.
  class EnvironmentNetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The allowed Domains.
    member allowed_domains : ::Array(::String), "allowedDomains"

    define_shape_methods
  end

  # One repository selected from a previously-created integration.
  class EnvironmentRepositorySource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Integration that provides the selected repository.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The repository.
    member repository : ::String, "repository", required: true

    # The default Branch.
    member default_branch : ::String, "defaultBranch"

    define_shape_methods
  end

  # An S3 source for one environment, backed by a previously-created S3
  # integration.
  class EnvironmentS3IntegrationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of an S3 integration in the caller's account. The
    # integration supplies the bucket, the read role, and the external ID
    # Continuum uses to read the prefixes.
    member integration_id : ::String, "integrationId", required: true

    # The code Prefix.
    member code_prefix : ::String, "codePrefix"

    # The context Prefix.
    member context_prefix : ::String, "contextPrefix"

    define_shape_methods
  end

  # GA source configuration for code and customer-authored context.
  class EnvironmentSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The s3 Sources.
    member s3_sources : ::Array(AWS::Continuum::EnvironmentS3IntegrationSource), "s3Sources"

    # The repository Sources.
    member repository_sources : ::Array(AWS::Continuum::EnvironmentRepositorySource), "repositorySources"

    define_shape_methods
  end

  # The operational status of an environment.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::EnvironmentStatus, EnvironmentStatus,
    {Active, "ACTIVE", "The environment is fully operational and Continuum is actively scanning."},
  )

  # The lifecycle status of a policy exception, computed from expiresAt when
  # the exception is read.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ExceptionStatus, ExceptionStatus,
    {Active, "ACTIVE", "The exception hasn't expired. It applies to a decision only when the\npackage, policy, and rules of the decision match the exception."},
    {Expired, "EXPIRED", "The exception has expired and is no longer applied."},
  )

  # The effect validation observed from an exploit payload.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ExploitEffect, ExploitEffect,
    {DataLeaked, "DATA_LEAKED", ""},
    {ErrorRevealed, "ERROR_REVEALED", ""},
    {BehaviorChanged, "BEHAVIOR_CHANGED", ""},
    {NoEffect, "NO_EFFECT", ""},
  )

  # Whether validation confirmed the vulnerability is exploitable.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ExploitabilityVerdict, ExploitabilityVerdict,
    {Exploitable, "EXPLOITABLE", ""},
    {NotExploitable, "NOT_EXPLOITABLE", ""},
    {Uncertain, "UNCERTAIN", ""},
  )

  # Why a validator rejected a finding. NONE accompanies a true positive.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingBlockingReason, FindingBlockingReason,
    {Unreachable, "UNREACHABLE", "The code path is not reachable."},
    {Protected, "PROTECTED", "A mitigating control is already in place."},
    {Misclassified, "MISCLASSIFIED", "The vulnerability category is wrong."},
    {Excluded, "EXCLUDED", "In an excluded location (test code, dead code)."},
    {NotFeasible, "NOT_FEASIBLE", "Exploitation is not feasible."},
    {RiskMitigated, "RISK_MITIGATED", "Real, but compensating controls cap the risk. Accompanies\nBENIGN_TRUE_POSITIVE."},
    {None, "NONE", "No blocking reason."},
  )

  # One compliance check behind a posture finding.
  class FindingComplianceCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the uid.
    member uid : ::String, "uid"

    # The name of the resource.
    member name : ::String, "name"

    # The description.
    member description : ::String, "description"

    define_shape_methods
  end

  # Why a finding was not escalated into an issue. Present only when status
  # is DISCARDED.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingDiscardReason, FindingDiscardReason,
    {ScannerValidatedFalsePositive, "SCANNER_VALIDATED_FALSE_POSITIVE", "Continuum's validator determined at ingestion that the reported behavior\nis not actually present."},
    {ScannerNeedsReview, "SCANNER_NEEDS_REVIEW", "The validator could not reach a confident verdict at ingestion, so the\nfinding was set aside rather than escalated."},
    {FalsePositiveValidatedAgainstContext, "FALSE_POSITIVE_VALIDATED_AGAINST_CONTEXT", "After deeper analysis against the environment's context, Continuum\nconcluded the finding is not a real, exploitable issue here."},
    {DuplicateOfOpenIssue, "DUPLICATE_OF_OPEN_ISSUE", "The finding describes the same problem as an already-open issue and was\nfolded into it. `duplicateOfIssueId` names that issue."},
    {DuplicateOfClosedIssue, "DUPLICATE_OF_CLOSED_ISSUE", "The finding matches an issue that was already reviewed and closed.\n`duplicateOfIssueId` names that issue."},
    {CompensatingControlPresent, "COMPENSATING_CONTROL_PRESENT", "The weakness is real, but an existing control in the environment makes it\nnon-actionable in practice."},
    {OutOfScope, "OUT_OF_SCOPE", "Real, but not in the assets Continuum is responsible for."},
    {InsufficientEvidence, "INSUFFICIENT_EVIDENCE", "Continuum could not confidently judge the finding; a re-scan is\nrecommended."},
    {ProcessingFailed, "PROCESSING_FAILED", "Continuum could not complete processing for this finding."},
    {SourceRepoNotFound, "SOURCE_REPO_NOT_FOUND", "The finding's file path does not belong to any repository in the\nenvironment's latest successful build, so Continuum cannot tie it to\nsource code. Configure the repository as an environment source, then\nsubmit the finding again."},
  )

  # A code citation supporting a validation verdict.
  class FindingEvidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file.
    member file : ::String, "file"

    # The line.
    member line : ::Int32, "line"

    # The snippet.
    member snippet : ::String, "snippet"

    define_shape_methods
  end

  # A code location a finding points at.
  class FindingLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file Path.
    member file_path : ::String, "filePath"

    # The start Line.
    member start_line : ::Int32, "startLine"

    # The end Line.
    member end_line : ::Int32, "endLine"

    define_shape_methods
  end

  # The OCSF Finding class a submitted document declared. Continuum
  # validates against, and accepts, only these classes; a document declaring
  # any other class_uid is rejected at CreateCodeFinding, so this is a
  # closed set rather than a pass-through of OCSF's full class registry.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingOcsfClass, FindingOcsfClass,
    {VulnerabilityFinding, "VULNERABILITY_FINDING", "OCSF class_uid 2002."},
    {ApplicationSecurityPostureFinding, "APPLICATION_SECURITY_POSTURE_FINDING", "OCSF class_uid 2007. Findings of this class populate `posture`."},
  )

  # The compliance posture a finding reports, for the Application Security
  # Posture Finding class. Absent for a vulnerability finding.
  class FindingPosture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application.
    member application : ::String, "application"

    # The identifier of the application Uid.
    member application_uid : ::String, "applicationUid"

    # The application Version.
    member application_version : ::String, "applicationVersion"

    # The control.
    member control : ::String, "control"

    # The description.
    member description : ::String, "description"

    # The standards.
    member standards : ::Array(::String), "standards"

    # The requirements.
    member requirements : ::Array(::String), "requirements"

    # The checks.
    member checks : ::Array(AWS::Continuum::FindingComplianceCheck), "checks"

    # The current status of the resource.
    member status : ::String, "status"

    # The identifier of the status.
    member status_id : ::Int32, "statusId"

    # The remediation.
    member remediation : ::String, "remediation"

    # The remediation References.
    member remediation_references : ::Array(::String), "remediationReferences"

    define_shape_methods
  end

  # A cloud or application resource a finding concerns.
  class FindingResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the uid.
    member uid : ::String, "uid"

    # The name of the resource.
    member name : ::String, "name"

    # The type.
    member type_ : ::String, "type"

    # The region.
    member region : ::String, "region"

    define_shape_methods
  end

  # A validator's severity conclusion. UNCHANGED means the producer's
  # reported severity stands.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingSeverityAdjustment, FindingSeverityAdjustment,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Informational, "INFORMATIONAL", ""},
    {Unchanged, "UNCHANGED", ""},
  )

  # A finding's severity, on the canonical numeric scale OCSF defines
  # (UNKNOWN=0, INFORMATIONAL=1, LOW=2, MEDIUM=3, HIGH=4, CRITICAL=5,
  # FATAL=6, OTHER=99). Named rather than numeric so callers never map the
  # scale themselves, and identical across producers.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingSeverityId, FindingSeverityId,
    {Unknown, "UNKNOWN", ""},
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
    {Fatal, "FATAL", ""},
    {Other, "OTHER", ""},
  )

  # The lifecycle status of a finding as it moves through Continuum's
  # processing pipeline. CONFIRMED, DISCARDED, and NOT_PURSUED are terminal
  # states. A CONFIRMED finding is associated with an issue, which owns the
  # subsequent remediation lifecycle. The finding's own status doesn't
  # change after that. Clients must tolerate status values added in the
  # future.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingStatus, FindingStatus,
    {Submitted, "SUBMITTED", "The finding has been submitted and is queued for processing."},
    {Validating, "VALIDATING", "Continuum is actively checking exploitability."},
    {Confirmed, "CONFIRMED", "The finding has been confirmed as real and actionable."},
    {Discarded, "DISCARDED", "The finding is not actionable (false positive, not applicable, or\ncustomer-discarded)."},
    {NotPursued, "NOT_PURSUED", "The environment's focus mode excluded the finding's reported severity when\nit was created, so Continuum did not pursue it: no issue is created and no\nexploitability validation, severity scoring or remediation runs. The\nfinding remains readable with the severity its producer assigned. A later\nfocus mode change does not revisit it."},
  )

  # A summary of a finding returned in list responses. Shares
  # FindingLifecycleFields with the read operations so the list and get
  # projections cannot drift. Carries a lean content subset — fetch the
  # finding for its full contents.
  class FindingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the finding.
    member finding_arn : ::String, "findingArn", required: true

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The source.
    member source : ::String, "source", required: true

    # **Required.**
    # The identifier of the source Finding.
    member source_finding_id : ::String, "sourceFindingId", required: true

    # **Required.**
    # The reported At.
    member reported_at : ::Time, "reportedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The lifecycle status of a finding as it moves through Continuum's
    # processing pipeline. CONFIRMED, DISCARDED, and NOT_PURSUED are
    # terminal states. A CONFIRMED finding is associated with an issue,
    # which owns the subsequent remediation lifecycle. The finding's own
    # status doesn't change after that.
    member status : (AWS::Continuum::FindingStatus | ::String), "status", converter: AWS::Continuum::Converters::FindingStatus, required: true

    # **Required.**
    # The status Updated At.
    member status_updated_at : ::Time, "statusUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # What kind of finding this is, and who produced it.
    member type_ : (AWS::Continuum::FindingType | ::String), "type", converter: AWS::Continuum::Converters::FindingType, required: true

    # **Required.**
    # The title.
    member title : ::String, "title", required: true

    # **Required.**
    # The severity.
    member severity : (AWS::Continuum::FindingSeverityId | ::String), "severity", converter: AWS::Continuum::Converters::FindingSeverityId, required: true

    # The identifier of the scan Run.
    member scan_run_id : ::String, "scanRunId"

    # The status Message.
    member status_message : ::String, "statusMessage"

    # Why a finding was not escalated into an issue. Present only when
    # status is DISCARDED.
    member discard_reason : (AWS::Continuum::FindingDiscardReason | ::String), "discardReason", converter: AWS::Continuum::Converters::FindingDiscardReason

    # The discard Reasoning.
    member discard_reasoning : ::String, "discardReasoning"

    # The identifier of the duplicate Of Issue.
    member duplicate_of_issue_id : ::String, "duplicateOfIssueId"

    # The identifier of the created Issue.
    member created_issue_id : ::String, "createdIssueId"

    # The completed At.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    # The historical repository or archive this item came from. Absent when
    # source lineage is not yet pinned, or when older records cannot be
    # resolved. Absence means unknown, not the currently configured
    # repository. An issue carries its primary finding's source; all sourced
    # members must have compatible repository provenance.
    member source_repository : AWS::Continuum::CodeSourceRepository, "sourceRepository"

    # The category.
    member category : ::String, "category"

    # The file Path.
    member file_path : ::String, "filePath"

    # May be present when status is NOT_PURSUED: why Continuum did not
    # pursue it. Only findings submitted with CreateCodeFinding are listed
    # when not pursued, so in practice FOCUS_MODE.
    member not_pursued_reason : (AWS::Continuum::NotPursuedReason | ::String), "notPursuedReason", converter: AWS::Continuum::Converters::NotPursuedReason

    define_shape_methods
  end

  # What kind of finding this is, and who produced it.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingType, FindingType,
    {ContinuumCodeVuln, "CONTINUUM_CODE_VULN", "Continuum's own scanner found a source-code vulnerability."},
    {CustomerCodeVuln, "CUSTOMER_CODE_VULN", "A customer or customer integration supplied the finding as an OCSF\ndocument (class_uid 2002 or 2007), normalized into Continuum's shape at\ningestion. Continuum retains the verbatim document."},
  )

  # A validator's assessment of a finding. Present only when validation
  # actually ran — absent for finding types that are ingested untested,
  # rather than reporting a verdict Continuum did not reach.
  class FindingValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A validator's conclusion about whether a finding is real.
    member verdict : (AWS::Continuum::FindingVerdict | ::String), "verdict", converter: AWS::Continuum::Converters::FindingVerdict, required: true

    # Why a validator rejected a finding. NONE accompanies a true positive.
    member blocking_reason : (AWS::Continuum::FindingBlockingReason | ::String), "blockingReason", converter: AWS::Continuum::Converters::FindingBlockingReason

    # The confidence.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    # The rationale.
    member rationale : ::String, "rationale"

    # A validator's severity conclusion. UNCHANGED means the producer's
    # reported severity stands.
    member severity_adjustment : (AWS::Continuum::FindingSeverityAdjustment | ::String), "severityAdjustment", converter: AWS::Continuum::Converters::FindingSeverityAdjustment

    # The mitigating Controls.
    member mitigating_controls : ::Array(::String), "mitigatingControls"

    # The preconditions.
    member preconditions : ::Array(::String), "preconditions"

    # The evidence.
    member evidence : ::Array(AWS::Continuum::FindingEvidence), "evidence"

    define_shape_methods
  end

  # A validator's conclusion about whether a finding is real.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FindingVerdict, FindingVerdict,
    {TruePositive, "TRUE_POSITIVE", "Real and actionable."},
    {FalsePositive, "FALSE_POSITIVE", "Not real -- the reported behavior is not present."},
    {BenignTruePositive, "BENIGN_TRUE_POSITIVE", "Real, but compensating controls cap the risk."},
    {NeedsReview, "NEEDS_REVIEW", "The validator could not reach a confident verdict."},
  )

  # One vulnerability reported by a finding. A customer document may report
  # several; each carries its own identity, locations and remediation.
  class FindingVulnerability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title.
    member title : ::String, "title"

    # The description.
    member description : ::String, "description"

    # The identifier of the cwe.
    member cwe_id : ::String, "cweId"

    # The cwe Caption.
    member cwe_caption : ::String, "cweCaption"

    # The additional Cwe Ids.
    member additional_cwe_ids : ::Array(::String), "additionalCweIds"

    # The identifier of the cve.
    member cve_id : ::String, "cveId"

    # The cvss Base Score.
    member cvss_base_score : ::Float64, "cvssBaseScore", converter: AWS::JSON::Float64Converter

    # The fix Coverage.
    member fix_coverage : ::String, "fixCoverage"

    # The identifier of the fix Coverage.
    member fix_coverage_id : ::Int32, "fixCoverageId"

    # The locations.
    member locations : ::Array(AWS::Continuum::FindingLocation), "locations"

    # The remediation.
    member remediation : ::String, "remediation"

    # The remediation References.
    member remediation_references : ::Array(::String), "remediationReferences"

    # The code.
    member code : ::String, "code"

    # The details.
    member details : ::String, "details"

    # The affected Packages.
    member affected_packages : ::Array(AWS::Continuum::AffectedPackage), "affectedPackages"

    define_shape_methods
  end

  # Validation's verdict for one attack flow.
  class FlowVerdict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the flow.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The verdict.
    member verdict : (AWS::Continuum::FlowVerdictValue | ::String), "verdict", converter: AWS::Continuum::Converters::FlowVerdictValue, required: true

    # The confidence.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    # The evidence.
    member evidence : ::Array(::String), "evidence"

    define_shape_methods
  end

  # Outcome recorded for one attack flow.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FlowVerdictValue, FlowVerdictValue,
    {Confirmed, "CONFIRMED", ""},
    {Denied, "DENIED", ""},
    {Inconclusive, "INCONCLUSIVE", ""},
  )

  # Policy governing which findings Continuum pursues.
  #
  # This selects promotion scope, not finding visibility. In FOCUSED a
  # finding that is not pursued is still created and still readable through
  # GetCodeFinding and ListCodeFindings, reporting the severity its producer
  # assigned, with status NOT_PURSUED. Continuum does not create an issue
  # for it, so no exploitability validation, severity scoring or remediation
  # runs.
  #
  # The policy is applied once, when a finding is created, using the
  # environment's focus mode at that moment and the severity reported on the
  # finding. It is never reapplied to existing findings: a finding not
  # pursued under FOCUSED is not pursued later after a change to
  # COMPREHENSIVE, and a finding waiting for a successful build follows the
  # focus mode in force when it was created. A change affects only findings
  # created after it.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::FocusMode, FocusMode,
    {Comprehensive, "COMPREHENSIVE", "Pursue every finding Continuum would otherwise pursue."},
    {Focused, "FOCUSED", "Do not pursue findings whose reported severity is INFORMATIONAL, LOW or\nMEDIUM. Every other finding is pursued, including findings whose severity\nis UNKNOWN or OTHER."},
  )

  # Specifies the finding to retrieve.
  class GetCodeFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The identifier of the finding.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :label, wire: "findingId"}

    define_shape_methods
  end

  # Contains the current state and details of the requested finding. Which
  # type-specific members are populated depends on `type`.
  class GetCodeFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # What kind of finding this is, and who produced it.
    member type_ : (AWS::Continuum::FindingType | ::String), "type", converter: AWS::Continuum::Converters::FindingType, required: true

    # **Required.**
    # The title.
    member title : ::String, "title", required: true

    # **Required.**
    # The severity.
    member severity : (AWS::Continuum::FindingSeverityId | ::String), "severity", converter: AWS::Continuum::Converters::FindingSeverityId, required: true

    # **Required.**
    # The identifier of the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the finding.
    member finding_arn : ::String, "findingArn", required: true

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The source.
    member source : ::String, "source", required: true

    # **Required.**
    # The identifier of the source Finding.
    member source_finding_id : ::String, "sourceFindingId", required: true

    # **Required.**
    # The reported At.
    member reported_at : ::Time, "reportedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The lifecycle status of a finding as it moves through Continuum's
    # processing pipeline. CONFIRMED, DISCARDED, and NOT_PURSUED are
    # terminal states. A CONFIRMED finding is associated with an issue,
    # which owns the subsequent remediation lifecycle. The finding's own
    # status doesn't change after that.
    member status : (AWS::Continuum::FindingStatus | ::String), "status", converter: AWS::Continuum::Converters::FindingStatus, required: true

    # **Required.**
    # The status Updated At.
    member status_updated_at : ::Time, "statusUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The summary.
    member summary : ::String, "summary"

    # The detailed Description.
    member detailed_description : ::String, "detailedDescription"

    # The category.
    member category : ::String, "category"

    # The sub Category.
    member sub_category : ::String, "subCategory"

    # The cwe Ids.
    member cwe_ids : ::Array(::String), "cweIds"

    # The owasp Category.
    member owasp_category : ::String, "owaspCategory"

    # The mitigation.
    member mitigation : ::String, "mitigation"

    # The file Path.
    member file_path : ::String, "filePath"

    # The line Number.
    member line_number : ::Int32, "lineNumber"

    # The identifier of the cve.
    member cve_id : ::String, "cveId"

    # The cvss Base Score.
    member cvss_base_score : ::Float64, "cvssBaseScore", converter: AWS::JSON::Float64Converter

    # The affected Packages.
    member affected_packages : ::Array(AWS::Continuum::AffectedPackage), "affectedPackages"

    # The vulnerable Code.
    member vulnerable_code : ::String, "vulnerableCode"

    # The relevant Inputs.
    member relevant_inputs : ::Array(::String), "relevantInputs"

    # The steps To Reproduce.
    member steps_to_reproduce : ::Array(::String), "stepsToReproduce"

    # The validator's assessment. Absent when no validation ran.
    member validation : AWS::Continuum::FindingValidation, "validation"

    # The end Line.
    member end_line : ::Int32, "endLine"

    # The mitre Techniques.
    member mitre_techniques : ::Array(::String), "mitreTechniques"

    # The remediation References.
    member remediation_references : ::Array(::String), "remediationReferences"

    # The ocsf Class.
    member ocsf_class : (AWS::Continuum::FindingOcsfClass | ::String), "ocsfClass", converter: AWS::Continuum::Converters::FindingOcsfClass

    # The ocsf Schema Version.
    member ocsf_schema_version : ::String, "ocsfSchemaVersion"

    # The product Name.
    member product_name : ::String, "productName"

    # The product Vendor Name.
    member product_vendor_name : ::String, "productVendorName"

    # The product Version.
    member product_version : ::String, "productVersion"

    # The source Status.
    member source_status : ::String, "sourceStatus"

    # The identifier of the source Status.
    member source_status_id : ::Int32, "sourceStatusId"

    # The first Seen At.
    member first_seen_at : ::Time, "firstSeenAt", converter: AWS::JSON::DateTimeStringConverter

    # The finding Types.
    member finding_types : ::Array(::String), "findingTypes"

    # The vulnerabilities.
    member vulnerabilities : ::Array(AWS::Continuum::FindingVulnerability), "vulnerabilities"

    # The resources.
    member resources : ::Array(AWS::Continuum::FindingResource), "resources"

    # The compliance posture, for an Application Security Posture Finding.
    # Absent for a vulnerability finding.
    member posture : AWS::Continuum::FindingPosture, "posture"

    # The identifier of the scan Run.
    member scan_run_id : ::String, "scanRunId"

    # The status Message.
    member status_message : ::String, "statusMessage"

    # Why a finding was not escalated into an issue. Present only when
    # status is DISCARDED.
    member discard_reason : (AWS::Continuum::FindingDiscardReason | ::String), "discardReason", converter: AWS::Continuum::Converters::FindingDiscardReason

    # The discard Reasoning.
    member discard_reasoning : ::String, "discardReasoning"

    # The identifier of the duplicate Of Issue.
    member duplicate_of_issue_id : ::String, "duplicateOfIssueId"

    # The identifier of the created Issue.
    member created_issue_id : ::String, "createdIssueId"

    # The completed At.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    # The historical repository or archive this item came from. Absent when
    # source lineage is not yet pinned, or when older records cannot be
    # resolved. Absence means unknown, not the currently configured
    # repository. An issue carries its primary finding's source; all sourced
    # members must have compatible repository provenance.
    member source_repository : AWS::Continuum::CodeSourceRepository, "sourceRepository"

    # May be present when status is NOT_PURSUED: why Continuum did not
    # pursue it. Only findings submitted with CreateCodeFinding are returned
    # when not pursued, so in practice FOCUS_MODE.
    member not_pursued_reason : (AWS::Continuum::NotPursuedReason | ::String), "notPursuedReason", converter: AWS::Continuum::Converters::NotPursuedReason

    define_shape_methods
  end

  # Specifies the artifact to retrieve.
  class GetCodeIssueArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The identifier of the issue.
    member issue_id : ::String, "issueId", ignore_serialize: true, required: true, http: {location: :label, wire: "issueId"}

    # **Required.**
    # The identifier of the artifact.
    member artifact_id : ::String, "artifactId", ignore_serialize: true, required: true, http: {location: :label, wire: "artifactId"}

    define_shape_methods
  end

  # Contains the requested artifact and its content.
  class GetCodeIssueArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the artifact.
    member artifact_id : ::String, "artifactId", required: true

    # **Required.**
    # The artifact Type.
    member artifact_type : (AWS::Continuum::IssueArtifactType | ::String), "artifactType", converter: AWS::Continuum::Converters::IssueArtifactType, required: true

    # **Required.**
    # The media Type.
    member media_type : ::String, "mediaType", required: true

    # **Required.**
    # The projected body of an artifact. The active member is selected by
    # the artifact's artifactType, and for a type that carries more than one
    # payload kind by the stored content's own discriminator; `raw` carries
    # content for types with no defined shape yet and for content that did
    # not match its shape.
    member body : AWS::Continuum::IssueArtifactBody::Type, "body", converter: AWS::Continuum::IssueArtifactBody, required: true

    # **Required.**
    # The producer.
    member producer : AWS::Continuum::IssueArtifactProducerSummary, "producer", required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The metadata.
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  # Specifies the issue to retrieve.
  class GetCodeIssueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The identifier of the issue.
    member issue_id : ::String, "issueId", ignore_serialize: true, required: true, http: {location: :label, wire: "issueId"}

    define_shape_methods
  end

  # Contains the current state and details of the requested issue.
  class GetCodeIssueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the issue.
    member issue_id : ::String, "issueId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the issue.
    member issue_arn : ::String, "issueArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The synopsis.
    member synopsis : ::String, "synopsis", required: true

    # **Required.**
    # The finding Ids.
    member finding_ids : ::Array(::String), "findingIds", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::IssueStatus | ::String), "status", converter: AWS::Continuum::Converters::IssueStatus, required: true

    # **Required.**
    # The status Updated At.
    member status_updated_at : ::Time, "statusUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The historical repository or archive this item came from. Absent when
    # source lineage is not yet pinned, or when older records cannot be
    # resolved. Absence means unknown, not the currently configured
    # repository. An issue carries its primary finding's source; all sourced
    # members must have compatible repository provenance.
    member source_repository : AWS::Continuum::CodeSourceRepository, "sourceRepository"

    # The severity.
    member severity : (AWS::Continuum::IssueSeverity | ::String), "severity", converter: AWS::Continuum::Converters::IssueSeverity

    # The confidence.
    member confidence : ::Int32, "confidence"

    # The severity Reasoning.
    member severity_reasoning : ::String, "severityReasoning"

    # The summary.
    member summary : ::String, "summary"

    # The phase.
    member phase : (AWS::Continuum::IssuePhase | ::String), "phase", converter: AWS::Continuum::Converters::IssuePhase

    # The status Reason.
    member status_reason : (AWS::Continuum::IssueStatusReason | ::String), "statusReason", converter: AWS::Continuum::Converters::IssueStatusReason

    # The status Message.
    member status_message : ::String, "statusMessage"

    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The evidence Availability.
    member evidence_availability : (AWS::Continuum::IssueEvidenceAvailability | ::String), "evidenceAvailability", converter: AWS::Continuum::Converters::IssueEvidenceAvailability

    # The patch Delivery.
    member patch_delivery : AWS::Continuum::IssuePatchDelivery, "patchDelivery"

    define_shape_methods
  end

  class GetCodeScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The identifier of the scan Run.
    member scan_run_id : ::String, "scanRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "scanRunId"}

    define_shape_methods
  end

  class GetCodeScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scan.
    member scan : AWS::Continuum::CodeScanData, "scan", required: true

    define_shape_methods
  end

  # Identifies the Collector whose inventory is requested.
  class GetCollectorDataAccessAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the account.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :query, wire: "accountId"}

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collectorId"}

    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", ignore_serialize: true, http: {location: :query, wire: "environmentArn"}

    define_shape_methods
  end

  # Empty response returned when the authenticated caller is authorized to
  # access the Collector's data.
  class GetCollectorDataAccessAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the Collector to retrieve.
  class GetCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collectorId"}

    define_shape_methods
  end

  # Contains the current state of the Collector.
  class GetCollectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    # **Required.**
    # The type.
    member type_ : (AWS::Continuum::CollectorType | ::String), "type", converter: AWS::Continuum::Converters::CollectorType, required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::CollectorStatus | ::String), "status", converter: AWS::Continuum::Converters::CollectorStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Resource Name (ARN) of the config Recorder.
    member config_recorder_arn : ::String, "configRecorderArn"

    # The Amazon Resource Name (ARN) of the kubernetes Cluster Role.
    member kubernetes_cluster_role_arn : ::String, "k8ClusterRole"

    # The tags on the Collector.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Specifies the environment to retrieve.
  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    define_shape_methods
  end

  # Contains the current state and configuration of the requested
  # environment.
  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::EnvironmentStatus | ::String), "status", converter: AWS::Continuum::Converters::EnvironmentStatus, required: true

    # **Required.**
    # The status Updated At.
    member status_updated_at : ::Time, "statusUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The configuration.
    member configuration : AWS::Continuum::EnvironmentConfigurationDetails, "configuration", required: true

    # The status Message.
    member status_message : ::String, "statusMessage"

    # The tags on the environment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Specifies the integration to retrieve.
  class GetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the integration.
    member integration_id : ::String, "integrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "integrationId"}

    define_shape_methods
  end

  # Contains metadata for the requested integration.
  class GetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The immutable provider type for the integration.
    member integration_type : (AWS::Continuum::IntegrationType | ::String), "integrationType", converter: AWS::Continuum::Converters::IntegrationType, required: true

    # **Required.**
    # Provider-specific details for an integration. Only one member will be
    # present.
    member provider_details : AWS::Continuum::ProviderDetails::Type, "providerDetails", converter: AWS::Continuum::ProviderDetails, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Identifies a customer managed KMS key. On create, accepts a key ID,
    # key ARN, alias name, or alias ARN. On read, the service returns the
    # resolved key ARN.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags on a resource, as a map of tag keys to tag values. A resource
    # carries at most 50 tags of your own, plus up to 3
    # `aws:cloudformation:` tags when a CloudFormation stack creates it.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for `GetPackageDecision`.
  class GetPackageDecisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the decision, as returned by CreatePackageDecision.
    member decision_id : ::String, "decisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "decisionId"}

    define_shape_methods
  end

  # Output for `GetPackageDecision`.
  class GetPackageDecisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the decision.
    member decision_id : ::String, "decisionId", required: true

    # **Required.**
    # The time the package was evaluated. Policy exceptions are applied
    # based on this time.
    member evaluated_at : ::Time, "evaluatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the decision was recorded.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The package URL (purl) that was evaluated, as accepted by the service.
    member canonical_purl : ::String, "canonicalPurl", required: true

    # **Required.**
    # The result of policy evaluation: DENY when the malicious-package
    # baseline or a deny rule matched and no policy exception suppressed it,
    # otherwise ALLOW.
    member evaluated_action : (AWS::Continuum::PackageAction | ::String), "evaluatedAction", converter: AWS::Continuum::Converters::PackageAction, required: true

    # **Required.**
    # The action the caller was told to take. It differs from
    # evaluatedAction only when enforcementMode is AUDIT.
    member enforcement_action : (AWS::Continuum::PackageAction | ::String), "enforcementAction", converter: AWS::Continuum::Converters::PackageAction, required: true

    # **Required.**
    # The strongest enforcement mode among matches that a policy exception
    # didn't suppress: ENFORCE for the malicious-package baseline or an
    # enforced rule, AUDIT for an audit-mode rule. NONE when there is no
    # such match, including when policy exceptions suppressed every match.
    member enforcement_mode : (AWS::Continuum::EnforcementMode | ::String), "enforcementMode", converter: AWS::Continuum::Converters::EnforcementMode, required: true

    # **Required.**
    # Why the decision was made.
    member reason : (AWS::Continuum::DecisionReason | ::String), "reason", converter: AWS::Continuum::Converters::DecisionReason, required: true

    define_shape_methods
  end

  # Specifies the resource.
  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  # Contains the resource policy.
  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The policy.
    member policy : ::String, "policy", required: true

    # **Required.**
    # The identifier of the revision.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", policy="
      io << "[REDACTED]"
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ">"
    end
  end

  # Input for `GetSupplyChainManagedPolicy`.
  class GetSupplyChainManagedPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the service-managed policy. ListSupplyChainPolicies returns
    # the IDs.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Output for `GetSupplyChainManagedPolicy`.
  class GetSupplyChainManagedPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the service-managed policy.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the service-managed policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The AWS service that manages the policy, as a service principal.
    member managed_by : ::String, "managedBy", required: true

    # **Required.**
    # The name, description, and rules of the policy.
    member policy : AWS::Continuum::SupplyChainPolicy, "policy", required: true

    define_shape_methods
  end

  # Input for `GetSupplyChainPolicyException`.
  class GetSupplyChainPolicyExceptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the policy exception.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Output for `GetSupplyChainPolicyException`.
  class GetSupplyChainPolicyExceptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy exception.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy exception.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The definition of the policy exception.
    member exception : AWS::Continuum::SupplyChainPolicyException, "exception", required: true

    # **Required.**
    # Computed from expiresAt at read time.
    member status : (AWS::Continuum::ExceptionStatus | ::String), "status", converter: AWS::Continuum::Converters::ExceptionStatus, required: true

    # **Required.**
    # The time the policy exception was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy exception was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags on the policy exception.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for `GetSupplyChainPolicy`.
  class GetSupplyChainPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the policy.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Output for `GetSupplyChainPolicy`.
  class GetSupplyChainPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name, description, and rules of the policy.
    member policy : AWS::Continuum::SupplyChainPolicy, "policy", required: true

    # **Required.**
    # The time the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tags on the policy.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for `GetVulnerability`.
  class GetVulnerabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The vulnerability ID, such as CVE-2024-1234 or an ID from
    # MandatoryBaselineEvidence.vulnerabilityIds.
    member vulnerability_id : ::String, "vulnerabilityId", ignore_serialize: true, required: true, http: {location: :label, wire: "vulnerabilityId"}

    define_shape_methods
  end

  # Output for `GetVulnerability`.
  class GetVulnerabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The vulnerability ID.
    member id : ::String, "id", required: true

    # Whether Amazon Inspector classifies this vulnerability as malicious.
    member malicious : ::Bool, "malicious"

    # Amazon Inspector's severity rating.
    member severity : (AWS::Continuum::VulnerabilitySeverity | ::String), "severity", converter: AWS::Continuum::Converters::VulnerabilitySeverity

    # Amazon Inspector's analysis state.
    member analysis_state : (AWS::Continuum::VulnerabilityAnalysisState | ::String), "analysisState", converter: AWS::Continuum::Converters::VulnerabilityAnalysisState

    # A description of the vulnerability.
    member description : ::String, "description"

    # The CWE numbers of the weaknesses behind the vulnerability.
    member cwes : ::Array(::Int32), "cwes"

    # URLs of advisories that describe the vulnerability.
    member advisory_urls : ::Array(::String), "advisoryUrls"

    define_shape_methods
  end

  # Write-only OAuth credentials used to authorize a GitHub.com integration.
  # Not stored or returned after creation.
  class GitHubAuthorizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth authorization code returned by GitHub after the user authorizes
    # the application.
    member authorization_code : ::String, "authorizationCode", required: true

    # **Required.**
    # Opaque `state` echoed back by GitHub in its OAuth callback. Must match
    # the state that StartIntegrationAuthorization returned to the same AWS
    # account; the authorization request must have sent that call's
    # codeChallenge. The state can be redeemed once.
    member state : ::String, "state", required: true

    # Optional redirect URL used to obtain the authorization code. Must
    # match one of the redirect URLs registered on the GitHub App. If
    # omitted, the App's default redirect URL is used. Not stored or
    # returned.
    member redirect_url : ::String, "redirectUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_code="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", redirect_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for a GitHub.com integration. Authorize it with either an
  # OAuth authorization code or an organization owner's access token.
  class GitHubConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # OAuth authorization used to establish the integration. Optional when
    # `accessToken` is set. Set exactly one of `authorization` and
    # `accessToken`. Not returned on read operations.
    member authorization : AWS::Continuum::GitHubAuthorizationConfiguration, "authorization"

    # Optional name of the GitHub organization to associate with the
    # integration. If omitted, the integration is associated with the
    # authenticated user's personal account.
    member organization_name : ::String, "organizationName"

    # A GitHub access token used to establish the integration in place of
    # `authorization`. Set exactly one of `authorization` and `accessToken`.
    # Requires `organizationName`. Write-only; not stored or returned after
    # creation.
    #
    # Use a fine-grained personal access token that an owner of the GitHub
    # organization created, with read access to Organization Administration.
    # The Continuum GitHub App must be installed on the organization.
    member access_token : ::String, "accessToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization="
      io << "[REDACTED]"
      io << ", organization_name="
      @organization_name.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details for a GitHub.com integration.
  class GitHubDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the GitHub organization associated with the integration.
    member organization_name : ::String, "organizationName"

    define_shape_methods
  end

  # The git Hub Target.
  class GitHubTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The owner.
    member owner : ::String, "owner", required: true

    # **Required.**
    # The repository.
    member repository : ::String, "repository", required: true

    # The pull Request Number.
    member pull_request_number : ::Int64, "pullRequestNumber"

    # The head Sha.
    member head_sha : ::String, "headSha"

    define_shape_methods
  end

  # Configuration for a GitLab integration using a pasted access token.
  class GitLabConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # HTTPS base URL of the GitLab instance (gitlab.com or self-managed).
    member instance_url : ::String, "instanceUrl", required: true

    # **Required.**
    # Whether the integration targets a group or a single project.
    member target_type : (AWS::Continuum::GitLabTargetType | ::String), "targetType", converter: AWS::Continuum::Converters::GitLabTargetType, required: true

    # **Required.**
    # Group or project path the integration targets.
    member target_path : ::String, "targetPath", required: true

    # **Required.**
    # GitLab access token. Write-only; not stored or returned after
    # creation.
    member access_token : ::String, "accessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_url="
      @instance_url.inspect(io)
      io << ", target_type="
      @target_type.inspect(io)
      io << ", target_path="
      @target_path.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details for a GitLab integration.
  class GitLabDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTPS base URL of the GitLab instance.
    member instance_url : ::String, "instanceUrl", required: true

    # **Required.**
    # Whether the integration targets a group or a single project.
    member target_type : (AWS::Continuum::GitLabTargetType | ::String), "targetType", converter: AWS::Continuum::Converters::GitLabTargetType, required: true

    # **Required.**
    # The group or project path the integration targets.
    member target_path : ::String, "targetPath", required: true

    # **Required.**
    # How the integration's access token is rotated. AUTOMATIC only when the
    # pasted token had the self-rotate scope and rotation was opted in at
    # installation time.
    member token_rotation : (AWS::Continuum::GitLabTokenRotation | ::String), "tokenRotation", converter: AWS::Continuum::Converters::GitLabTokenRotation, required: true

    # The expiry of the stored access token, for non-rotating tokens only. A
    # rotated token's original expiry is stale, so this is omitted when
    # tokenRotation is AUTOMATIC.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The GitLab project a patch is delivered to, and the merge request that
  # carries it once opened.
  class GitLabTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The project's full path (for example `group/subgroup/project`) as the
    # Build recorded it.
    member project_path : ::String, "projectPath", required: true

    # Project-scoped merge request number assigned by GitLab (the `!N` it
    # shows; its API calls it the IID).
    member merge_request_number : ::Int64, "mergeRequestNumber"

    # Canonical HTTPS URL returned by GitLab for the opened merge request.
    # Absent until publication has returned a merge request.
    member merge_request_uri : ::String, "mergeRequestUri"

    # The head commit SHA of the merge request. Absent until the merge
    # request is opened.
    member head_sha : ::String, "headSha"

    define_shape_methods
  end

  # Whether a GitLab integration targets an entire group or a single
  # project.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::GitLabTargetType, GitLabTargetType,
    {Group, "GROUP", "The integration targets an entire GitLab group."},
    {Project, "PROJECT", "The integration targets a single GitLab project."},
  )

  # How a GitLab integration's access token is rotated.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::GitLabTokenRotation, GitLabTokenRotation,
    {Automatic, "AUTOMATIC", "Continuum rotates the token before it expires."},
    {None, "NONE", "The token is not rotated and stops working at its expiry."},
  )

  # An Amazon Inspector severity. UNTRIAGED is valid only with EQUALS and
  # IN; it is rejected with AT_LEAST and NOT_EQUALS.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::InspectorSeverity, InspectorSeverity,
    {Low, "LOW", "Low severity."},
    {Medium, "MEDIUM", "Medium severity."},
    {High, "HIGH", "High severity."},
    {Critical, "CRITICAL", "Critical severity."},
    {Untriaged, "UNTRIAGED", "Amazon Inspector hasn't assigned a severity yet."},
  )

  # Provider accepted by StartIntegrationAuthorization. The authorization
  # code the provider returns is redeemed by CreateIntegration's matching
  # arm.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IntegrationAuthorizationProviderType, IntegrationAuthorizationProviderType,
    {Github, "GITHUB", "GitHub.com. The authorization code is exchanged by a GitHub\nCreateIntegration."},
  )

  # A summary of an integration returned in list responses.
  class IntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The immutable provider type for the integration.
    member integration_type : (AWS::Continuum::IntegrationType | ::String), "integrationType", converter: AWS::Continuum::Converters::IntegrationType, required: true

    # **Required.**
    # Provider-specific details for an integration. Only one member will be
    # present.
    member provider_details : AWS::Continuum::ProviderDetails::Type, "providerDetails", converter: AWS::Continuum::ProviderDetails, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # ARN of the customer managed KMS key, if the integration was created
    # with one.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Provider type for a Continuum integration.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IntegrationType, IntegrationType,
    {Github, "GITHUB", "A GitHub.com integration."},
    {Gitlab, "GITLAB", "A GitLab integration."},
    {S3, "S3", "A customer-managed Amazon S3 integration."},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred on the server. Try the request again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The projected body of an artifact. The active member is selected by the
  # artifact's artifactType, and for a type that carries more than one payload
  # kind by the stored content's own discriminator; `raw` carries content for
  # types with no defined shape yet and for content that did not match its
  # shape.
  module IssueArtifactBody
    module Readers
      define_variant_readers(
        {as_validation_evidence, Variants::ValidationEvidence, AWS::Continuum::ValidationEvidenceBody},
        {as_prevalidation_signals, Variants::PrevalidationSignals, AWS::Continuum::PrevalidationSignalsBody},
        {as_remediation_proposal, Variants::RemediationProposal, AWS::Continuum::RemediationProposalBody},
        {as_patch, Variants::Patch, AWS::Continuum::PatchBody},
        {as_raw, Variants::Raw, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Projected content for a VALIDATION_EVIDENCE artifact: the validation
      # agent's durable proof of exploitability.
      class ValidationEvidence
        getter value : AWS::Continuum::ValidationEvidenceBody

        def initialize(@value : AWS::Continuum::ValidationEvidenceBody)
        end

        include Readers
        override_variant_reader(as_validation_evidence, AWS::Continuum::ValidationEvidenceBody)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::ValidationEvidenceBody.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Projected content for an EVIDENCE artifact carrying prioritization's
      # prevalidation signals.
      class PrevalidationSignals
        getter value : AWS::Continuum::PrevalidationSignalsBody

        def initialize(@value : AWS::Continuum::PrevalidationSignalsBody)
        end

        include Readers
        override_variant_reader(as_prevalidation_signals, AWS::Continuum::PrevalidationSignalsBody)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PrevalidationSignalsBody.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Projected content for a REMEDIATION_PROPOSAL artifact: the patch the
      # remediation agent produced, with the descriptors needed to apply and
      # verify it.
      class RemediationProposal
        getter value : AWS::Continuum::RemediationProposalBody

        def initialize(@value : AWS::Continuum::RemediationProposalBody)
        end

        include Readers
        override_variant_reader(as_remediation_proposal, AWS::Continuum::RemediationProposalBody)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::RemediationProposalBody.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Projected content for a PATCH artifact: the remediation patch for one
      # repository, with the descriptors needed to verify and apply it and the
      # state of its delivery to the customer's own bucket or repository.
      class Patch
        getter value : AWS::Continuum::PatchBody

        def initialize(@value : AWS::Continuum::PatchBody)
        end

        include Readers
        override_variant_reader(as_patch, AWS::Continuum::PatchBody)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PatchBody.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The raw.
      class Raw
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_raw, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ValidationEvidence | Variants::PrevalidationSignals | Variants::RemediationProposal | Variants::Patch | Variants::Raw | Unknown

    define_variant_factories(
      {validation_evidence, ValidationEvidence, AWS::Continuum::ValidationEvidenceBody},
      {prevalidation_signals, PrevalidationSignals, AWS::Continuum::PrevalidationSignalsBody},
      {remediation_proposal, RemediationProposal, AWS::Continuum::RemediationProposalBody},
      {patch, Patch, AWS::Continuum::PatchBody},
      {raw, Raw, ::String},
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
                 when "validationEvidence"   then Variants::ValidationEvidence.new(pull)
                 when "prevalidationSignals" then Variants::PrevalidationSignals.new(pull)
                 when "remediationProposal"  then Variants::RemediationProposal.new(pull)
                 when "patch"                then Variants::Patch.new(pull)
                 when "raw"                  then Variants::Raw.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IssueArtifactBody",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IssueArtifactBody",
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
              in Variants::ValidationEvidence   then "validationEvidence"
              in Variants::PrevalidationSignals then "prevalidationSignals"
              in Variants::RemediationProposal  then "remediationProposal"
              in Variants::Patch                then "patch"
              in Variants::Raw                  then "raw"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::IssueArtifactBody::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::IssueArtifactBody.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::IssueArtifactBody.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::IssueArtifactBody.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::IssueArtifactBody.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of an artifact returned in list responses.
  class IssueArtifactItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the artifact.
    member artifact_id : ::String, "artifactId", required: true

    # **Required.**
    # The artifact Type.
    member artifact_type : (AWS::Continuum::IssueArtifactType | ::String), "artifactType", converter: AWS::Continuum::Converters::IssueArtifactType, required: true

    # **Required.**
    # The media Type.
    member media_type : ::String, "mediaType", required: true

    # **Required.**
    # The producer.
    member producer : AWS::Continuum::IssueArtifactProducerSummary, "producer", required: true

    # **Required.**
    # The content Size Bytes.
    member content_size_bytes : ::Int64, "contentSizeBytes", required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The issue Artifact Producer Summary.
  class IssueArtifactProducerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agent.
    member agent : ::String, "agent", required: true

    define_shape_methods
  end

  # The category of an artifact attached to an issue, such as evidence,
  # validation evidence, a remediation proposal, a decision, or a patch.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssueArtifactType, IssueArtifactType,
    {Evidence, "EVIDENCE", ""},
    {AgentCommunication, "AGENT_COMMUNICATION", ""},
    {ValidationEvidence, "VALIDATION_EVIDENCE", ""},
    {RemediationProposal, "REMEDIATION_PROPOSAL", ""},
    {Decision, "DECISION", ""},
    {Patch, "PATCH", ""},
  )

  # Per-scan cap on new issues. When a scan produces more pursued findings
  # than the cap, Continuum starts issues for the highest-ranked findings
  # (severity, then CVSS base score) after the scan completes, and records
  # the rest as NOT_PURSUED with notPursuedReason ISSUE_BUDGET. Like
  # scan-produced findings not pursued because of the focus mode, those
  # findings are retained by the service but are not returned by
  # GetCodeFinding or ListCodeFindings. The cap applies only to findings a
  # scan produces, never to findings submitted with CreateCodeFinding. 0
  # removes the cap. The cap in force when a scan starts applies to that
  # scan; a change takes effect at the next scan.
  class IssueBudget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum new issues per scan, 1 to 1000. 0 removes the cap.
    member max_issues_per_scan : ::Int32, "maxIssuesPerScan", required: true

    define_shape_methods
  end

  # Whether this issue has any evidence (formerly 'artifacts') attached.
  # NONE = no evidence; AVAILABLE = at least one evidence item exists --
  # call ListCodeIssueArtifacts to retrieve.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssueEvidenceAvailability, IssueEvidenceAvailability,
    {None, "NONE", ""},
    {Available, "AVAILABLE", ""},
  )

  # The issue Patch Delivery.
  class IssuePatchDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::IssuePatchDeliveryStatus | ::String), "status", converter: AWS::Continuum::Converters::IssuePatchDeliveryStatus, required: true

    # **Required.**
    # The patch Count.
    member patch_count : ::Int32, "patchCount", required: true

    # **Required.**
    # The succeeded Count.
    member succeeded_count : ::Int32, "succeededCount", required: true

    # **Required.**
    # The failed Count.
    member failed_count : ::Int32, "failedCount", required: true

    # The failure Reasons.
    member failure_reasons : ::Array((AWS::Continuum::DeliveryReason | ::String)), "failureReasons", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::DeliveryReason)

    # Distinct modeled reasons of the skipped deliveries, in ascending
    # order. Absent when no skipped delivery has a reason.
    member skipped_reasons : ::Array((AWS::Continuum::DeliveryReason | ::String)), "skippedReasons", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::DeliveryReason)

    define_shape_methods
  end

  # Overall customer delivery result of an issue's patches.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssuePatchDeliveryStatus, IssuePatchDeliveryStatus,
    {Pending, "PENDING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # The part of Continuum's workflow an issue is in (IN_PROGRESS) or failed
  # in (FAILED, when known).
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssuePhase, IssuePhase,
    {Validation, "VALIDATION", "Continuum is confirming the issue is real and exploitable."},
    {Prioritization, "PRIORITIZATION", "Continuum is assigning the issue's severity."},
    {Remediation, "REMEDIATION", "Continuum is preparing a fix for the issue."},
  )

  # Scanner-derived severity assigned to an issue.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssueSeverity, IssueSeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
  )

  # The customer-facing lifecycle status of an issue. Coarse by design:
  # `phase` says which part of Continuum's workflow an IN_PROGRESS (or
  # FAILED) issue is in, and `statusReason` says why a FAILED issue failed.
  # Distinct from FindingStatus.
  #
  # Continuum sets this value; callers can't set it.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssueStatus, IssueStatus,
    {Created, "CREATED", "Accepted; Continuum has not started working on the issue yet."},
    {InProgress, "IN_PROGRESS", "Continuum is working on the issue. `phase` names the current part of the\nworkflow."},
    {Completed, "COMPLETED", "Continuum finished its workflow for the issue."},
    {Failed, "FAILED", "Continuum stopped working on the issue without finishing. `statusReason`\nand `statusMessage` explain why; `phase`, when present, names the part of\nthe workflow that failed."},
  )

  # Why an issue is FAILED. Present only when `status` is FAILED.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::IssueStatusReason, IssueStatusReason,
    {InternalError, "INTERNAL_ERROR", "Continuum hit an internal error it could not recover from."},
    {RemediationFailed, "REMEDIATION_FAILED", "Continuum could not produce a fix for the issue."},
  )

  # A summary of an issue returned in list responses.
  class IssueSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the issue.
    member issue_id : ::String, "issueId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the issue.
    member issue_arn : ::String, "issueArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::IssueStatus | ::String), "status", converter: AWS::Continuum::Converters::IssueStatus, required: true

    # **Required.**
    # The status Updated At.
    member status_updated_at : ::Time, "statusUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The historical repository or archive this item came from. Absent when
    # source lineage is not yet pinned, or when older records cannot be
    # resolved. Absence means unknown, not the currently configured
    # repository. An issue carries its primary finding's source; all sourced
    # members must have compatible repository provenance.
    member source_repository : AWS::Continuum::CodeSourceRepository, "sourceRepository"

    # The severity.
    member severity : (AWS::Continuum::IssueSeverity | ::String), "severity", converter: AWS::Continuum::Converters::IssueSeverity

    # The confidence.
    member confidence : ::Int32, "confidence"

    # The phase.
    member phase : (AWS::Continuum::IssuePhase | ::String), "phase", converter: AWS::Continuum::Converters::IssuePhase

    # The status Reason.
    member status_reason : (AWS::Continuum::IssueStatusReason | ::String), "statusReason", converter: AWS::Continuum::Converters::IssueStatusReason

    # The status Message.
    member status_message : ::String, "statusMessage"

    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The kubernetes Cluster Role Configuration.
  class KubernetesClusterRoleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the role.
    member role_arn : ::String, "roleArn", required: true

    # The identifier of the external.
    member external_id : ::String, "externalId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", external_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The kubernetes Cluster Role Update.
  module KubernetesClusterRoleUpdate
    module Readers
      define_variant_readers(
        {as_set, Variants::Set_, AWS::Continuum::KubernetesClusterRoleConfiguration},
        {as_remove, Variants::Remove, AWS::Continuum::RemoveKubernetesClusterRole},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The set.
      class Set_
        getter value : AWS::Continuum::KubernetesClusterRoleConfiguration

        def initialize(@value : AWS::Continuum::KubernetesClusterRoleConfiguration)
        end

        include Readers
        override_variant_reader(as_set, AWS::Continuum::KubernetesClusterRoleConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::KubernetesClusterRoleConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The remove.
      class Remove
        getter value : AWS::Continuum::RemoveKubernetesClusterRole

        def initialize(@value : AWS::Continuum::RemoveKubernetesClusterRole)
        end

        include Readers
        override_variant_reader(as_remove, AWS::Continuum::RemoveKubernetesClusterRole)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::RemoveKubernetesClusterRole.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Set_ | Variants::Remove | Unknown

    define_variant_factories(
      {set, Set_, AWS::Continuum::KubernetesClusterRoleConfiguration},
      {remove, Remove, AWS::Continuum::RemoveKubernetesClusterRole},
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
                 when "set"    then Variants::Set_.new(pull)
                 when "remove" then Variants::Remove.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "KubernetesClusterRoleUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "KubernetesClusterRoleUpdate",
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
              in Variants::Set_   then "set"
              in Variants::Remove then "remove"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::KubernetesClusterRoleUpdate::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::KubernetesClusterRoleUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::KubernetesClusterRoleUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::KubernetesClusterRoleUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::KubernetesClusterRoleUpdate.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the Environment whose Collector associations to list.
  class ListAssociatedCollectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # Maximum number of associated Collectors to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by a prior request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains one page of the Collectors associated with the requested
  # Environment.
  class ListAssociatedCollectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The associated Collectors.
    member associated_collectors : ::Array(AWS::Continuum::AssociatedCollector), "associatedCollectors", required: true

    # Pagination token for the next page, if present.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies the Collector whose Environment associations to list.
  class ListAssociatedEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collectorId"}

    # Maximum number of Environment associations to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by a prior request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains one page of Environment summaries associated with the requested
  # Collector.
  class ListAssociatedEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The associated Environments.
    member associated_environments : ::Array(AWS::Continuum::AssociatedEnvironment), "associatedEnvironments", required: true

    # Pagination token for the next page, if present.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies the environment and pagination parameters for listing
  # findings.
  class ListCodeFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned by a previous call. Set to null for the
    # first request; use the returned token for subsequent calls.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains the list of finding summaries and an optional pagination token.
  class ListCodeFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items.
    member items : ::Array(AWS::Continuum::FindingSummary), "items", required: true

    # A pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies the issue, optional filter, and pagination parameters for
  # listing artifacts.
  class ListCodeIssueArtifactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # **Required.**
    # The identifier of the issue.
    member issue_id : ::String, "issueId", ignore_serialize: true, required: true, http: {location: :label, wire: "issueId"}

    # The artifact Type.
    member artifact_type : (AWS::Continuum::IssueArtifactType | ::String), "artifactType", converter: AWS::Continuum::Converters::IssueArtifactType, ignore_serialize: true, http: {location: :query, wire: "artifactType"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned by a previous call. Set to null for the
    # first request; use the returned token for subsequent calls.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains the list of artifact summaries and an optional pagination
  # token.
  class ListCodeIssueArtifactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items.
    member items : ::Array(AWS::Continuum::IssueArtifactItem), "items", required: true

    # A pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies the environment and pagination parameters for listing issues.
  class ListCodeIssuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned by a previous call. Set to null for the
    # first request; use the returned token for subsequent calls.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains the list of issue summaries and an optional pagination token.
  class ListCodeIssuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items.
    member items : ::Array(AWS::Continuum::IssueSummary), "items", required: true

    # A pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCodeScansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # Maximum number of scans to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by a prior request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCodeScansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scans.
    member scans : ::Array(AWS::Continuum::CodeScanSummary), "scans", required: true

    # Pagination token for the next page, if present.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies no request parameters. The target account is derived
  # exclusively from the authenticated calling context.
  class ListCollectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains summaries of the caller account's Collectors.
  class ListCollectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items.
    member items : ::Array(AWS::Continuum::CollectorSummary), "items", required: true

    define_shape_methods
  end

  # Input for `ListDecisionEvidence`.
  class ListDecisionEvidenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the decision, as returned by CreatePackageDecision.
    member decision_id : ::String, "decisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "decisionId"}

    # The maximum number of evidence items to return, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to get the next page of
    # evidence.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for `ListDecisionEvidence`.
  class ListDecisionEvidenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The evidence recorded for the decision.
    member evidence : ::Array(AWS::Continuum::DecisionEvidence::Type), "evidence", converter: AWS::Continuum::DecisionEvidence::JSONArrayConverter, required: true

    # The token to pass in the next call to get the next page of evidence.
    # Absent when there is no more evidence.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies pagination parameters for listing environments.
  #
  # Response-filtering justification: filtering is intentionally omitted
  # because every current consumer needs the canonical complete,
  # account-scoped environment inventory, and no useful selective
  # server-side query use case is defined. Environment ID already has the
  # GetEnvironment lookup operation, and status, name, or timestamp
  # filtering is not needed by any current workflow. Adding speculative
  # filters would require unsupported access patterns and ambiguous
  # semantics without reducing data returned for existing consumers. If a
  # concrete indexed query use case is introduced later, its filter values
  # must be bound to pagination tokens so a token cannot be replayed against
  # a different query. The formal API standards decision is recorded in the
  # package-root BR_EXCEPTIONS.md file.
  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned by a previous call. Set to null for the
    # first request; use the returned token for subsequent calls.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains environment metadata and an optional pagination token.
  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items.
    member items : ::Array(AWS::Continuum::EnvironmentListEntry), "items", required: true

    # A pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies pagination parameters for listing integrations.
  class ListIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Must be
    # between 1 and 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned by a previous call, used to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains the list of integration summaries and an optional pagination
  # token.
  class ListIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items.
    member items : ::Array(AWS::Continuum::IntegrationSummary), "items", required: true

    # A pagination token returned by a previous call, used to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for `ListPackageDecisions`.
  class ListPackageDecisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Only return decisions completed at or after this time.
    member completed_after : ::Time, "completedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completedAfter"}

    # Only return decisions completed before this time.
    member completed_before : ::Time, "completedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "completedBefore"}

    # The maximum number of decisions to return, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to get the next page of
    # decisions.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for `ListPackageDecisions`.
  class ListPackageDecisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The decisions, newest first.
    member decisions : ::Array(AWS::Continuum::PackageDecisionSummary), "decisions", required: true

    # The token to pass in the next call to get the next page of decisions.
    # Absent when there are no more decisions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for the ListPentestActorMessages operation.
  class ListPentestActorMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # **Required.**
    # ID of the pentest the actor belongs to.
    member pentest_id : ::String, "pentestId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestId"}

    # **Required.**
    # Identifier of the actor whose messages to list (case-insensitive).
    member actor_identifier : ::String, "actorIdentifier", ignore_serialize: true, required: true, http: {location: :query, wire: "actorIdentifier"}

    # Maximum number of messages to return in a single request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the ListPentestActorMessages operation.
  class ListPentestActorMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Messages received for the actor, most recent first.
    member messages : ::Array(AWS::Continuum::PentestActorMessage), "messages"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Input for ListPentestDiscoveredEndpoints operation.
  class ListPentestDiscoveredEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of discovered endpoints to return in a single request
    # (default: 50).
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # Identifier of the pentest job ID for which to retrieve discovered
    # endpoints.
    member pentest_job_id : ::String, "pentestJobId", ignore_serialize: true, required: true, http: {location: :query, wire: "pentestJobId"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # Optional URI prefix filter to narrow down results.
    member prefix : ::String, "prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the ListPentestDiscoveredEndpoints operation.
  class ListPentestDiscoveredEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of discovered endpoints for the pentest job.
    member discovered_endpoints : ::Array(AWS::Continuum::PentestDiscoveredEndpoint), "discoveredEndpoints"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " discovered_endpoints="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Input for ListPentestFindings operation with filtering support.
  class ListPentestFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of findings to return in a single request (default:
    # 50).
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Identifier of the pentest job to list findings for.
    member pentest_job_id : ::String, "pentestJobId", ignore_serialize: true, http: {location: :query, wire: "pentestJobId"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filter findings by risk level.
    member risk_level : (AWS::Continuum::PentestRiskLevel | ::String), "riskLevel", converter: AWS::Continuum::Converters::PentestRiskLevel, ignore_serialize: true, http: {location: :query, wire: "riskLevel"}

    # Filter findings by status.
    member status : (AWS::Continuum::PentestFindingStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestFindingStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filter findings by confidence level.
    member confidence : (AWS::Continuum::PentestConfidenceLevel | ::String), "confidence", converter: AWS::Continuum::Converters::PentestConfidenceLevel, ignore_serialize: true, http: {location: :query, wire: "confidence"}

    # Filter findings by name (case-insensitive substring search).
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Filter findings by risk type.
    member risk_type : ::String, "riskType", ignore_serialize: true, http: {location: :query, wire: "riskType"}

    define_shape_methods
  end

  # Output for the ListPentestFindings operation.
  class ListPentestFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of finding summaries matching the filter criteria.
    member findings_summaries : ::Array(AWS::Continuum::PentestFindingSummary), "findingsSummaries"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies the Environment whose integrated resources to list, and
  # optional filters by integration and resource type.
  class ListPentestIntegratedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # Filter integrated resources by a specific integration.
    member integration_id : ::String, "integrationId", ignore_serialize: true, http: {location: :query, wire: "integrationId"}

    # Filter integrated resources by resource type.
    member resource_type : (AWS::Continuum::PentestResourceType | ::String), "resourceType", converter: AWS::Continuum::Converters::PentestResourceType, ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Contains a page of integrated resource summaries.
  class ListPentestIntegratedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of integrated resource summaries.
    member integrated_resource_summaries : ::Array(AWS::Continuum::PentestIntegratedResourceSummary), "integratedResourceSummaries", required: true

    # A token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing tasks associated with a specific pentest job.
  class ListPentestJobTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # Maximum number of tasks to return in a single request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # Identifier of the pentest job whose tasks to list.
    member pentest_job_id : ::String, "pentestJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestJobId"}

    # Filter tasks by step name.
    member step_name : (AWS::Continuum::PentestStepName | ::String), "stepName", converter: AWS::Continuum::Converters::PentestStepName, ignore_serialize: true, http: {location: :query, wire: "stepName"}

    # Filter tasks by category name.
    member category_name : ::String, "categoryName", ignore_serialize: true, http: {location: :query, wire: "categoryName"}

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for the ListPentestJobTasks operation.
  class ListPentestJobTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of task summaries associated with the specified pentest job.
    member task_summaries : ::Array(AWS::Continuum::PentestTaskSummary), "taskSummaries"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListPentestJobs operation.
  class ListPentestJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of pentest jobs to return in a single request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # Identifier of the pentest for which to retrieve associated jobs.
    member pentest_id : ::String, "pentestId", ignore_serialize: true, required: true, http: {location: :query, wire: "pentestId"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter that returns only pentest jobs of the given type.
    member job_type : (AWS::Continuum::PentestJobType | ::String), "jobType", converter: AWS::Continuum::Converters::PentestJobType, ignore_serialize: true, http: {location: :query, wire: "jobType"}

    define_shape_methods
  end

  # Output for the ListPentestJobs operation.
  class ListPentestJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of pentest job summaries associated with the pentest.
    member pentest_job_summaries : ::Array(AWS::Continuum::PentestJobSummary), "pentestJobSummaries"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing pentest threat model runs.
  class ListPentestThreatModelRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the parent pentest whose threat model runs to list.
    member pentest_id : ::String, "pentestId", ignore_serialize: true, required: true, http: {location: :query, wire: "pentestId"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the nextToken value returned from
    # the previous request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for listing pentest threat model runs.
  class ListPentestThreatModelRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of pentest threat model run summaries.
    member pentest_threat_model_run_summaries : ::Array(AWS::Continuum::PentestThreatModelRunSummary), "pentestThreatModelRunSummaries", required: true

    # A token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing threats.
  class ListPentestThreatsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the pentest threat model run.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId", ignore_serialize: true, required: true, http: {location: :query, wire: "pentestThreatModelRunId"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    # Pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of threats to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Output for listing threats.
  class ListPentestThreatsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of threat summaries.
    member threats : ::Array(AWS::Continuum::PentestThreatSummary), "threats", required: true

    # A token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threats="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Input for listing pentests with optional filtering.
  class ListPentestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of pentests to return in a single request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :query, wire: "environmentId"}

    define_shape_methods
  end

  # Output for the ListPentests operation.
  class ListPentestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of pentest summaries.
    member pentest_summaries : ::Array(AWS::Continuum::PentestSummary), "pentestSummaries"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for `ListSupplyChainPolicies`.
  class ListSupplyChainPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the response by policy ownership. When omitted, both
    # customer-managed and service-managed policies are returned.
    member policy_type : (AWS::Continuum::SupplyChainPolicyType | ::String), "policyType", converter: AWS::Continuum::Converters::SupplyChainPolicyType, ignore_serialize: true, http: {location: :query, wire: "policyType"}

    # The maximum number of policies to return, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to get the next page of
    # policies.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for `ListSupplyChainPolicies`.
  class ListSupplyChainPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policies, one entry per policy.
    member policies : ::Array(AWS::Continuum::PolicyListEntry::Type), "policies", converter: AWS::Continuum::PolicyListEntry::JSONArrayConverter, required: true

    # The token to pass in the next call to get the next page of policies.
    # Absent when there are no more policies.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for `ListSupplyChainPolicyExceptions`.
  class ListSupplyChainPolicyExceptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of policy exceptions to return, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call, to get the next page of policy
    # exceptions.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for `ListSupplyChainPolicyExceptions`.
  class ListSupplyChainPolicyExceptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policy exceptions.
    member exceptions : ::Array(AWS::Continuum::PolicyExceptionSummary), "exceptions", required: true

    # The token to pass in the next call to get the next page of policy
    # exceptions. Absent when there are no more policy exceptions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource whose tags to return.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags on the resource, as a map of tag keys to tag values.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for listing target domains.
  class ListTargetDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of target domains to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Output for the ListTargetDomains operation.
  class ListTargetDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of target domain summaries.
    member target_domain_summaries : ::Array(AWS::Continuum::TargetDomainSummary), "targetDomainSummaries"

    # Token for next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Metadata for a read-only policy managed by an AWS service.
  class ManagedPolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the service-managed policy.
    member id : ::String, "id", required: true

    # **Required.**
    # Identifies this entry as a service-managed policy.
    member policy_type : (AWS::Continuum::SupplyChainPolicyType | ::String), "policyType", converter: AWS::Continuum::Converters::SupplyChainPolicyType, required: true

    # **Required.**
    # The ARN of the service-managed policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The AWS service that manages the policy, as a service principal.
    member managed_by : ::String, "managedBy", required: true

    # **Required.**
    # The display name of the policy.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Evidence that the service-managed malicious-package baseline matched the
  # package.
  class MandatoryBaselineEvidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the service-managed policy that matched.
    member baseline_arn : ::String, "baselineArn", required: true

    # The vulnerability IDs that Amazon Inspector associated with the
    # package at evaluation time, returned unchanged. The list doesn't say
    # which ID caused the malicious verdict. Pass any of them to
    # GetVulnerability.
    member vulnerability_ids : ::Array(::String), "vulnerabilityIds"

    define_shape_methods
  end

  # Why Continuum did not pursue a finding. Present only on findings that
  # are returned, so in practice on a finding submitted with
  # CreateCodeFinding, with reason FOCUS_MODE. Clients must tolerate values
  # added in the future.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::NotPursuedReason, NotPursuedReason,
    {FocusMode, "FOCUS_MODE", "The finding's reported severity is below the environment's focus mode."},
    {IssueBudget, "ISSUE_BUDGET", "The scan that produced the finding reached its issue budget. Never applies\nto a finding submitted with CreateCodeFinding. A finding with this reason\nis not returned by GetCodeFinding or ListCodeFindings."},
  )

  # PKCE code challenge method.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::OAuthCodeChallengeMethod, OAuthCodeChallengeMethod,
    {S256, "S256", "The challenge is BASE64URL(SHA256(code verifier)), without padding."},
  )

  # How a condition compares a signal with its value.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::Operator, Operator,
    {Matches, "MATCHES", "The package matches the package identity."},
    {AtLeast, "AT_LEAST", "The severity is at least the value."},
    {Equals, "EQUALS", "The signal equals the value."},
    {NotEquals, "NOT_EQUALS", "The signal doesn't equal the value."},
    {In, "IN", "The signal is one of the values in the set."},
    {Present, "PRESENT", "The signal is present. Takes no value."},
  )

  # An action on a package.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PackageAction, PackageAction,
    {Allow, "ALLOW", "Allow the package."},
    {Deny, "DENY", "Deny the package."},
  )

  # A package decision returned by ListPackageDecisions.
  class PackageDecisionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the decision.
    member decision_id : ::String, "decisionId", required: true

    # **Required.**
    # The time the package was evaluated. Policy exceptions are applied
    # based on this time.
    member evaluated_at : ::Time, "evaluatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the decision was recorded.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The package URL (purl) that was evaluated, as accepted by the service.
    member canonical_purl : ::String, "canonicalPurl", required: true

    # **Required.**
    # The result of policy evaluation: DENY when the malicious-package
    # baseline or a deny rule matched and no policy exception suppressed it,
    # otherwise ALLOW.
    member evaluated_action : (AWS::Continuum::PackageAction | ::String), "evaluatedAction", converter: AWS::Continuum::Converters::PackageAction, required: true

    # **Required.**
    # The action the caller was told to take. It differs from
    # evaluatedAction only when enforcementMode is AUDIT.
    member enforcement_action : (AWS::Continuum::PackageAction | ::String), "enforcementAction", converter: AWS::Continuum::Converters::PackageAction, required: true

    # **Required.**
    # The strongest enforcement mode among matches that a policy exception
    # didn't suppress: ENFORCE for the malicious-package baseline or an
    # enforced rule, AUDIT for an audit-mode rule. NONE when there is no
    # such match, including when policy exceptions suppressed every match.
    member enforcement_mode : (AWS::Continuum::EnforcementMode | ::String), "enforcementMode", converter: AWS::Continuum::Converters::EnforcementMode, required: true

    # **Required.**
    # Why the decision was made.
    member reason : (AWS::Continuum::DecisionReason | ::String), "reason", converter: AWS::Continuum::Converters::DecisionReason, required: true

    define_shape_methods
  end

  # Identifies a package or a set of versions of a package. The ecosystem
  # and name are required; the version members narrow the match when
  # present. Omitting both version members matches every version.
  class PackageIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The package ecosystem, such as `npm` or `pypi`.
    member ecosystem : ::String, "ecosystem", required: true

    # **Required.**
    # The package name, as used in its ecosystem.
    member name : ::String, "name", required: true

    # Exact version. Mutually exclusive with versionRange, validated
    # server-side.
    member version : ::String, "version"

    # A version range as one or more comparisons separated by commas, such
    # as `>=1.0, `, `>=`, `<`, or `<=` followed by a version in the
    # ecosystem's own format. Ecosystem shorthands such as `^1.0` or `~=1.2`
    # aren't accepted. Mutually exclusive with version.
    member version_range : ::String, "versionRange"

    define_shape_methods
  end

  # Projected content for a PATCH artifact: the remediation patch for one
  # repository, with the descriptors needed to verify and apply it and the
  # state of its delivery to the customer's own bucket or repository.
  class PatchBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The patch.
    member patch : ::String, "patch", required: true

    # **Required.**
    # The patch Sha256.
    member patch_sha256 : ::String, "patchSha256", required: true

    # **Required.**
    # The size Bytes.
    member size_bytes : ::Int64, "sizeBytes", required: true

    # The format.
    member format : (AWS::Continuum::PatchFormat | ::String), "format", converter: AWS::Continuum::Converters::PatchFormat

    # The repository Name.
    member repository_name : ::String, "repositoryName"

    # Delivery of a patch to a destination the customer owns: an object in
    # the environment's source bucket or a pull request in the source
    # repository.
    member delivery : AWS::Continuum::PatchDelivery, "delivery"

    define_shape_methods
  end

  # Policy governing whether Continuum creates a patch for a proposed
  # remediation.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PatchCreationPolicy, PatchCreationPolicy,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Delivery of a patch to a destination the customer owns: an object in the
  # environment's source bucket or a pull request in the source repository.
  class PatchDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::DeliveryStatus | ::String), "status", converter: AWS::Continuum::Converters::DeliveryStatus, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The target.
    member target : AWS::Continuum::DestinationTarget::Type, "target", converter: AWS::Continuum::DestinationTarget

    # The pull request (GitHub) or merge request (GitLab) this patch was
    # delivered as, as Continuum last read it from the provider. Absent
    # until Continuum first reads it, and for deliveries that are not a pull
    # or merge request.
    member change_request : AWS::Continuum::DeliveredChangeRequest, "changeRequest"

    define_shape_methods
  end

  # How a patch is encoded, which determines the command that applies it.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PatchFormat, PatchFormat,
    {GitMailboxPatch, "GIT_MAILBOX_PATCH", "A git mailbox patch, as produced by `git format-patch`. Applied with `git\nam`."},
    {GitBinaryDiff, "GIT_BINARY_DIFF", "A git diff carrying binary deltas. Applied with `git apply`."},
    {GitDiff, "GIT_DIFF", "A text git diff, as produced by `git diff`, with no mailbox header and no\nbinary deltas. Applied with `git apply`."},
  )

  # Represents a penetration test configuration and execution details.
  class Pentest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the pentest.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # Title or name of the penetration test.
    member title : ::String, "title", required: true

    # **Required.**
    # Collection of assets to be tested or used during the penetration test.
    member assets : AWS::Continuum::PentestAssets, "assets", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # Timestamp when the pentest was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of risk types excluded from the pentest execution.
    member exclude_risk_types : ::Array((AWS::Continuum::PentestRiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestRiskType)

    # Service role ARN for accessing customer resources.
    member service_role : ::String, "serviceRole"

    # CloudWatch log group and stream prefix where pentest execution logs
    # are stored.
    member log_config : AWS::Continuum::PentestCloudWatchLog, "logConfig"

    # VPC configuration that the security testing environment accesses.
    member vpc_config : AWS::Continuum::PentestVpcConfig, "vpcConfig"

    # Configuration for network traffic filtering.
    member network_traffic_config : AWS::Continuum::PentestNetworkTrafficConfig, "networkTrafficConfig"

    # Strategy for code remediation on findings.
    member code_remediation_strategy : (AWS::Continuum::PentestCodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::Continuum::Converters::PentestCodeRemediationStrategy

    # Strategy for threat modeling when the pentest runs.
    member threat_modeling_strategy : (AWS::Continuum::PentestThreatModelingStrategy | ::String), "threatModelingStrategy", converter: AWS::Continuum::Converters::PentestThreatModelingStrategy

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::Continuum::PentestCleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::Continuum::Converters::PentestCleanUpStrategy

    # List of managed skills to disable for this pentest.
    member disable_managed_skills : ::Array((AWS::Continuum::PentestSkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestSkillType)

    # Max billable hours for jobs created from this pentest.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", network_traffic_config="
      io << "[REDACTED]"
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", threat_modeling_strategy="
      @threat_modeling_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ">"
    end
  end

  # Represents an entity that interacts with the system during security
  # testing.
  class PentestActor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier for the actor (case-insensitive).
    member identifier : ::String, "identifier"

    # List of URIs accessible with the actor's credentials.
    member uris : ::Array(::String), "uris"

    # Authentication information used by the actor to access resources.
    member authentication : AWS::Continuum::PentestAuthentication, "authentication"

    # Additional description or details about the actor.
    member description : ::String, "description"

    # Whether email-based MFA is enabled for this actor.
    member enable_email_mfa : ::Bool, "enableEmailMfa"

    # Server-generated email address that receives this actor's MFA codes,
    # by forwarding or by direct sign-up on the target application.
    member mfa_forwarding_address : ::String, "mfaForwardingAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", uris="
      @uris.inspect(io)
      io << ", authentication="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", enable_email_mfa="
      @enable_email_mfa.inspect(io)
      io << ", mfa_forwarding_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An MFA message received for an actor on a delivery channel.
  class PentestActorMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Address the message was sent from: an email address, or an E.164 phone
    # number for SMS.
    member sender : ::String, "sender"

    # Subject line of the message; present for email, absent for channels
    # without a subject.
    member subject : ::String, "subject"

    # Plain-text body of the message, containing the MFA code or
    # verification link.
    member body : ::String, "body"

    # Time the message was received.
    member received_at : ::Time, "receivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sender="
      io << "[REDACTED]"
      io << ", subject="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", received_at="
      @received_at.inspect(io)
      io << ">"
    end
  end

  # Collection of assets to be tested or used during a penetration test.
  class PentestAssets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of web application endpoints to test.
    member endpoints : ::Array(AWS::Continuum::PentestEndpoint), "endpoints"

    # List of actors that interact with the system.
    member actors : ::Array(AWS::Continuum::PentestActor), "actors"

    # List of documents providing context for testing.
    member documents : ::Array(AWS::Continuum::PentestDocumentInfo), "documents"

    # List of source code repositories for static analysis.
    member source_code : ::Array(AWS::Continuum::PentestSourceCodeRepository), "sourceCode"

    # List of integrated code repositories.
    member integrated_repositories : ::Array(AWS::Continuum::PentestIntegratedRepository), "integratedRepositories"

    # Trust anchors for validating target endpoint TLS certificates, for
    # endpoints served by a private/internal CA, an intermediate CA, or a
    # self-signed certificate.
    member trusted_ca_certificates : ::Array(AWS::Continuum::PentestTrustedCaCertificate), "trustedCaCertificates"

    # Client certificates for mTLS authentication to target hosts.
    member client_certificates : ::Array(AWS::Continuum::PentestClientCertificate), "clientCertificates"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoints="
      @endpoints.inspect(io)
      io << ", actors="
      io << "[REDACTED]"
      io << ", documents="
      @documents.inspect(io)
      io << ", source_code="
      @source_code.inspect(io)
      io << ", integrated_repositories="
      @integrated_repositories.inspect(io)
      io << ", trusted_ca_certificates="
      io << "[REDACTED]"
      io << ", client_certificates="
      @client_certificates.inspect(io)
      io << ">"
    end
  end

  # Authentication information used to access protected resources.
  class PentestAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Provider type for the authentication credentials.
    member provider_type : (AWS::Continuum::PentestAuthenticationProviderType | ::String), "providerType", converter: AWS::Continuum::Converters::PentestAuthenticationProviderType

    # Authentication credential value or reference.
    member value : ::String, "value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider_type="
      @provider_type.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source of the credentials that an actor uses to sign in to the
  # target application.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestAuthenticationProviderType, PentestAuthenticationProviderType,
    {SecretsManager, "SECRETS_MANAGER", ""},
    {AwsLambda, "AWS_LAMBDA", ""},
    {AwsIamRole, "AWS_IAM_ROLE", ""},
  )

  # AWS resource configuration.
  class PentestAwsResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # VPC configurations.
    member vpcs : ::Array(AWS::Continuum::PentestVpc), "vpcs"

    # CloudWatch log group ARNs.
    member log_groups : ::Array(::String), "logGroups"

    # S3 bucket ARNs.
    member s3_buckets : ::Array(::String), "s3Buckets"

    # SecretsManager secret ARNs used to store tester credentials for
    # pentests.
    member secret_arns : ::Array(::String), "secretArns"

    # Lambda function ARNs used to retrieve tester credentials for pentests.
    member lambda_function_arns : ::Array(::String), "lambdaFunctionArns"

    # IAM role ARNs. The caller must have `iam:PassRole` permission for
    # every role supplied.
    member iam_roles : ::Array(::String), "iamRoles"

    define_shape_methods
  end

  # Source of a trusted CA certificate. Exactly one member must be set.
  module PentestCaCertificateSource
    module Readers
      define_variant_readers(
        {as_inline_pem, Variants::InlinePem, ::String},
        {as_s3_location, Variants::S3Location, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # PEM-encoded X.509 certificate supplied inline.
      class InlinePem
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_inline_pem, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # S3 location URI string of a customer-staged certificate.
      class S3Location
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_location, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InlinePem | Variants::S3Location | Unknown

    define_variant_factories(
      {inline_pem, InlinePem, ::String},
      {s3_location, S3Location, ::String},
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
                 when "inlinePem"  then Variants::InlinePem.new(pull)
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PentestCaCertificateSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PentestCaCertificateSource",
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
              in Variants::InlinePem  then "inlinePem"
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::PentestCaCertificateSource::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::PentestCaCertificateSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::PentestCaCertificateSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::PentestCaCertificateSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::PentestCaCertificateSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a category classification for tasks.
  class PentestCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the category.
    member name : ::String, "name"

    # Whether this is the primary category for the task.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods
  end

  # The strategy for handling the resources that a pentest job creates in
  # the target application during testing.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestCleanUpStrategy, PentestCleanUpStrategy,
    {BestEffortDelete, "BEST_EFFORT_DELETE", ""},
    {RetainAll, "RETAIN_ALL", ""},
  )

  # Client certificate for mTLS authentication to target hosts.
  class PentestClientCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Customer-chosen name for this client certificate, used in error
    # messages.
    member name : ::String, "name", required: true

    # **Required.**
    # Secrets Manager ARN containing the certificate and private key.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # Origins (scheme + host + optional port) this certificate applies to.
    # Paths are rejected. Matched to assets.endpoints by hostname. One cert
    # per hostname.
    member origins : ::Array(::String), "origins", required: true

    define_shape_methods
  end

  # Reference to logs stored in CloudWatch.
  class PentestCloudWatchLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the CloudWatch log group.
    member log_group : ::String, "logGroup"

    # Name of the CloudWatch log stream.
    member log_stream : ::String, "logStream"

    define_shape_methods
  end

  # Status of a code remediation job for one repository.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestCodeRemediationJobStatus, PentestCodeRemediationJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {NoChangeRequired, "NO_CHANGE_REQUIRED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Whether the service generates code fixes for the findings of a pentest.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestCodeRemediationStrategy, PentestCodeRemediationStrategy,
    {Automatic, "AUTOMATIC", ""},
    {Disabled, "DISABLED", ""},
  )

  # Code remediation task for a finding.
  class PentestCodeRemediationTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code remediation task status.
    member status : (AWS::Continuum::PentestCodeRemediationTaskStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestCodeRemediationTaskStatus, required: true

    # Reason of the code remediation task status.
    member status_reason : ::String, "statusReason"

    # Code remediation task details.
    member task_details : ::Array(AWS::Continuum::PentestCodeRemediationTaskDetails), "taskDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", task_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Code remediation details for a single repository.
  class PentestCodeRemediationTaskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an associated repository where the remediation was
    # applied.
    member repo_name : ::String, "repoName"

    # The link to the code diff for the remediation.
    member code_diff_link : ::String, "codeDiffLink"

    # The link to the pull request created for the remediation.
    member pull_request_link : ::String, "pullRequestLink"

    # Status of the code remediation job for this repository.
    member status : (AWS::Continuum::PentestCodeRemediationJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestCodeRemediationJobStatus

    # Code that classifies the code remediation job status.
    member status_code : ::String, "statusCode"

    # Reason for the code remediation job status.
    member status_reason : ::String, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " repo_name="
      @repo_name.inspect(io)
      io << ", code_diff_link="
      io << "[REDACTED]"
      io << ", pull_request_link="
      @pull_request_link.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_code="
      @status_code.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ">"
    end
  end

  # The status of a code remediation task.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestCodeRemediationTaskStatus, PentestCodeRemediationTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The confidence level of a pentest finding.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestConfidenceLevel, PentestConfidenceLevel,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Unconfirmed, "UNCONFIRMED", ""},
    {FalsePositive, "FALSE_POSITIVE", ""},
  )

  # Pentest settings stored for an environment. Returned only when the
  # environment has a pentest configuration.
  class PentestConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AWS resource configurations.
    member aws_resources : AWS::Continuum::PentestAwsResources, "awsResources"

    # List of target domain IDs that can be used in pentests.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    # The timestamp when the pentest configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Pentest settings for an environment. Every member is optional. On
  # `UpdateEnvironment`, an empty object removes the environment's pentest
  # configuration, and each member that is set replaces the stored member
  # while unset members keep their stored values. On `CreateEnvironment`, an
  # empty object is rejected.
  class PentestConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # AWS resource configurations.
    member aws_resources : AWS::Continuum::PentestAwsResources, "awsResources"

    # List of target domain IDs that can be used in pentests. Each ID names
    # a target domain in the caller's account, with the ARN
    # `arn:{partition}:continuum:{region}:{account}:pentest-target-domain/{targetDomainId}`.
    member target_domain_ids : ::Array(::String), "targetDomainIds"

    define_shape_methods
  end

  # The category of an execution context entry of a pentest job.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestContextType, PentestContextType,
    {Error, "ERROR", ""},
    {ClientError, "CLIENT_ERROR", ""},
    {Warning, "WARNING", ""},
    {Info, "INFO", ""},
  )

  # Custom headers to be set for network requests.
  class PentestCustomHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of header to set value for.
    member name : ::String, "name"

    # Value to set for header.
    member value : ::String, "value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a discovered endpoint during pentest execution.
  class PentestDiscoveredEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI of the discovered endpoint.
    member uri : ::String, "uri", required: true

    # **Required.**
    # Identifier of the pentest job that discovered this endpoint.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # **Required.**
    # Identifier of the task that discovered this endpoint.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # Optional evidence or additional information about the endpoint.
    member evidence : ::String, "evidence"

    # Operation or action associated with the endpoint.
    member operation : ::String, "operation"

    # Additional description of the endpoint.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " uri="
      @uri.inspect(io)
      io << ", pentest_job_id="
      @pentest_job_id.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", evidence="
      io << "[REDACTED]"
      io << ", operation="
      @operation.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  # Information about a document relevant to security testing.
  class PentestDocumentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # S3 storage location of the document.
    member s3_location : ::String, "s3Location"

    define_shape_methods
  end

  # Represents a web application endpoint to be tested.
  class PentestEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # URI of the endpoint to test.
    member uri : ::String, "uri"

    define_shape_methods
  end

  # The error code that explains why a pentest job ended without completing.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestErrorCode, PentestErrorCode,
    {ClientError, "CLIENT_ERROR", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {StoppedByUser, "STOPPED_BY_USER", ""},
  )

  # Error information regarding the pentest job.
  class PentestErrorInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pentest job failure error code.
    member code : (AWS::Continuum::PentestErrorCode | ::String), "code", converter: AWS::Continuum::Converters::PentestErrorCode

    # Pentest job failure error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Additional context about a pentest or task execution.
  class PentestExecutionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of context.
    member context_type : (AWS::Continuum::PentestContextType | ::String), "contextType", converter: AWS::Continuum::Converters::PentestContextType

    # Context associated with a pentest or task execution.
    member context : ::String, "context"

    # Timestamp associated with a pentest or task execution.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " context_type="
      @context_type.inspect(io)
      io << ", context="
      io << "[REDACTED]"
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ">"
    end
  end

  # Represents a security vulnerability or issue discovered during testing.
  class PentestFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Unique identifier for the finding.
    member finding_id : ::String, "findingId", required: true

    # Identifier of the parent penetration test.
    member pentest_id : ::String, "pentestId"

    # Identifier of the pentest job ID.
    member pentest_job_id : ::String, "pentestJobId"

    # Identifier of the associated task.
    member task_id : ::String, "taskId"

    # Name or title of the finding.
    member name : ::String, "name"

    # Detailed description of the security vulnerability.
    member description : ::String, "description"

    # Current status of the finding.
    member status : (AWS::Continuum::PentestFindingStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestFindingStatus

    # Type of security risk identified.
    member risk_type : ::String, "riskType"

    # Severity level of the identified risk.
    member risk_level : (AWS::Continuum::PentestRiskLevel | ::String), "riskLevel", converter: AWS::Continuum::Converters::PentestRiskLevel

    # Risk score associated with the finding.
    member risk_score : ::String, "riskScore"

    # Justification for the assigned risk score.
    member reasoning : ::String, "reasoning"

    # Confidence level of the finding.
    member confidence : (AWS::Continuum::PentestConfidenceLevel | ::String), "confidence", converter: AWS::Continuum::Converters::PentestConfidenceLevel

    # Proof-of-concept code demonstrating the vulnerability.
    member attack_script : ::String, "attackScript"

    # Code Remediation Task.
    member code_remediation_task : AWS::Continuum::PentestCodeRemediationTask, "codeRemediationTask"

    # Identifier of the task or agent that last updated this finding.
    member last_updated_by : ::String, "lastUpdatedBy"

    # Timestamp when the finding was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Suggested code changes to fix the vulnerability.
    member remediation_code : ::String, "remediationCode"

    # Optional customer note for the finding.
    member customer_note : ::String, "customerNote"

    # Verification script metadata for reproducing the finding.
    member verification_script : AWS::Continuum::PentestVerificationScript, "verificationScript"

    # Sandbox validation status of the finding.
    member validation_status : (AWS::Continuum::PentestFindingValidationStatus | ::String), "validationStatus", converter: AWS::Continuum::Converters::PentestFindingValidationStatus

    # Summary of automatic adjustments applied to this finding based on
    # learned preferences. Not yet set for pentest findings: the pentest
    # runtime does not send it when it stores the finding.
    member alignment_rationale : ::String, "alignmentRationale"

    # Identifier of the original finding that this revalidation finding is
    # linked to.
    member original_finding_id : ::String, "originalFindingId"

    # Identifier of the revalidation jobs that retested this finding.
    member revalidation_job_ids : ::Array(::String), "revalidationJobIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_id="
      @environment_id.inspect(io)
      io << ", finding_id="
      @finding_id.inspect(io)
      io << ", pentest_id="
      @pentest_id.inspect(io)
      io << ", pentest_job_id="
      @pentest_job_id.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", risk_type="
      @risk_type.inspect(io)
      io << ", risk_level="
      @risk_level.inspect(io)
      io << ", risk_score="
      @risk_score.inspect(io)
      io << ", reasoning="
      io << "[REDACTED]"
      io << ", confidence="
      @confidence.inspect(io)
      io << ", attack_script="
      io << "[REDACTED]"
      io << ", code_remediation_task="
      io << "[REDACTED]"
      io << ", last_updated_by="
      @last_updated_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", remediation_code="
      io << "[REDACTED]"
      io << ", customer_note="
      io << "[REDACTED]"
      io << ", verification_script="
      io << "[REDACTED]"
      io << ", validation_status="
      @validation_status.inspect(io)
      io << ", alignment_rationale="
      io << "[REDACTED]"
      io << ", original_finding_id="
      @original_finding_id.inspect(io)
      io << ", revalidation_job_ids="
      @revalidation_job_ids.inspect(io)
      io << ">"
    end
  end

  # The status of a pentest finding.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestFindingStatus, PentestFindingStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
    {Accepted, "ACCEPTED", ""},
    {FalsePositive, "FALSE_POSITIVE", ""},
  )

  # Summary information for a security finding.
  class PentestFindingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # ID of the Continuum Environment the finding is in.
    member environment_id : ::String, "environmentId", required: true

    # Identifier of the parent penetration test.
    member pentest_id : ::String, "pentestId"

    # Identifier of the pentest job ID.
    member pentest_job_id : ::String, "pentestJobId"

    # Name or title of the finding.
    member name : ::String, "name"

    # Current status of the finding.
    member status : (AWS::Continuum::PentestFindingStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestFindingStatus

    # Type of security risk identified.
    member risk_type : ::String, "riskType"

    # Severity level of the identified risk.
    member risk_level : (AWS::Continuum::PentestRiskLevel | ::String), "riskLevel", converter: AWS::Continuum::Converters::PentestRiskLevel

    # Confidence level of the finding.
    member confidence : (AWS::Continuum::PentestConfidenceLevel | ::String), "confidence", converter: AWS::Continuum::Converters::PentestConfidenceLevel

    # Timestamp when the finding was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Sandbox validation status of the finding.
    member validation_status : (AWS::Continuum::PentestFindingValidationStatus | ::String), "validationStatus", converter: AWS::Continuum::Converters::PentestFindingValidationStatus

    define_shape_methods
  end

  # Per-finding sandbox validation status.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestFindingValidationStatus, PentestFindingValidationStatus,
    {Confirmed, "CONFIRMED", ""},
    {NotReproduced, "NOT_REPRODUCED", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {Validating, "VALIDATING", ""},
    {NotValidated, "NOT_VALIDATED", ""},
  )

  # Metadata about an integrated GitHub repository.
  class PentestGitHubRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the resource, such as the repository name.
    member name : ::String, "name", required: true

    # **Required.**
    # Unique resource identifier from the vendor
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # Owner of the repository.
    member owner : ::String, "owner", required: true

    # Reference branch e.g. main.
    member reference : ::String, "reference"

    # Base URL of the self-hosted GitHub Enterprise Server instance hosting
    # this repository. Absent for GitHub.com.
    member instance_url : ::String, "instanceUrl"

    # Access / Visibility Type of the integrated resource.
    member access_type : (AWS::Continuum::PentestRepositoryAccessType | ::String), "accessType", converter: AWS::Continuum::Converters::PentestRepositoryAccessType

    define_shape_methods
  end

  # A GitHub repository to integrate as a resource.
  class PentestGitHubRepositoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the resource, such as the repository name.
    member name : ::String, "name", required: true

    # **Required.**
    # Owner of the repository.
    member owner : ::String, "owner", required: true

    # **Deprecated since 2026-03-24.** Will be removed from frontend service
    # once console no longer uses it. (We may still use it internally for
    # storage and mediation service. Don't blindly deprecate it completely.)
    # The user has no knowledge on this id, this comes directly from the
    # Provider, e.g: GitHub
    #
    # Unique resource identifier from the vendor
    member provider_resource_id : ::String, "providerResourceId"

    define_shape_methods
  end

  # Capabilities for GitHub repositories.
  class PentestGitHubResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Create pull requests with automated fixes.
    member remediate_code : ::Bool, "remediateCode"

    define_shape_methods
  end

  # Metadata about an integrated GitLab project.
  class PentestGitLabRepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the resource, such as the project name.
    member name : ::String, "name", required: true

    # **Required.**
    # Unique resource identifier from the vendor
    member provider_resource_id : ::String, "providerResourceId", required: true

    # **Required.**
    # Namespace (group or user path) that owns the project.
    member namespace : ::String, "namespace", required: true

    # Reference branch e.g. main.
    member reference : ::String, "reference"

    # Base URL of the self-managed GitLab instance hosting this project.
    # Absent for GitLab.com.
    member instance_url : ::String, "instanceUrl"

    # Access / Visibility Type of the integrated resource.
    member access_type : (AWS::Continuum::PentestRepositoryAccessType | ::String), "accessType", converter: AWS::Continuum::Converters::PentestRepositoryAccessType

    define_shape_methods
  end

  # A GitLab project to integrate as a resource.
  class PentestGitLabRepositoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the resource, such as the project name.
    member name : ::String, "name", required: true

    # **Required.**
    # Namespace (group or user path) that owns the project.
    member namespace : ::String, "namespace", required: true

    # **Deprecated since 2026-03-24.** Will be removed from frontend service
    # once console no longer uses it. (We may still use it internally for
    # storage and mediation service. Don't blindly deprecate it completely.)
    # The user has no knowledge on this id, this comes directly from the
    # Provider, e.g: GitHub
    #
    # Unique resource identifier from the vendor
    member provider_resource_id : ::String, "providerResourceId"

    define_shape_methods
  end

  # Capabilities for GitLab repositories.
  class PentestGitLabResourceCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Create merge requests with automated fixes.
    member remediate_code : ::Bool, "remediateCode"

    define_shape_methods
  end

  # Information about an integrated repository.
  class PentestIntegratedRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Integration identifier.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # External provider resource identifier, e.g., Github repository
    # identifier.
    member provider_resource_id : ::String, "providerResourceId", required: true

    # An optional override for the repository branch.
    member branch : ::String, "branch"

    define_shape_methods
  end

  # A resource from a third-party provider. Set exactly one member, for the
  # provider of the resource.
  module PentestIntegratedResource
    module Readers
      define_variant_readers(
        {as_github_repository, Variants::GithubRepository, AWS::Continuum::PentestGitHubRepositoryResource},
        {as_gitlab_repository, Variants::GitlabRepository, AWS::Continuum::PentestGitLabRepositoryResource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub repository resource information.
      class GithubRepository
        getter value : AWS::Continuum::PentestGitHubRepositoryResource

        def initialize(@value : AWS::Continuum::PentestGitHubRepositoryResource)
        end

        include Readers
        override_variant_reader(as_github_repository, AWS::Continuum::PentestGitHubRepositoryResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PentestGitHubRepositoryResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitLab repository resource information.
      class GitlabRepository
        getter value : AWS::Continuum::PentestGitLabRepositoryResource

        def initialize(@value : AWS::Continuum::PentestGitLabRepositoryResource)
        end

        include Readers
        override_variant_reader(as_gitlab_repository, AWS::Continuum::PentestGitLabRepositoryResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PentestGitLabRepositoryResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GithubRepository | Variants::GitlabRepository | Unknown

    define_variant_factories(
      {github_repository, GithubRepository, AWS::Continuum::PentestGitHubRepositoryResource},
      {gitlab_repository, GitlabRepository, AWS::Continuum::PentestGitLabRepositoryResource},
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
                 when "githubRepository" then Variants::GithubRepository.new(pull)
                 when "gitlabRepository" then Variants::GitlabRepository.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PentestIntegratedResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PentestIntegratedResource",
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
              in Variants::GithubRepository then "githubRepository"
              in Variants::GitlabRepository then "gitlabRepository"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::PentestIntegratedResource::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::PentestIntegratedResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::PentestIntegratedResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::PentestIntegratedResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::PentestIntegratedResource.to_json(__v, json) } }
        end
      end
    end
  end

  # A resource to integrate, with the capabilities to enable for it.
  class PentestIntegratedResourceInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration of the resource.
    member resource : AWS::Continuum::PentestIntegratedResource::Type, "resource", converter: AWS::Continuum::PentestIntegratedResource, required: true

    # Provider-specific capabilities for the resource.
    member capabilities : AWS::Continuum::PentestProviderResourceCapabilities::Type, "capabilities", converter: AWS::Continuum::PentestProviderResourceCapabilities

    define_shape_methods
  end

  # Provider-specific metadata about an integrated resource. Exactly one
  # member is set.
  module PentestIntegratedResourceMetadata
    module Readers
      define_variant_readers(
        {as_github_repository, Variants::GithubRepository, AWS::Continuum::PentestGitHubRepositoryMetadata},
        {as_gitlab_repository, Variants::GitlabRepository, AWS::Continuum::PentestGitLabRepositoryMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub repository metadata.
      class GithubRepository
        getter value : AWS::Continuum::PentestGitHubRepositoryMetadata

        def initialize(@value : AWS::Continuum::PentestGitHubRepositoryMetadata)
        end

        include Readers
        override_variant_reader(as_github_repository, AWS::Continuum::PentestGitHubRepositoryMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PentestGitHubRepositoryMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitLab repository metadata.
      class GitlabRepository
        getter value : AWS::Continuum::PentestGitLabRepositoryMetadata

        def initialize(@value : AWS::Continuum::PentestGitLabRepositoryMetadata)
        end

        include Readers
        override_variant_reader(as_gitlab_repository, AWS::Continuum::PentestGitLabRepositoryMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PentestGitLabRepositoryMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GithubRepository | Variants::GitlabRepository | Unknown

    define_variant_factories(
      {github_repository, GithubRepository, AWS::Continuum::PentestGitHubRepositoryMetadata},
      {gitlab_repository, GitlabRepository, AWS::Continuum::PentestGitLabRepositoryMetadata},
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
                 when "githubRepository" then Variants::GithubRepository.new(pull)
                 when "gitlabRepository" then Variants::GitlabRepository.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PentestIntegratedResourceMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PentestIntegratedResourceMetadata",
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
              in Variants::GithubRepository then "githubRepository"
              in Variants::GitlabRepository then "gitlabRepository"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::PentestIntegratedResourceMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::PentestIntegratedResourceMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::PentestIntegratedResourceMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::PentestIntegratedResourceMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::PentestIntegratedResourceMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about an integrated resource.
  class PentestIntegratedResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the integration that provides access to the
    # resource.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # The metadata for the integrated resource.
    member resource : AWS::Continuum::PentestIntegratedResourceMetadata::Type, "resource", converter: AWS::Continuum::PentestIntegratedResourceMetadata, required: true

    # The capabilities enabled for the integrated resource.
    member capabilities : AWS::Continuum::PentestProviderResourceCapabilities::Type, "capabilities", converter: AWS::Continuum::PentestProviderResourceCapabilities

    define_shape_methods
  end

  # Represents a pentest job.
  class PentestJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of web application endpoints to test.
    member endpoints : ::Array(AWS::Continuum::PentestEndpoint), "endpoints"

    # List of actors that interact with the system.
    member actors : ::Array(AWS::Continuum::PentestActor), "actors"

    # List of documents providing context for testing.
    member documents : ::Array(AWS::Continuum::PentestDocumentInfo), "documents"

    # List of source code repositories for static analysis.
    member source_code : ::Array(AWS::Continuum::PentestSourceCodeRepository), "sourceCode"

    # A list of execution context messages associated with the pentest job.
    member execution_context : ::Array(AWS::Continuum::PentestExecutionContext), "executionContext"

    # Trust anchors for validating target endpoint TLS certificates, for
    # endpoints served by a private/internal CA, an intermediate CA, or a
    # self-signed certificate.
    member trusted_ca_certificates : ::Array(AWS::Continuum::PentestTrustedCaCertificate), "trustedCaCertificates"

    # Client certificates for mTLS authentication to target hosts.
    member client_certificates : ::Array(AWS::Continuum::PentestClientCertificate), "clientCertificates"

    # List of execution steps for the pentest job.
    member steps : ::Array(AWS::Continuum::PentestStep), "steps"

    # Unique identifier of the pentest job.
    member pentest_job_id : ::String, "pentestJobId"

    # Identifier of the parent penetration test.
    member pentest_id : ::String, "pentestId"

    # Current status of the pentest job.
    member status : (AWS::Continuum::PentestJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestJobStatus

    # Timestamp when the pentest job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Title or name of the penetration test.
    member title : ::String, "title"

    # A list of risk types excluded from the pentest job.
    member exclude_risk_types : ::Array((AWS::Continuum::PentestRiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestRiskType)

    # Service role ARN for accessing customer resources.
    member service_role : ::String, "serviceRole"

    # CloudWatch log group and stream prefix where pentest job logs are
    # stored.
    member log_config : AWS::Continuum::PentestCloudWatchLog, "logConfig"

    # VPC configuration that the security testing environment accesses.
    member vpc_config : AWS::Continuum::PentestVpcConfig, "vpcConfig"

    # Configuration for network traffic filtering.
    member network_traffic_config : AWS::Continuum::PentestNetworkTrafficConfig, "networkTrafficConfig"

    # Overview or description of the pentest job.
    member overview : ::String, "overview"

    # Error information regarding the pentest job.
    member error_information : AWS::Continuum::PentestErrorInformation, "errorInformation"

    # List of integrated code repositories.
    member integrated_repositories : ::Array(AWS::Continuum::PentestIntegratedRepository), "integratedRepositories"

    # Strategy for code remediation on findings.
    member code_remediation_strategy : (AWS::Continuum::PentestCodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::Continuum::Converters::PentestCodeRemediationStrategy

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::Continuum::PentestCleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::Continuum::Converters::PentestCleanUpStrategy

    # Max billable hours for the pentest job.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    # List of managed skills to disable for this pentest job.
    member disable_managed_skills : ::Array((AWS::Continuum::PentestSkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestSkillType)

    # Type of pentest job execution (FULL or REVALIDATION). Defaults to
    # FULL.
    member job_type : (AWS::Continuum::PentestJobType | ::String), "jobType", converter: AWS::Continuum::Converters::PentestJobType

    # List of finding IDs to revalidate. Required when jobType is
    # REVALIDATION.
    member selected_finding_ids : ::Array(::String), "selectedFindingIds"

    # Identifier of the threat model run this pentest job triggered.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoints="
      @endpoints.inspect(io)
      io << ", actors="
      io << "[REDACTED]"
      io << ", documents="
      @documents.inspect(io)
      io << ", source_code="
      @source_code.inspect(io)
      io << ", execution_context="
      io << "[REDACTED]"
      io << ", trusted_ca_certificates="
      io << "[REDACTED]"
      io << ", client_certificates="
      @client_certificates.inspect(io)
      io << ", steps="
      @steps.inspect(io)
      io << ", pentest_job_id="
      @pentest_job_id.inspect(io)
      io << ", pentest_id="
      @pentest_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", network_traffic_config="
      io << "[REDACTED]"
      io << ", overview="
      io << "[REDACTED]"
      io << ", error_information="
      @error_information.inspect(io)
      io << ", integrated_repositories="
      @integrated_repositories.inspect(io)
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", job_type="
      @job_type.inspect(io)
      io << ", selected_finding_ids="
      @selected_finding_ids.inspect(io)
      io << ", pentest_threat_model_run_id="
      @pentest_threat_model_run_id.inspect(io)
      io << ">"
    end
  end

  # Status of a pentest job.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestJobStatus, PentestJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Summary information for a pentest job.
  class PentestJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the pentest job.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # **Required.**
    # Identifier of the parent penetration test.
    member pentest_id : ::String, "pentestId", required: true

    # Title or name of the penetration test.
    member title : ::String, "title"

    # Current status of the pentest job.
    member status : (AWS::Continuum::PentestJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestJobStatus

    # Timestamp when the pentest job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Type of pentest job execution.
    member job_type : (AWS::Continuum::PentestJobType | ::String), "jobType", converter: AWS::Continuum::Converters::PentestJobType

    define_shape_methods
  end

  # The type of a pentest job run.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestJobType, PentestJobType,
    {Full, "FULL", ""},
    {Revalidation, "REVALIDATION", ""},
  )

  # Location information for execution logs.
  class PentestLogLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of log storage.
    member log_type : (AWS::Continuum::PentestLogType | ::String), "logType", converter: AWS::Continuum::Converters::PentestLogType

    # CloudWatch log information if logs are stored in CloudWatch.
    member cloud_watch_log : AWS::Continuum::PentestCloudWatchLog, "cloudWatchLog"

    define_shape_methods
  end

  # The type of log storage.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestLogType, PentestLogType,
    {Cloudwatch, "CLOUDWATCH", ""},
  )

  # Configuration for network traffic filtering.
  class PentestNetworkTrafficConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of network traffic rules that control which URLs are allowed
    # or denied during testing.
    member rules : ::Array(AWS::Continuum::PentestNetworkTrafficRule), "rules"

    # The list of custom HTTP headers to include in network traffic during
    # testing.
    member custom_headers : ::Array(AWS::Continuum::PentestCustomHeader), "customHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rules="
      @rules.inspect(io)
      io << ", custom_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Network traffic filtering rules.
  class PentestNetworkTrafficRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Action to take when the rule matches.
    member effect : (AWS::Continuum::PentestNetworkTrafficRuleEffect | ::String), "effect", converter: AWS::Continuum::Converters::PentestNetworkTrafficRuleEffect

    # Pattern to match against.
    member pattern : ::String, "pattern"

    # Type of network traffic rule.
    member network_traffic_rule_type : (AWS::Continuum::PentestNetworkTrafficRuleType | ::String), "networkTrafficRuleType", converter: AWS::Continuum::Converters::PentestNetworkTrafficRuleType

    define_shape_methods
  end

  # Whether a network traffic rule allows or denies the traffic that it
  # matches.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestNetworkTrafficRuleEffect, PentestNetworkTrafficRuleEffect,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # The type of match that a network traffic rule uses.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestNetworkTrafficRuleType, PentestNetworkTrafficRuleType,
    {Url, "URL", ""},
  )

  # Provider-specific capabilities for integrated resources.
  module PentestProviderResourceCapabilities
    module Readers
      define_variant_readers(
        {as_github, Variants::Github, AWS::Continuum::PentestGitHubResourceCapabilities},
        {as_gitlab, Variants::Gitlab, AWS::Continuum::PentestGitLabResourceCapabilities},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The capabilities of a GitHub repository.
      class Github
        getter value : AWS::Continuum::PentestGitHubResourceCapabilities

        def initialize(@value : AWS::Continuum::PentestGitHubResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_github, AWS::Continuum::PentestGitHubResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PentestGitHubResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The capabilities of a GitLab project.
      class Gitlab
        getter value : AWS::Continuum::PentestGitLabResourceCapabilities

        def initialize(@value : AWS::Continuum::PentestGitLabResourceCapabilities)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::Continuum::PentestGitLabResourceCapabilities)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PentestGitLabResourceCapabilities.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Github | Variants::Gitlab | Unknown

    define_variant_factories(
      {github, Github, AWS::Continuum::PentestGitHubResourceCapabilities},
      {gitlab, Gitlab, AWS::Continuum::PentestGitLabResourceCapabilities},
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
                 when "github" then Variants::Github.new(pull)
                 when "gitlab" then Variants::Gitlab.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PentestProviderResourceCapabilities",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PentestProviderResourceCapabilities",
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
              in Variants::Github then "github"
              in Variants::Gitlab then "gitlab"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::PentestProviderResourceCapabilities::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::PentestProviderResourceCapabilities.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::PentestProviderResourceCapabilities.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::PentestProviderResourceCapabilities.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::PentestProviderResourceCapabilities.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines the visibility level of provider resources. PRIVATE indicates
  # restricted access (e.g., private GitHub repositories), while PUBLIC
  # indicates open access (e.g., public GitHub repositories).
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestRepositoryAccessType, PentestRepositoryAccessType,
    {Private, "PRIVATE", "Resource is private and has restricted access."},
    {Public, "PUBLIC", "Resource is public and openly accessible."},
  )

  # Type of resource.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestResourceType, PentestResourceType,
    {CodeRepository, "CODE_REPOSITORY", ""},
  )

  # The severity level of a risk.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestRiskLevel, PentestRiskLevel,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Critical, "CRITICAL", ""},
    {Informational, "INFORMATIONAL", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The type of a security risk.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestRiskType, PentestRiskType,
    {CrossSiteScripting, "CROSS_SITE_SCRIPTING", ""},
    {DefaultCredentials, "DEFAULT_CREDENTIALS", ""},
    {InsecureDirectObjectReference, "INSECURE_DIRECT_OBJECT_REFERENCE", ""},
    {PrivilegeEscalation, "PRIVILEGE_ESCALATION", ""},
    {ServerSideTemplateInjection, "SERVER_SIDE_TEMPLATE_INJECTION", ""},
    {CommandInjection, "COMMAND_INJECTION", ""},
    {CodeInjection, "CODE_INJECTION", ""},
    {SqlInjection, "SQL_INJECTION", ""},
    {ArbitraryFileUpload, "ARBITRARY_FILE_UPLOAD", ""},
    {InsecureDeserialization, "INSECURE_DESERIALIZATION", ""},
    {LocalFileInclusion, "LOCAL_FILE_INCLUSION", ""},
    {InformationDisclosure, "INFORMATION_DISCLOSURE", ""},
    {PathTraversal, "PATH_TRAVERSAL", ""},
    {ServerSideRequestForgery, "SERVER_SIDE_REQUEST_FORGERY", ""},
    {JsonWebTokenVulnerabilities, "JSON_WEB_TOKEN_VULNERABILITIES", ""},
    {XmlExternalEntity, "XML_EXTERNAL_ENTITY", ""},
    {FileDeletion, "FILE_DELETION", ""},
    {Other, "OTHER", ""},
    {GraphqlVulnerabilities, "GRAPHQL_VULNERABILITIES", ""},
    {BusinessLogicVulnerabilities, "BUSINESS_LOGIC_VULNERABILITIES", ""},
    {CryptographicVulnerabilities, "CRYPTOGRAPHIC_VULNERABILITIES", ""},
    {DenialOfService, "DENIAL_OF_SERVICE", ""},
    {FileAccess, "FILE_ACCESS", ""},
    {FileCreation, "FILE_CREATION", ""},
    {DatabaseModification, "DATABASE_MODIFICATION", ""},
    {DatabaseAccess, "DATABASE_ACCESS", ""},
    {OutboundServiceRequest, "OUTBOUND_SERVICE_REQUEST", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Skill types that can be disabled per pentest.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestSkillType, PentestSkillType,
    {FindingPersonalization, "FINDING_PERSONALIZATION", "Finding personalization skill that learns from customer edits."},
    {LoginOptimization, "LOGIN_OPTIMIZATION", "Login optimization skill that learns authentication patterns."},
  )

  # Information about a source code repository for static analysis.
  class PentestSourceCodeRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # S3 storage location of the repository.
    member s3_location : ::String, "s3Location"

    define_shape_methods
  end

  # Represents a single step in pentest job execution.
  class PentestStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the execution step.
    member name : (AWS::Continuum::PentestStepName | ::String), "name", converter: AWS::Continuum::Converters::PentestStepName

    # Current status of the step.
    member status : (AWS::Continuum::PentestStepStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestStepStatus

    # Timestamp when the step was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the step was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Pentest job step names.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestStepName, PentestStepName,
    {Preflight, "PREFLIGHT", ""},
    {StaticAnalysis, "STATIC_ANALYSIS", ""},
    {Pentest, "PENTEST", ""},
    {Finalizing, "FINALIZING", ""},
  )

  # Pentest job step status.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestStepStatus, PentestStepStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Summary information for a penetration test.
  class PentestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the pentest.
    member pentest_id : ::String, "pentestId", required: true

    # **Required.**
    # ID of the Continuum Environment the pentest is in.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Title or name of the penetration test.
    member title : ::String, "title", required: true

    # Timestamp when the pentest was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Represents a specific security testing task within a penetration test.
  class PentestTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the task.
    member task_id : ::String, "taskId", required: true

    # List of categories associated with this task.
    member categories : ::Array(AWS::Continuum::PentestCategory), "categories"

    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId"

    # Identifier of the parent penetration test.
    member pentest_id : ::String, "pentestId"

    # Identifier of the pentest job that ran this task.
    member pentest_job_id : ::String, "pentestJobId"

    # Title or name of the task.
    member title : ::String, "title"

    # Detailed description of the task's purpose and scope.
    member description : ::String, "description"

    # Type of security risk this task is designed to test.
    member risk_type : (AWS::Continuum::PentestRiskType | ::String), "riskType", converter: AWS::Continuum::Converters::PentestRiskType

    # Timestamp when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the task was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Current status of the task execution.
    member execution_status : (AWS::Continuum::PentestTaskExecutionStatus | ::String), "executionStatus", converter: AWS::Continuum::Converters::PentestTaskExecutionStatus

    # Location of execution logs for auditing and review.
    member logs_location : AWS::Continuum::PentestLogLocation, "logsLocation"

    # Active work hours for the task.
    member task_hours : ::Float64, "taskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_id="
      @task_id.inspect(io)
      io << ", categories="
      @categories.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", pentest_id="
      @pentest_id.inspect(io)
      io << ", pentest_job_id="
      @pentest_job_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", risk_type="
      @risk_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", execution_status="
      @execution_status.inspect(io)
      io << ", logs_location="
      @logs_location.inspect(io)
      io << ", task_hours="
      @task_hours.inspect(io)
      io << ">"
    end
  end

  # The execution status of a pentest task.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestTaskExecutionStatus, PentestTaskExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Aborted, "ABORTED", ""},
    {Completed, "COMPLETED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information for a security testing task.
  class PentestTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the task.
    member task_id : ::String, "taskId", required: true

    # Identifier of the parent penetration test.
    member pentest_id : ::String, "pentestId"

    # Identifier of the pentest job that ran this task.
    member pentest_job_id : ::String, "pentestJobId"

    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId"

    # Title or name of the task.
    member title : ::String, "title"

    # Type of security risk this task is designed to test.
    member risk_type : (AWS::Continuum::PentestRiskType | ::String), "riskType", converter: AWS::Continuum::Converters::PentestRiskType

    # Current status of the task execution.
    member execution_status : (AWS::Continuum::PentestTaskExecutionStatus | ::String), "executionStatus", converter: AWS::Continuum::Converters::PentestTaskExecutionStatus

    # Timestamp when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the task was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Active work hours for the task.
    member task_hours : ::Float64, "taskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A threat identified by a pentest threat model run.
  class PentestThreat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the threat.
    member threat_id : ::String, "threatId"

    # The unique identifier of the pentest threat model run that produced
    # the threat.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId"

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity of the threat.
    member severity : (AWS::Continuum::PentestThreatSeverity | ::String), "severity", converter: AWS::Continuum::Converters::PentestThreatSeverity

    # The status of the threat.
    member status : (AWS::Continuum::PentestThreatStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestThreatStatus

    # The actor or origin of the threat.
    member threat_source : ::String, "threatSource"

    # The conditions required for the threat to be exploitable.
    member prerequisites : ::String, "prerequisites"

    # What the threat source can do.
    member threat_action : ::String, "threatAction"

    # The direct consequence of the threat action.
    member threat_impact : ::String, "threatImpact"

    # The specific assets affected by the threat.
    member impacted_assets : ::Array(::String), "impactedAssets"

    # The data flow diagram element this threat is anchored to.
    member anchor : AWS::Continuum::PentestThreatAnchorShape, "anchor"

    # The source code files supporting the threat.
    member evidence : ::Array(AWS::Continuum::PentestThreatEvidenceShape), "evidence"

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::Continuum::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::StrideCategory)

    # The recommended mitigation guidance for this threat.
    member recommendation : ::String, "recommendation"

    # Whether a customer or the service created the threat.
    member created_by : (AWS::Continuum::PentestThreatActor | ::String), "createdBy", converter: AWS::Continuum::Converters::PentestThreatActor

    # The date and time the threat was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_id="
      @threat_id.inspect(io)
      io << ", pentest_threat_model_run_id="
      @pentest_threat_model_run_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", statement="
      io << "[REDACTED]"
      io << ", severity="
      @severity.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", threat_source="
      io << "[REDACTED]"
      io << ", prerequisites="
      io << "[REDACTED]"
      io << ", threat_action="
      io << "[REDACTED]"
      io << ", threat_impact="
      io << "[REDACTED]"
      io << ", impacted_assets="
      io << "[REDACTED]"
      io << ", anchor="
      @anchor.inspect(io)
      io << ", evidence="
      io << "[REDACTED]"
      io << ", stride="
      @stride.inspect(io)
      io << ", recommendation="
      io << "[REDACTED]"
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Indicates whether a threat was created or updated by a customer or an
  # agent.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestThreatActor, PentestThreatActor,
    {Customer, "CUSTOMER", ""},
    {Agent, "AGENT", ""},
  )

  # The data flow diagram element that a threat is anchored to.
  class PentestThreatAnchorShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The kind of data flow diagram element.
    member kind : ::String, "kind"

    # The identifier of the data flow diagram element.
    member id : ::String, "id"

    define_shape_methods
  end

  # A source code file that supports a threat.
  class PentestThreatEvidenceShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The package identifier containing the evidence file.
    member package_id : ::String, "packageId"

    # A short statement citing the files that support the threat.
    member path : ::String, "path"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_id="
      @package_id.inspect(io)
      io << ", path="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A pentest threat model run, which identifies the threats to the
  # application under test.
  class PentestThreatModelRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the pentest threat model run.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId"

    # The unique identifier of the pentest that the threat model run belongs
    # to.
    member pentest_id : ::String, "pentestId"

    # ID of the Continuum Environment the threat model run is in.
    member environment_id : ::String, "environmentId"

    # The title of the pentest threat model run.
    member title : ::String, "title"

    # The status of the pentest threat model run.
    member status : (AWS::Continuum::PentestJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestJobStatus

    # The date and time the pentest threat model run was created, in UTC
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest threat model run was last updated, in
    # UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest threat model run execution started, in
    # UTC format.
    member execution_start_time : ::Time, "executionStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest threat model run execution ended, in UTC
    # format.
    member execution_end_time : ::Time, "executionEndTime", converter: AWS::JSON::DateTimeStringConverter

    # List of source code repositories for threat modeling.
    member source_code : ::Array(AWS::Continuum::PentestSourceCodeRepository), "sourceCode"

    # List of integrated code repositories for threat modeling.
    member integrated_repositories : ::Array(AWS::Continuum::PentestIntegratedRepository), "integratedRepositories"

    # List of documents used for threat modeling.
    member documents : ::Array(AWS::Continuum::PentestDocumentInfo), "documents"

    # Details of why the pentest threat model run ended without completing.
    member error_information : AWS::Continuum::PentestErrorInformation, "errorInformation"

    # System overview generated during threat modeling.
    member system_overview : ::String, "systemOverview"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_threat_model_run_id="
      @pentest_threat_model_run_id.inspect(io)
      io << ", pentest_id="
      @pentest_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", execution_start_time="
      @execution_start_time.inspect(io)
      io << ", execution_end_time="
      @execution_end_time.inspect(io)
      io << ", source_code="
      @source_code.inspect(io)
      io << ", integrated_repositories="
      @integrated_repositories.inspect(io)
      io << ", documents="
      @documents.inspect(io)
      io << ", error_information="
      @error_information.inspect(io)
      io << ", system_overview="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary information about a pentest threat model run.
  class PentestThreatModelRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pentest threat model run.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId", required: true

    # **Required.**
    # The unique identifier of the pentest that the threat model run belongs
    # to.
    member pentest_id : ::String, "pentestId", required: true

    # ID of the Continuum Environment the threat model run is in.
    member environment_id : ::String, "environmentId"

    # The title of the pentest threat model run.
    member title : ::String, "title"

    # The status of the pentest threat model run.
    member status : (AWS::Continuum::PentestJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestJobStatus

    # The date and time the pentest threat model run was created, in UTC
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the pentest threat model run was last updated, in
    # UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # When the service runs threat modeling for a pentest.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestThreatModelingStrategy, PentestThreatModelingStrategy,
    {Disabled, "DISABLED", ""},
    {Once, "ONCE", ""},
    {EveryRun, "EVERY_RUN", ""},
  )

  # Severity level for a threat.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestThreatSeverity, PentestThreatSeverity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Info, "INFO", ""},
  )

  # Status of a threat.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PentestThreatStatus, PentestThreatStatus,
    {Open, "OPEN", ""},
    {Resolved, "RESOLVED", ""},
    {Dismissed, "DISMISSED", ""},
  )

  # Summary information about a threat.
  class PentestThreatSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the threat.
    member threat_id : ::String, "threatId"

    # The unique identifier of the pentest threat model run that produced
    # the threat.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId"

    # A short title summarizing the threat.
    member title : ::String, "title"

    # The natural-language threat statement.
    member statement : ::String, "statement"

    # The severity of the threat.
    member severity : (AWS::Continuum::PentestThreatSeverity | ::String), "severity", converter: AWS::Continuum::Converters::PentestThreatSeverity

    # The status of the threat.
    member status : (AWS::Continuum::PentestThreatStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestThreatStatus

    # The STRIDE categories applicable to this threat.
    member stride : ::Array((AWS::Continuum::StrideCategory | ::String)), "stride", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::StrideCategory)

    # Whether a customer or the service created the threat.
    member created_by : (AWS::Continuum::PentestThreatActor | ::String), "createdBy", converter: AWS::Continuum::Converters::PentestThreatActor

    # The date and time the threat was created, in UTC format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the threat was last updated, in UTC format.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " threat_id="
      @threat_id.inspect(io)
      io << ", pentest_threat_model_run_id="
      @pentest_threat_model_run_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", statement="
      io << "[REDACTED]"
      io << ", severity="
      @severity.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", stride="
      @stride.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Trust anchor used when validating a target endpoint's TLS certificate.
  class PentestTrustedCaCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Where to read the certificate from.
    member source : AWS::Continuum::PentestCaCertificateSource::Type, "source", converter: AWS::Continuum::PentestCaCertificateSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Verification script metadata for reproducing a finding.
  class PentestVerificationScript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of script: python or bash.
    member script_type : ::String, "scriptType"

    # Script URL.
    member script_url : ::String, "scriptUrl"

    # Instructions for running the script.
    member instructions : ::String, "instructions"

    # Environment variables required to run the script (redacted values).
    member env_vars : ::Array(AWS::Continuum::PentestVerificationScriptEnvVar), "envVars"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " script_type="
      @script_type.inspect(io)
      io << ", script_url="
      io << "[REDACTED]"
      io << ", instructions="
      io << "[REDACTED]"
      io << ", env_vars="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Environment variable for a verification script.
  class PentestVerificationScriptEnvVar
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Environment variable name.
    member name : ::String, "name"

    # Environment variable value.
    member value : ::String, "value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Customer VPC configuration that the security testing environment
  # accesses.
  class PentestVpc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the customer VPC.
    member vpc_arn : ::String, "vpcArn", required: true

    # **Required.**
    # List of security group ARNs in the customer VPC.
    member security_group_arns : ::Array(::String), "securityGroupArns", required: true

    # **Required.**
    # List of subnet ARNs in the customer VPC.
    member subnet_arns : ::Array(::String), "subnetArns", required: true

    define_shape_methods
  end

  # Customer VPC configuration that the security testing environment
  # accesses.
  class PentestVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # ARN of the customer VPC.
    member vpc_arn : ::String, "vpcArn"

    # List of security group ARNs in the customer VPC.
    member security_group_arns : ::Array(::String), "securityGroupArns"

    # List of subnet ARNs in the customer VPC.
    member subnet_arns : ::Array(::String), "subnetArns"

    define_shape_methods
  end

  # Validation's result for one finding within a multi-finding bundle.
  class PerFindingResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the finding.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The exploitable.
    member exploitable : (AWS::Continuum::ExploitabilityVerdict | ::String), "exploitable", converter: AWS::Continuum::Converters::ExploitabilityVerdict, required: true

    # The confidence.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    # The flow Verdicts.
    member flow_verdicts : ::Array(AWS::Continuum::FlowVerdict), "flowVerdicts"

    # The reasoning Chain.
    member reasoning_chain : ::Array(AWS::Continuum::ReasoningStep), "reasoningChain"

    # A concrete exploit payload and the effect validation observed from it.
    member exploit_artifact : AWS::Continuum::ValidationExploitArtifact, "exploitArtifact"

    define_shape_methods
  end

  # The enforcement mode of a rule in a customer-managed policy.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::PolicyEnforcementMode, PolicyEnforcementMode,
    {Audit, "AUDIT", "Record the match and allow the package."},
    {Enforce, "ENFORCE", "Deny the package."},
  )

  # Evidence that a policy exception applied to the decision.
  class PolicyExceptionEvidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the policy exception.
    member exception_arn : ::String, "exceptionArn", required: true

    # **Required.**
    # The ARN of the policy that the exception applies to.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The IDs of the rules that the exception suppressed.
    member rule_ids : ::Array(::String), "ruleIds", required: true

    define_shape_methods
  end

  # Metadata returned by ListSupplyChainPolicyExceptions. Use
  # GetSupplyChainPolicyException to retrieve package scope and
  # justification.
  class PolicyExceptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy exception.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy exception.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The display name of the policy exception.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the policy that the exception applies to.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The IDs of the rules that the exception suppresses.
    member rule_ids : ::Array(::String), "ruleIds", required: true

    # **Required.**
    # Computed from expiresAt at read time.
    member status : (AWS::Continuum::ExceptionStatus | ::String), "status", converter: AWS::Continuum::Converters::ExceptionStatus, required: true

    # **Required.**
    # The time the policy exception expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy exception was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy exception was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # One customer-owned or service-managed policy returned by the list
  # operation.
  module PolicyListEntry
    module Readers
      define_variant_readers(
        {as_policy, Variants::Policy, AWS::Continuum::PolicySummary},
        {as_managed_policy, Variants::ManagedPolicy, AWS::Continuum::ManagedPolicySummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A customer-managed policy.
      class Policy
        getter value : AWS::Continuum::PolicySummary

        def initialize(@value : AWS::Continuum::PolicySummary)
        end

        include Readers
        override_variant_reader(as_policy, AWS::Continuum::PolicySummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::PolicySummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A service-managed policy.
      class ManagedPolicy
        getter value : AWS::Continuum::ManagedPolicySummary

        def initialize(@value : AWS::Continuum::ManagedPolicySummary)
        end

        include Readers
        override_variant_reader(as_managed_policy, AWS::Continuum::ManagedPolicySummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::ManagedPolicySummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Policy | Variants::ManagedPolicy | Unknown

    define_variant_factories(
      {policy, Policy, AWS::Continuum::PolicySummary},
      {managed_policy, ManagedPolicy, AWS::Continuum::ManagedPolicySummary},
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
                 when "policy"        then Variants::Policy.new(pull)
                 when "managedPolicy" then Variants::ManagedPolicy.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PolicyListEntry",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PolicyListEntry",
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
              in Variants::Policy        then "policy"
              in Variants::ManagedPolicy then "managedPolicy"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::PolicyListEntry::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::PolicyListEntry.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::PolicyListEntry.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::PolicyListEntry.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::PolicyListEntry.to_json(__v, json) } }
        end
      end
    end
  end

  # Evidence that a rule in one of your policies matched the package.
  class PolicyRuleMatchEvidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The ID of the rule that matched.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The enforcement mode of the rule.
    member enforcement_mode : (AWS::Continuum::EnforcementMode | ::String), "enforcementMode", converter: AWS::Continuum::Converters::EnforcementMode, required: true

    define_shape_methods
  end

  # Metadata returned by ListSupplyChainPolicies. Use GetSupplyChainPolicy
  # to retrieve rules and description.
  class PolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy.
    member id : ::String, "id", required: true

    # **Required.**
    # Identifies this entry as a customer-managed policy.
    member policy_type : (AWS::Continuum::SupplyChainPolicyType | ::String), "policyType", converter: AWS::Continuum::Converters::SupplyChainPolicyType, required: true

    # **Required.**
    # The ARN of the policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The display name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The time the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # One producer's conclusion about one subject on one scoring dimension.
  class PrevalidationSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subject Ref.
    member subject_ref : ::String, "subjectRef"

    # The dimension.
    member dimension : (AWS::Continuum::SignalDimension | ::String), "dimension", converter: AWS::Continuum::Converters::SignalDimension

    # The signal Strength.
    member signal_strength : (AWS::Continuum::SignalStrength | ::String), "signalStrength", converter: AWS::Continuum::Converters::SignalStrength

    # The conclusion.
    member conclusion : ::String, "conclusion"

    # The identifier of the producer.
    member producer_id : ::String, "producerId"

    # The producer Version.
    member producer_version : ::String, "producerVersion"

    # The confidence.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    # A producer's structured rationale for a signal's confidence.
    member confidence_reasoning : AWS::Continuum::SignalConfidenceReasoning, "confidenceReasoning"

    # Deterministic values the producer computed from its assessment, as
    # distinct from the assessment itself.
    member computed : AWS::Continuum::SignalComputation, "computed"

    # The four preconditions a likelihood signal assessed.
    member preconditions : AWS::Continuum::SignalPreconditions, "preconditions"

    # The three impact dimensions an impact signal assessed. The computed
    # impact band is derived from attackerGains and blastRadius, then
    # shifted by targetValue.
    member impact_dimensions : AWS::Continuum::SignalImpactDimensions, "impactDimensions"

    # What validation established about exploitability, as summarized onto
    # the scoring signal derived from it.
    member exploitability : AWS::Continuum::SignalExploitability, "exploitability"

    define_shape_methods
  end

  # Projected content for an EVIDENCE artifact carrying prioritization's
  # prevalidation signals.
  class PrevalidationSignalsBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The produced By.
    member produced_by : ::String, "producedBy"

    # The signals.
    member signals : ::Array(AWS::Continuum::PrevalidationSignal), "signals"

    define_shape_methods
  end

  # Provider-specific configuration for a Continuum integration. Exactly one
  # member is set.
  module ProviderConfiguration
    module Readers
      define_variant_readers(
        {as_github, Variants::Github, AWS::Continuum::GitHubConfiguration},
        {as_gitlab, Variants::Gitlab, AWS::Continuum::GitLabConfiguration},
        {as_s3, Variants::S3, AWS::Continuum::S3Configuration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a GitHub.com integration. Authorize it with either
      # an OAuth authorization code or an organization owner's access token.
      class Github
        getter value : AWS::Continuum::GitHubConfiguration

        def initialize(@value : AWS::Continuum::GitHubConfiguration)
        end

        include Readers
        override_variant_reader(as_github, AWS::Continuum::GitHubConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::GitHubConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for a GitLab integration using a pasted access token.
      class Gitlab
        getter value : AWS::Continuum::GitLabConfiguration

        def initialize(@value : AWS::Continuum::GitLabConfiguration)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::Continuum::GitLabConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::GitLabConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for a customer-managed S3 integration.
      class S3
        getter value : AWS::Continuum::S3Configuration

        def initialize(@value : AWS::Continuum::S3Configuration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Continuum::S3Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::S3Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Github | Variants::Gitlab | Variants::S3 | Unknown

    define_variant_factories(
      {github, Github, AWS::Continuum::GitHubConfiguration},
      {gitlab, Gitlab, AWS::Continuum::GitLabConfiguration},
      {s3, S3, AWS::Continuum::S3Configuration},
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
                 when "github" then Variants::Github.new(pull)
                 when "gitlab" then Variants::Gitlab.new(pull)
                 when "s3"     then Variants::S3.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderConfiguration",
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
              in Variants::Github then "github"
              in Variants::Gitlab then "gitlab"
              in Variants::S3     then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::ProviderConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::ProviderConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::ProviderConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::ProviderConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::ProviderConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Provider-specific details for an integration. Only one member will be
  # present.
  module ProviderDetails
    module Readers
      define_variant_readers(
        {as_github, Variants::Github, AWS::Continuum::GitHubDetails},
        {as_gitlab, Variants::Gitlab, AWS::Continuum::GitLabDetails},
        {as_s3, Variants::S3, AWS::Continuum::S3Details},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details for a GitHub.com integration.
      class Github
        getter value : AWS::Continuum::GitHubDetails

        def initialize(@value : AWS::Continuum::GitHubDetails)
        end

        include Readers
        override_variant_reader(as_github, AWS::Continuum::GitHubDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::GitHubDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details for a GitLab integration.
      class Gitlab
        getter value : AWS::Continuum::GitLabDetails

        def initialize(@value : AWS::Continuum::GitLabDetails)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::Continuum::GitLabDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::GitLabDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Public details for a customer-managed S3 integration. The sensitive
      # external ID is intentionally omitted.
      class S3
        getter value : AWS::Continuum::S3Details

        def initialize(@value : AWS::Continuum::S3Details)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Continuum::S3Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::S3Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Github | Variants::Gitlab | Variants::S3 | Unknown

    define_variant_factories(
      {github, Github, AWS::Continuum::GitHubDetails},
      {gitlab, Gitlab, AWS::Continuum::GitLabDetails},
      {s3, S3, AWS::Continuum::S3Details},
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
                 when "github" then Variants::Github.new(pull)
                 when "gitlab" then Variants::Gitlab.new(pull)
                 when "s3"     then Variants::S3.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderDetails",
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
              in Variants::Github then "github"
              in Variants::Gitlab then "gitlab"
              in Variants::S3     then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::ProviderDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::ProviderDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::ProviderDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::ProviderDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::ProviderDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the resource and its new policy.
  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn", required: true

    # The resource policy document to attach.
    #
    # The following example policy allows the specified AWS account (the
    # environment account) to call
    # `continuum:GetCollectorDataAccessAuthorization` on the collector
    # identified by the resource ARN. This authorizes cross-account
    # collector data access.
    member policy : ::String, "policy"

    # The identifier of the expected Revision.
    member expected_revision_id : ::String, "expectedRevisionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", policy="
      io << "[REDACTED]"
      io << ", expected_revision_id="
      @expected_revision_id.inspect(io)
      io << ">"
    end
  end

  # Contains the stored resource policy.
  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The policy.
    member policy : ::String, "policy", required: true

    # **Required.**
    # The identifier of the revision.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", policy="
      io << "[REDACTED]"
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ">"
    end
  end

  # One step in the validation agent's reasoning chain.
  class ReasoningStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The step.
    member step : ::Int32, "step", required: true

    # **Required.**
    # The claim.
    member claim : ::String, "claim", required: true

    # **Required.**
    # The source.
    member source : ::String, "source", required: true

    # The confidence.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Projected content for a REMEDIATION_PROPOSAL artifact: the patch the
  # remediation agent produced, with the descriptors needed to apply and
  # verify it.
  class RemediationProposalBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The patch.
    member patch : ::String, "patch", required: true

    # The format.
    member format : (AWS::Continuum::PatchFormat | ::String), "format", converter: AWS::Continuum::Converters::PatchFormat

    # The filename.
    member filename : ::String, "filename"

    # The patch Sha256.
    member patch_sha256 : ::String, "patchSha256"

    define_shape_methods
  end

  # The remove Kubernetes Cluster Role.
  class RemoveKubernetesClusterRole
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource you requested doesn't exist. Check the identifier and try
  # again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A single deny rule. The rule matches a package when all of its
  # conditions are true. When several rules match, the strongest enforcement
  # mode wins.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule, unique within the policy. Policy
    # exceptions and decision evidence refer to rules by this ID.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # What happens when the rule matches. ENFORCE denies the package. AUDIT
    # records the match and allows the package.
    member enforcement_mode : (AWS::Continuum::PolicyEnforcementMode | ::String), "enforcementMode", converter: AWS::Continuum::Converters::PolicyEnforcementMode, required: true

    # **Required.**
    # The conditions that must all be true for the rule to match.
    member deny_when : AWS::Continuum::DenyWhen, "denyWhen", required: true

    define_shape_methods
  end

  # Configuration for a customer-managed S3 integration.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the role.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The identifier of the external.
    member external_id : ::String, "externalId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bucket="
      @bucket.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", external_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Public details for a customer-managed S3 integration. The sensitive
  # external ID is intentionally omitted.
  class S3Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the role.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # The s3 Target.
  class S3Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The key.
    member key : ::String, "key", required: true

    # The version.
    member version : ::String, "version"

    define_shape_methods
  end

  # The phase a failed scan was in when it failed.
  #
  # Present only on a FAILED scan, and absent on one that failed before this
  # field existed. Shares its vocabulary with the non-terminal ScanStatus
  # values so a failure reads directly against the phase sequence, with no
  # mapping.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ScanFailureStage, ScanFailureStage,
    {Submitted, "SUBMITTED", "The scan's build was never accepted for execution."},
    {WaitingForBuild, "WAITING_FOR_BUILD", "Failed while the build was waiting for capacity."},
    {Building, "BUILDING", "The build itself failed, so no trustworthy source exists to analyze."},
    {WaitingForScan, "WAITING_FOR_SCAN", "The build succeeded, but the scan's execution inputs could not be prepared\nfrom it."},
    {Scanning, "SCANNING", "Analysis of the built source failed."},
  )

  # Identifies why a scan run was created.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ScanOrigin, ScanOrigin,
    {Manual, "MANUAL", "A customer explicitly requested the scan."},
    {Scheduled, "SCHEDULED", "Continuum created the scan from a schedule or during environment\nbootstrap."},
  )

  # The phase of a scan.
  #
  # A scan always builds the selected source first and then analyzes the
  # verified result, so the phases below span both halves of the work.
  #
  # These values are labels, not an ordered sequence for clients to compare.
  # A scan does not necessarily observe every phase — phases are
  # short-lived and a poll can miss one entirely.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ScanStatus, ScanStatus,
    {Submitted, "SUBMITTED", "Continuum accepted the scan request. Its build has not started yet."},
    {WaitingForBuild, "WAITING_FOR_BUILD", "The scan's build is waiting for capacity to run."},
    {Building, "BUILDING", "The scan's build is running."},
    {WaitingForScan, "WAITING_FOR_SCAN", "The build finished and the scan is waiting for capacity to analyze it."},
    {Scanning, "SCANNING", "Continuum is analyzing the built source."},
    {Succeeded, "SUCCEEDED", "The scan completed successfully."},
    {Failed, "FAILED", "The scan completed unsuccessfully. `failureStage` reports the phase it\nfailed in."},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    # Code identifying the quota that would be exceeded.
    member quota_code : ::String, "quotaCode"

    # Code identifying the service that owns the quota.
    member service_code : ::String, "serviceCode"

    define_shape_methods
  end

  # The request would exceed a service quota. Request a quota increase or
  # reduce your usage, then try again.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The package attribute that a condition tests. MALICIOUS is used only by
  # service-managed policies and is rejected in customer-managed policies.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::Signal, Signal,
    {PackageIdentity, "PACKAGE_IDENTITY", "The ecosystem, name, and version of the package."},
    {InspectorSeverity, "INSPECTOR_SEVERITY", "The Amazon Inspector severity of the package's known vulnerabilities."},
    {Kev, "KEV", "Whether the package has a vulnerability in the CISA Known Exploited\nVulnerabilities catalog."},
    {Malicious, "MALICIOUS", "Whether Amazon Inspector identifies the package as malicious. Reserved for\nservice-managed policies."},
  )

  # The level of access exploitation requires.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalAccessLevel, SignalAccessLevel,
    {None, "NONE", "No authentication: an unauthenticated entry point."},
    {AnyAuthenticated, "ANY_AUTHENTICATED", "Any ordinary organisational credential."},
    {Privileged, "PRIVILEGED", "A privileged credential."},
  )

  # The assessed access-level precondition with the basis behind it.
  class SignalAccessPrecondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value.
    member value : (AWS::Continuum::SignalAccessLevel | ::String), "value", converter: AWS::Continuum::Converters::SignalAccessLevel

    # The basis.
    member basis : (AWS::Continuum::SignalBasis | ::String), "basis", converter: AWS::Continuum::Converters::SignalBasis

    # The reason.
    member reason : ::String, "reason"

    # The missing Info.
    member missing_info : ::String, "missingInfo"

    define_shape_methods
  end

  # What an attacker gains from exploitation, strongest capability first.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalAttackerGains, SignalAttackerGains,
    {Execute, "EXECUTE", "Arbitrary code execution."},
    {ModifyPrivileged, "MODIFY_PRIVILEGED", "Modification of data that governs privilege."},
    {ModifyData, "MODIFY_DATA", "Modification of business data."},
    {ModifyCosmetic, "MODIFY_COSMETIC", "Modification with no security consequence."},
    {Read, "READ", "Read access only."},
    {Neither, "NEITHER", "Neither read nor modification."},
  )

  # The assessed attacker-gains dimension with the basis behind it.
  class SignalAttackerGainsDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value.
    member value : (AWS::Continuum::SignalAttackerGains | ::String), "value", converter: AWS::Continuum::Converters::SignalAttackerGains

    # The basis.
    member basis : (AWS::Continuum::SignalBasis | ::String), "basis", converter: AWS::Continuum::Converters::SignalBasis

    # The reason.
    member reason : ::String, "reason"

    # The missing Info.
    member missing_info : ::String, "missingInfo"

    define_shape_methods
  end

  # A likelihood or impact band on prioritization's shared four-value scale.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalBand, SignalBand,
    {VeryLow, "VERY_LOW", ""},
    {Low, "LOW", ""},
    {Moderate, "MODERATE", ""},
    {High, "HIGH", ""},
  )

  # Where an assessed value came from, strongest evidence first. A customer
  # weighing an assessment reads this to tell a fact read out of their own
  # code from the producer's inference.
  #
  # The first three values name a source that states the value directly. The
  # last two do not: INFERRED means the producer reasoned its way to the
  # value, and NO_EVIDENCE_DEFAULT means it had nothing to reason from and
  # used a default.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalBasis, SignalBasis,
    {Code, "CODE", "Read directly from the customer's source code."},
    {Graph, "GRAPH", "Stated by a claim or node attribute in the environment's context graph."},
    {Finding, "FINDING", "Stated explicitly by the originating finding."},
    {Inferred, "INFERRED", "Reasoned from indirect evidence, such as context clues, several sources\nread together, or known behavior of the framework involved. No single\nsource states the value, but the producer had grounds for it."},
    {NoEvidenceDefault, "NO_EVIDENCE_DEFAULT", "No evidence either way, so the producer used a default value. The weakest\nbasis: read the value as a default, not as something established about the\ncustomer's system, and check it first."},
  )

  # How far the consequences of exploitation reach, widest first.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalBlastRadius, SignalBlastRadius,
    {CrossTenant, "CROSS_TENANT", "Beyond this tenant."},
    {OtherUsersInTenant, "OTHER_USERS_IN_TENANT", "Other users within this tenant."},
    {OwnScope, "OWN_SCOPE", "Only the attacker's own scope."},
  )

  # The assessed blast-radius dimension with the basis behind it.
  class SignalBlastRadiusDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value.
    member value : (AWS::Continuum::SignalBlastRadius | ::String), "value", converter: AWS::Continuum::Converters::SignalBlastRadius

    # The basis.
    member basis : (AWS::Continuum::SignalBasis | ::String), "basis", converter: AWS::Continuum::Converters::SignalBasis

    # The reason.
    member reason : ::String, "reason"

    # The missing Info.
    member missing_info : ::String, "missingInfo"

    define_shape_methods
  end

  # Deterministic values the producer computed from its assessment, as
  # distinct from the assessment itself.
  class SignalComputation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The likelihood Band.
    member likelihood_band : (AWS::Continuum::SignalBand | ::String), "likelihoodBand", converter: AWS::Continuum::Converters::SignalBand

    # The impact Band.
    member impact_band : (AWS::Continuum::SignalBand | ::String), "impactBand", converter: AWS::Continuum::Converters::SignalBand

    # The barriers.
    member barriers : ::Int32, "barriers"

    define_shape_methods
  end

  # A producer's structured rationale for a signal's confidence.
  class SignalConfidenceReasoning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary.
    member summary : ::String, "summary", required: true

    # The factors.
    member factors : ::Array(::String), "factors"

    define_shape_methods
  end

  # The scoring axis a signal speaks to.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalDimension, SignalDimension,
    {Exploitability, "EXPLOITABILITY", ""},
    {BlastRadius, "BLAST_RADIUS", ""},
    {NetworkExposure, "NETWORK_EXPOSURE", ""},
    {Precondition, "PRECONDITION", ""},
    {CodeContext, "CODE_CONTEXT", ""},
    {LikelihoodAssessment, "LIKELIHOOD_ASSESSMENT", ""},
    {ImpactAssessment, "IMPACT_ASSESSMENT", ""},
  )

  # What validation established about exploitability, as summarized onto the
  # scoring signal derived from it.
  class SignalExploitability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verdict.
    member verdict : (AWS::Continuum::ExploitabilityVerdict | ::String), "verdict", converter: AWS::Continuum::Converters::ExploitabilityVerdict

    # The reached Crown Jewels.
    member reached_crown_jewels : ::Bool, "reachedCrownJewels"

    # The highest Layer Reached.
    member highest_layer_reached : ::Int32, "highestLayerReached"

    # The confidence Tier.
    member confidence_tier : (AWS::Continuum::ValidationConfidenceTier | ::String), "confidenceTier", converter: AWS::Continuum::Converters::ValidationConfidenceTier

    # The scriptable.
    member scriptable : ::Bool, "scriptable"

    # The identifier of the source Validation Artifact.
    member source_validation_artifact_id : ::String, "sourceValidationArtifactId"

    define_shape_methods
  end

  # The three impact dimensions an impact signal assessed. The computed
  # impact band is derived from attackerGains and blastRadius, then shifted
  # by targetValue.
  class SignalImpactDimensions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assessed attacker-gains dimension with the basis behind it.
    member attacker_gains : AWS::Continuum::SignalAttackerGainsDimension, "attackerGains"

    # The assessed blast-radius dimension with the basis behind it.
    member blast_radius : AWS::Continuum::SignalBlastRadiusDimension, "blastRadius"

    # The assessed target-value dimension with the basis behind it.
    member target_value : AWS::Continuum::SignalTargetValueDimension, "targetValue"

    define_shape_methods
  end

  # One assessed precondition with the basis behind it.
  class SignalPrecondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value.
    member value : ::Bool, "value"

    # The basis.
    member basis : (AWS::Continuum::SignalBasis | ::String), "basis", converter: AWS::Continuum::Converters::SignalBasis

    # The reason.
    member reason : ::String, "reason"

    # The missing Info.
    member missing_info : ::String, "missingInfo"

    define_shape_methods
  end

  # The four preconditions a likelihood signal assessed.
  class SignalPreconditions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One assessed precondition with the basis behind it.
    member reachable_from_attacker : AWS::Continuum::SignalPrecondition, "reachableFromAttacker"

    # One assessed precondition with the basis behind it.
    member configuration_needed : AWS::Continuum::SignalPrecondition, "configurationNeeded"

    # The assessed access-level precondition with the basis behind it.
    member access_level : AWS::Continuum::SignalAccessPrecondition, "accessLevel"

    # One assessed precondition with the basis behind it.
    member user_interaction_required : AWS::Continuum::SignalPrecondition, "userInteractionRequired"

    define_shape_methods
  end

  # A signal's own rating, an input to scoring rather than a finding
  # severity.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalStrength, SignalStrength,
    {None, "NONE", ""},
    {Weak, "WEAK", ""},
    {Moderate, "MODERATE", ""},
    {Strong, "STRONG", ""},
  )

  # How valuable the exploited target is.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SignalTargetValue, SignalTargetValue,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # The assessed target-value dimension with the basis behind it.
  class SignalTargetValueDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value.
    member value : (AWS::Continuum::SignalTargetValue | ::String), "value", converter: AWS::Continuum::Converters::SignalTargetValue

    # The basis.
    member basis : (AWS::Continuum::SignalBasis | ::String), "basis", converter: AWS::Continuum::Converters::SignalBasis

    # The reason.
    member reason : ::String, "reason"

    # The missing Info.
    member missing_info : ::String, "missingInfo"

    define_shape_methods
  end

  # Specifies the provider to authorize and, optionally, the name the new
  # integration will use.
  class StartIntegrationAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Provider to authorize.
    member provider_type : (AWS::Continuum::IntegrationAuthorizationProviderType | ::String), "providerType", converter: AWS::Continuum::Converters::IntegrationAuthorizationProviderType, required: true

    # The name of the resource.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains the values to send to the provider's authorization endpoint.
  class StartIntegrationAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An opaque OAuth `state` value that binds the authorization callback to
    # the request that started it.
    member state : ::String, "state", required: true

    # **Required.**
    # PKCE code challenge to send as the OAuth `code_challenge` parameter.
    member code_challenge : ::String, "codeChallenge", required: true

    # **Required.**
    # The code Challenge Method.
    member code_challenge_method : (AWS::Continuum::OAuthCodeChallengeMethod | ::String), "codeChallengeMethod", converter: AWS::Continuum::Converters::OAuthCodeChallengeMethod, required: true

    # **Required.**
    # Time after which CreateIntegration no longer accepts this
    # authorization. Uses the same date-time wire format as every other
    # Continuum integration timestamp.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " state="
      io << "[REDACTED]"
      io << ", code_challenge="
      @code_challenge.inspect(io)
      io << ", code_challenge_method="
      @code_challenge_method.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # Input for the StartPentestCodeRemediation operation.
  class StartPentestCodeRemediationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Identifier of the pentest job to start code remediation for.
    member pentest_job_id : ::String, "pentestJobId", required: true

    # **Required.**
    # Identifiers of the findings to start code remediation for.
    member finding_ids : ::Array(::String), "findingIds", required: true

    define_shape_methods
  end

  # Output for the StartPentestCodeRemediation operation.
  class StartPentestCodeRemediationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for starting the execution of a pentest.
  class StartPentestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Identifier of the pentest to execute.
    member pentest_id : ::String, "pentestId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestId"}

    # Type of job execution. Defaults to FULL if not specified.
    member job_type : (AWS::Continuum::PentestJobType | ::String), "jobType", converter: AWS::Continuum::Converters::PentestJobType

    # List of finding IDs to revalidate. Required when jobType is
    # REVALIDATION.
    member selected_finding_ids : ::Array(::String), "selectedFindingIds"

    define_shape_methods
  end

  # Output for the StartPentestJob operation.
  class StartPentestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Title of the pentest job.
    member title : ::String, "title"

    # Current status of the pentest job.
    member status : (AWS::Continuum::PentestJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestJobStatus

    # Timestamp when the pentest job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Unique identifier of the pentest.
    member pentest_id : ::String, "pentestId"

    # Unique identifier of the pentest job.
    member pentest_job_id : ::String, "pentestJobId"

    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId"

    define_shape_methods
  end

  # Input for starting a pentest threat model run.
  class StartPentestThreatModelRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Identifier of the pentest to generate a threat model run for.
    member pentest_id : ::String, "pentestId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestId"}

    define_shape_methods
  end

  # Output for the StartPentestThreatModelRun operation.
  class StartPentestThreatModelRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the pentest threat model run.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId", required: true

    # Identifier of the pentest.
    member pentest_id : ::String, "pentestId"

    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId"

    # Title of the pentest threat model run.
    member title : ::String, "title"

    # Current status of the pentest threat model run.
    member status : (AWS::Continuum::PentestJobStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestJobStatus

    # Timestamp when the pentest threat model run was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest threat model run was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Input for stopping the execution of a pentest.
  class StopPentestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Identifier of the pentest job to stop.
    member pentest_job_id : ::String, "pentestJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestJobId"}

    define_shape_methods
  end

  # Output for the StopPentestJob operation.
  class StopPentestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for stopping a pentest threat model run.
  class StopPentestThreatModelRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # Unique identifier of the pentest threat model run to stop.
    member pentest_threat_model_run_id : ::String, "pentestThreatModelRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestThreatModelRunId"}

    define_shape_methods
  end

  # Output for the StopPentestThreatModelRun operation.
  class StopPentestThreatModelRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # STRIDE threat classification category.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::StrideCategory, StrideCategory,
    {Spoofing, "SPOOFING", ""},
    {Tampering, "TAMPERING", ""},
    {Repudiation, "REPUDIATION", ""},
    {InformationDisclosure, "INFORMATION_DISCLOSURE", ""},
    {DenialOfService, "DENIAL_OF_SERVICE", ""},
    {ElevationOfPrivilege, "ELEVATION_OF_PRIVILEGE", ""},
  )

  # A deny-only policy owned by one account in one Region. A policy holds up
  # to five rules, and each rule is evaluated on its own. A package is
  # denied when an ENFORCE rule matches it and no active policy exception
  # suppresses that rule.
  class SupplyChainPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The display name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The deny rules of the policy, from 1 to 5.
    member rules : ::Array(AWS::Continuum::Rule), "rules", required: true

    # A description of the policy.
    member description : ::String, "description"

    define_shape_methods
  end

  # Temporarily suppresses specific rules of exactly one referenced customer
  # or service-managed policy. An exception never produces an allow
  # decision.
  class SupplyChainPolicyException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Customer-chosen display name.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the policy that the exception applies to, either a
    # customer-managed or a service-managed policy in the same account and
    # Region.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The IDs of the rules in that policy to suppress.
    member rule_ids : ::Array(::String), "ruleIds", required: true

    # **Required.**
    # The package that the exception applies to. Rules are suppressed only
    # for packages that match this identity.
    member package : AWS::Continuum::PackageIdentity, "package", required: true

    # **Required.**
    # Why the exception is needed.
    member justification : ::String, "justification", required: true

    # **Required.**
    # Must be in the future and no later than 365 days after the exception
    # was originally created.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Ownership class used to filter ListSupplyChainPolicies.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::SupplyChainPolicyType, SupplyChainPolicyType,
    {CustomerManaged, "CUSTOMER_MANAGED", "Policies that you create and manage."},
    {ServiceManaged, "SERVICE_MANAGED", "Policies that an AWS service creates and manages."},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add, as a map of tag keys to tag values.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents an target domain.
  class TargetDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # Name of the registered target domain.
    member domain_name : ::String, "domainName", required: true

    # Timestamp when the target domain was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the target domain was last successfully verified.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # Current verification status of the registered target domain.
    member verification_status : (AWS::Continuum::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::Continuum::Converters::TargetDomainStatus

    # Reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    # Verification details to verify registered target domain.
    member verification_details : AWS::Continuum::TargetDomainVerificationDetails, "verificationDetails"

    define_shape_methods
  end

  # The type of DNS record used to verify ownership of a target domain.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::TargetDomainDnsRecordType, TargetDomainDnsRecordType,
    {Txt, "TXT", ""},
  )

  # Represents dns txt verification details.
  class TargetDomainDnsVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token used to verify domain ownership.
    member token : ::String, "token"

    # Record name to be added in DNS for target domain.
    member dns_record_name : ::String, "dnsRecordName"

    # Type of record to be added in DNS for target domain.
    member dns_record_type : (AWS::Continuum::TargetDomainDnsRecordType | ::String), "dnsRecordType", converter: AWS::Continuum::Converters::TargetDomainDnsRecordType

    define_shape_methods
  end

  # Represents http route verification details.
  class TargetDomainHttpVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token used to verify domain ownership.
    member token : ::String, "token"

    # Route path where verification token should be placed.
    member route_path : ::String, "routePath"

    define_shape_methods
  end

  # The verification status of a target domain.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::TargetDomainStatus, TargetDomainStatus,
    {Pending, "PENDING", ""},
    {Verified, "VERIFIED", ""},
    {Failed, "FAILED", ""},
    {Unreachable, "UNREACHABLE", ""},
  )

  # Summary information for a target domain.
  class TargetDomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # Name of the registered target domain.
    member domain_name : ::String, "domainName", required: true

    # Current verification status of the registered target domain.
    member verification_status : (AWS::Continuum::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::Continuum::Converters::TargetDomainStatus

    define_shape_methods
  end

  # Verification details to verify registered target domain.
  class TargetDomainVerificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of domain ownership verification method.
    member method : (AWS::Continuum::DomainVerificationMethod | ::String), "method", converter: AWS::Continuum::Converters::DomainVerificationMethod

    # Represents dns txt verification details.
    member dns_txt : AWS::Continuum::TargetDomainDnsVerification, "dnsTxt"

    # Represents http route verification details.
    member http_route : AWS::Continuum::TargetDomainHttpVerification, "httpRoute"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the throttling error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The update Code Configuration.
  class UpdateCodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # GA source configuration for code and customer-authored context.
    member source_configuration : AWS::Continuum::EnvironmentSourceConfiguration, "sourceConfiguration"

    # Environment-level operating policy.
    member environment_configuration : AWS::Continuum::EnvironmentConfiguration, "environmentConfiguration"

    define_shape_methods
  end

  # Specifies the mutable Collector properties. At least one property must
  # be supplied. k8ClusterRole models an atomic set-or-remove mutation, so
  # roleArn and externalId are replaced or removed together.
  class UpdateCollectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collectorId"}

    # The name of the resource.
    member name : ::String, "name"

    # The kubernetes Cluster Role.
    member kubernetes_cluster_role : AWS::Continuum::KubernetesClusterRoleUpdate::Type, "k8ClusterRole", converter: AWS::Continuum::KubernetesClusterRoleUpdate

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collector_id="
      @collector_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", kubernetes_cluster_role="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the current state of the updated Collector.
  class UpdateCollectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the collector.
    member collector_id : ::String, "collectorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the collector.
    member collector_arn : ::String, "collectorArn", required: true

    # **Required.**
    # The type.
    member type_ : (AWS::Continuum::CollectorType | ::String), "type", converter: AWS::Continuum::Converters::CollectorType, required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::CollectorStatus | ::String), "status", converter: AWS::Continuum::Converters::CollectorStatus, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Resource Name (ARN) of the config Recorder.
    member config_recorder_arn : ::String, "configRecorderArn"

    # The Amazon Resource Name (ARN) of the kubernetes Cluster Role.
    member kubernetes_cluster_role_arn : ::String, "k8ClusterRole"

    define_shape_methods
  end

  # The update Environment Configuration.
  class UpdateEnvironmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The code Configuration.
    member code_configuration : AWS::Continuum::UpdateCodeConfiguration, "codeConfiguration"

    # Changes to the pentest configuration. Omission or null preserves it.
    # An empty object, or an object whose members are all null, removes it.
    # Each member that is set replaces the stored member; unset members keep
    # their stored values.
    member pentest_configuration : AWS::Continuum::PentestConfigurationInput, "pentestConfiguration"

    define_shape_methods
  end

  # Specifies the mutable environment properties. Supply a name, a change
  # under configuration.codeConfiguration, or
  # configuration.pentestConfiguration. Its sourceConfiguration.s3Sources
  # and sourceConfiguration.repositorySources replace the S3 source and
  # repository selections. Its environmentConfiguration has patch semantics:
  # omitted members preserve stored values, scanFrequency updates scan
  # cadence, and network, patchCreationPolicy and focusMode replace the
  # corresponding policies. A focusMode change applies only to findings
  # created after it; findings created before it are unaffected.
  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentId"}

    # The name of the resource.
    member name : ::String, "name"

    # The configuration.
    member configuration : AWS::Continuum::UpdateEnvironmentConfiguration, "configuration"

    define_shape_methods
  end

  # Contains the current state of the updated environment. Use
  # GetEnvironment to read its source and environment configuration.
  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the resource.
    member status : (AWS::Continuum::EnvironmentStatus | ::String), "status", converter: AWS::Continuum::Converters::EnvironmentStatus, required: true

    # **Required.**
    # The status Updated At.
    member status_updated_at : ::Time, "statusUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The configuration.
    member configuration : AWS::Continuum::EnvironmentConfigurationDetails, "configuration", required: true

    # The status Message.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Specifies the S3 integration and the credentials to validate and save.
  class UpdateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the integration.
    member integration_id : ::String, "integrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "integrationId"}

    # **Required.**
    # Provider-specific changes to apply. The union member must match the
    # integration's provider type, and only S3 integrations can be updated.
    member provider_configuration : AWS::Continuum::UpdateProviderConfiguration::Type, "providerConfiguration", converter: AWS::Continuum::UpdateProviderConfiguration, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_id="
      @integration_id.inspect(io)
      io << ", provider_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the current state of the updated S3 integration. The sensitive
  # external ID is omitted.
  class UpdateIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of a Continuum integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # ARN of a Continuum integration, of the form
    # `arn:{partition}:continuum:{region}:{account}:integrations/{integrationId}`.
    member integration_arn : ::String, "integrationArn", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The immutable provider type for the integration.
    member integration_type : (AWS::Continuum::IntegrationType | ::String), "integrationType", converter: AWS::Continuum::Converters::IntegrationType, required: true

    # **Required.**
    # Provider-specific details for an integration. Only one member will be
    # present.
    member provider_details : AWS::Continuum::ProviderDetails::Type, "providerDetails", converter: AWS::Continuum::ProviderDetails, required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Input for updating an existing security finding.
  class UpdatePentestFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the finding to update.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :label, wire: "findingId"}

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # Updated severity level of the identified risk.
    member risk_level : (AWS::Continuum::PentestRiskLevel | ::String), "riskLevel", converter: AWS::Continuum::Converters::PentestRiskLevel

    # Updated status of the finding.
    member status : (AWS::Continuum::PentestFindingStatus | ::String), "status", converter: AWS::Continuum::Converters::PentestFindingStatus

    # Optional customer note for the finding.
    member customer_note : ::String, "customerNote"

    # Updated name or title of the finding.
    member name : ::String, "name"

    # Updated description of the security vulnerability.
    member description : ::String, "description"

    # Updated type of security risk identified.
    member risk_type : ::String, "riskType"

    # Updated risk score associated with the finding.
    member risk_score : ::String, "riskScore"

    # Updated proof-of-concept code demonstrating the vulnerability.
    member attack_script : ::String, "attackScript"

    # Updated justification or evidence for the assigned risk score.
    member reasoning : ::String, "reasoning"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " finding_id="
      @finding_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", risk_level="
      @risk_level.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", customer_note="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", risk_type="
      @risk_type.inspect(io)
      io << ", risk_score="
      @risk_score.inspect(io)
      io << ", attack_script="
      io << "[REDACTED]"
      io << ", reasoning="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output for the UpdatePentestFinding operation.
  class UpdatePentestFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for updating an existing penetration test.
  class UpdatePentestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the pentest to update.
    member pentest_id : ::String, "pentestId", ignore_serialize: true, required: true, http: {location: :label, wire: "pentestId"}

    # New title for the pentest.
    member title : ::String, "title"

    # Updated assets to be tested.
    member assets : AWS::Continuum::PentestAssets, "assets"

    # A list of risk types excluded from the pentest execution.
    member exclude_risk_types : ::Array((AWS::Continuum::PentestRiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestRiskType)

    # Updated service role ARN for accessing customer resources.
    member service_role : ::String, "serviceRole"

    # CloudWatch log group and stream prefix where pentest execution logs
    # are stored.
    member log_config : AWS::Continuum::PentestCloudWatchLog, "logConfig"

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # Configuration for network traffic filtering.
    member network_traffic_config : AWS::Continuum::PentestNetworkTrafficConfig, "networkTrafficConfig"

    # Strategy for code remediation on findings.
    member code_remediation_strategy : (AWS::Continuum::PentestCodeRemediationStrategy | ::String), "codeRemediationStrategy", converter: AWS::Continuum::Converters::PentestCodeRemediationStrategy

    # Strategy for threat modeling when the pentest runs.
    member threat_modeling_strategy : (AWS::Continuum::PentestThreatModelingStrategy | ::String), "threatModelingStrategy", converter: AWS::Continuum::Converters::PentestThreatModelingStrategy

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::Continuum::PentestCleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::Continuum::Converters::PentestCleanUpStrategy

    # List of managed skills to disable for this pentest.
    member disable_managed_skills : ::Array((AWS::Continuum::PentestSkillType | ::String)), "disableManagedSkills", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestSkillType)

    # VPC configuration that the security testing environment accesses.
    member vpc_config : AWS::Continuum::PentestVpcConfig, "vpcConfig"

    # Max billable agent-hours for jobs created from this pentest.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", network_traffic_config="
      io << "[REDACTED]"
      io << ", code_remediation_strategy="
      @code_remediation_strategy.inspect(io)
      io << ", threat_modeling_strategy="
      @threat_modeling_strategy.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", disable_managed_skills="
      @disable_managed_skills.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ">"
    end
  end

  # Specifies the Environment, the integration, and the resources to
  # integrate.
  class UpdatePentestIntegratedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # ID of the integration.
    member integration_id : ::String, "integrationId", required: true

    # **Required.**
    # List of integrated resources.
    member items : ::Array(AWS::Continuum::PentestIntegratedResourceInputItem), "items", required: true

    define_shape_methods
  end

  # Contains no data. A successful response means that the integrated
  # resources were updated.
  class UpdatePentestIntegratedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Output for the UpdatePentest operation.
  class UpdatePentestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the updated pentest.
    member pentest_id : ::String, "pentestId", required: true

    # Title of the updated pentest.
    member title : ::String, "title"

    # Timestamp when the pentest was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the pentest was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Assets to be tested in the updated pentest.
    member assets : AWS::Continuum::PentestAssets, "assets"

    # A list of risk types excluded from the pentest execution.
    member exclude_risk_types : ::Array((AWS::Continuum::PentestRiskType | ::String)), "excludeRiskTypes", converter: ::JSON::ArrayConverter(AWS::Continuum::Converters::PentestRiskType)

    # CloudWatch log group and stream prefix where pentest execution logs
    # are stored.
    member log_config : AWS::Continuum::PentestCloudWatchLog, "logConfig"

    # ID of the Continuum Environment.
    member environment_id : ::String, "environmentId"

    # Service role ARN for accessing customer resources.
    member service_role : ::String, "serviceRole"

    # Strategy for cleaning up resources after pentest job completion.
    member clean_up_strategy : (AWS::Continuum::PentestCleanUpStrategy | ::String), "cleanUpStrategy", converter: AWS::Continuum::Converters::PentestCleanUpStrategy

    # Max billable agent-hours for jobs created from this pentest.
    member max_task_hours : ::Float64, "maxTaskHours", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pentest_id="
      @pentest_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", assets="
      io << "[REDACTED]"
      io << ", exclude_risk_types="
      @exclude_risk_types.inspect(io)
      io << ", log_config="
      @log_config.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", clean_up_strategy="
      @clean_up_strategy.inspect(io)
      io << ", max_task_hours="
      @max_task_hours.inspect(io)
      io << ">"
    end
  end

  # The update Provider Configuration.
  module UpdateProviderConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Continuum::UpdateS3Configuration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Replacement credentials for a customer-managed S3 integration. The
      # bucket cannot be changed.
      class S3
        getter value : AWS::Continuum::UpdateS3Configuration

        def initialize(@value : AWS::Continuum::UpdateS3Configuration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Continuum::UpdateS3Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Continuum::UpdateS3Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::Continuum::UpdateS3Configuration},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateProviderConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateProviderConfiguration",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Continuum::UpdateProviderConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Continuum::UpdateProviderConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Continuum::UpdateProviderConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Continuum::UpdateProviderConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Continuum::UpdateProviderConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Replacement credentials for a customer-managed S3 integration. The
  # bucket cannot be changed.
  class UpdateS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the role.
    member role_arn : ::String, "roleArn", required: true

    # The identifier of the external.
    member external_id : ::String, "externalId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", external_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for `UpdateSupplyChainPolicyException`.
  class UpdateSupplyChainPolicyExceptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the policy exception to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The updated policy exception. The name and policyArn must match the
    # existing exception.
    member exception : AWS::Continuum::SupplyChainPolicyException, "exception", required: true

    define_shape_methods
  end

  # Output for `UpdateSupplyChainPolicyException`.
  class UpdateSupplyChainPolicyExceptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy exception.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy exception.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The policy exception as stored after the update.
    member exception : AWS::Continuum::SupplyChainPolicyException, "exception", required: true

    # **Required.**
    # Computed from expiresAt at read time.
    member status : (AWS::Continuum::ExceptionStatus | ::String), "status", converter: AWS::Continuum::Converters::ExceptionStatus, required: true

    # **Required.**
    # The time the policy exception was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time of this update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Input for `UpdateSupplyChainPolicy`.
  class UpdateSupplyChainPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the policy to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The updated policy. The name must match the existing name, and the
    # rules must include every existing rule ID.
    member policy : AWS::Continuum::SupplyChainPolicy, "policy", required: true

    define_shape_methods
  end

  # Output for `UpdateSupplyChainPolicy`.
  class UpdateSupplyChainPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The policy as stored after the update.
    member policy : AWS::Continuum::SupplyChainPolicy, "policy", required: true

    # **Required.**
    # The time the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time of this update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Input for updating a target domain.
  class UpdateTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the created target domain.
    member target_domain_id : ::String, "targetDomainId", ignore_serialize: true, required: true, http: {location: :label, wire: "targetDomainId"}

    # **Required.**
    # Verification method for the target domain.
    member verification_method : (AWS::Continuum::DomainVerificationMethod | ::String), "verificationMethod", converter: AWS::Continuum::Converters::DomainVerificationMethod, required: true

    define_shape_methods
  end

  # Output for the UpdateTargetDomain operation.
  class UpdateTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    # **Required.**
    # Name of the target domain.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # Current verification status of the registered target domain.
    member verification_status : (AWS::Continuum::TargetDomainStatus | ::String), "verificationStatus", converter: AWS::Continuum::Converters::TargetDomainStatus, required: true

    # Reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    # Verification details to verify registered target domain.
    member verification_details : AWS::Continuum::TargetDomainVerificationDetails, "verificationDetails"

    # Timestamp when the target domain was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the target domain was last successfully verified.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # How strong the evidence behind an exploitability verdict is, weakest
  # first.
  #
  # Modeled as named tiers rather than the producer's 1-4 ordinal: the
  # number alone carries no meaning outside Continuum's own table, and a
  # customer branching on "was this actually run" needs the distinction by
  # name. The declaration order is the ordering.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ValidationConfidenceTier, ValidationConfidenceTier,
    {SourceRead, "SOURCE_READ", "Concluded from reading source only; nothing was executed."},
    {StaticProven, "STATIC_PROVEN", "Proven by static analysis."},
    {BuildProven, "BUILD_PROVEN", "Proven against a build of the customer's code."},
    {RuntimeProven, "RUNTIME_PROVEN", "Proven against a running target. The strongest tier."},
  )

  # Projected content for a VALIDATION_EVIDENCE artifact: the validation
  # agent's durable proof of exploitability.
  class ValidationEvidenceBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exploitable.
    member exploitable : (AWS::Continuum::ExploitabilityVerdict | ::String), "exploitable", converter: AWS::Continuum::Converters::ExploitabilityVerdict, required: true

    # The terminal Status.
    member terminal_status : (AWS::Continuum::ValidationTerminalStatus | ::String), "terminalStatus", converter: AWS::Continuum::Converters::ValidationTerminalStatus

    # The flow Verdicts.
    member flow_verdicts : ::Array(AWS::Continuum::FlowVerdict), "flowVerdicts"

    # The attack Flows Confirmed.
    member attack_flows_confirmed : ::Array(::String), "attackFlowsConfirmed"

    # A concrete exploit payload and the effect validation observed from it.
    member exploit_artifact : AWS::Continuum::ValidationExploitArtifact, "exploitArtifact"

    # Proof of exploitability the validation agent produced by executing
    # code against the repository under test, with the output that execution
    # produced.
    member executed_proof : AWS::Continuum::ValidationExecutedProof, "executedProof"

    # Proof of exploitability the validation agent produced by reading the
    # repository's source, with nothing built or run. Further members, such
    # as diagram and references, can be added later as optional details.
    member source_analysis : AWS::Continuum::ValidationSourceAnalysis, "sourceAnalysis"

    # The per Finding Results.
    member per_finding_results : ::Array(AWS::Continuum::PerFindingResult), "perFindingResults"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error description.
    member message : ::String, "message"

    # The fields that failed validation, if the failure is about specific
    # fields.
    member field_list : ::Array(AWS::Continuum::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request isn't valid. Check the request parameters and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the field that failed validation.
    member path : ::String, "path", required: true

    # **Required.**
    # Why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Proof of exploitability the validation agent produced by executing code
  # against the repository under test, with the output that execution
  # produced.
  class ValidationExecutedProof
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code.
    member code : AWS::Continuum::ValidationProofCode, "code", required: true

    # The output.
    member output : AWS::Continuum::ValidationProofOutput, "output"

    # The observed Effect.
    member observed_effect : (AWS::Continuum::ExploitEffect | ::String), "observedEffect", converter: AWS::Continuum::Converters::ExploitEffect

    # Agent-declared real boundary, conditions and substitutions. Absent:
    # not recorded.
    member setting : AWS::Continuum::ValidationProofSetting, "setting"

    # Runtime before/after states of paths declared before the gate. Empty
    # means none declared. Absent: result materials were not recorded.
    member result_materials : ::Array(AWS::Continuum::ValidationProofResultMaterial), "resultMaterials"

    define_shape_methods
  end

  # A concrete exploit payload and the effect validation observed from it.
  class ValidationExploitArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payload.
    member payload : ::String, "payload", required: true

    # **Required.**
    # The target Url.
    member target_url : ::String, "targetUrl", required: true

    # **Required.**
    # The http Method.
    member http_method : (AWS::Continuum::ArtifactHttpMethod | ::String), "httpMethod", converter: AWS::Continuum::Converters::ArtifactHttpMethod, required: true

    # **Required.**
    # The effect.
    member effect : (AWS::Continuum::ExploitEffect | ::String), "effect", converter: AWS::Continuum::Converters::ExploitEffect, required: true

    # The headers.
    member headers : ::Hash(::String, ::String), "headers"

    # The response Status.
    member response_status : ::Int32, "responseStatus"

    # The response Snippet.
    member response_snippet : ::String, "responseSnippet"

    define_shape_methods
  end

  # The validation Proof Code.
  class ValidationProofCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The proof Code.
    member proof_code : ::Array(AWS::Continuum::ValidationProofMaterial), "proofCode", required: true

    # Exact command the existing gate ran. Absent: invocation was not
    # recorded.
    member command : ::String, "command"

    # Repository-relative gate directory; a single dot means root. Absent:
    # not recorded.
    member working_directory : ::String, "workingDirectory"

    define_shape_methods
  end

  # The validation Proof Material.
  class ValidationProofMaterial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content.
    member content : ::String, "content", required: true

    # Where the file lived, relative to the validation workspace root, e.g.
    # ".scanner/harness/ctxmod.py". Absent on command-only entries or when
    # not recorded.
    member path : ::String, "path"

    define_shape_methods
  end

  # The validation Proof Output.
  class ValidationProofOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The console Output.
    member console_output : ::String, "consoleOutput", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Continuum::ValidationProofResultChange, ValidationProofResultChange,
    {Created, "CREATED", ""},
    {Modified, "MODIFIED", ""},
    {Deleted, "DELETED", ""},
    {Unchanged, "UNCHANGED", ""},
  )

  # One predeclared result path, read by the runtime around the existing
  # gate.
  class ValidationProofResultMaterial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Canonical workspace-relative path or sandbox /tmp/... path.
    member path : ::String, "path", required: true

    # **Required.**
    # Computed by comparing runtime reads, never selected by the agent.
    member change : (AWS::Continuum::ValidationProofResultChange | ::String), "change", converter: AWS::Continuum::Converters::ValidationProofResultChange, required: true

    # Present iff the result existed before the gate. Empty text is a real
    # zero-byte file. MODIFIED and DELETED require it. UNCHANGED has both
    # contents present and equal, or both absent.
    member before : ::String, "before"

    # Present iff the result existed after the gate. Empty text is a real
    # zero-byte file. CREATED and MODIFIED require it. UNCHANGED has both
    # contents present and equal, or both absent.
    member after : ::String, "after"

    define_shape_methods
  end

  # Agent-declared boundary, prerequisites and substitutions, not verified
  # inventory.
  class ValidationProofSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # What was exercised for real. Plain text, including literal technical
    # expressions.
    member test_boundary : ::String, "testBoundary", required: true

    # **Required.**
    # Preconditions the agent declared. Empty means none declared.
    member conditions : ::Array(::String), "conditions", required: true

    # **Required.**
    # Mocks or substitutes the agent declared. Empty means none declared.
    member substitutions : ::Array(::String), "substitutions", required: true

    define_shape_methods
  end

  # Proof of exploitability the validation agent produced by reading the
  # repository's source, with nothing built or run. Further members, such as
  # diagram and references, can be added later as optional details.
  class ValidationSourceAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary.
    member summary : ::String, "summary", required: true

    # The inferred Effect.
    member inferred_effect : (AWS::Continuum::ExploitEffect | ::String), "inferredEffect", converter: AWS::Continuum::Converters::ExploitEffect

    # Mermaid flowchart of the entry-to-sink path. Absent: none produced.
    member diagram : ::String, "diagram"

    # Exact source lines cited by diagram nodes. Absent: none retained.
    member references : ::Array(AWS::Continuum::ValidationSourceReference), "references"

    define_shape_methods
  end

  # Source lines retained by the runtime, apart from secret redaction.
  class ValidationSourceReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The diagram node supported by these lines.
    member node_id : ::String, "nodeId", required: true

    # **Required.**
    # File relative to the validation workspace root.
    member path : ::String, "path", required: true

    # **Required.**
    # First line, one-based and inclusive.
    member start_line : ::Int32, "startLine", required: true

    # **Required.**
    # Exact source text read by the runtime, apart from secret redaction.
    member excerpt : ::String, "excerpt", required: true

    # Last line, inclusive. Absent means one line.
    member end_line : ::Int32, "endLine"

    define_shape_methods
  end

  # How a validation run ended. Producer statuses map onto these; an
  # unmapped status omits `terminalStatus` while the rest of the body still
  # projects.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::ValidationTerminalStatus, ValidationTerminalStatus,
    {Completed, "COMPLETED", "The run finished and assessed every layer it attempted."},
    {Failed, "FAILED", "The run did not finish."},
    {NoSourceAvailable, "NO_SOURCE_AVAILABLE", "The run finished without testing anything, because the environment exposed\nno source substrate to assess. Distinct from `COMPLETED`: a reader has to\nbe able to tell \"assessed and concluded\" from \"had nothing to assess\", and\nthis is the single most common outcome in practice."},
    {Partial, "PARTIAL", "The run finished but assessed only some of what it set out to. The\nevidence present is sound; it is not the whole intended assessment."},
  )

  # Input for verifying ownership for a registered target domain.
  class VerifyTargetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId", required: true

    define_shape_methods
  end

  # Output for verifying ownership for a registered target domain.
  class VerifyTargetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier of the target domain.
    member target_domain_id : ::String, "targetDomainId"

    # Name of the registered target domain.
    member domain_name : ::String, "domainName"

    # Timestamp when the target domain was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the target domain was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp when the target domain was last successfully verified.
    member verified_at : ::Time, "verifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # Current verification status of the registered target domain.
    member status : (AWS::Continuum::TargetDomainStatus | ::String), "status", converter: AWS::Continuum::Converters::TargetDomainStatus

    # Reason for the current target domain verification status.
    member verification_status_reason : ::String, "verificationStatusReason"

    define_shape_methods
  end

  # CycloneDX vulnerability impact analysis state.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::VulnerabilityAnalysisState, VulnerabilityAnalysisState,
    {Resolved, "RESOLVED", "The vulnerability has been remediated."},
    {ResolvedWithPedigree, "RESOLVED_WITH_PEDIGREE", "The vulnerability has been remediated, with evidence of the change in the\ncomponent's pedigree."},
    {Exploitable, "EXPLOITABLE", "The vulnerability may be directly or indirectly exploitable."},
    {InTriage, "IN_TRIAGE", "The vulnerability is being investigated."},
    {FalsePositive, "FALSE_POSITIVE", "The vulnerability was falsely identified or isn't specific to the\ncomponent."},
    {NotAffected, "NOT_AFFECTED", "The component isn't affected by the vulnerability."},
  )

  # CycloneDX vulnerability severity.
  ::AWS::Core.define_aws_enum(::AWS::Continuum::VulnerabilitySeverity, VulnerabilitySeverity,
    {Critical, "CRITICAL", "Critical severity."},
    {High, "HIGH", "High severity."},
    {Medium, "MEDIUM", "Medium severity."},
    {Low, "LOW", "Low severity."},
    {Info, "INFO", "Informational, with no direct security impact."},
    {None, "NONE", "No severity is assigned."},
    {Unknown, "UNKNOWN", "The severity isn't known."},
  )
end
