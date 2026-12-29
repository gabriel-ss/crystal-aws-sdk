require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EntityResolution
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

  class AddPolicyStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that will be accessed
    # by the principal.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # A statement identifier that differentiates the statement from others
    # in the same policy.
    member statement_id : ::String, "statementId", ignore_serialize: true, required: true, http: {location: :label, wire: "statementId"}

    # **Required.**
    # Determines whether the permissions specified in the policy are to be
    # allowed (`Allow`) or denied (`Deny`).
    #
    # **Important:**
    #
    # If you set the value of the `effect` parameter to `Deny` for the
    # `AddPolicyStatement` operation, you must also set the value of the
    # `effect` parameter in the `policy` to `Deny` for the `PutPolicy`
    # operation.
    member effect : (AWS::EntityResolution::StatementEffect | ::String), "effect", converter: AWS::EntityResolution::Converters::StatementEffect, required: true

    # **Required.**
    # The action that the principal can use on the resource.
    #
    # For example, `entityresolution:GetIdMappingJob`,
    # `entityresolution:GetMatchingJob`.
    member action : ::Array(::String), "action", required: true

    # **Required.**
    # The Amazon Web Services service or Amazon Web Services account that
    # can access the resource defined as ARN.
    member principal : ::Array(::String), "principal", required: true

    # A set of condition keys that you can use in key policies.
    member condition : ::String, "condition"

    define_shape_methods
  end

  class AddPolicyStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that will be accessed
    # by the principal.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier for the current revision of the policy.
    member token : ::String, "token", required: true

    # The resource-based policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::AttributeMatchingModel, AttributeMatchingModel,
    {OneToOne, "ONE_TO_ONE", ""},
    {ManyToMany, "MANY_TO_MANY", ""},
  )

  class BatchDeleteUniqueIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # The input source for the batch delete unique ID operation.
    member input_source : ::String, "inputSource", ignore_serialize: true, http: {location: :header, wire: "inputSource"}

    # **Required.**
    # The unique IDs to delete.
    member unique_ids : ::Array(::String), "uniqueIds", ignore_serialize: true, required: true, http: {location: :header, wire: "uniqueIds", list: true}

    define_shape_methods
  end

  class BatchDeleteUniqueIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the batch delete unique ID operation.
    member status : (AWS::EntityResolution::DeleteUniqueIdStatus | ::String), "status", converter: AWS::EntityResolution::Converters::DeleteUniqueIdStatus, required: true

    # **Required.**
    # The errors from deleting multiple unique IDs.
    member errors : ::Array(AWS::EntityResolution::DeleteUniqueIdError), "errors", required: true

    # **Required.**
    # The unique IDs that were deleted.
    member deleted : ::Array(AWS::EntityResolution::DeletedUniqueId), "deleted", required: true

    # **Required.**
    # The unique IDs that were disconnected.
    member disconnected_unique_ids : ::Array(::String), "disconnectedUniqueIds", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request couldn't be processed because of conflict in the current
  # state of the resource. Example: Workflow already exists, Schema already
  # exists, Workflow is currently running, etc.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateIdMappingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow. There can't be multiple `IdMappingWorkflows`
    # with the same name.
    member workflow_name : ::String, "workflowName", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowInputSource), "inputSourceConfig", required: true

    # A list of `IdMappingWorkflowOutputSource` objects, each of which
    # contains fields `outputS3Path` and `KMSArn`.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowOutputSource), "outputSourceConfig"

    # **Required.**
    # An object which defines the ID mapping technique and any additional
    # configurations.
    member id_mapping_techniques : AWS::EntityResolution::IdMappingTechniques, "idMappingTechniques", required: true

    # The incremental run configuration for the ID mapping workflow.
    member incremental_run_config : AWS::EntityResolution::IdMappingIncrementalRunConfig, "incrementalRunConfig"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "roleArn"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateIdMappingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `IDMappingWorkflow`.
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowInputSource), "inputSourceConfig", required: true

    # **Required.**
    # An object which defines the ID mapping technique and any additional
    # configurations.
    member id_mapping_techniques : AWS::EntityResolution::IdMappingTechniques, "idMappingTechniques", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # A list of `IdMappingWorkflowOutputSource` objects, each of which
    # contains fields `outputS3Path` and `KMSArn`.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowOutputSource), "outputSourceConfig"

    # The incremental run configuration for the ID mapping workflow.
    member incremental_run_config : AWS::EntityResolution::IdMappingIncrementalRunConfig, "incrementalRunConfig"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "roleArn", default: ""

    define_shape_methods
  end

  class CreateIdNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", required: true

    # The description of the ID namespace.
    member description : ::String, "description"

    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdNamespaceInputSource), "inputSourceConfig"

    # Determines the properties of `IdMappingWorflow` where this
    # `IdNamespace` can be used as a `Source` or a `Target`.
    member id_mapping_workflow_properties : ::Array(AWS::EntityResolution::IdNamespaceIdMappingWorkflowProperties), "idMappingWorkflowProperties"

    # **Required.**
    # The type of ID namespace. There are two types: `SOURCE` and `TARGET`.
    #
    # The `SOURCE` contains configurations for `sourceId` data that will be
    # processed in an ID mapping workflow.
    #
    # The `TARGET` contains a configuration of `targetId` to which all
    # `sourceIds` will resolve to.
    member type_ : (AWS::EntityResolution::IdNamespaceType | ::String), "type", converter: AWS::EntityResolution::Converters::IdNamespaceType, required: true

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access the resources defined in this
    # `IdNamespace` on your behalf as part of the workflow run.
    member role_arn : ::String, "roleArn"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateIdNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ID namespace.
    member id_namespace_arn : ::String, "idNamespaceArn", required: true

    # **Required.**
    # The type of ID namespace. There are two types: `SOURCE` and `TARGET`.
    #
    # The `SOURCE` contains configurations for `sourceId` data that will be
    # processed in an ID mapping workflow.
    #
    # The `TARGET` contains a configuration of `targetId` to which all
    # `sourceIds` will resolve to.
    member type_ : (AWS::EntityResolution::IdNamespaceType | ::String), "type", converter: AWS::EntityResolution::Converters::IdNamespaceType, required: true

    # **Required.**
    # The timestamp of when the ID namespace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the ID namespace was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the ID namespace.
    member description : ::String, "description"

    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdNamespaceInputSource), "inputSourceConfig"

    # Determines the properties of `IdMappingWorkflow` where this
    # `IdNamespace` can be used as a `Source` or a `Target`.
    member id_mapping_workflow_properties : ::Array(AWS::EntityResolution::IdNamespaceIdMappingWorkflowProperties), "idMappingWorkflowProperties"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access the resources defined in
    # `inputSourceConfig` on your behalf as part of the workflow run.
    member role_arn : ::String, "roleArn"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateMatchingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow. There can't be multiple `MatchingWorkflows`
    # with the same name.
    member workflow_name : ::String, "workflowName", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::InputSource), "inputSourceConfig", required: true

    # **Required.**
    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path`, `applyNormalization`, `KMSArn`, and `output`.
    member output_source_config : ::Array(AWS::EntityResolution::OutputSource), "outputSourceConfig", required: true

    # **Required.**
    # An object which defines the `resolutionType` and the
    # `ruleBasedProperties`.
    member resolution_techniques : AWS::EntityResolution::ResolutionTechniques, "resolutionTechniques", required: true

    # Optional. An object that defines the incremental run type. This object
    # contains only the `incrementalRunType` field, which appears as
    # "Automatic" in the console.
    #
    # **Important:**
    #
    # For workflows where `resolutionType` is `PROVIDER`, incremental
    # processing is not supported.
    member incremental_run_config : AWS::EntityResolution::IncrementalRunConfig, "incrementalRunConfig"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "roleArn", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateMatchingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `MatchingWorkflow`.
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::InputSource), "inputSourceConfig", required: true

    # **Required.**
    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path`, `applyNormalization`, `KMSArn`, and `output`.
    member output_source_config : ::Array(AWS::EntityResolution::OutputSource), "outputSourceConfig", required: true

    # **Required.**
    # An object which defines the `resolutionType` and the
    # `ruleBasedProperties`.
    member resolution_techniques : AWS::EntityResolution::ResolutionTechniques, "resolutionTechniques", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "roleArn", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # An object which defines an incremental run type and has only
    # `incrementalRunType` as a field.
    member incremental_run_config : AWS::EntityResolution::IncrementalRunConfig, "incrementalRunConfig"

    define_shape_methods
  end

  class CreateSchemaMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schema. There can't be multiple `SchemaMappings` with
    # the same name.
    member schema_name : ::String, "schemaName", required: true

    # A description of the schema.
    member description : ::String, "description"

    # **Required.**
    # A list of `MappedInputFields`. Each `MappedInputField` corresponds to
    # a column the source data table, and contains column name plus
    # additional information that Entity Resolution uses for matching.
    member mapped_input_fields : ::Array(AWS::EntityResolution::SchemaInputAttribute), "mappedInputFields", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSchemaMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "schemaName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `SchemaMapping`.
    member schema_arn : ::String, "schemaArn", required: true

    # **Required.**
    # A description of the schema.
    member description : ::String, "description", required: true

    # **Required.**
    # A list of `MappedInputFields`. Each `MappedInputField` corresponds to
    # a column the source data table, and contains column name plus
    # additional information that Entity Resolution uses for matching.
    member mapped_input_fields : ::Array(AWS::EntityResolution::SchemaInputAttribute), "mappedInputFields", required: true

    define_shape_methods
  end

  # Specifies the configuration for integrating with Customer Profiles. This
  # configuration enables Entity Resolution to send matched output directly
  # to Customer Profiles instead of Amazon S3, creating a unified customer
  # view by automatically updating customer profiles based on match
  # clusters.
  class CustomerProfilesIntegrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Customer Profiles domain where
    # the matched output will be sent.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Customer Profiles object type
    # that defines the structure for the matched customer data.
    member object_type_arn : ::String, "objectTypeArn", required: true

    define_shape_methods
  end

  class DeleteIdMappingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow to be deleted.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    define_shape_methods
  end

  class DeleteIdMappingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A successful operation message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class DeleteIdNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceName"}

    define_shape_methods
  end

  class DeleteIdNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A successful operation message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class DeleteMatchingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow to be retrieved.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    define_shape_methods
  end

  class DeleteMatchingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A successful operation message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class DeletePolicyStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which the policy need to be deleted.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # A statement identifier that differentiates the statement from others
    # in the same policy.
    member statement_id : ::String, "statementId", ignore_serialize: true, required: true, http: {location: :label, wire: "statementId"}

    define_shape_methods
  end

  class DeletePolicyStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource for which the policy need to be deleted.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier for the deleted policy.
    member token : ::String, "token", required: true

    # The resource-based policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class DeleteSchemaMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schema to delete.
    member schema_name : ::String, "schemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "schemaName"}

    define_shape_methods
  end

  class DeleteSchemaMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A successful operation message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The error information provided when the delete unique ID operation
  # doesn't complete.
  class DeleteUniqueIdError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID that couldn't be deleted.
    member unique_id : ::String, "uniqueId", required: true

    # **Required.**
    # The error type for the delete unique ID operation.
    #
    # The `SERVICE_ERROR` value indicates that an internal service-side
    # problem occurred during the deletion operation.
    #
    # The `VALIDATION_ERROR` value indicates that the deletion operation
    # couldn't complete because of invalid input parameters or data.
    member error_type : (AWS::EntityResolution::DeleteUniqueIdErrorType | ::String), "errorType", converter: AWS::EntityResolution::Converters::DeleteUniqueIdErrorType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::DeleteUniqueIdErrorType, DeleteUniqueIdErrorType,
    {ServiceError, "SERVICE_ERROR", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::DeleteUniqueIdStatus, DeleteUniqueIdStatus,
    {Completed, "COMPLETED", ""},
    {Accepted, "ACCEPTED", ""},
  )

  # The deleted unique ID.
  class DeletedUniqueId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the deleted item.
    member unique_id : ::String, "uniqueId", required: true

    define_shape_methods
  end

  # An object containing an error message, if there was an error.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message from the job, if there is one.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  struct ExceedsLimitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the quota that has been breached.
    member quota_name : ::String, "quotaName"

    # The current quota value for the customers.
    member quota_value : ::Int32, "quotaValue"

    define_shape_methods
  end

  # The request was rejected because it attempted to create resources beyond
  # the current Entity Resolution account limits. The error message
  # describes the limit exceeded.
  class ExceedsLimitException < ServiceError
    json_error ExceedsLimitExceptionPayload, message: message, message_key: "message"
  end

  # The record that didn't generate a Match ID.
  class FailedRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input source ARN of the record that didn't generate a Match ID.
    member input_source_arn : ::String, "inputSourceARN", required: true

    # **Required.**
    # The unique ID of the record that didn't generate a Match ID.
    member unique_id : ::String, "uniqueId", required: true

    # **Required.**
    # The error message for the record that didn't generate a Match ID.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  class GenerateMatchIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule-based matching workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # **Required.**
    # The records to match.
    member records : ::Array(AWS::EntityResolution::Record), "records", required: true

    # The processing mode that determines how Match IDs are generated and
    # results are saved. Each mode provides different levels of accuracy,
    # response time, and completeness of results.
    #
    # If not specified, defaults to `CONSISTENT`.
    #
    # `CONSISTENT`: Performs immediate lookup and matching against all
    # existing records, with results saved synchronously. Provides highest
    # accuracy but slower response time.
    #
    # `EVENTUAL` (shown as *Background* in the console): Performs initial
    # match ID lookup or generation immediately, with record updates
    # processed asynchronously in the background. Offers faster initial
    # response time, with complete matching results available later in S3.
    #
    # `EVENTUAL_NO_LOOKUP` (shown as *Quick ID generation* in the console):
    # Generates new match IDs without checking existing matches, with
    # updates processed asynchronously. Provides fastest response time but
    # should only be used for records known to be unique.
    #
    # **Note:**
    #
    # Advanced matching workflows don't support the `processingType` field.
    member processing_type : (AWS::EntityResolution::ProcessingType | ::String), "processingType", converter: AWS::EntityResolution::Converters::ProcessingType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_name="
      @workflow_name.inspect(io)
      io << ", records="
      io << "[REDACTED]"
      io << ", processing_type="
      @processing_type.inspect(io)
      io << ">"
    end
  end

  class GenerateMatchIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match groups from the generated match ID.
    member match_groups : ::Array(AWS::EntityResolution::MatchGroup), "matchGroups", required: true

    # **Required.**
    # The records that didn't receive a generated Match ID.
    member failed_records : ::Array(AWS::EntityResolution::FailedRecord), "failedRecords", required: true

    define_shape_methods
  end

  class GetIdMappingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetIdMappingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The current status of the job.
    member status : (AWS::EntityResolution::JobStatus | ::String), "status", converter: AWS::EntityResolution::Converters::JobStatus, required: true

    # **Required.**
    # The time at which the job was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time at which the job has finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Metrics associated with the execution, specifically total records
    # processed, unique IDs generated, and records the execution skipped.
    member metrics : AWS::EntityResolution::IdMappingJobMetrics, "metrics"

    member error_details : AWS::EntityResolution::ErrorDetails, "errorDetails"

    # A list of `OutputSource` objects.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingJobOutputSource), "outputSourceConfig"

    # The job type of the ID mapping job.
    #
    # A value of `INCREMENTAL` indicates that only new or changed data was
    # processed since the last job run. This is the default job type if the
    # workflow was created with an `incrementalRunConfig`.
    #
    # A value of `BATCH` indicates that all data was processed from the
    # input source, regardless of previous job runs. This is the default job
    # type if the workflow wasn't created with an `incrementalRunConfig`.
    #
    # A value of `DELETE_ONLY` indicates that only deletion requests from
    # `BatchDeleteUniqueIds` were processed.
    member job_type : (AWS::EntityResolution::JobType | ::String), "jobType", converter: AWS::EntityResolution::Converters::JobType

    define_shape_methods
  end

  class GetIdMappingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    define_shape_methods
  end

  class GetIdMappingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `IdMappingWorkflow` .
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowInputSource), "inputSourceConfig", required: true

    # **Required.**
    # An object which defines the ID mapping technique and any additional
    # configurations.
    member id_mapping_techniques : AWS::EntityResolution::IdMappingTechniques, "idMappingTechniques", required: true

    # **Required.**
    # The timestamp of when the workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the workflow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the workflow.
    member description : ::String, "description"

    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path` and `KMSArn`.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowOutputSource), "outputSourceConfig"

    # The incremental run configuration for the ID mapping workflow.
    member incremental_run_config : AWS::EntityResolution::IdMappingIncrementalRunConfig, "incrementalRunConfig"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf.
    member role_arn : ::String, "roleArn", default: ""

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetIdNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceName"}

    define_shape_methods
  end

  class GetIdNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ID namespace.
    member id_namespace_arn : ::String, "idNamespaceArn", required: true

    # **Required.**
    # The type of ID namespace. There are two types: `SOURCE` and `TARGET`.
    #
    # The `SOURCE` contains configurations for `sourceId` data that will be
    # processed in an ID mapping workflow.
    #
    # The `TARGET` contains a configuration of `targetId` to which all
    # `sourceIds` will resolve to.
    member type_ : (AWS::EntityResolution::IdNamespaceType | ::String), "type", converter: AWS::EntityResolution::Converters::IdNamespaceType, required: true

    # **Required.**
    # The timestamp of when the ID namespace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the ID namespace was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the ID namespace.
    member description : ::String, "description"

    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdNamespaceInputSource), "inputSourceConfig"

    # Determines the properties of `IdMappingWorkflow` where this
    # `IdNamespace` can be used as a `Source` or a `Target`.
    member id_mapping_workflow_properties : ::Array(AWS::EntityResolution::IdNamespaceIdMappingWorkflowProperties), "idMappingWorkflowProperties"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access the resources defined in this
    # `IdNamespace` on your behalf as part of a workflow run.
    member role_arn : ::String, "roleArn"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetMatchIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # **Required.**
    # The record to fetch the Match ID for.
    member record : ::Hash(::String, ::String), "record", required: true

    # Normalizes the attributes defined in the schema in the input data. For
    # example, if an attribute has an `AttributeType` of `PHONE_NUMBER`, and
    # the data in the input table is in a format of 1234567890, Entity
    # Resolution will normalize this field in the output to (123)-456-7890.
    member apply_normalization : ::Bool, "applyNormalization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_name="
      @workflow_name.inspect(io)
      io << ", record="
      io << "[REDACTED]"
      io << ", apply_normalization="
      @apply_normalization.inspect(io)
      io << ">"
    end
  end

  class GetMatchIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifiers for this group of match records.
    member match_id : ::String, "matchId"

    # The rule the record matched on.
    member match_rule : ::String, "matchRule"

    define_shape_methods
  end

  class GetMatchingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetMatchingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the matching job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The current status of the job.
    member status : (AWS::EntityResolution::JobStatus | ::String), "status", converter: AWS::EntityResolution::Converters::JobStatus, required: true

    # **Required.**
    # The time at which the job was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time at which the job has finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Metrics associated with the execution, specifically total records
    # processed, unique IDs generated, and records the execution skipped.
    member metrics : AWS::EntityResolution::JobMetrics, "metrics"

    # An object containing an error message, if there was an error.
    member error_details : AWS::EntityResolution::ErrorDetails, "errorDetails"

    # A list of `OutputSource` objects.
    member output_source_config : ::Array(AWS::EntityResolution::JobOutputSource), "outputSourceConfig"

    define_shape_methods
  end

  class GetMatchingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    define_shape_methods
  end

  class GetMatchingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `MatchingWorkflow`.
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::InputSource), "inputSourceConfig", required: true

    # **Required.**
    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path`, `applyNormalization`, `KMSArn`, and `output`.
    member output_source_config : ::Array(AWS::EntityResolution::OutputSource), "outputSourceConfig", required: true

    # **Required.**
    # An object which defines the `resolutionType` and the
    # `ruleBasedProperties`.
    member resolution_techniques : AWS::EntityResolution::ResolutionTechniques, "resolutionTechniques", required: true

    # **Required.**
    # The timestamp of when the workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the workflow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf.
    member role_arn : ::String, "roleArn", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # An object which defines an incremental run type and has only
    # `incrementalRunType` as a field.
    member incremental_run_config : AWS::EntityResolution::IncrementalRunConfig, "incrementalRunConfig"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which the policy
    # need to be returned.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Entity Resolution resource ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier for the current revision of the policy.
    member token : ::String, "token", required: true

    # The resource-based policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetProviderServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provider. This name is typically the company name.
    member provider_name : ::String, "providerName", ignore_serialize: true, required: true, http: {location: :label, wire: "providerName"}

    # **Required.**
    # The ARN (Amazon Resource Name) of the product that the provider
    # service provides.
    member provider_service_name : ::String, "providerServiceName", ignore_serialize: true, required: true, http: {location: :label, wire: "providerServiceName"}

    define_shape_methods
  end

  class GetProviderServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the provider. This name is typically the company name.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # The name of the product that the provider service provides.
    member provider_service_name : ::String, "providerServiceName", required: true

    # **Required.**
    # The display name of the provider service.
    member provider_service_display_name : ::String, "providerServiceDisplayName", required: true

    # **Required.**
    # The type of provider service.
    member provider_service_type : (AWS::EntityResolution::ServiceType | ::String), "providerServiceType", converter: AWS::EntityResolution::Converters::ServiceType, required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the provider service.
    member provider_service_arn : ::String, "providerServiceArn", required: true

    # **Required.**
    # The required configuration fields to use with the provider service.
    member provider_endpoint_configuration : AWS::EntityResolution::ProviderEndpointConfiguration::Type, "providerEndpointConfiguration", converter: AWS::EntityResolution::ProviderEndpointConfiguration, required: true

    # **Required.**
    # Specifies whether output data from the provider is anonymized. A value
    # of `TRUE` means the output will be anonymized and you can't relate the
    # data that comes back from the provider to the identifying input. A
    # value of `FALSE` means the output won't be anonymized and you can
    # relate the data that comes back from the provider to your source data.
    member anonymized_output : ::Bool, "anonymizedOutput", required: true

    # **Required.**
    # The definition of the provider entity output.
    member provider_entity_output_definition : ::AWS::Document, "providerEntityOutputDefinition", required: true

    # The definition of the provider configuration.
    member provider_configuration_definition : ::AWS::Document, "providerConfigurationDefinition"

    # The provider configuration required for different ID namespace types.
    member provider_id_name_space_configuration : AWS::EntityResolution::ProviderIdNameSpaceConfiguration, "providerIdNameSpaceConfiguration"

    # Provider service job configurations.
    member provider_job_configuration : ::AWS::Document, "providerJobConfiguration"

    # The Amazon Web Services accounts and the S3 permissions that are
    # required by some providers to create an S3 bucket for intermediate
    # data storage.
    member provider_intermediate_data_access_configuration : AWS::EntityResolution::ProviderIntermediateDataAccessConfiguration, "providerIntermediateDataAccessConfiguration"

    # Input schema for the provider service.
    member provider_component_schema : AWS::EntityResolution::ProviderComponentSchema, "providerComponentSchema"

    define_shape_methods
  end

  class GetSchemaMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schema to be retrieved.
    member schema_name : ::String, "schemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "schemaName"}

    define_shape_methods
  end

  class GetSchemaMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "schemaName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the SchemaMapping.
    member schema_arn : ::String, "schemaArn", required: true

    # **Required.**
    # A list of `MappedInputFields`. Each `MappedInputField` corresponds to
    # a column the source data table, and contains column name plus
    # additional information Entity Resolution uses for matching.
    member mapped_input_fields : ::Array(AWS::EntityResolution::SchemaInputAttribute), "mappedInputFields", required: true

    # **Required.**
    # The timestamp of when the `SchemaMapping` was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the `SchemaMapping` was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies whether the schema mapping has been applied to a workflow.
    member has_workflows : ::Bool, "hasWorkflows", required: true

    # A description of the schema.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Incremental run configuration for an ID mapping workflow.
  class IdMappingIncrementalRunConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The incremental run type for an ID mapping workflow.
    #
    # It takes only one value: `ON_DEMAND`. This setting runs the ID mapping
    # workflow when it's manually triggered through the `StartIdMappingJob`
    # API.
    member incremental_run_type : (AWS::EntityResolution::IdMappingIncrementalRunType | ::String), "incrementalRunType", converter: AWS::EntityResolution::Converters::IdMappingIncrementalRunType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::IdMappingIncrementalRunType, IdMappingIncrementalRunType,
    {OnDemand, "ON_DEMAND", ""},
  )

  # An object that contains metrics about an ID mapping job, including
  # counts of input records, processed records, and mapped records between
  # source and target identifiers.
  class IdMappingJobMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of records that were input for processing.
    member input_records : ::Int32, "inputRecords"

    # The total number of records that were processed.
    member total_records_processed : ::Int32, "totalRecordsProcessed"

    # The total number of records that did not get processed.
    member records_not_processed : ::Int32, "recordsNotProcessed"

    # The number of records processed that were marked for deletion in the
    # input file using the DELETE schema mapping field. These are the
    # records to be removed from the ID mapping table.
    member delete_records_processed : ::Int32, "deleteRecordsProcessed"

    # The total number of records that were mapped.
    member total_mapped_records : ::Int32, "totalMappedRecords"

    # The total number of mapped source records.
    member total_mapped_source_records : ::Int32, "totalMappedSourceRecords"

    # The total number of distinct mapped target records.
    member total_mapped_target_records : ::Int32, "totalMappedTargetRecords"

    # The number of de-duplicated processed records across all runs,
    # excluding deletion-related records. Duplicates are determined by the
    # field marked as UNIQUE_ID in your schema mapping. Records sharing the
    # same value in this field are considered duplicates. For example, if
    # you specified "customer_id" as a UNIQUE_ID field and had three records
    # with the same customer_id value, they would count as one unique record
    # in this metric.
    member unique_records_loaded : ::Int32, "uniqueRecordsLoaded"

    # The number of new mapped records.
    member new_mapped_records : ::Int32, "newMappedRecords"

    # The number of new source records mapped.
    member new_mapped_source_records : ::Int32, "newMappedSourceRecords"

    # The number of new mapped target records.
    member new_mapped_target_records : ::Int32, "newMappedTargetRecords"

    # The number of new unique records processed in the current job run,
    # after removing duplicates. This metric excludes deletion-related
    # records. Duplicates are determined by the field marked as UNIQUE_ID in
    # your schema mapping. Records sharing the same value in this field are
    # considered duplicates. For example, if your current run processes five
    # new records with the same UNIQUE_ID value, they would count as one new
    # unique record in this metric.
    member new_unique_records_loaded : ::Int32, "newUniqueRecordsLoaded"

    # The number of mapped records removed.
    member mapped_records_removed : ::Int32, "mappedRecordsRemoved"

    # The number of source records removed due to ID mapping.
    member mapped_source_records_removed : ::Int32, "mappedSourceRecordsRemoved"

    # The number of mapped target records removed.
    member mapped_target_records_removed : ::Int32, "mappedTargetRecordsRemoved"

    define_shape_methods
  end

  # An object containing `KMSArn`, `outputS3Path`, and `roleARN`.
  class IdMappingJobOutputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf as part of workflow execution.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The S3 path to which Entity Resolution will write the output table.
    member output_s3_path : ::String, "outputS3Path", required: true

    # Customer KMS ARN for encryption at rest. If not provided, system will
    # use an Entity Resolution managed KMS key.
    member kms_arn : ::String, "KMSArn"

    define_shape_methods
  end

  # An object that defines the list of matching rules to run in an ID
  # mapping workflow.
  class IdMappingRuleBasedProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The set of rules you can use in an ID mapping workflow. The
    # limitations specified for the source or target to define the match
    # rules must be compatible.
    member rule_definition_type : (AWS::EntityResolution::IdMappingWorkflowRuleDefinitionType | ::String), "ruleDefinitionType", converter: AWS::EntityResolution::Converters::IdMappingWorkflowRuleDefinitionType, required: true

    # **Required.**
    # The comparison type. You can either choose `ONE_TO_ONE` or
    # `MANY_TO_MANY` as the `attributeMatchingModel`.
    #
    # If you choose `ONE_TO_ONE`, the system can only match attributes if
    # the sub-types are an exact match. For example, for the `Email`
    # attribute type, the system will only consider it a match if the value
    # of the `Email` field of Profile A matches the value of the `Email`
    # field of Profile B.
    #
    # If you choose `MANY_TO_MANY`, the system can match attributes across
    # the sub-types of an attribute type. For example, if the value of the
    # `Email` field of Profile A matches the value of the `BusinessEmail`
    # field of Profile B, the two profiles are matched on the `Email`
    # attribute type.
    member attribute_matching_model : (AWS::EntityResolution::AttributeMatchingModel | ::String), "attributeMatchingModel", converter: AWS::EntityResolution::Converters::AttributeMatchingModel, required: true

    # **Required.**
    # The type of matching record that is allowed to be used in an ID
    # mapping workflow.
    #
    # If the value is set to `ONE_SOURCE_TO_ONE_TARGET`, only one record in
    # the source can be matched to the same record in the target.
    #
    # If the value is set to `MANY_SOURCE_TO_ONE_TARGET`, multiple records
    # in the source can be matched to one record in the target.
    member record_matching_model : (AWS::EntityResolution::RecordMatchingModel | ::String), "recordMatchingModel", converter: AWS::EntityResolution::Converters::RecordMatchingModel, required: true

    # The rules that can be used for ID mapping.
    member rules : ::Array(AWS::EntityResolution::Rule), "rules"

    define_shape_methods
  end

  # An object which defines the ID mapping technique and any additional
  # configurations.
  class IdMappingTechniques
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of ID mapping.
    member id_mapping_type : (AWS::EntityResolution::IdMappingType | ::String), "idMappingType", converter: AWS::EntityResolution::Converters::IdMappingType, required: true

    # An object which defines any additional configurations required by
    # rule-based matching.
    member rule_based_properties : AWS::EntityResolution::IdMappingRuleBasedProperties, "ruleBasedProperties"

    # An object which defines any additional configurations required by the
    # provider service.
    member provider_properties : AWS::EntityResolution::ProviderProperties, "providerProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::IdMappingType, IdMappingType,
    {Provider, "PROVIDER", ""},
    {RuleBased, "RULE_BASED", ""},
  )

  # An object containing `inputSourceARN`, `schemaName`, and `type`.
  class IdMappingWorkflowInputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Glue table Amazon Resource Name (ARN) or a matching workflow ARN
    # for the input source table.
    member input_source_arn : ::String, "inputSourceARN", required: true

    # The name of the schema to be retrieved.
    member schema_name : ::String, "schemaName"

    # The type of ID namespace. There are two types: `SOURCE` and `TARGET`.
    #
    # The `SOURCE` contains configurations for `sourceId` data that will be
    # processed in an ID mapping workflow.
    #
    # The `TARGET` contains a configuration of `targetId` which all
    # `sourceIds` will resolve to.
    member type_ : (AWS::EntityResolution::IdNamespaceType | ::String), "type", converter: AWS::EntityResolution::Converters::IdNamespaceType

    define_shape_methods
  end

  # The output source for the ID mapping workflow.
  class IdMappingWorkflowOutputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 path to which Entity Resolution will write the output table.
    member output_s3_path : ::String, "outputS3Path", required: true

    # Customer KMS ARN for encryption at rest. If not provided, system will
    # use an Entity Resolution managed KMS key.
    member kms_arn : ::String, "KMSArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::IdMappingWorkflowRuleDefinitionType, IdMappingWorkflowRuleDefinitionType,
    {Source, "SOURCE", ""},
    {Target, "TARGET", ""},
  )

  # A list of `IdMappingWorkflowSummary` objects, each of which contain the
  # fields `WorkflowName`, `WorkflowArn`, `CreatedAt`, and `UpdatedAt`.
  class IdMappingWorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `IdMappingWorkflow`.
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # The timestamp of when the workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the workflow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The settings for the ID namespace for the ID mapping workflow job.
  class IdNamespaceIdMappingWorkflowMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of ID mapping.
    member id_mapping_type : (AWS::EntityResolution::IdMappingType | ::String), "idMappingType", converter: AWS::EntityResolution::Converters::IdMappingType, required: true

    define_shape_methods
  end

  # An object containing `idMappingType`, `providerProperties`, and
  # `ruleBasedProperties`.
  class IdNamespaceIdMappingWorkflowProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of ID mapping.
    member id_mapping_type : (AWS::EntityResolution::IdMappingType | ::String), "idMappingType", converter: AWS::EntityResolution::Converters::IdMappingType, required: true

    # An object which defines any additional configurations required by
    # rule-based matching.
    member rule_based_properties : AWS::EntityResolution::NamespaceRuleBasedProperties, "ruleBasedProperties"

    # An object which defines any additional configurations required by the
    # provider service.
    member provider_properties : AWS::EntityResolution::NamespaceProviderProperties, "providerProperties"

    define_shape_methods
  end

  # An object containing `inputSourceARN` and `schemaName`.
  class IdNamespaceInputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Glue table Amazon Resource Name (ARN) or a matching workflow ARN
    # for the input source table.
    member input_source_arn : ::String, "inputSourceARN", required: true

    # The name of the schema.
    member schema_name : ::String, "schemaName"

    define_shape_methods
  end

  # A summary of ID namespaces.
  class IdNamespaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ID namespace.
    member id_namespace_arn : ::String, "idNamespaceArn", required: true

    # **Required.**
    # The type of ID namespace. There are two types: `SOURCE` and `TARGET`.
    #
    # The `SOURCE` contains configurations for `sourceId` data that will be
    # processed in an ID mapping workflow.
    #
    # The `TARGET` contains a configuration of `targetId` which all
    # `sourceIds` will resolve to.
    member type_ : (AWS::EntityResolution::IdNamespaceType | ::String), "type", converter: AWS::EntityResolution::Converters::IdNamespaceType, required: true

    # **Required.**
    # The timestamp of when the ID namespace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the ID namespace was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the ID namespace.
    member description : ::String, "description"

    # An object which defines any additional configurations required by the
    # ID mapping workflow.
    member id_mapping_workflow_properties : ::Array(AWS::EntityResolution::IdNamespaceIdMappingWorkflowMetadata), "idMappingWorkflowProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::IdNamespaceType, IdNamespaceType,
    {Source, "SOURCE", ""},
    {Target, "TARGET", ""},
  )

  # Optional. An object that defines the incremental run type. This object
  # contains only the `incrementalRunType` field, which appears as
  # "Automatic" in the console.
  #
  # **Important:**
  #
  # For workflows where `resolutionType` is `PROVIDER`, incremental
  # processing is not supported.
  class IncrementalRunConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of incremental run. The only valid value is `IMMEDIATE`. This
    # appears as "Automatic" in the console.
    #
    # **Important:**
    #
    # For workflows where `resolutionType` is `PROVIDER`, incremental
    # processing is not supported.
    member incremental_run_type : (AWS::EntityResolution::IncrementalRunType | ::String), "incrementalRunType", converter: AWS::EntityResolution::Converters::IncrementalRunType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::IncrementalRunType, IncrementalRunType,
    {Immediate, "IMMEDIATE", ""},
  )

  # An object containing `inputSourceARN`, `schemaName`, and
  # `applyNormalization`.
  class InputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Glue table Amazon Resource Name (ARN) for the input source table.
    member input_source_arn : ::String, "inputSourceARN", required: true

    # **Required.**
    # The name of the schema to be retrieved.
    member schema_name : ::String, "schemaName", required: true

    # Normalizes the attributes defined in the schema in the input data. For
    # example, if an attribute has an `AttributeType` of `PHONE_NUMBER`, and
    # the data in the input table is in a format of 1234567890, Entity
    # Resolution will normalize this field in the output to (123)-456-7890.
    member apply_normalization : ::Bool, "applyNormalization"

    define_shape_methods
  end

  # The Amazon S3 location that temporarily stores your data while it
  # processes. Your information won't be saved permanently.
  class IntermediateSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location (bucket and prefix). For example:
    # `s3://provider_bucket/DOC-EXAMPLE-BUCKET`
    member intermediate_s3_path : ::String, "intermediateS3Path", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception occurs when there is an internal failure in the Entity
  # Resolution service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # An object containing `inputRecords`, `totalRecordsProcessed`,
  # `matchIDs`, and `recordsNotProcessed`.
  class JobMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of input records.
    member input_records : ::Int32, "inputRecords"

    # The total number of records processed.
    member total_records_processed : ::Int32, "totalRecordsProcessed"

    # The total number of records that did not get processed.
    member records_not_processed : ::Int32, "recordsNotProcessed"

    # The number of records processed that were marked for deletion
    # (`DELETE` = True) in the input file. This metric tracks records
    # flagged for removal during the job execution.
    member delete_records_processed : ::Int32, "deleteRecordsProcessed"

    # The total number of `matchID`s generated.
    member match_i_ds : ::Int32, "matchIDs"

    define_shape_methods
  end

  # An object containing `KMSArn`, `outputS3Path`, and `roleArn`.
  class JobOutputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf as part of workflow execution.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The S3 path to which Entity Resolution will write the output table.
    member output_s3_path : ::String, "outputS3Path", required: true

    # Customer KMS ARN for encryption at rest. If not provided, system will
    # use an Entity Resolution managed KMS key.
    member kms_arn : ::String, "KMSArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::JobStatus, JobStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Queued, "QUEUED", ""},
  )

  # An object containing the `jobId`, `status`, `startTime`, and `endTime`
  # of a job.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The current status of the job.
    member status : (AWS::EntityResolution::JobStatus | ::String), "status", converter: AWS::EntityResolution::Converters::JobStatus, required: true

    # **Required.**
    # The time at which the job was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time at which the job has finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::JobType, JobType,
    {Batch, "BATCH", ""},
    {Incremental, "INCREMENTAL", ""},
    {DeleteOnly, "DELETE_ONLY", ""},
  )

  class ListIdMappingJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow to be retrieved.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIdMappingJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `JobSummary` objects.
    member jobs : ::Array(AWS::EntityResolution::JobSummary), "jobs"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIdMappingWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIdMappingWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `IdMappingWorkflowSummary` objects.
    member workflow_summaries : ::Array(AWS::EntityResolution::IdMappingWorkflowSummary), "workflowSummaries"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIdNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of `IdNamespace` objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIdNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `IdNamespaceSummaries` objects.
    member id_namespace_summaries : ::Array(AWS::EntityResolution::IdNamespaceSummary), "idNamespaceSummaries"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMatchingJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow to be retrieved.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMatchingJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `JobSummary` objects, each of which contain the ID, status,
    # start time, and end time of a job.
    member jobs : ::Array(AWS::EntityResolution::JobSummary), "jobs"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMatchingWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMatchingWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `MatchingWorkflowSummary` objects, each of which contain the
    # fields `workflowName`, `workflowArn`, `resolutionType`, `createdAt`,
    # and `updatedAt`.
    member workflow_summaries : ::Array(AWS::EntityResolution::MatchingWorkflowSummary), "workflowSummaries"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProviderServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The name of the provider. This name is typically the company name.
    member provider_name : ::String, "providerName", ignore_serialize: true, http: {location: :query, wire: "providerName"}

    define_shape_methods
  end

  class ListProviderServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ProviderServices` objects.
    member provider_service_summaries : ::Array(AWS::EntityResolution::ProviderServiceSummary), "providerServiceSummaries"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSchemaMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of objects returned per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSchemaMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `SchemaMappingSummary` objects, each of which contain the
    # fields `SchemaName`, `SchemaArn`, `CreatedAt`, `UpdatedAt`.
    member schema_list : ::Array(AWS::EntityResolution::SchemaMappingSummary), "schemaList"

    # The pagination token from the previous API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which you want to view tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # The match group.
  class MatchGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The matched records.
    member records : ::Array(AWS::EntityResolution::MatchedRecord), "records", required: true

    # **Required.**
    # The match ID.
    member match_id : ::String, "matchId", required: true

    # **Required.**
    # The match rule of the match group.
    member match_rule : ::String, "matchRule", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::MatchPurpose, MatchPurpose,
    {IdentifierGeneration, "IDENTIFIER_GENERATION", ""},
    {Indexing, "INDEXING", ""},
  )

  # The matched record.
  class MatchedRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input source ARN of the matched record.
    member input_source_arn : ::String, "inputSourceARN", required: true

    # **Required.**
    # The record ID of the matched record.
    member record_id : ::String, "recordId", required: true

    define_shape_methods
  end

  # An object that contains configuration settings for the matching process
  # in a rule-based matching workflow.
  class MatchingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables transitive matching for the rule-based matching workflow. When
    # enabled, records that match through different rules are grouped
    # together into the same match group.
    member enable_transitive_matching : ::Bool, "enableTransitiveMatching"

    define_shape_methods
  end

  # A list of `MatchingWorkflowSummary` objects, each of which contain the
  # fields `workflowName`, `workflowArn`, `resolutionType`, `createdAt`,
  # `updatedAt`.
  class MatchingWorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `MatchingWorkflow`.
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # The timestamp of when the workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the workflow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The method that has been specified for data matching, either using
    # matching provided by Entity Resolution or through a provider service.
    member resolution_type : (AWS::EntityResolution::ResolutionType | ::String), "resolutionType", converter: AWS::EntityResolution::Converters::ResolutionType, required: true

    define_shape_methods
  end

  # An object containing `providerConfiguration` and `providerServiceArn`.
  class NamespaceProviderProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider service.
    member provider_service_arn : ::String, "providerServiceArn", required: true

    # An object which defines any additional configurations required by the
    # provider service.
    member provider_configuration : ::AWS::Document, "providerConfiguration"

    define_shape_methods
  end

  # The rule-based properties of an ID namespace. These properties define
  # how the ID namespace can be used in an ID mapping workflow.
  class NamespaceRuleBasedProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The rules for the ID namespace.
    member rules : ::Array(AWS::EntityResolution::Rule), "rules"

    # The sets of rules you can use in an ID mapping workflow. The
    # limitations specified for the source and target must be compatible.
    member rule_definition_types : ::Array((AWS::EntityResolution::IdMappingWorkflowRuleDefinitionType | ::String)), "ruleDefinitionTypes", converter: ::JSON::ArrayConverter(AWS::EntityResolution::Converters::IdMappingWorkflowRuleDefinitionType)

    # The comparison type. You can either choose `ONE_TO_ONE` or
    # `MANY_TO_MANY` as the `attributeMatchingModel`.
    #
    # If you choose `ONE_TO_ONE`, the system can only match attributes if
    # the sub-types are an exact match. For example, for the `Email`
    # attribute type, the system will only consider it a match if the value
    # of the `Email` field of Profile A matches the value of the `Email`
    # field of Profile B.
    #
    # If you choose `MANY_TO_MANY`, the system can match attributes across
    # the sub-types of an attribute type. For example, if the value of the
    # `Email` field of Profile A matches the value of `BusinessEmail` field
    # of Profile B, the two profiles are matched on the `Email` attribute
    # type.
    member attribute_matching_model : (AWS::EntityResolution::AttributeMatchingModel | ::String), "attributeMatchingModel", converter: AWS::EntityResolution::Converters::AttributeMatchingModel

    # The type of matching record that is allowed to be used in an ID
    # mapping workflow.
    #
    # If the value is set to `ONE_SOURCE_TO_ONE_TARGET`, only one record in
    # the source is matched to one record in the target.
    #
    # If the value is set to `MANY_SOURCE_TO_ONE_TARGET`, all matching
    # records in the source are matched to one record in the target.
    member record_matching_models : ::Array((AWS::EntityResolution::RecordMatchingModel | ::String)), "recordMatchingModels", converter: ::JSON::ArrayConverter(AWS::EntityResolution::Converters::RecordMatchingModel)

    define_shape_methods
  end

  # A list of `OutputAttribute` objects, each of which have the fields
  # `Name` and `Hashed`. Each of these objects selects a column to be
  # included in the output table, and whether the values of the column
  # should be hashed.
  class OutputAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name of a column to be written to the output. This must be an
    # `InputField` name in the schema mapping.
    member name : ::String, "name", required: true

    # Enables the ability to hash the column values in the output.
    member hashed : ::Bool, "hashed"

    define_shape_methods
  end

  # A list of `OutputAttribute` objects, each of which have the fields
  # `Name` and `Hashed`. Each of these objects selects a column to be
  # included in the output table, and whether the values of the column
  # should be hashed.
  class OutputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of `OutputAttribute` objects, each of which have the fields
    # `Name` and `Hashed`. Each of these objects selects a column to be
    # included in the output table, and whether the values of the column
    # should be hashed.
    member output : ::Array(AWS::EntityResolution::OutputAttribute), "output", required: true

    # Customer KMS ARN for encryption at rest. If not provided, system will
    # use an Entity Resolution managed KMS key.
    member kms_arn : ::String, "KMSArn"

    # The S3 path to which Entity Resolution will write the output table.
    member output_s3_path : ::String, "outputS3Path", default: ""

    # Normalizes the attributes defined in the schema in the input data. For
    # example, if an attribute has an `AttributeType` of `PHONE_NUMBER`, and
    # the data in the input table is in a format of 1234567890, Entity
    # Resolution will normalize this field in the output to (123)-456-7890.
    member apply_normalization : ::Bool, "applyNormalization"

    # Specifies the Customer Profiles integration configuration for sending
    # matched output directly to Customer Profiles. When configured, Entity
    # Resolution automatically creates and updates customer profiles based
    # on match clusters, eliminating the need for manual Amazon S3
    # integration setup.
    member customer_profiles_integration_config : AWS::EntityResolution::CustomerProfilesIntegrationConfig, "customerProfilesIntegrationConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::ProcessingType, ProcessingType,
    {Consistent, "CONSISTENT", ""},
    {Eventual, "EVENTUAL", ""},
    {EventualNoLookup, "EVENTUAL_NO_LOOKUP", ""},
  )

  # The input schema supported by provider service.
  class ProviderComponentSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Input schema for the provider service.
    member schemas : ::Array(::Array(::String)), "schemas"

    # The provider schema attributes.
    member provider_schema_attributes : ::Array(AWS::EntityResolution::ProviderSchemaAttribute), "providerSchemaAttributes"

    define_shape_methods
  end

  # The required configuration fields to use with the provider service.
  module ProviderEndpointConfiguration
    module Readers
      define_variant_readers(
        {as_marketplace_configuration, Variants::MarketplaceConfiguration, AWS::EntityResolution::ProviderMarketplaceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifiers of the provider service, from Data Exchange.
      class MarketplaceConfiguration
        getter value : AWS::EntityResolution::ProviderMarketplaceConfiguration

        def initialize(@value : AWS::EntityResolution::ProviderMarketplaceConfiguration)
        end

        include Readers
        override_variant_reader(as_marketplace_configuration, AWS::EntityResolution::ProviderMarketplaceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::EntityResolution::ProviderMarketplaceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MarketplaceConfiguration | Unknown

    define_variant_factories(
      {marketplace_configuration, MarketplaceConfiguration, AWS::EntityResolution::ProviderMarketplaceConfiguration},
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
                 when "marketplaceConfiguration" then Variants::MarketplaceConfiguration.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderEndpointConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderEndpointConfiguration",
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
              in Variants::MarketplaceConfiguration then "marketplaceConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("EntityResolution::ProviderEndpointConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::EntityResolution::ProviderEndpointConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::EntityResolution::ProviderEndpointConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::EntityResolution::ProviderEndpointConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::EntityResolution::ProviderEndpointConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The provider configuration required for different ID namespace types.
  class ProviderIdNameSpaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the ID namespace.
    member description : ::String, "description"

    # Configurations required for the target ID namespace.
    member provider_target_configuration_definition : ::AWS::Document, "providerTargetConfigurationDefinition"

    # Configurations required for the source ID namespace.
    member provider_source_configuration_definition : ::AWS::Document, "providerSourceConfigurationDefinition"

    define_shape_methods
  end

  # The required configuration fields to give intermediate access to a
  # provider service.
  class ProviderIntermediateDataAccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account that provider can use to read or write
    # data into the customer's intermediate S3 bucket.
    member aws_account_ids : ::Array(::String), "awsAccountIds"

    # The S3 bucket actions that the provider requires permission for.
    member required_bucket_actions : ::Array(::String), "requiredBucketActions"

    define_shape_methods
  end

  # The identifiers of the provider service, from Data Exchange.
  class ProviderMarketplaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dataset ID on Data Exchange.
    member data_set_id : ::String, "dataSetId", required: true

    # **Required.**
    # The revision ID on Data Exchange.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The asset ID on Data Exchange.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The listing ID on Data Exchange.
    member listing_id : ::String, "listingId", required: true

    define_shape_methods
  end

  # An object containing the `providerServiceARN`,
  # `intermediateSourceConfiguration`, and `providerConfiguration`.
  class ProviderProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the provider service.
    member provider_service_arn : ::String, "providerServiceArn", required: true

    # The required configuration fields to use with the provider service.
    member provider_configuration : ::AWS::Document, "providerConfiguration"

    # The Amazon S3 location that temporarily stores your data while it
    # processes. Your information won't be saved permanently.
    member intermediate_source_configuration : AWS::EntityResolution::IntermediateSourceConfiguration, "intermediateSourceConfiguration"

    define_shape_methods
  end

  # The provider schema attribute.
  class ProviderSchemaAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name.
    member field_name : ::String, "fieldName", required: true

    # **Required.**
    # The type of the provider schema attribute.
    #
    # LiveRamp supports: `NAME` | `NAME_FIRST` | `NAME_MIDDLE` | `NAME_LAST`
    # | `ADDRESS` | `ADDRESS_STREET1` | `ADDRESS_STREET2` |
    # `ADDRESS_STREET3` | `ADDRESS_CITY` | `ADDRESS_STATE` |
    # `ADDRESS_COUNTRY` | `ADDRESS_POSTALCODE` | `PHONE` | `PHONE_NUMBER` |
    # `EMAIL_ADDRESS` | `UNIQUE_ID` | `PROVIDER_ID`
    #
    # TransUnion supports: `NAME` | `NAME_FIRST` | `NAME_LAST` | `ADDRESS` |
    # `ADDRESS_CITY` | `ADDRESS_STATE` | `ADDRESS_COUNTRY` |
    # `ADDRESS_POSTALCODE` | `PHONE_NUMBER` | `EMAIL_ADDRESS` | `UNIQUE_ID`
    # | `DATE` | `IPV4` | `IPV6` | `MAID`
    #
    # Unified ID 2.0 supports: `PHONE_NUMBER` | `EMAIL_ADDRESS` |
    # `UNIQUE_ID`
    member type_ : (AWS::EntityResolution::SchemaAttributeType | ::String), "type", converter: AWS::EntityResolution::Converters::SchemaAttributeType, required: true

    # The sub type of the provider schema attribute.
    member sub_type : ::String, "subType"

    # The hashing attribute of the provider schema.
    member hashing : ::Bool, "hashing"

    define_shape_methods
  end

  # A list of `ProviderService` objects, each of which contain the fields
  # `providerName`, `providerServiceArn`, `providerServiceName`, and
  # `providerServiceType`.
  class ProviderServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `providerService`.
    member provider_service_arn : ::String, "providerServiceArn", required: true

    # **Required.**
    # The name of the provider. This name is typically the company name.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # The display name of the provider service.
    member provider_service_display_name : ::String, "providerServiceDisplayName", required: true

    # **Required.**
    # The name of the product that the provider service provides.
    member provider_service_name : ::String, "providerServiceName", required: true

    # **Required.**
    # The type of provider service.
    member provider_service_type : (AWS::EntityResolution::ServiceType | ::String), "providerServiceType", converter: AWS::EntityResolution::Converters::ServiceType, required: true

    define_shape_methods
  end

  class PutPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which the policy
    # needs to be updated.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # A unique identifier for the current revision of the policy.
    member token : ::String, "token"

    # **Required.**
    # The resource-based policy.
    #
    # **Important:**
    #
    # If you set the value of the `effect` parameter in the `policy` to
    # `Deny` for the `PutPolicy` operation, you must also set the value of
    # the `effect` parameter to `Deny` for the `AddPolicyStatement`
    # operation.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Entity Resolution resource ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier for the current revision of the policy.
    member token : ::String, "token", required: true

    # The resource-based policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  # The record.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input source ARN of the record.
    member input_source_arn : ::String, "inputSourceARN", required: true

    # **Required.**
    # The unique ID of the record.
    member unique_id : ::String, "uniqueId", required: true

    # **Required.**
    # The record's attribute map.
    member record_attribute_map : ::Hash(::String, ::String), "recordAttributeMap", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_source_arn="
      @input_source_arn.inspect(io)
      io << ", unique_id="
      @unique_id.inspect(io)
      io << ", record_attribute_map="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::RecordMatchingModel, RecordMatchingModel,
    {OneSourceToOneTarget, "ONE_SOURCE_TO_ONE_TARGET", ""},
    {ManySourceToOneTarget, "MANY_SOURCE_TO_ONE_TARGET", ""},
  )

  # An object which defines the `resolutionType` and the
  # `ruleBasedProperties`.
  class ResolutionTechniques
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of matching workflow to create. Specify one of the following
    # types:
    #
    # - `RULE_MATCHING`: Match records using configurable rule-based
    #   criteria
    # - `ML_MATCHING`: Match records using machine learning models
    # - `PROVIDER`: Match records using a third-party matching provider
    member resolution_type : (AWS::EntityResolution::ResolutionType | ::String), "resolutionType", converter: AWS::EntityResolution::Converters::ResolutionType, required: true

    # An object which defines the list of matching rules to run and has a
    # field `rules`, which is a list of rule objects.
    member rule_based_properties : AWS::EntityResolution::RuleBasedProperties, "ruleBasedProperties"

    # An object containing the `rules` for a matching workflow.
    member rule_condition_properties : AWS::EntityResolution::RuleConditionProperties, "ruleConditionProperties"

    # Specifies whether real-time matching is enabled for the rule-based
    # matching workflow. When you enable real-time matching, you can use the
    # `GenerateMatchId` operation with the workflow.
    member enable_real_time_matching : ::Bool, "enableRealTimeMatching"

    # The properties of the provider service.
    member provider_properties : AWS::EntityResolution::ProviderProperties, "providerProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::ResolutionType, ResolutionType,
    {RuleMatching, "RULE_MATCHING", ""},
    {MlMatching, "ML_MATCHING", ""},
    {Provider, "PROVIDER", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource couldn't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object containing the `ruleName` and `matchingKeys`.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the matching rule.
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # A list of `MatchingKeys`. The `MatchingKeys` must have been defined in
    # the `SchemaMapping`. Two records are considered to match according to
    # this rule if all of the `MatchingKeys` match.
    member matching_keys : ::Array(::String), "matchingKeys", required: true

    define_shape_methods
  end

  # An object which defines the list of matching rules to run in a matching
  # workflow.
  class RuleBasedProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of `Rule` objects, each of which have fields `RuleName` and
    # `MatchingKeys`.
    member rules : ::Array(AWS::EntityResolution::Rule), "rules", required: true

    # **Required.**
    # The comparison type. You can choose `ONE_TO_ONE` or `MANY_TO_MANY` as
    # the `attributeMatchingModel`.
    #
    # If you choose `ONE_TO_ONE`, the system can only match attributes if
    # the sub-types are an exact match. For example, for the `Email`
    # attribute type, the system will only consider it a match if the value
    # of the `Email` field of Profile A matches the value of the `Email`
    # field of Profile B.
    #
    # If you choose `MANY_TO_MANY`, the system can match attributes across
    # the sub-types of an attribute type. For example, if the value of the
    # `Email` field of Profile A and the value of `BusinessEmail` field of
    # Profile B matches, the two profiles are matched on the `Email`
    # attribute type.
    member attribute_matching_model : (AWS::EntityResolution::AttributeMatchingModel | ::String), "attributeMatchingModel", converter: AWS::EntityResolution::Converters::AttributeMatchingModel, required: true

    # An indicator of whether to generate IDs and index the data or not.
    #
    # If you choose `IDENTIFIER_GENERATION`, the process generates IDs and
    # indexes the data.
    #
    # If you choose `INDEXING`, the process indexes the data without
    # generating IDs.
    member match_purpose : (AWS::EntityResolution::MatchPurpose | ::String), "matchPurpose", converter: AWS::EntityResolution::Converters::MatchPurpose

    define_shape_methods
  end

  # An object that defines the `ruleCondition` and the `ruleName` to use in
  # a matching workflow.
  class RuleCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the matching rule.
    #
    # For example: `Rule1`
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # A statement that specifies the conditions for a matching rule.
    #
    # If your data is accurate, use an Exact matching function: `Exact` or
    # `ExactManyToMany`.
    #
    # If your data has variations in spelling or pronunciation, use a Fuzzy
    # matching function: `Cosine`, `Levenshtein`, or `Soundex`.
    #
    # Use operators if you want to combine (`AND`), separate (`OR`), or
    # group matching functions `(...)`.
    #
    # For example: `(Cosine(a, 10) AND Exact(b, true)) OR ExactManyToMany(c,
    # d)`
    member condition : ::String, "condition", required: true

    define_shape_methods
  end

  # The properties of a rule condition that provides the ability to use more
  # complex syntax.
  class RuleConditionProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of rule objects, each of which have fields `ruleName` and
    # `condition`.
    member rules : ::Array(AWS::EntityResolution::RuleCondition), "rules", required: true

    # An object that contains configuration settings for the matching
    # process.
    member matching_config : AWS::EntityResolution::MatchingConfig, "matchingConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::SchemaAttributeType, SchemaAttributeType,
    {Name, "NAME", ""},
    {NameFirst, "NAME_FIRST", ""},
    {NameMiddle, "NAME_MIDDLE", ""},
    {NameLast, "NAME_LAST", ""},
    {Address, "ADDRESS", ""},
    {AddressStreet1, "ADDRESS_STREET1", ""},
    {AddressStreet2, "ADDRESS_STREET2", ""},
    {AddressStreet3, "ADDRESS_STREET3", ""},
    {AddressCity, "ADDRESS_CITY", ""},
    {AddressState, "ADDRESS_STATE", ""},
    {AddressCountry, "ADDRESS_COUNTRY", ""},
    {AddressPostalcode, "ADDRESS_POSTALCODE", ""},
    {Phone, "PHONE", ""},
    {PhoneNumber, "PHONE_NUMBER", ""},
    {PhoneCountrycode, "PHONE_COUNTRYCODE", ""},
    {EmailAddress, "EMAIL_ADDRESS", ""},
    {UniqueId, "UNIQUE_ID", ""},
    {Date, "DATE", ""},
    {String, "STRING", ""},
    {ProviderId, "PROVIDER_ID", ""},
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
    {Maid, "MAID", ""},
  )

  # A configuration object for defining input data fields in Entity
  # Resolution. The `SchemaInputAttribute` specifies how individual fields
  # in your input data should be processed and matched.
  class SchemaInputAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string containing the field name.
    member field_name : ::String, "fieldName", required: true

    # **Required.**
    # The type of the attribute, selected from a list of values.
    #
    # LiveRamp supports: `NAME` | `NAME_FIRST` | `NAME_MIDDLE` | `NAME_LAST`
    # | `ADDRESS` | `ADDRESS_STREET1` | `ADDRESS_STREET2` |
    # `ADDRESS_STREET3` | `ADDRESS_CITY` | `ADDRESS_STATE` |
    # `ADDRESS_COUNTRY` | `ADDRESS_POSTALCODE` | `PHONE` | `PHONE_NUMBER` |
    # `EMAIL_ADDRESS` | `UNIQUE_ID` | `PROVIDER_ID`
    #
    # TransUnion supports: `NAME` | `NAME_FIRST` | `NAME_LAST` | `ADDRESS` |
    # `ADDRESS_CITY` | `ADDRESS_STATE` | `ADDRESS_COUNTRY` |
    # `ADDRESS_POSTALCODE` | `PHONE_NUMBER` | `EMAIL_ADDRESS` | `UNIQUE_ID`
    # | `IPV4` | `IPV6` | `MAID`
    #
    # Unified ID 2.0 supports: `PHONE_NUMBER` | `EMAIL_ADDRESS` |
    # `UNIQUE_ID`
    #
    # **Note:**
    #
    # Normalization is only supported for `NAME`, `ADDRESS`, `PHONE`, and
    # `EMAIL_ADDRESS`.
    #
    # If you want to normalize `NAME_FIRST`, `NAME_MIDDLE`, and `NAME_LAST`,
    # you must group them by assigning them to the `NAME` `groupName`.
    #
    # If you want to normalize `ADDRESS_STREET1`, `ADDRESS_STREET2`,
    # `ADDRESS_STREET3`, `ADDRESS_CITY`, `ADDRESS_STATE`, `ADDRESS_COUNTRY`,
    # and `ADDRESS_POSTALCODE`, you must group them by assigning them to the
    # `ADDRESS` `groupName`.
    #
    # If you want to normalize `PHONE_NUMBER` and `PHONE_COUNTRYCODE`, you
    # must group them by assigning them to the `PHONE` `groupName`.
    member type_ : (AWS::EntityResolution::SchemaAttributeType | ::String), "type", converter: AWS::EntityResolution::Converters::SchemaAttributeType, required: true

    # A string that instructs Entity Resolution to combine several columns
    # into a unified column with the identical attribute type.
    #
    # For example, when working with columns such as `NAME_FIRST`,
    # `NAME_MIDDLE`, and `NAME_LAST`, assigning them a common `groupName`
    # will prompt Entity Resolution to concatenate them into a single value.
    member group_name : ::String, "groupName"

    # A key that allows grouping of multiple input attributes into a unified
    # matching group.
    #
    # For example, consider a scenario where the source table contains
    # various addresses, such as `business_address` and `shipping_address`.
    # By assigning a `matchKey` called `address` to both attributes, Entity
    # Resolution will match records across these fields to create a
    # consolidated matching group.
    #
    # If no `matchKey` is specified for a column, it won't be utilized for
    # matching purposes but will still be included in the output table.
    member match_key : ::String, "matchKey"

    # The subtype of the attribute, selected from a list of values.
    member sub_type : ::String, "subType"

    # Indicates if the column values are hashed in the schema input.
    #
    # If the value is set to `TRUE`, the column values are hashed.
    #
    # If the value is set to `FALSE`, the column values are cleartext.
    member hashed : ::Bool, "hashed"

    define_shape_methods
  end

  # An object containing `schemaName`, `schemaArn`, `createdAt`,
  # `updatedAt`, and `hasWorkflows`.
  class SchemaMappingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "schemaName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `SchemaMapping`.
    member schema_arn : ::String, "schemaArn", required: true

    # **Required.**
    # The timestamp of when the `SchemaMapping` was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the `SchemaMapping` was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies whether the schema mapping has been applied to a workflow.
    member has_workflows : ::Bool, "hasWorkflows", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::ServiceType, ServiceType,
    {Assignment, "ASSIGNMENT", ""},
    {IdMapping, "ID_MAPPING", ""},
  )

  class StartIdMappingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ID mapping job to be retrieved.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # A list of `OutputSource` objects.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingJobOutputSource), "outputSourceConfig"

    # The job type for the ID mapping job.
    #
    # If the `jobType` value is set to `INCREMENTAL`, only new or changed
    # data is processed since the last job run. This is the default value if
    # the `CreateIdMappingWorkflow` API is configured with an
    # `incrementalRunConfig`.
    #
    # If the `jobType` value is set to `BATCH`, all data is processed from
    # the input source, regardless of previous job runs. This is the default
    # value if the `CreateIdMappingWorkflow` API isn't configured with an
    # `incrementalRunConfig`.
    #
    # If the `jobType` value is set to `DELETE_ONLY`, only deletion requests
    # from `BatchDeleteUniqueIds` are processed.
    member job_type : (AWS::EntityResolution::JobType | ::String), "jobType", converter: AWS::EntityResolution::Converters::JobType

    define_shape_methods
  end

  class StartIdMappingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", required: true

    # A list of `OutputSource` objects.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingJobOutputSource), "outputSourceConfig"

    # The job type for the started ID mapping job.
    #
    # A value of `INCREMENTAL` indicates that only new or changed data was
    # processed since the last job run. This is the default job type if the
    # workflow was created with an `incrementalRunConfig`.
    #
    # A value of `BATCH` indicates that all data was processed from the
    # input source, regardless of previous job runs. This is the default job
    # type if the workflow wasn't created with an `incrementalRunConfig`.
    #
    # A value of `DELETE_ONLY` indicates that only deletion requests from
    # `BatchDeleteUniqueIds` were processed.
    member job_type : (AWS::EntityResolution::JobType | ::String), "jobType", converter: AWS::EntityResolution::Converters::JobType

    define_shape_methods
  end

  class StartMatchingJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the matching job to be retrieved.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    define_shape_methods
  end

  class StartMatchingJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::EntityResolution::StatementEffect, StatementEffect,
    {Allow, "Allow", ""},
    {Deny, "Deny", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which you want to view tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags used to organize, track, or control access for this resource.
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

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which you want to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIdMappingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # A description of the workflow.
    member description : ::String, "description"

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowInputSource), "inputSourceConfig", required: true

    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path` and `KMSArn`.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowOutputSource), "outputSourceConfig"

    # **Required.**
    # An object which defines the ID mapping technique and any additional
    # configurations.
    member id_mapping_techniques : AWS::EntityResolution::IdMappingTechniques, "idMappingTechniques", required: true

    # The incremental run configuration for the update ID mapping workflow.
    member incremental_run_config : AWS::EntityResolution::IdMappingIncrementalRunConfig, "incrementalRunConfig"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateIdMappingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf.
    member workflow_arn : ::String, "workflowArn", required: true

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowInputSource), "inputSourceConfig", required: true

    # **Required.**
    # An object which defines the ID mapping technique and any additional
    # configurations.
    member id_mapping_techniques : AWS::EntityResolution::IdMappingTechniques, "idMappingTechniques", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path` and `KMSArn`.
    member output_source_config : ::Array(AWS::EntityResolution::IdMappingWorkflowOutputSource), "outputSourceConfig"

    # The incremental run configuration for the update ID mapping workflow
    # output.
    member incremental_run_config : AWS::EntityResolution::IdMappingIncrementalRunConfig, "incrementalRunConfig"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access Amazon Web Services resources on your
    # behalf.
    member role_arn : ::String, "roleArn", default: ""

    define_shape_methods
  end

  class UpdateIdNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "idNamespaceName"}

    # The description of the ID namespace.
    member description : ::String, "description"

    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdNamespaceInputSource), "inputSourceConfig"

    # Determines the properties of `IdMappingWorkflow` where this
    # `IdNamespace` can be used as a `Source` or a `Target`.
    member id_mapping_workflow_properties : ::Array(AWS::EntityResolution::IdNamespaceIdMappingWorkflowProperties), "idMappingWorkflowProperties"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access the resources defined in this
    # `IdNamespace` on your behalf as part of a workflow run.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateIdNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ID namespace.
    member id_namespace_name : ::String, "idNamespaceName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ID namespace.
    member id_namespace_arn : ::String, "idNamespaceArn", required: true

    # **Required.**
    # The type of ID namespace. There are two types: `SOURCE` and `TARGET`.
    #
    # The `SOURCE` contains configurations for `sourceId` data that will be
    # processed in an ID mapping workflow.
    #
    # The `TARGET` contains a configuration of `targetId` to which all
    # `sourceIds` will resolve to.
    member type_ : (AWS::EntityResolution::IdNamespaceType | ::String), "type", converter: AWS::EntityResolution::Converters::IdNamespaceType, required: true

    # **Required.**
    # The timestamp of when the ID namespace was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the ID namespace was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the ID namespace.
    member description : ::String, "description"

    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::IdNamespaceInputSource), "inputSourceConfig"

    # Determines the properties of `IdMappingWorkflow` where this
    # `IdNamespace` can be used as a `Source` or a `Target`.
    member id_mapping_workflow_properties : ::Array(AWS::EntityResolution::IdNamespaceIdMappingWorkflowProperties), "idMappingWorkflowProperties"

    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to access the resources defined in this
    # `IdNamespace` on your behalf as part of a workflow run.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateMatchingWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow to be retrieved.
    member workflow_name : ::String, "workflowName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowName"}

    # A description of the workflow.
    member description : ::String, "description"

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::InputSource), "inputSourceConfig", required: true

    # **Required.**
    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path`, `applyNormalization`, `KMSArn`, and `output`.
    member output_source_config : ::Array(AWS::EntityResolution::OutputSource), "outputSourceConfig", required: true

    # **Required.**
    # An object which defines the `resolutionType` and the
    # `ruleBasedProperties`.
    member resolution_techniques : AWS::EntityResolution::ResolutionTechniques, "resolutionTechniques", required: true

    # Optional. An object that defines the incremental run type. This object
    # contains only the `incrementalRunType` field, which appears as
    # "Automatic" in the console.
    #
    # **Important:**
    #
    # For workflows where `resolutionType` is `PROVIDER`, incremental
    # processing is not supported.
    member incremental_run_config : AWS::EntityResolution::IncrementalRunConfig, "incrementalRunConfig"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class UpdateMatchingWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow.
    member workflow_name : ::String, "workflowName", required: true

    # **Required.**
    # A list of `InputSource` objects, which have the fields
    # `InputSourceARN` and `SchemaName`.
    member input_source_config : ::Array(AWS::EntityResolution::InputSource), "inputSourceConfig", required: true

    # **Required.**
    # A list of `OutputSource` objects, each of which contains fields
    # `outputS3Path`, `applyNormalization`, `KMSArn`, and `output`.
    member output_source_config : ::Array(AWS::EntityResolution::OutputSource), "outputSourceConfig", required: true

    # **Required.**
    # An object which defines the `resolutionType` and the
    # `ruleBasedProperties`.
    member resolution_techniques : AWS::EntityResolution::ResolutionTechniques, "resolutionTechniques", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role. Entity Resolution
    # assumes this role to create resources on your behalf as part of
    # workflow execution.
    member role_arn : ::String, "roleArn", required: true

    # A description of the workflow.
    member description : ::String, "description"

    # An object which defines an incremental run type and has only
    # `incrementalRunType` as a field.
    member incremental_run_config : AWS::EntityResolution::IncrementalRunConfig, "incrementalRunConfig"

    define_shape_methods
  end

  class UpdateSchemaMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schema. There can't be multiple `SchemaMappings` with
    # the same name.
    member schema_name : ::String, "schemaName", ignore_serialize: true, required: true, http: {location: :label, wire: "schemaName"}

    # A description of the schema.
    member description : ::String, "description"

    # **Required.**
    # A list of `MappedInputFields`. Each `MappedInputField` corresponds to
    # a column the source data table, and contains column name plus
    # additional information that Entity Resolution uses for matching.
    member mapped_input_fields : ::Array(AWS::EntityResolution::SchemaInputAttribute), "mappedInputFields", required: true

    define_shape_methods
  end

  class UpdateSchemaMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema.
    member schema_name : ::String, "schemaName", required: true

    # **Required.**
    # The ARN (Amazon Resource Name) that Entity Resolution generated for
    # the `SchemaMapping`.
    member schema_arn : ::String, "schemaArn", required: true

    # **Required.**
    # A list of `MappedInputFields`. Each `MappedInputField` corresponds to
    # a column the source data table, and contains column name plus
    # additional information that Entity Resolution uses for matching.
    member mapped_input_fields : ::Array(AWS::EntityResolution::SchemaInputAttribute), "mappedInputFields", required: true

    # A description of the schema.
    member description : ::String, "description"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by Entity
  # Resolution.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
