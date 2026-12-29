require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MigrationHubStrategy
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The user does not have permission to perform the action. Check the AWS
  # Identity and Access Management (IAM) policy associated with this user.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A combination of existing analysis statuses.
  module AnalysisStatusUnion
    module Readers
      define_variant_readers(
        {as_runtime_analysis_status, Variants::RuntimeAnalysisStatus, (AWS::MigrationHubStrategy::RuntimeAnalysisStatus | ::String)},
        {as_src_code_or_db_analysis_status, Variants::SrcCodeOrDbAnalysisStatus, (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The status of the analysis.
      class RuntimeAnalysisStatus
        getter value : (AWS::MigrationHubStrategy::RuntimeAnalysisStatus | ::String)

        def initialize(@value : (AWS::MigrationHubStrategy::RuntimeAnalysisStatus | ::String))
        end

        include Readers
        override_variant_reader(as_runtime_analysis_status, (AWS::MigrationHubStrategy::RuntimeAnalysisStatus | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Converters::RuntimeAnalysisStatus.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MigrationHubStrategy::Converters::RuntimeAnalysisStatus.to_json(value, json)
        end
      end

      # The status of the source code or database analysis.
      class SrcCodeOrDbAnalysisStatus
        getter value : (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String)

        def initialize(@value : (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String))
        end

        include Readers
        override_variant_reader(as_src_code_or_db_analysis_status, (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Converters::SrcCodeOrDbAnalysisStatus.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MigrationHubStrategy::Converters::SrcCodeOrDbAnalysisStatus.to_json(value, json)
        end
      end
    end

    alias Type = Variants::RuntimeAnalysisStatus | Variants::SrcCodeOrDbAnalysisStatus | Unknown

    define_variant_factories(
      {runtime_analysis_status, RuntimeAnalysisStatus, (AWS::MigrationHubStrategy::RuntimeAnalysisStatus | ::String)},
      {src_code_or_db_analysis_status, SrcCodeOrDbAnalysisStatus, (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String)},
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
                 when "runtimeAnalysisStatus"     then Variants::RuntimeAnalysisStatus.new(pull)
                 when "srcCodeOrDbAnalysisStatus" then Variants::SrcCodeOrDbAnalysisStatus.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnalysisStatusUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnalysisStatusUnion",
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
              in Variants::RuntimeAnalysisStatus     then "runtimeAnalysisStatus"
              in Variants::SrcCodeOrDbAnalysisStatus then "srcCodeOrDbAnalysisStatus"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubStrategy::AnalysisStatusUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubStrategy::AnalysisStatusUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubStrategy::AnalysisStatusUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubStrategy::AnalysisStatusUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubStrategy::AnalysisStatusUnion.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AnalysisType, AnalysisType,
    {SourceCodeAnalysis, "SOURCE_CODE_ANALYSIS", ""},
    {DatabaseAnalysis, "DATABASE_ANALYSIS", ""},
    {RuntimeAnalysis, "RUNTIME_ANALYSIS", ""},
    {BinaryAnalysis, "BINARY_ANALYSIS", ""},
  )

  # Summary information about an analyzable server.
  class AnalyzableServerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The host name of the analyzable server.
    member hostname : ::String, "hostname"

    # The ip address of the analyzable server.
    member ip_address : ::String, "ipAddress"

    # The data source of the analyzable server.
    member source : ::String, "source"

    # The virtual machine id of the analyzable server.
    member vm_id : ::String, "vmId"

    define_shape_methods
  end

  # The combination of the existing analyzers.
  module AnalyzerNameUnion
    module Readers
      define_variant_readers(
        {as_binary_analyzer_name, Variants::BinaryAnalyzerName, (AWS::MigrationHubStrategy::BinaryAnalyzerName | ::String)},
        {as_run_time_analyzer_name, Variants::RunTimeAnalyzerName, (AWS::MigrationHubStrategy::RunTimeAnalyzerName | ::String)},
        {as_source_code_analyzer_name, Variants::SourceCodeAnalyzerName, (AWS::MigrationHubStrategy::SourceCodeAnalyzerName | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The binary analyzer names.
      class BinaryAnalyzerName
        getter value : (AWS::MigrationHubStrategy::BinaryAnalyzerName | ::String)

        def initialize(@value : (AWS::MigrationHubStrategy::BinaryAnalyzerName | ::String))
        end

        include Readers
        override_variant_reader(as_binary_analyzer_name, (AWS::MigrationHubStrategy::BinaryAnalyzerName | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Converters::BinaryAnalyzerName.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MigrationHubStrategy::Converters::BinaryAnalyzerName.to_json(value, json)
        end
      end

      # The assessment analyzer names.
      class RunTimeAnalyzerName
        getter value : (AWS::MigrationHubStrategy::RunTimeAnalyzerName | ::String)

        def initialize(@value : (AWS::MigrationHubStrategy::RunTimeAnalyzerName | ::String))
        end

        include Readers
        override_variant_reader(as_run_time_analyzer_name, (AWS::MigrationHubStrategy::RunTimeAnalyzerName | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Converters::RunTimeAnalyzerName.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MigrationHubStrategy::Converters::RunTimeAnalyzerName.to_json(value, json)
        end
      end

      # The source code analyzer names.
      class SourceCodeAnalyzerName
        getter value : (AWS::MigrationHubStrategy::SourceCodeAnalyzerName | ::String)

        def initialize(@value : (AWS::MigrationHubStrategy::SourceCodeAnalyzerName | ::String))
        end

        include Readers
        override_variant_reader(as_source_code_analyzer_name, (AWS::MigrationHubStrategy::SourceCodeAnalyzerName | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Converters::SourceCodeAnalyzerName.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MigrationHubStrategy::Converters::SourceCodeAnalyzerName.to_json(value, json)
        end
      end
    end

    alias Type = Variants::BinaryAnalyzerName | Variants::RunTimeAnalyzerName | Variants::SourceCodeAnalyzerName | Unknown

    define_variant_factories(
      {binary_analyzer_name, BinaryAnalyzerName, (AWS::MigrationHubStrategy::BinaryAnalyzerName | ::String)},
      {run_time_analyzer_name, RunTimeAnalyzerName, (AWS::MigrationHubStrategy::RunTimeAnalyzerName | ::String)},
      {source_code_analyzer_name, SourceCodeAnalyzerName, (AWS::MigrationHubStrategy::SourceCodeAnalyzerName | ::String)},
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
                 when "binaryAnalyzerName"     then Variants::BinaryAnalyzerName.new(pull)
                 when "runTimeAnalyzerName"    then Variants::RunTimeAnalyzerName.new(pull)
                 when "sourceCodeAnalyzerName" then Variants::SourceCodeAnalyzerName.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AnalyzerNameUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AnalyzerNameUnion",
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
              in Variants::BinaryAnalyzerName     then "binaryAnalyzerName"
              in Variants::RunTimeAnalyzerName    then "runTimeAnalyzerName"
              in Variants::SourceCodeAnalyzerName then "sourceCodeAnalyzerName"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubStrategy::AnalyzerNameUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubStrategy::AnalyzerNameUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubStrategy::AnalyzerNameUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubStrategy::AnalyzerNameUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubStrategy::AnalyzerNameUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # The anti-pattern report result.
  class AntipatternReportResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The analyzer name.
    member analyzer_name : AWS::MigrationHubStrategy::AnalyzerNameUnion::Type, "analyzerName", converter: AWS::MigrationHubStrategy::AnalyzerNameUnion

    member anti_pattern_report_s3_object : AWS::MigrationHubStrategy::S3Object, "antiPatternReportS3Object"

    # The status of the anti-pattern report generation.
    member antipattern_report_status : (AWS::MigrationHubStrategy::AntipatternReportStatus | ::String), "antipatternReportStatus", converter: AWS::MigrationHubStrategy::Converters::AntipatternReportStatus

    # The status message for the anti-pattern.
    member antipattern_report_status_message : ::String, "antipatternReportStatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AntipatternReportStatus, AntipatternReportStatus,
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
  )

  # Contains the summary of anti-patterns and their severity.
  class AntipatternSeveritySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the severity of anti-patterns.
    member severity : (AWS::MigrationHubStrategy::Severity | ::String), "severity", converter: AWS::MigrationHubStrategy::Converters::Severity

    # Contains the count of anti-patterns.
    member count : ::Int32, "count"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AppType, AppType,
    {DotNetFramework, "DotNetFramework", ""},
    {Java, "Java", ""},
    {SqlServer, "SQLServer", ""},
    {Iis, "IIS", ""},
    {Oracle, "Oracle", ""},
    {Other, "Other", ""},
    {Tomcat, "Tomcat", ""},
    {Jboss, "JBoss", ""},
    {Spring, "Spring", ""},
    {Mongodb, "Mongo DB", ""},
    {Db2, "DB2", ""},
    {Mariadb, "Maria DB", ""},
    {Mysql, "MySQL", ""},
    {Sybase, "Sybase", ""},
    {Postgresqlserver, "PostgreSQLServer", ""},
    {Cassandra, "Cassandra", ""},
    {Websphere, "IBM WebSphere", ""},
    {Weblogic, "Oracle WebLogic", ""},
    {Visualbasic, "Visual Basic", ""},
    {Unknown, "Unknown", ""},
    {Dotnetcore, "DotnetCore", ""},
    {Dotnet, "Dotnet", ""},
  )

  # Error in the analysis of the application unit.
  class AppUnitError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of the error.
    member app_unit_error_category : (AWS::MigrationHubStrategy::AppUnitErrorCategory | ::String), "appUnitErrorCategory", converter: AWS::MigrationHubStrategy::Converters::AppUnitErrorCategory

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AppUnitErrorCategory, AppUnitErrorCategory,
    {CredentialError, "CREDENTIAL_ERROR", ""},
    {ConnectivityError, "CONNECTIVITY_ERROR", ""},
    {PermissionError, "PERMISSION_ERROR", ""},
    {UnsupportedError, "UNSUPPORTED_ERROR", ""},
    {OtherError, "OTHER_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ApplicationComponentCriteria, ApplicationComponentCriteria,
    {NotDefined, "NOT_DEFINED", ""},
    {AppName, "APP_NAME", ""},
    {ServerId, "SERVER_ID", ""},
    {AppType, "APP_TYPE", ""},
    {Strategy, "STRATEGY", ""},
    {Destination, "DESTINATION", ""},
    {AnalysisStatus, "ANALYSIS_STATUS", ""},
    {ErrorCategory, "ERROR_CATEGORY", ""},
  )

  # Contains detailed information about an application component.
  class ApplicationComponentDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application component.
    member id : ::String, "id"

    # The name of application component.
    member name : ::String, "name"

    # The top recommendation set for the application component.
    member recommendation_set : AWS::MigrationHubStrategy::RecommendationSet, "recommendationSet"

    # The status of analysis, if the application component has source code
    # or an associated database.
    member analysis_status : (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String), "analysisStatus", converter: AWS::MigrationHubStrategy::Converters::SrcCodeOrDbAnalysisStatus

    # A detailed description of the analysis status and any failure message.
    member status_message : ::String, "statusMessage"

    # A list of anti-pattern severity summaries.
    member list_antipattern_severity_summary : ::Array(AWS::MigrationHubStrategy::AntipatternSeveritySummary), "listAntipatternSeveritySummary"

    # Configuration details for the database associated with the application
    # component.
    member database_config_detail : AWS::MigrationHubStrategy::DatabaseConfigDetail, "databaseConfigDetail"

    # Details about the source code repository associated with the
    # application component.
    member source_code_repositories : ::Array(AWS::MigrationHubStrategy::SourceCodeRepository), "sourceCodeRepositories"

    # The type of application component.
    member app_type : (AWS::MigrationHubStrategy::AppType | ::String), "appType", converter: AWS::MigrationHubStrategy::Converters::AppType

    # The application component subtype.
    member resource_sub_type : (AWS::MigrationHubStrategy::ResourceSubType | ::String), "resourceSubType", converter: AWS::MigrationHubStrategy::Converters::ResourceSubType

    # Indicates whether the application component has been included for
    # server recommendation or not.
    member inclusion_status : (AWS::MigrationHubStrategy::InclusionStatus | ::String), "inclusionStatus", converter: AWS::MigrationHubStrategy::Converters::InclusionStatus

    # The S3 bucket name and the Amazon S3 key name for the anti-pattern
    # report.
    member antipattern_report_s3_object : AWS::MigrationHubStrategy::S3Object, "antipatternReportS3Object"

    # The status of the anti-pattern report generation.
    member antipattern_report_status : (AWS::MigrationHubStrategy::AntipatternReportStatus | ::String), "antipatternReportStatus", converter: AWS::MigrationHubStrategy::Converters::AntipatternReportStatus

    # The status message for the anti-pattern.
    member antipattern_report_status_message : ::String, "antipatternReportStatusMessage"

    # OS version.
    member os_version : ::String, "osVersion"

    # OS driver.
    member os_driver : ::String, "osDriver"

    # The timestamp of when the application component was assessed.
    member last_analyzed_timestamp : ::Time, "lastAnalyzedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the server that the application component is running on.
    member associated_server_id : ::String, "associatedServerId"

    # Set to true if the application component is running on multiple
    # servers.
    member more_server_association_exists : ::Bool, "moreServerAssociationExists"

    # The status of the application unit.
    member runtime_status : (AWS::MigrationHubStrategy::RuntimeAnalysisStatus | ::String), "runtimeStatus", converter: AWS::MigrationHubStrategy::Converters::RuntimeAnalysisStatus

    # The status message for the application unit.
    member runtime_status_message : ::String, "runtimeStatusMessage"

    # The error in the analysis of the source code or database.
    member app_unit_error : AWS::MigrationHubStrategy::AppUnitError, "appUnitError"

    # A list of the analysis results.
    member result_list : ::Array(AWS::MigrationHubStrategy::Result), "resultList"

    define_shape_methods
  end

  # Summary of the analysis status of the application component.
  class ApplicationComponentStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of database analysis.
    member src_code_or_db_analysis_status : (AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus | ::String), "srcCodeOrDbAnalysisStatus", converter: AWS::MigrationHubStrategy::Converters::SrcCodeOrDbAnalysisStatus

    # The number of application components successfully analyzed, partially
    # successful or failed analysis.
    member count : ::Int32, "count"

    define_shape_methods
  end

  # Contains information about a strategy recommendation for an application
  # component.
  class ApplicationComponentStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Strategy recommendation for the application component.
    member recommendation : AWS::MigrationHubStrategy::RecommendationSet, "recommendation"

    # The recommendation status of a strategy for an application component.
    member status : (AWS::MigrationHubStrategy::StrategyRecommendation | ::String), "status", converter: AWS::MigrationHubStrategy::Converters::StrategyRecommendation

    # Set to true if the recommendation is set as preferred.
    member is_preferred : ::Bool, "isPreferred"

    define_shape_methods
  end

  # Contains the summary of application components.
  class ApplicationComponentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the name of application types.
    member app_type : (AWS::MigrationHubStrategy::AppType | ::String), "appType", converter: AWS::MigrationHubStrategy::Converters::AppType

    # Contains the count of application type.
    member count : ::Int32, "count"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ApplicationMode, ApplicationMode,
    {All, "ALL", ""},
    {Known, "KNOWN", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Application preferences that you specify.
  class ApplicationPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Application preferences that you specify to prefer managed
    # environment.
    member management_preference : AWS::MigrationHubStrategy::ManagementPreference::Type, "managementPreference", converter: AWS::MigrationHubStrategy::ManagementPreference

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AssessmentDataSourceType, AssessmentDataSourceType,
    {SrCollector, "StrategyRecommendationsApplicationDataCollector", ""},
    {ManualImport, "ManualImport", ""},
    {Ads, "ApplicationDiscoveryService", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AssessmentStatus, AssessmentStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Contains the summary of the assessment results.
  class AssessmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of ServerStrategySummary.
    member list_server_strategy_summary : ::Array(AWS::MigrationHubStrategy::StrategySummary), "listServerStrategySummary"

    # List of ApplicationComponentStrategySummary.
    member list_application_component_strategy_summary : ::Array(AWS::MigrationHubStrategy::StrategySummary), "listApplicationComponentStrategySummary"

    # List of AntipatternSeveritySummary.
    member list_antipattern_severity_summary : ::Array(AWS::MigrationHubStrategy::AntipatternSeveritySummary), "listAntipatternSeveritySummary"

    # List of ApplicationComponentSummary.
    member list_application_component_summary : ::Array(AWS::MigrationHubStrategy::ApplicationComponentSummary), "listApplicationComponentSummary"

    # List of ServerSummary.
    member list_server_summary : ::Array(AWS::MigrationHubStrategy::ServerSummary), "listServerSummary"

    # The Amazon S3 object containing the anti-pattern report.
    member antipattern_report_s3_object : AWS::MigrationHubStrategy::S3Object, "antipatternReportS3Object"

    # The status of the anti-pattern report.
    member antipattern_report_status : (AWS::MigrationHubStrategy::AntipatternReportStatus | ::String), "antipatternReportStatus", converter: AWS::MigrationHubStrategy::Converters::AntipatternReportStatus

    # The status message of the anti-pattern report.
    member antipattern_report_status_message : ::String, "antipatternReportStatusMessage"

    # The time the assessment was performed.
    member last_analyzed_timestamp : ::Time, "lastAnalyzedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # List of status summaries of the analyzed application components.
    member list_application_component_status_summary : ::Array(AWS::MigrationHubStrategy::ApplicationComponentStatusSummary), "listApplicationComponentStatusSummary"

    # List of status summaries of the analyzed servers.
    member list_server_status_summary : ::Array(AWS::MigrationHubStrategy::ServerStatusSummary), "listServerStatusSummary"

    define_shape_methods
  end

  # Defines the criteria of assessment.
  class AssessmentTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Condition of an assessment.
    member condition : (AWS::MigrationHubStrategy::Condition | ::String), "condition", converter: AWS::MigrationHubStrategy::Converters::Condition, required: true

    # **Required.**
    # Name of an assessment.
    member name : ::String, "name", required: true

    # **Required.**
    # Values of an assessment.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # Object containing details about applications as defined in Application
  # Discovery Service.
  class AssociatedApplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the application as defined in Application Discovery Service.
    member name : ::String, "name"

    # ID of the application as defined in Application Discovery Service.
    member id : ::String, "id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AuthType, AuthType,
    {Ntlm, "NTLM", ""},
    {Ssh, "SSH", ""},
    {Cert, "CERT", ""},
  )

  # Object containing the choice of application destination that you
  # specify.
  class AwsManagedResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The choice of application destination that you specify.
    member target_destination : ::Array((AWS::MigrationHubStrategy::AwsManagedTargetDestination | ::String)), "targetDestination", converter: ::JSON::ArrayConverter(AWS::MigrationHubStrategy::Converters::AwsManagedTargetDestination), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::AwsManagedTargetDestination, AwsManagedTargetDestination,
    {NoneSpecified, "None specified", ""},
    {AwsElasticBeanstalk, "AWS Elastic BeanStalk", ""},
    {AwsFargate, "AWS Fargate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::BinaryAnalyzerName, BinaryAnalyzerName,
    {DllAnalyzer, "DLL_ANALYZER", ""},
    {BytecodeAnalyzer, "BYTECODE_ANALYZER", ""},
  )

  # Business goals that you specify.
  class BusinessGoals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Business goal to achieve migration at a fast pace.
    member speed_of_migration : ::Int32, "speedOfMigration"

    # Business goal to reduce the operational overhead on the team by moving
    # into managed services.
    member reduce_operational_overhead_with_managed_services : ::Int32, "reduceOperationalOverheadWithManagedServices"

    # Business goal to modernize infrastructure by moving to cloud native
    # technologies.
    member modernize_infrastructure_with_cloud_native_technologies : ::Int32, "modernizeInfrastructureWithCloudNativeTechnologies"

    # Business goal to reduce license costs.
    member license_cost_reduction : ::Int32, "licenseCostReduction"

    define_shape_methods
  end

  # Process data collector that runs in the environment that you specify.
  class Collector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the collector.
    member collector_id : ::String, "collectorId"

    # IP address of the server that is hosting the collector.
    member ip_address : ::String, "ipAddress"

    # Hostname of the server that is hosting the collector.
    member host_name : ::String, "hostName"

    # Indicates the health of a collector.
    member collector_health : (AWS::MigrationHubStrategy::CollectorHealth | ::String), "collectorHealth", converter: AWS::MigrationHubStrategy::Converters::CollectorHealth

    # Current version of the collector that is running in the environment
    # that you specify.
    member collector_version : ::String, "collectorVersion"

    # Time when the collector registered with the service.
    member registered_time_stamp : ::String, "registeredTimeStamp"

    # Time when the collector last pinged the service.
    member last_activity_time_stamp : ::String, "lastActivityTimeStamp"

    # Summary of the collector configuration.
    member configuration_summary : AWS::MigrationHubStrategy::ConfigurationSummary, "configurationSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::CollectorHealth, CollectorHealth,
    {CollectorHealthy, "COLLECTOR_HEALTHY", ""},
    {CollectorUnhealthy, "COLLECTOR_UNHEALTHY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::Condition, Condition,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {Contains, "CONTAINS", ""},
    {NotContains, "NOT_CONTAINS", ""},
  )

  # Summary of the collector configuration.
  class ConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of vCenter configurations.
    member vcenter_based_remote_info_list : ::Array(AWS::MigrationHubStrategy::VcenterBasedRemoteInfo), "vcenterBasedRemoteInfoList"

    # IP address based configurations.
    member ip_address_based_remote_info_list : ::Array(AWS::MigrationHubStrategy::IPAddressBasedRemoteInfo), "ipAddressBasedRemoteInfoList"

    # The list of the version control configurations.
    member version_control_info_list : ::Array(AWS::MigrationHubStrategy::VersionControlInfo), "versionControlInfoList"

    # The list of pipeline info configurations.
    member pipeline_info_list : ::Array(AWS::MigrationHubStrategy::PipelineInfo), "pipelineInfoList"

    # Info about the remote server source code configuration.
    member remote_source_code_analysis_server_info : AWS::MigrationHubStrategy::RemoteSourceCodeAnalysisServerInfo, "remoteSourceCodeAnalysisServerInfo"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception to indicate that there is an ongoing task when a new task is
  # created. Return when once the existing tasks are complete.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Detailed information about an assessment.
  class DataCollectionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the assessment.
    member status : (AWS::MigrationHubStrategy::AssessmentStatus | ::String), "status", converter: AWS::MigrationHubStrategy::Converters::AssessmentStatus

    # The total number of servers in the assessment.
    member servers : ::Int32, "servers"

    # The number of failed servers in the assessment.
    member failed : ::Int32, "failed"

    # The number of successful servers in the assessment.
    member success : ::Int32, "success"

    # The number of servers with the assessment status `IN_PROGESS`.
    member in_progress : ::Int32, "inProgress"

    # The start time of assessment.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the assessment completes.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::EpochSecondsConverter

    # The status message of the assessment.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::DataSourceType, DataSourceType,
    {Ads, "ApplicationDiscoveryService", ""},
    {Mpa, "MPA", ""},
    {Import, "Import", ""},
    {MhsrCollector, "StrategyRecommendationsApplicationDataCollector", ""},
  )

  # Configuration information used for assessing databases.
  class DatabaseConfigDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AWS Secrets Manager key that holds the credentials that you use to
    # connect to a database.
    member secret_name : ::String, "secretName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::DatabaseManagementPreference, DatabaseManagementPreference,
    {AwsManaged, "AWS-managed", ""},
    {SelfManage, "Self-manage", ""},
    {NoPreference, "No preference", ""},
  )

  # Preferences for migrating a database to AWS.
  module DatabaseMigrationPreference
    module Readers
      define_variant_readers(
        {as_heterogeneous, Variants::Heterogeneous, AWS::MigrationHubStrategy::Heterogeneous},
        {as_homogeneous, Variants::Homogeneous, AWS::MigrationHubStrategy::Homogeneous},
        {as_no_preference, Variants::NoPreference, AWS::MigrationHubStrategy::NoDatabaseMigrationPreference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates whether you are interested in moving from one type of
      # database to another. For example, from SQL Server to Amazon Aurora
      # MySQL-Compatible Edition.
      class Heterogeneous
        getter value : AWS::MigrationHubStrategy::Heterogeneous

        def initialize(@value : AWS::MigrationHubStrategy::Heterogeneous)
        end

        include Readers
        override_variant_reader(as_heterogeneous, AWS::MigrationHubStrategy::Heterogeneous)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Heterogeneous.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates whether you are interested in moving to the same type of
      # database into AWS. For example, from SQL Server in your environment to
      # SQL Server on AWS.
      class Homogeneous
        getter value : AWS::MigrationHubStrategy::Homogeneous

        def initialize(@value : AWS::MigrationHubStrategy::Homogeneous)
        end

        include Readers
        override_variant_reader(as_homogeneous, AWS::MigrationHubStrategy::Homogeneous)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::Homogeneous.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicated that you do not prefer heterogeneous or homogeneous.
      class NoPreference
        getter value : AWS::MigrationHubStrategy::NoDatabaseMigrationPreference

        def initialize(@value : AWS::MigrationHubStrategy::NoDatabaseMigrationPreference)
        end

        include Readers
        override_variant_reader(as_no_preference, AWS::MigrationHubStrategy::NoDatabaseMigrationPreference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::NoDatabaseMigrationPreference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Heterogeneous | Variants::Homogeneous | Variants::NoPreference | Unknown

    define_variant_factories(
      {heterogeneous, Heterogeneous, AWS::MigrationHubStrategy::Heterogeneous},
      {homogeneous, Homogeneous, AWS::MigrationHubStrategy::Homogeneous},
      {no_preference, NoPreference, AWS::MigrationHubStrategy::NoDatabaseMigrationPreference},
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
                 when "heterogeneous" then Variants::Heterogeneous.new(pull)
                 when "homogeneous"   then Variants::Homogeneous.new(pull)
                 when "noPreference"  then Variants::NoPreference.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatabaseMigrationPreference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatabaseMigrationPreference",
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
              in Variants::Heterogeneous then "heterogeneous"
              in Variants::Homogeneous   then "homogeneous"
              in Variants::NoPreference  then "noPreference"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubStrategy::DatabaseMigrationPreference::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubStrategy::DatabaseMigrationPreference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubStrategy::DatabaseMigrationPreference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubStrategy::DatabaseMigrationPreference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubStrategy::DatabaseMigrationPreference.to_json(__v, json) } }
        end
      end
    end
  end

  # Preferences on managing your databases on AWS.
  class DatabasePreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether you're interested in self-managed databases or
    # databases managed by AWS.
    member database_management_preference : (AWS::MigrationHubStrategy::DatabaseManagementPreference | ::String), "databaseManagementPreference", converter: AWS::MigrationHubStrategy::Converters::DatabaseManagementPreference

    # Specifies your preferred migration path.
    member database_migration_preference : AWS::MigrationHubStrategy::DatabaseMigrationPreference::Type, "databaseMigrationPreference", converter: AWS::MigrationHubStrategy::DatabaseMigrationPreference

    define_shape_methods
  end

  struct DependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Dependency encountered an error.
  class DependencyException < ServiceError
    json_error DependencyExceptionPayload, message: message, message_key: "message"
  end

  class GetApplicationComponentDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application component. The ID is unique within an AWS
    # account.
    member application_component_id : ::String, "applicationComponentId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationComponentId"}

    define_shape_methods
  end

  class GetApplicationComponentDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed information about an application component.
    member application_component_detail : AWS::MigrationHubStrategy::ApplicationComponentDetail, "applicationComponentDetail"

    # The associated application group as defined in AWS Application
    # Discovery Service.
    member associated_applications : ::Array(AWS::MigrationHubStrategy::AssociatedApplication), "associatedApplications"

    # Set to true if the application component belongs to more than one
    # application group.
    member more_application_resource : ::Bool, "moreApplicationResource"

    # A list of the IDs of the servers on which the application component is
    # running.
    member associated_server_ids : ::Array(::String), "associatedServerIds"

    define_shape_methods
  end

  class GetApplicationComponentStrategiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application component. The ID is unique within an AWS
    # account.
    member application_component_id : ::String, "applicationComponentId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationComponentId"}

    define_shape_methods
  end

  class GetApplicationComponentStrategiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of application component strategy recommendations.
    member application_component_strategies : ::Array(AWS::MigrationHubStrategy::ApplicationComponentStrategy), "applicationComponentStrategies"

    define_shape_methods
  end

  class GetAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `assessmentid` returned by StartAssessment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the specific assessment task.
    member id : ::String, "id"

    # Detailed information about the assessment.
    member data_collection_details : AWS::MigrationHubStrategy::DataCollectionDetails, "dataCollectionDetails"

    # List of criteria for assessment.
    member assessment_targets : ::Array(AWS::MigrationHubStrategy::AssessmentTarget), "assessmentTargets"

    define_shape_methods
  end

  class GetImportFileTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the import file task. This ID is returned in the response of
    # StartImportFileTask.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetImportFileTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import file task `id` returned in the response of
    # StartImportFileTask.
    member id : ::String, "id"

    # Status of import file task.
    member status : (AWS::MigrationHubStrategy::ImportFileTaskStatus | ::String), "status", converter: AWS::MigrationHubStrategy::Converters::ImportFileTaskStatus

    # Start time of the import task.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The S3 bucket where import file is located.
    member input_s3_bucket : ::String, "inputS3Bucket"

    # The Amazon S3 key name of the import file.
    member input_s3_key : ::String, "inputS3Key"

    # The S3 bucket name for status report of import task.
    member status_report_s3_bucket : ::String, "statusReportS3Bucket"

    # The Amazon S3 key name for status report of import task. The report
    # contains details about whether each record imported successfully or
    # why it did not.
    member status_report_s3_key : ::String, "statusReportS3Key"

    # The time that the import task completed.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of records successfully imported.
    member number_of_records_success : ::Int32, "numberOfRecordsSuccess"

    # The number of records that failed to be imported.
    member number_of_records_failed : ::Int32, "numberOfRecordsFailed"

    # The name of the import task given in StartImportFileTask.
    member import_name : ::String, "importName"

    define_shape_methods
  end

  class GetLatestAssessmentIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetLatestAssessmentIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The latest ID for the specific assessment task.
    member id : ::String, "id"

    define_shape_methods
  end

  class GetPortfolioPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetPortfolioPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rank of business goals based on priority.
    member prioritize_business_goals : AWS::MigrationHubStrategy::PrioritizeBusinessGoals, "prioritizeBusinessGoals"

    # The transformation preferences for non-database applications.
    member application_preferences : AWS::MigrationHubStrategy::ApplicationPreferences, "applicationPreferences"

    # The transformation preferences for database applications.
    member database_preferences : AWS::MigrationHubStrategy::DatabasePreferences, "databasePreferences"

    # The classification for application component types.
    member application_mode : (AWS::MigrationHubStrategy::ApplicationMode | ::String), "applicationMode", converter: AWS::MigrationHubStrategy::Converters::ApplicationMode

    define_shape_methods
  end

  class GetPortfolioSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetPortfolioSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An assessment summary for the portfolio including the number of
    # servers to rehost and the overall number of anti-patterns.
    member assessment_summary : AWS::MigrationHubStrategy::AssessmentSummary, "assessmentSummary"

    define_shape_methods
  end

  class GetRecommendationReportDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The recommendation report generation task `id` returned by
    # StartRecommendationReportGeneration.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetRecommendationReportDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the recommendation report generation task. See the response
    # of StartRecommendationReportGeneration.
    member id : ::String, "id"

    # Detailed information about the recommendation report.
    member recommendation_report_details : AWS::MigrationHubStrategy::RecommendationReportDetails, "recommendationReportDetails"

    define_shape_methods
  end

  class GetServerDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the server.
    member server_id : ::String, "serverId", ignore_serialize: true, required: true, http: {location: :label, wire: "serverId"}

    # The token from a previous call that you use to retrieve the next set
    # of results. For example, if a previous call to this action returned
    # 100 items, but you set `maxResults` to 10. You'll receive a set of 10
    # results along with a token. You then use the returned token to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to include in the response. The maximum
    # value is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetServerDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token you use to retrieve the next set of results, or null if
    # there are no more results.
    member next_token : ::String, "nextToken"

    # Detailed information about the server.
    member server_detail : AWS::MigrationHubStrategy::ServerDetail, "serverDetail"

    # The associated application group the server belongs to, as defined in
    # AWS Application Discovery Service.
    member associated_applications : ::Array(AWS::MigrationHubStrategy::AssociatedApplication), "associatedApplications"

    define_shape_methods
  end

  class GetServerStrategiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the server.
    member server_id : ::String, "serverId", ignore_serialize: true, required: true, http: {location: :label, wire: "serverId"}

    define_shape_methods
  end

  class GetServerStrategiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of strategy recommendations for the server.
    member server_strategies : ::Array(AWS::MigrationHubStrategy::ServerStrategy), "serverStrategies"

    define_shape_methods
  end

  # The object containing information about distinct imports or groups for
  # Strategy Recommendations.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the specific import group.
    member name : (AWS::MigrationHubStrategy::GroupName | ::String), "name", converter: AWS::MigrationHubStrategy::Converters::GroupName

    # The value of the specific import group.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::GroupName, GroupName,
    {ExternalId, "ExternalId", ""},
    {ExternalSourceType, "ExternalSourceType", ""},
  )

  # The object containing details about heterogeneous database preferences.
  class Heterogeneous
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target database engine for heterogeneous database migration
    # preference.
    member target_database_engine : ::Array((AWS::MigrationHubStrategy::HeterogeneousTargetDatabaseEngine | ::String)), "targetDatabaseEngine", converter: ::JSON::ArrayConverter(AWS::MigrationHubStrategy::Converters::HeterogeneousTargetDatabaseEngine), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::HeterogeneousTargetDatabaseEngine, HeterogeneousTargetDatabaseEngine,
    {NoneSpecified, "None specified", ""},
    {AmazonAurora, "Amazon Aurora", ""},
    {AwsPostgresql, "AWS PostgreSQL", ""},
    {Mysql, "MySQL", ""},
    {MicrosoftSqlServer, "Microsoft SQL Server", ""},
    {OracleDatabase, "Oracle Database", ""},
    {MariaDb, "MariaDB", ""},
    {Sap, "SAP", ""},
    {Db2Luw, "Db2 LUW", ""},
    {MongoDb, "MongoDB", ""},
  )

  # The object containing details about homogeneous database preferences.
  class Homogeneous
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target database engine for homogeneous database migration
    # preferences.
    member target_database_engine : ::Array((AWS::MigrationHubStrategy::HomogeneousTargetDatabaseEngine | ::String)), "targetDatabaseEngine", converter: ::JSON::ArrayConverter(AWS::MigrationHubStrategy::Converters::HomogeneousTargetDatabaseEngine)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::HomogeneousTargetDatabaseEngine, HomogeneousTargetDatabaseEngine,
    {NoneSpecified, "None specified", ""},
  )

  # IP address based configurations.
  class IPAddressBasedRemoteInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time stamp of the configuration.
    member ip_address_configuration_time_stamp : ::String, "ipAddressConfigurationTimeStamp"

    # The type of authorization.
    member auth_type : (AWS::MigrationHubStrategy::AuthType | ::String), "authType", converter: AWS::MigrationHubStrategy::Converters::AuthType

    # The type of the operating system.
    member os_type : (AWS::MigrationHubStrategy::OSType | ::String), "osType", converter: AWS::MigrationHubStrategy::Converters::OSType

    define_shape_methods
  end

  # Information about the import file tasks you request.
  class ImportFileTaskInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the import file task.
    member id : ::String, "id"

    # Status of import file task.
    member status : (AWS::MigrationHubStrategy::ImportFileTaskStatus | ::String), "status", converter: AWS::MigrationHubStrategy::Converters::ImportFileTaskStatus

    # Start time of the import task.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The S3 bucket where the import file is located.
    member input_s3_bucket : ::String, "inputS3Bucket"

    # The Amazon S3 key name of the import file.
    member input_s3_key : ::String, "inputS3Key"

    # The S3 bucket name for status report of import task.
    member status_report_s3_bucket : ::String, "statusReportS3Bucket"

    # The Amazon S3 key name for status report of import task. The report
    # contains details about whether each record imported successfully or
    # why it did not.
    member status_report_s3_key : ::String, "statusReportS3Key"

    # The time that the import task completes.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of records successfully imported.
    member number_of_records_success : ::Int32, "numberOfRecordsSuccess"

    # The number of records that failed to be imported.
    member number_of_records_failed : ::Int32, "numberOfRecordsFailed"

    # The name of the import task given in `StartImportFileTask`.
    member import_name : ::String, "importName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ImportFileTaskStatus, ImportFileTaskStatus,
    {ImportInProgress, "ImportInProgress", ""},
    {ImportFailed, "ImportFailed", ""},
    {ImportPartialSuccess, "ImportPartialSuccess", ""},
    {ImportSuccess, "ImportSuccess", ""},
    {DeleteInProgress, "DeleteInProgress", ""},
    {DeleteFailed, "DeleteFailed", ""},
    {DeletePartialSuccess, "DeletePartialSuccess", ""},
    {DeleteSuccess, "DeleteSuccess", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::InclusionStatus, InclusionStatus,
    {ExcludeFromRecommendation, "excludeFromAssessment", ""},
    {IncludeInRecommendation, "includeInAssessment", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The server experienced an internal error. Try again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Represents input for ListAnalyzableServers operation.
  class ListAnalyzableServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to sort by ascending (ASC) or descending (DESC)
    # order.
    member sort : (AWS::MigrationHubStrategy::SortOrder | ::String), "sort", converter: AWS::MigrationHubStrategy::Converters::SortOrder

    # The token from a previous call that you use to retrieve the next set
    # of results. For example, if a previous call to this action returned
    # 100 items, but you set maxResults to 10. You'll receive a set of 10
    # results along with a token. You then use the returned token to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken"

    # The maximum number of items to include in the response. The maximum
    # value is 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Represents output for ListAnalyzableServers operation.
  class ListAnalyzableServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of analyzable servers with summary information about each
    # server.
    member analyzable_servers : ::Array(AWS::MigrationHubStrategy::AnalyzableServerSummary), "analyzableServers"

    # The token you use to retrieve the next set of results, or null if
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApplicationComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Criteria for filtering the list of application components.
    member application_component_criteria : (AWS::MigrationHubStrategy::ApplicationComponentCriteria | ::String), "applicationComponentCriteria", converter: AWS::MigrationHubStrategy::Converters::ApplicationComponentCriteria

    # Specify the value based on the application component criteria type.
    # For example, if `applicationComponentCriteria` is set to `SERVER_ID`
    # and `filterValue` is set to `server1`, then ListApplicationComponents
    # returns all the application components running on server1.
    member filter_value : ::String, "filterValue"

    # Specifies whether to sort by ascending (`ASC`) or descending (`DESC`)
    # order.
    member sort : (AWS::MigrationHubStrategy::SortOrder | ::String), "sort", converter: AWS::MigrationHubStrategy::Converters::SortOrder

    # The group ID specified in to filter on.
    member group_id_filter : ::Array(AWS::MigrationHubStrategy::Group), "groupIdFilter"

    # The token from a previous call that you use to retrieve the next set
    # of results. For example, if a previous call to this action returned
    # 100 items, but you set `maxResults` to 10. You'll receive a set of 10
    # results along with a token. You then use the returned token to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken"

    # The maximum number of items to include in the response. The maximum
    # value is 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListApplicationComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of application components with detailed information about
    # each component.
    member application_component_infos : ::Array(AWS::MigrationHubStrategy::ApplicationComponentDetail), "applicationComponentInfos"

    # The token you use to retrieve the next set of results, or null if
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token from a previous call that you use to retrieve the next set
    # of results. For example, if a previous call to this action returned
    # 100 items, but you set `maxResults` to 10. You'll receive a set of 10
    # results along with a token. You then use the returned token to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to include in the response. The maximum
    # value is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCollectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of all the installed collectors.
    member collectors : ::Array(AWS::MigrationHubStrategy::Collector), "Collectors"

    # The token you use to retrieve the next set of results, or null if
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImportFileTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token from a previous call that you use to retrieve the next set
    # of results. For example, if a previous call to this action returned
    # 100 items, but you set `maxResults` to 10. You'll receive a set of 10
    # results along with a token. You then use the returned token to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The total number of items to return. The maximum value is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListImportFileTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists information about the files you import.
    member task_infos : ::Array(AWS::MigrationHubStrategy::ImportFileTaskInformation), "taskInfos"

    # The token you use to retrieve the next set of results, or null if
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Criteria for filtering servers.
    member server_criteria : (AWS::MigrationHubStrategy::ServerCriteria | ::String), "serverCriteria", converter: AWS::MigrationHubStrategy::Converters::ServerCriteria

    # Specifies the filter value, which is based on the type of server
    # criteria. For example, if `serverCriteria` is `OS_NAME`, and the
    # `filterValue` is equal to `WindowsServer`, then `ListServers` returns
    # all of the servers matching the OS name `WindowsServer`.
    member filter_value : ::String, "filterValue"

    # Specifies whether to sort by ascending (`ASC`) or descending (`DESC`)
    # order.
    member sort : (AWS::MigrationHubStrategy::SortOrder | ::String), "sort", converter: AWS::MigrationHubStrategy::Converters::SortOrder

    # Specifies the group ID to filter on.
    member group_id_filter : ::Array(AWS::MigrationHubStrategy::Group), "groupIdFilter"

    # The token from a previous call that you use to retrieve the next set
    # of results. For example, if a previous call to this action returned
    # 100 items, but you set `maxResults` to 10. You'll receive a set of 10
    # results along with a token. You then use the returned token to
    # retrieve the next set of 10.
    member next_token : ::String, "nextToken"

    # The maximum number of items to include in the response. The maximum
    # value is 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of servers with detailed information about each server.
    member server_infos : ::Array(AWS::MigrationHubStrategy::ServerDetail), "serverInfos"

    # The token you use to retrieve the next set of results, or null if
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Preferences for migrating an application to AWS.
  module ManagementPreference
    module Readers
      define_variant_readers(
        {as_aws_managed_resources, Variants::AwsManagedResources, AWS::MigrationHubStrategy::AwsManagedResources},
        {as_self_manage_resources, Variants::SelfManageResources, AWS::MigrationHubStrategy::SelfManageResources},
        {as_no_preference, Variants::NoPreference, AWS::MigrationHubStrategy::NoManagementPreference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates interest in solutions that are managed by AWS.
      class AwsManagedResources
        getter value : AWS::MigrationHubStrategy::AwsManagedResources

        def initialize(@value : AWS::MigrationHubStrategy::AwsManagedResources)
        end

        include Readers
        override_variant_reader(as_aws_managed_resources, AWS::MigrationHubStrategy::AwsManagedResources)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::AwsManagedResources.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates interest in managing your own resources on AWS.
      class SelfManageResources
        getter value : AWS::MigrationHubStrategy::SelfManageResources

        def initialize(@value : AWS::MigrationHubStrategy::SelfManageResources)
        end

        include Readers
        override_variant_reader(as_self_manage_resources, AWS::MigrationHubStrategy::SelfManageResources)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::SelfManageResources.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # No specific preference.
      class NoPreference
        getter value : AWS::MigrationHubStrategy::NoManagementPreference

        def initialize(@value : AWS::MigrationHubStrategy::NoManagementPreference)
        end

        include Readers
        override_variant_reader(as_no_preference, AWS::MigrationHubStrategy::NoManagementPreference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MigrationHubStrategy::NoManagementPreference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AwsManagedResources | Variants::SelfManageResources | Variants::NoPreference | Unknown

    define_variant_factories(
      {aws_managed_resources, AwsManagedResources, AWS::MigrationHubStrategy::AwsManagedResources},
      {self_manage_resources, SelfManageResources, AWS::MigrationHubStrategy::SelfManageResources},
      {no_preference, NoPreference, AWS::MigrationHubStrategy::NoManagementPreference},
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
                 when "awsManagedResources" then Variants::AwsManagedResources.new(pull)
                 when "selfManageResources" then Variants::SelfManageResources.new(pull)
                 when "noPreference"        then Variants::NoPreference.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ManagementPreference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ManagementPreference",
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
              in Variants::AwsManagedResources then "awsManagedResources"
              in Variants::SelfManageResources then "selfManageResources"
              in Variants::NoPreference        then "noPreference"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubStrategy::ManagementPreference::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubStrategy::ManagementPreference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubStrategy::ManagementPreference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubStrategy::ManagementPreference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubStrategy::ManagementPreference.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about the server's network for which the assessment was run.
  class NetworkInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the name of the interface of the server for which
    # the assessment was run.
    member interface_name : ::String, "interfaceName", required: true

    # **Required.**
    # Information about the IP address of the server for which the
    # assessment was run.
    member ip_address : ::String, "ipAddress", required: true

    # **Required.**
    # Information about the MAC address of the server for which the
    # assessment was run.
    member mac_address : ::String, "macAddress", required: true

    # **Required.**
    # Information about the subnet mask of the server for which the
    # assessment was run.
    member net_mask : ::String, "netMask", required: true

    define_shape_methods
  end

  # The object containing details about database migration preferences, when
  # you have no particular preference.
  class NoDatabaseMigrationPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target database engine for database migration preference that you
    # specify.
    member target_database_engine : ::Array((AWS::MigrationHubStrategy::TargetDatabaseEngine | ::String)), "targetDatabaseEngine", converter: ::JSON::ArrayConverter(AWS::MigrationHubStrategy::Converters::TargetDatabaseEngine), required: true

    define_shape_methods
  end

  # Object containing the choice of application destination that you
  # specify.
  class NoManagementPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The choice of application destination that you specify.
    member target_destination : ::Array((AWS::MigrationHubStrategy::NoPreferenceTargetDestination | ::String)), "targetDestination", converter: ::JSON::ArrayConverter(AWS::MigrationHubStrategy::Converters::NoPreferenceTargetDestination), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::NoPreferenceTargetDestination, NoPreferenceTargetDestination,
    {NoneSpecified, "None specified", ""},
    {AwsElasticBeanstalk, "AWS Elastic BeanStalk", ""},
    {AwsFargate, "AWS Fargate", ""},
    {AmazonElasticCloudCompute, "Amazon Elastic Cloud Compute (EC2)", ""},
    {AmazonElasticContainerService, "Amazon Elastic Container Service (ECS)", ""},
    {AmazonElasticKubernetesService, "Amazon Elastic Kubernetes Service (EKS)", ""},
  )

  # Information about the operating system.
  class OSInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the type of operating system.
    member type_ : (AWS::MigrationHubStrategy::OSType | ::String), "type", converter: AWS::MigrationHubStrategy::Converters::OSType

    # Information about the version of operating system.
    member version : ::String, "version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::OSType, OSType,
    {Linux, "LINUX", ""},
    {Windows, "WINDOWS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::OutputFormat, OutputFormat,
    {Excel, "Excel", ""},
    {Json, "Json", ""},
  )

  # Detailed information of the pipeline.
  class PipelineInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of pipeline.
    member pipeline_type : (AWS::MigrationHubStrategy::PipelineType | ::String), "pipelineType", converter: AWS::MigrationHubStrategy::Converters::PipelineType

    # The time when the pipeline info was configured.
    member pipeline_configuration_time_stamp : ::String, "pipelineConfigurationTimeStamp"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::PipelineType, PipelineType,
    {AzureDevops, "AZURE_DEVOPS", ""},
  )

  # Rank of business goals based on priority.
  class PrioritizeBusinessGoals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Rank of business goals based on priority.
    member business_goals : AWS::MigrationHubStrategy::BusinessGoals, "businessGoals"

    define_shape_methods
  end

  class PutPortfolioPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The rank of the business goals based on priority.
    member prioritize_business_goals : AWS::MigrationHubStrategy::PrioritizeBusinessGoals, "prioritizeBusinessGoals"

    # The transformation preferences for non-database applications.
    member application_preferences : AWS::MigrationHubStrategy::ApplicationPreferences, "applicationPreferences"

    # The transformation preferences for database applications.
    member database_preferences : AWS::MigrationHubStrategy::DatabasePreferences, "databasePreferences"

    # The classification for application component types.
    member application_mode : (AWS::MigrationHubStrategy::ApplicationMode | ::String), "applicationMode", converter: AWS::MigrationHubStrategy::Converters::ApplicationMode

    define_shape_methods
  end

  class PutPortfolioPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains detailed information about a recommendation report.
  class RecommendationReportDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the recommendation report generation task.
    member status : (AWS::MigrationHubStrategy::RecommendationReportStatus | ::String), "status", converter: AWS::MigrationHubStrategy::Converters::RecommendationReportStatus

    # The status message for recommendation report generation.
    member status_message : ::String, "statusMessage"

    # The time that the recommendation report generation task starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the recommendation report generation task completes.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::EpochSecondsConverter

    # The S3 bucket where the report file is located.
    member s3_bucket : ::String, "s3Bucket"

    # The Amazon S3 key name of the report file.
    member s3_keys : ::Array(::String), "s3Keys"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::RecommendationReportStatus, RecommendationReportStatus,
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
  )

  # Contains a recommendation set.
  class RecommendationSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target destination for the recommendation set.
    member transformation_tool : AWS::MigrationHubStrategy::TransformationTool, "transformationTool"

    # The recommended target destination.
    member target_destination : (AWS::MigrationHubStrategy::TargetDestination | ::String), "targetDestination", converter: AWS::MigrationHubStrategy::Converters::TargetDestination

    # The recommended strategy.
    member strategy : (AWS::MigrationHubStrategy::Strategy | ::String), "strategy", converter: AWS::MigrationHubStrategy::Converters::Strategy

    define_shape_methods
  end

  # Information about the server configured for source code analysis.
  class RemoteSourceCodeAnalysisServerInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the remote source code server was configured.
    member remote_source_code_analysis_server_configuration_timestamp : ::String, "remoteSourceCodeAnalysisServerConfigurationTimestamp"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified ID in the request is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ResourceSubType, ResourceSubType,
    {Database, "Database", ""},
    {Process, "Process", ""},
    {DatabaseProcess, "DatabaseProcess", ""},
  )

  # The error in server analysis.
  class Result
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error in server analysis.
    member analysis_type : (AWS::MigrationHubStrategy::AnalysisType | ::String), "analysisType", converter: AWS::MigrationHubStrategy::Converters::AnalysisType

    # The error in server analysis.
    member analysis_status : AWS::MigrationHubStrategy::AnalysisStatusUnion::Type, "analysisStatus", converter: AWS::MigrationHubStrategy::AnalysisStatusUnion

    # The error in server analysis.
    member status_message : ::String, "statusMessage"

    # The error in server analysis.
    member antipattern_report_result_list : ::Array(AWS::MigrationHubStrategy::AntipatternReportResult), "antipatternReportResultList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::RunTimeAnalyzerName, RunTimeAnalyzerName,
    {A2CAnalyzer, "A2C_ANALYZER", ""},
    {RehostAnalyzer, "REHOST_ANALYZER", ""},
    {EmpPaAnalyzer, "EMP_PA_ANALYZER", ""},
    {DatabaseAnalyzer, "DATABASE_ANALYZER", ""},
    {SctAnalyzer, "SCT_ANALYZER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::RunTimeAssessmentStatus, RunTimeAssessmentStatus,
    {DcToBeScheduled, "dataCollectionTaskToBeScheduled", ""},
    {DcReqSent, "dataCollectionTaskScheduled", ""},
    {DcStarted, "dataCollectionTaskStarted", ""},
    {DcStopped, "dataCollectionTaskStopped", ""},
    {DcSuccess, "dataCollectionTaskSuccess", ""},
    {DcFailed, "dataCollectionTaskFailed", ""},
    {DcPartialSuccess, "dataCollectionTaskPartialSuccess", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::RuntimeAnalysisStatus, RuntimeAnalysisStatus,
    {AnalysisToBeScheduled, "ANALYSIS_TO_BE_SCHEDULED", ""},
    {AnalysisStarted, "ANALYSIS_STARTED", ""},
    {AnalysisSuccess, "ANALYSIS_SUCCESS", ""},
    {AnalysisFailed, "ANALYSIS_FAILED", ""},
  )

  # Contains the S3 bucket name and the Amazon S3 key name.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 bucket name.
    member s3_bucket : ::String, "s3Bucket"

    # The Amazon S3 key name.
    member s3key : ::String, "s3key"

    define_shape_methods
  end

  # Self-managed resources.
  class SelfManageResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Self-managed resources target destination.
    member target_destination : ::Array((AWS::MigrationHubStrategy::SelfManageTargetDestination | ::String)), "targetDestination", converter: ::JSON::ArrayConverter(AWS::MigrationHubStrategy::Converters::SelfManageTargetDestination), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::SelfManageTargetDestination, SelfManageTargetDestination,
    {NoneSpecified, "None specified", ""},
    {AmazonElasticCloudCompute, "Amazon Elastic Cloud Compute (EC2)", ""},
    {AmazonElasticContainerService, "Amazon Elastic Container Service (ECS)", ""},
    {AmazonElasticKubernetesService, "Amazon Elastic Kubernetes Service (EKS)", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ServerCriteria, ServerCriteria,
    {NotDefined, "NOT_DEFINED", ""},
    {OsName, "OS_NAME", ""},
    {Strategy, "STRATEGY", ""},
    {Destination, "DESTINATION", ""},
    {ServerId, "SERVER_ID", ""},
    {AnalysisStatus, "ANALYSIS_STATUS", ""},
    {ErrorCategory, "ERROR_CATEGORY", ""},
  )

  # Detailed information about a server.
  class ServerDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The server ID.
    member id : ::String, "id"

    # The name of the server.
    member name : ::String, "name"

    # A set of recommendations.
    member recommendation_set : AWS::MigrationHubStrategy::RecommendationSet, "recommendationSet"

    # The status of assessment for the server.
    member data_collection_status : (AWS::MigrationHubStrategy::RunTimeAssessmentStatus | ::String), "dataCollectionStatus", converter: AWS::MigrationHubStrategy::Converters::RunTimeAssessmentStatus

    # A message about the status of data collection, which contains detailed
    # descriptions of any error messages.
    member status_message : ::String, "statusMessage"

    # A list of anti-pattern severity summaries.
    member list_antipattern_severity_summary : ::Array(AWS::MigrationHubStrategy::AntipatternSeveritySummary), "listAntipatternSeveritySummary"

    # System information about the server.
    member system_info : AWS::MigrationHubStrategy::SystemInfo, "systemInfo"

    # A list of strategy summaries.
    member application_component_strategy_summary : ::Array(AWS::MigrationHubStrategy::StrategySummary), "applicationComponentStrategySummary"

    # The S3 bucket name and Amazon S3 key name for anti-pattern report.
    member antipattern_report_s3_object : AWS::MigrationHubStrategy::S3Object, "antipatternReportS3Object"

    # The status of the anti-pattern report generation.
    member antipattern_report_status : (AWS::MigrationHubStrategy::AntipatternReportStatus | ::String), "antipatternReportStatus", converter: AWS::MigrationHubStrategy::Converters::AntipatternReportStatus

    # A message about the status of the anti-pattern report generation.
    member antipattern_report_status_message : ::String, "antipatternReportStatusMessage"

    # The type of server.
    member server_type : ::String, "serverType"

    # The timestamp of when the server was assessed.
    member last_analyzed_timestamp : ::Time, "lastAnalyzedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The error in server analysis.
    member server_error : AWS::MigrationHubStrategy::ServerError, "serverError"

    define_shape_methods
  end

  # The error in server analysis.
  class ServerError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error category of server analysis.
    member server_error_category : (AWS::MigrationHubStrategy::ServerErrorCategory | ::String), "serverErrorCategory", converter: AWS::MigrationHubStrategy::Converters::ServerErrorCategory

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ServerErrorCategory, ServerErrorCategory,
    {ConnectivityError, "CONNECTIVITY_ERROR", ""},
    {CredentialError, "CREDENTIAL_ERROR", ""},
    {PermissionError, "PERMISSION_ERROR", ""},
    {ArchitectureError, "ARCHITECTURE_ERROR", ""},
    {OtherError, "OTHER_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::ServerOsType, ServerOsType,
    {WindowsServer, "WindowsServer", ""},
    {AmazonLinux, "AmazonLinux", ""},
    {EndOfSupportWindowsServer, "EndOfSupportWindowsServer", ""},
    {Redhat, "Redhat", ""},
    {Other, "Other", ""},
  )

  # The status summary of the server analysis.
  class ServerStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the run time.
    member run_time_assessment_status : (AWS::MigrationHubStrategy::RunTimeAssessmentStatus | ::String), "runTimeAssessmentStatus", converter: AWS::MigrationHubStrategy::Converters::RunTimeAssessmentStatus

    # The number of servers successfully analyzed, partially successful or
    # failed analysis.
    member count : ::Int32, "count"

    define_shape_methods
  end

  # Contains information about a strategy recommendation for a server.
  class ServerStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Strategy recommendation for the server.
    member recommendation : AWS::MigrationHubStrategy::RecommendationSet, "recommendation"

    # The recommendation status of the strategy for the server.
    member status : (AWS::MigrationHubStrategy::StrategyRecommendation | ::String), "status", converter: AWS::MigrationHubStrategy::Converters::StrategyRecommendation

    # The number of application components with this strategy recommendation
    # running on the server.
    member number_of_application_components : ::Int32, "numberOfApplicationComponents"

    # Set to true if the recommendation is set as preferred.
    member is_preferred : ::Bool, "isPreferred"

    define_shape_methods
  end

  # Object containing details about the servers imported by Application
  # Discovery Service
  class ServerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of operating system for the servers.
    member server_os_type : (AWS::MigrationHubStrategy::ServerOsType | ::String), "ServerOsType", converter: AWS::MigrationHubStrategy::Converters::ServerOsType

    # Number of servers.
    member count : ::Int32, "count"

    define_shape_methods
  end

  struct ServiceLinkedRoleLockClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception to indicate that the service-linked role (SLR) is locked.
  class ServiceLinkedRoleLockClientException < ServiceError
    json_error ServiceLinkedRoleLockClientExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The AWS account has reached its quota of imports. Contact AWS Support to
  # increase the quota for this account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::Severity, Severity,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # Object containing source code information that is linked to an
  # application component.
  class SourceCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of repository to use for the source code.
    member version_control : (AWS::MigrationHubStrategy::VersionControl | ::String), "versionControl", converter: AWS::MigrationHubStrategy::Converters::VersionControl

    # The branch of the source code.
    member source_version : ::String, "sourceVersion"

    # The repository name for the source code.
    member location : ::String, "location"

    # The name of the project.
    member project_name : ::String, "projectName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::SourceCodeAnalyzerName, SourceCodeAnalyzerName,
    {CsharpAnalyzer, "CSHARP_ANALYZER", ""},
    {JavaAnalyzer, "JAVA_ANALYZER", ""},
    {BytecodeAnalyzer, "BYTECODE_ANALYZER", ""},
    {PortingAssistant, "PORTING_ASSISTANT", ""},
  )

  # Object containing source code information that is linked to an
  # application component.
  class SourceCodeRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository name for the source code.
    member repository : ::String, "repository"

    # The branch of the source code.
    member branch : ::String, "branch"

    # The type of repository to use for the source code.
    member version_control_type : ::String, "versionControlType"

    # The name of the project.
    member project_name : ::String, "projectName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::SrcCodeOrDbAnalysisStatus, SrcCodeOrDbAnalysisStatus,
    {AnalysisToBeScheduled, "ANALYSIS_TO_BE_SCHEDULED", ""},
    {AnalysisStarted, "ANALYSIS_STARTED", ""},
    {AnalysisSuccess, "ANALYSIS_SUCCESS", ""},
    {AnalysisFailed, "ANALYSIS_FAILED", ""},
    {AnalysisPartialSuccess, "ANALYSIS_PARTIAL_SUCCESS", ""},
    {Unconfigured, "UNCONFIGURED", ""},
    {Configured, "CONFIGURED", ""},
  )

  class StartAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 bucket used by the collectors to send analysis data to the
    # service. The bucket name must begin with `migrationhub-strategy-`.
    member s3bucket_for_analysis_data : ::String, "s3bucketForAnalysisData"

    # The S3 bucket where all the reports generated by the service are
    # stored. The bucket name must begin with `migrationhub-strategy-`.
    member s3bucket_for_report_data : ::String, "s3bucketForReportData"

    # List of criteria for assessment.
    member assessment_targets : ::Array(AWS::MigrationHubStrategy::AssessmentTarget), "assessmentTargets"

    # The data source type of an assessment to be started.
    member assessment_data_source_type : (AWS::MigrationHubStrategy::AssessmentDataSourceType | ::String), "assessmentDataSourceType", converter: AWS::MigrationHubStrategy::Converters::AssessmentDataSourceType

    define_shape_methods
  end

  class StartAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the assessment.
    member assessment_id : ::String, "assessmentId"

    define_shape_methods
  end

  class StartImportFileTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A descriptive name for the request.
    member name : ::String, "name", required: true

    # **Required.**
    # The S3 bucket where the import file is located. The bucket name is
    # required to begin with `migrationhub-strategy-`.
    member s3_bucket : ::String, "S3Bucket", required: true

    # **Required.**
    # The Amazon S3 key name of the import file.
    member s3key : ::String, "s3key", required: true

    # Specifies the source that the servers are coming from. By default,
    # Strategy Recommendations assumes that the servers specified in the
    # import file are available in AWS Application Discovery Service.
    member data_source_type : (AWS::MigrationHubStrategy::DataSourceType | ::String), "dataSourceType", converter: AWS::MigrationHubStrategy::Converters::DataSourceType

    # Groups the resources in the import file together with a unique name.
    # This ID can be as filter in `ListApplicationComponents` and
    # `ListServers`.
    member group_id : ::Array(AWS::MigrationHubStrategy::Group), "groupId"

    # The S3 bucket where Strategy Recommendations uploads import results.
    # The bucket name is required to begin with migrationhub-strategy-.
    member s3bucket_for_report_data : ::String, "s3bucketForReportData"

    define_shape_methods
  end

  class StartImportFileTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for a specific import task. The ID is unique within an AWS
    # account.
    member id : ::String, "id"

    define_shape_methods
  end

  class StartRecommendationReportGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The output format for the recommendation report file. The default
    # format is Microsoft Excel.
    member output_format : (AWS::MigrationHubStrategy::OutputFormat | ::String), "outputFormat", converter: AWS::MigrationHubStrategy::Converters::OutputFormat

    # Groups the resources in the recommendation report with a unique name.
    member group_id_filter : ::Array(AWS::MigrationHubStrategy::Group), "groupIdFilter"

    define_shape_methods
  end

  class StartRecommendationReportGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the recommendation report generation task.
    member id : ::String, "id"

    define_shape_methods
  end

  class StopAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `assessmentId` returned by StartAssessment.
    member assessment_id : ::String, "assessmentId", required: true

    define_shape_methods
  end

  class StopAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::Strategy, Strategy,
    {Rehost, "Rehost", ""},
    {Retirement, "Retirement", ""},
    {Refactor, "Refactor", ""},
    {Replatform, "Replatform", ""},
    {Retain, "Retain", ""},
    {Relocate, "Relocate", ""},
    {Repurchase, "Repurchase", ""},
  )

  # Information about all the available strategy options for migrating and
  # modernizing an application component.
  class StrategyOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Type of transformation. For example, Rehost, Replatform, and so on.
    member strategy : (AWS::MigrationHubStrategy::Strategy | ::String), "strategy", converter: AWS::MigrationHubStrategy::Converters::Strategy

    # The name of the tool that can be used to transform an application
    # component using this strategy.
    member tool_name : (AWS::MigrationHubStrategy::TransformationToolName | ::String), "toolName", converter: AWS::MigrationHubStrategy::Converters::TransformationToolName

    # Destination information about where the application component can
    # migrate to. For example, `EC2`, `ECS`, and so on.
    member target_destination : (AWS::MigrationHubStrategy::TargetDestination | ::String), "targetDestination", converter: AWS::MigrationHubStrategy::Converters::TargetDestination

    # Indicates if a specific strategy is preferred for the application
    # component.
    member is_preferred : ::Bool, "isPreferred"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::StrategyRecommendation, StrategyRecommendation,
    {Recommended, "recommended", ""},
    {ViableOption, "viableOption", ""},
    {NotRecommended, "notRecommended", ""},
    {Potential, "potential", ""},
  )

  # Object containing the summary of the strategy recommendations.
  class StrategySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of recommended strategy.
    member strategy : (AWS::MigrationHubStrategy::Strategy | ::String), "strategy", converter: AWS::MigrationHubStrategy::Converters::Strategy

    # The count of recommendations per strategy.
    member count : ::Int32, "count"

    define_shape_methods
  end

  # Information about the server that hosts application components.
  class SystemInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Operating system corresponding to a server.
    member os_info : AWS::MigrationHubStrategy::OSInfo, "osInfo"

    # File system type for the server.
    member file_system_type : ::String, "fileSystemType"

    # Networking information related to a server.
    member network_info_list : ::Array(AWS::MigrationHubStrategy::NetworkInfo), "networkInfoList"

    # CPU architecture type for the server.
    member cpu_architecture : ::String, "cpuArchitecture"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::TargetDatabaseEngine, TargetDatabaseEngine,
    {NoneSpecified, "None specified", ""},
    {AmazonAurora, "Amazon Aurora", ""},
    {AwsPostgresql, "AWS PostgreSQL", ""},
    {Mysql, "MySQL", ""},
    {MicrosoftSqlServer, "Microsoft SQL Server", ""},
    {OracleDatabase, "Oracle Database", ""},
    {MariaDb, "MariaDB", ""},
    {Sap, "SAP", ""},
    {Db2Luw, "Db2 LUW", ""},
    {MongoDb, "MongoDB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::TargetDestination, TargetDestination,
    {NoneSpecified, "None specified", ""},
    {AwsElasticBeanstalk, "AWS Elastic BeanStalk", ""},
    {AwsFargate, "AWS Fargate", ""},
    {AmazonElasticCloudCompute, "Amazon Elastic Cloud Compute (EC2)", ""},
    {AmazonElasticContainerService, "Amazon Elastic Container Service (ECS)", ""},
    {AmazonElasticKubernetesService, "Amazon Elastic Kubernetes Service (EKS)", ""},
    {AuroraMysql, "Aurora MySQL", ""},
    {AuroraPostgresql, "Aurora PostgreSQL", ""},
    {AmazonRdsMysql, "Amazon Relational Database Service on MySQL", ""},
    {AmazonRdsPostgresql, "Amazon Relational Database Service on PostgreSQL", ""},
    {AmazonDocumentdb, "Amazon DocumentDB", ""},
    {AmazonDynamodb, "Amazon DynamoDB", ""},
    {AmazonRds, "Amazon Relational Database Service", ""},
    {BabelfishAuroraPostgresql, "Babelfish for Aurora PostgreSQL", ""},
  )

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

  # Information of the transformation tool that can be used to migrate and
  # modernize the application.
  class TransformationTool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the tool.
    member name : (AWS::MigrationHubStrategy::TransformationToolName | ::String), "name", converter: AWS::MigrationHubStrategy::Converters::TransformationToolName

    # Description of the tool.
    member description : ::String, "description"

    # URL for installing the tool.
    member tranformation_tool_installation_link : ::String, "tranformationToolInstallationLink"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::TransformationToolName, TransformationToolName,
    {App2Container, "App2Container", ""},
    {PortingAssistant, "Porting Assistant For .NET", ""},
    {Emp, "End of Support Migration", ""},
    {Wwama, "Windows Web Application Migration Assistant", ""},
    {Mgn, "Application Migration Service", ""},
    {StrategyRecommendationSupport, "Strategy Recommendation Support", ""},
    {InPlaceOsUpgrade, "In Place Operating System Upgrade", ""},
    {Sct, "Schema Conversion Tool", ""},
    {Dms, "Database Migration Service", ""},
    {NativeSql, "Native SQL Server Backup/Restore", ""},
  )

  class UpdateApplicationComponentConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application component. The ID is unique within an AWS
    # account.
    member application_component_id : ::String, "applicationComponentId", required: true

    # Indicates whether the application component has been included for
    # server recommendation or not.
    member inclusion_status : (AWS::MigrationHubStrategy::InclusionStatus | ::String), "inclusionStatus", converter: AWS::MigrationHubStrategy::Converters::InclusionStatus

    # The preferred strategy options for the application component. Use
    # values from the GetApplicationComponentStrategies response.
    member strategy_option : AWS::MigrationHubStrategy::StrategyOption, "strategyOption"

    # The list of source code configurations to update for the application
    # component.
    member source_code_list : ::Array(AWS::MigrationHubStrategy::SourceCode), "sourceCodeList"

    # Database credentials.
    member secrets_manager_key : ::String, "secretsManagerKey"

    # Update the configuration request of an application component. If it is
    # set to true, the source code and/or database credentials are updated.
    # If it is set to false, the source code and/or database credentials are
    # updated and an analysis is initiated.
    member configure_only : ::Bool, "configureOnly"

    # The type of known component.
    member app_type : (AWS::MigrationHubStrategy::AppType | ::String), "appType", converter: AWS::MigrationHubStrategy::Converters::AppType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_component_id="
      @application_component_id.inspect(io)
      io << ", inclusion_status="
      @inclusion_status.inspect(io)
      io << ", strategy_option="
      @strategy_option.inspect(io)
      io << ", source_code_list="
      @source_code_list.inspect(io)
      io << ", secrets_manager_key="
      io << "[REDACTED]"
      io << ", configure_only="
      @configure_only.inspect(io)
      io << ", app_type="
      @app_type.inspect(io)
      io << ">"
    end
  end

  class UpdateApplicationComponentConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateServerConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the server.
    member server_id : ::String, "serverId", required: true

    # The preferred strategy options for the application component. See the
    # response from GetServerStrategies.
    member strategy_option : AWS::MigrationHubStrategy::StrategyOption, "strategyOption"

    define_shape_methods
  end

  class UpdateServerConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request body isn't valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Details about the server in vCenter.
  class VcenterBasedRemoteInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the remote server based on vCenter was last configured.
    member vcenter_configuration_time_stamp : ::String, "vcenterConfigurationTimeStamp"

    # The type of the operating system.
    member os_type : (AWS::MigrationHubStrategy::OSType | ::String), "osType", converter: AWS::MigrationHubStrategy::Converters::OSType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::VersionControl, VersionControl,
    {Github, "GITHUB", ""},
    {GithubEnterprise, "GITHUB_ENTERPRISE", ""},
    {AzureDevopsGit, "AZURE_DEVOPS_GIT", ""},
  )

  # Details about the version control configuration.
  class VersionControlInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of version control.
    member version_control_type : (AWS::MigrationHubStrategy::VersionControlType | ::String), "versionControlType", converter: AWS::MigrationHubStrategy::Converters::VersionControlType

    # The time when the version control system was last configured.
    member version_control_configuration_time_stamp : ::String, "versionControlConfigurationTimeStamp"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubStrategy::VersionControlType, VersionControlType,
    {Github, "GITHUB", ""},
    {GithubEnterprise, "GITHUB_ENTERPRISE", ""},
    {AzureDevopsGit, "AZURE_DEVOPS_GIT", ""},
  )
end
