require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MedicalImaging
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The user does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is invalid or malformed.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Copy the destination image set.
  class CopyDestinationImageSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The image set identifier for the destination image set.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The latest version identifier for the destination image set.
    member latest_version_id : ::String, "latestVersionId", required: true

    define_shape_methods
  end

  # Copy the image set properties of the destination image set.
  class CopyDestinationImageSetProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image set identifier of the copied image set properties.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The latest version identifier for the destination image set
    # properties.
    member latest_version_id : ::String, "latestVersionId", required: true

    # The image set state of the destination image set properties.
    member image_set_state : (AWS::MedicalImaging::ImageSetState | ::String), "imageSetState", converter: AWS::MedicalImaging::Converters::ImageSetState

    # The image set workflow status of the destination image set properties.
    member image_set_workflow_status : (AWS::MedicalImaging::ImageSetWorkflowStatus | ::String), "imageSetWorkflowStatus", converter: AWS::MedicalImaging::Converters::ImageSetWorkflowStatus

    # The timestamp when the destination image set properties were created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the destination image set properties were last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) assigned to the destination image set.
    member image_set_arn : ::String, "imageSetArn"

    define_shape_methods
  end

  # Copy image set information.
  class CopyImageSetInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source image set.
    member source_image_set : AWS::MedicalImaging::CopySourceImageSetInformation, "sourceImageSet", required: true

    # The destination image set.
    member destination_image_set : AWS::MedicalImaging::CopyDestinationImageSet, "destinationImageSet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_image_set="
      io << "[REDACTED]"
      io << ", destination_image_set="
      @destination_image_set.inspect(io)
      io << ">"
    end
  end

  class CopyImageSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The source image set identifier.
    member source_image_set_id : ::String, "sourceImageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceImageSetId"}

    # **Required.**
    # Copy image set information.
    member copy_image_set_information : AWS::MedicalImaging::CopyImageSetInformation, "copyImageSetInformation", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # Providing this parameter will force completion of the `CopyImageSet`
    # operation, even if there are inconsistent Patient, Study, and/or
    # Series level metadata elements between the `sourceImageSet` and
    # `destinationImageSet`.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    # Providing this parameter will configure the `CopyImageSet` operation
    # to promote the given image set to the primary DICOM hierarchy. If
    # successful, a new primary image set ID will be returned as the
    # destination image set.
    member promote_to_primary : ::Bool, "promoteToPrimary", ignore_serialize: true, http: {location: :query, wire: "promoteToPrimary"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " datastore_id="
      @datastore_id.inspect(io)
      io << ", source_image_set_id="
      @source_image_set_id.inspect(io)
      io << ", copy_image_set_information="
      io << "[REDACTED]"
      io << ", force="
      @force.inspect(io)
      io << ", promote_to_primary="
      @promote_to_primary.inspect(io)
      io << ">"
    end
  end

  class CopyImageSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The properties of the source image set.
    member source_image_set_properties : AWS::MedicalImaging::CopySourceImageSetProperties, "sourceImageSetProperties", required: true

    # **Required.**
    # The properties of the destination image set.
    member destination_image_set_properties : AWS::MedicalImaging::CopyDestinationImageSetProperties, "destinationImageSetProperties", required: true

    define_shape_methods
  end

  # Copy source image set information.
  class CopySourceImageSetInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The latest version identifier for the source image set.
    member latest_version_id : ::String, "latestVersionId", required: true

    # Contains `MetadataCopies` structure and wraps information related to
    # specific copy use cases. For example, when copying subsets.
    member dicom_copies : AWS::MedicalImaging::MetadataCopies, "DICOMCopies"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " latest_version_id="
      @latest_version_id.inspect(io)
      io << ", dicom_copies="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Copy source image set properties.
  class CopySourceImageSetProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image set identifier for the copied source image set.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The latest version identifier for the copied source image set.
    member latest_version_id : ::String, "latestVersionId", required: true

    # The image set state of the copied source image set.
    member image_set_state : (AWS::MedicalImaging::ImageSetState | ::String), "imageSetState", converter: AWS::MedicalImaging::Converters::ImageSetState

    # The workflow status of the copied source image set.
    member image_set_workflow_status : (AWS::MedicalImaging::ImageSetWorkflowStatus | ::String), "imageSetWorkflowStatus", converter: AWS::MedicalImaging::Converters::ImageSetWorkflowStatus

    # The timestamp when the source image set properties were created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the source image set properties were updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) assigned to the source image set.
    member image_set_arn : ::String, "imageSetArn"

    define_shape_methods
  end

  class CreateDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The data store name.
    member datastore_name : ::String, "datastoreName"

    # **Required.**
    # A unique identifier for API idempotency.
    member client_token : ::String, "clientToken", required: true

    # The tags provided when creating a data store.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) assigned to the Key Management Service
    # (KMS) key for accessing encrypted data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The ARN of the authorizer's Lambda function.
    member lambda_authorizer_arn : ::String, "lambdaAuthorizerArn"

    # The lossless storage format for the datastore.
    member lossless_storage_format : (AWS::MedicalImaging::LosslessStorageFormat | ::String), "losslessStorageFormat", converter: AWS::MedicalImaging::Converters::LosslessStorageFormat

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::MedicalImaging::DatastoreStatus | ::String), "datastoreStatus", converter: AWS::MedicalImaging::Converters::DatastoreStatus, required: true

    define_shape_methods
  end

  # Properties of the import job.
  class DICOMImportJobProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The import job name.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The filters for listing import jobs based on status.
    member job_status : (AWS::MedicalImaging::JobStatus | ::String), "jobStatus", converter: AWS::MedicalImaging::Converters::JobStatus, required: true

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that grants permissions to access
    # medical imaging resources.
    member data_access_role_arn : ::String, "dataAccessRoleArn", required: true

    # **Required.**
    # The input prefix path for the S3 bucket that contains the DICOM P10
    # files to be imported.
    member input_s3_uri : ::String, "inputS3Uri", required: true

    # **Required.**
    # The output prefix of the S3 bucket to upload the results of the DICOM
    # import job.
    member output_s3_uri : ::String, "outputS3Uri", required: true

    # The timestamp for when the import job was ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp for when the import job was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error message thrown if an import job fails.
    member message : ::String, "message"

    # The object containing `DicomJsonMetadataImportConfiguration`.
    member import_configuration : AWS::MedicalImaging::ImportConfiguration::Type, "importConfiguration", converter: AWS::MedicalImaging::ImportConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", job_name="
      @job_name.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", datastore_id="
      @datastore_id.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", input_s3_uri="
      @input_s3_uri.inspect(io)
      io << ", output_s3_uri="
      @output_s3_uri.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", submitted_at="
      @submitted_at.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", import_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of import job.
  class DICOMImportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The import job name.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The filters for listing import jobs based on status.
    member job_status : (AWS::MedicalImaging::JobStatus | ::String), "jobStatus", converter: AWS::MedicalImaging::Converters::JobStatus, required: true

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # The Amazon Resource Name (ARN) that grants permissions to access
    # medical imaging resources.
    member data_access_role_arn : ::String, "dataAccessRoleArn"

    # The timestamp when an import job ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when an import job was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error message thrown if an import job fails.
    member message : ::String, "message"

    define_shape_methods
  end

  # The aggregated structure to store DICOM study date and study time for
  # search capabilities.
  class DICOMStudyDateAndTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DICOM study date provided in `yyMMdd` format.
    member dicom_study_date : ::String, "DICOMStudyDate", required: true

    # The DICOM study time provided in `HHmmss.FFFFFF` format.
    member dicom_study_time : ::String, "DICOMStudyTime"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dicom_study_date="
      io << "[REDACTED]"
      io << ", dicom_study_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The DICOM attributes returned as a part of a response. Each image set
  # has these properties as part of a search result.
  class DICOMTags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for a patient in a DICOM Study.
    member dicom_patient_id : ::String, "DICOMPatientId"

    # The patient name.
    member dicom_patient_name : ::String, "DICOMPatientName"

    # The patient birth date.
    member dicom_patient_birth_date : ::String, "DICOMPatientBirthDate"

    # The patient sex.
    member dicom_patient_sex : ::String, "DICOMPatientSex"

    # The DICOM provided identifier for the Study Instance UID.
    member dicom_study_instance_uid : ::String, "DICOMStudyInstanceUID"

    # The DICOM provided identifier for the Study ID.
    member dicom_study_id : ::String, "DICOMStudyId"

    # The DICOM provided Study Description.
    member dicom_study_description : ::String, "DICOMStudyDescription"

    # The total number of series in the DICOM study.
    member dicom_number_of_study_related_series : ::Int32, "DICOMNumberOfStudyRelatedSeries", default: 0

    # The total number of instances in the DICOM study.
    member dicom_number_of_study_related_instances : ::Int32, "DICOMNumberOfStudyRelatedInstances", default: 0

    # The accession number for the DICOM study.
    member dicom_accession_number : ::String, "DICOMAccessionNumber"

    # The DICOM provided identifier for the Series Instance UID.
    member dicom_series_instance_uid : ::String, "DICOMSeriesInstanceUID"

    # The DICOM provided identifier for the series Modality.
    member dicom_series_modality : ::String, "DICOMSeriesModality"

    # The DICOM provided identifier for the series Body Part Examined.
    member dicom_series_body_part : ::String, "DICOMSeriesBodyPart"

    # The DICOM provided identifier for the Series Number.
    member dicom_series_number : ::Int32, "DICOMSeriesNumber"

    # The study date.
    member dicom_study_date : ::String, "DICOMStudyDate"

    # The study time.
    member dicom_study_time : ::String, "DICOMStudyTime"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dicom_patient_id="
      io << "[REDACTED]"
      io << ", dicom_patient_name="
      io << "[REDACTED]"
      io << ", dicom_patient_birth_date="
      io << "[REDACTED]"
      io << ", dicom_patient_sex="
      io << "[REDACTED]"
      io << ", dicom_study_instance_uid="
      io << "[REDACTED]"
      io << ", dicom_study_id="
      io << "[REDACTED]"
      io << ", dicom_study_description="
      io << "[REDACTED]"
      io << ", dicom_number_of_study_related_series="
      @dicom_number_of_study_related_series.inspect(io)
      io << ", dicom_number_of_study_related_instances="
      @dicom_number_of_study_related_instances.inspect(io)
      io << ", dicom_accession_number="
      io << "[REDACTED]"
      io << ", dicom_series_instance_uid="
      io << "[REDACTED]"
      io << ", dicom_series_modality="
      io << "[REDACTED]"
      io << ", dicom_series_body_part="
      io << "[REDACTED]"
      io << ", dicom_series_number="
      io << "[REDACTED]"
      io << ", dicom_study_date="
      io << "[REDACTED]"
      io << ", dicom_study_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The object containing `removableAttributes` and `updatableAttributes`.
  class DICOMUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The DICOM tags to be removed from `ImageSetMetadata`.
    member removable_attributes : ::Bytes, "removableAttributes", converter: AWS::JSON::Base64Converter

    # The DICOM tags that need to be updated in `ImageSetMetadata`.
    member updatable_attributes : ::Bytes, "updatableAttributes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " removable_attributes="
      io << "[REDACTED]"
      io << ", updatable_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The properties associated with the data store.
  class DatastoreProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The data store name.
    member datastore_name : ::String, "datastoreName", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::MedicalImaging::DatastoreStatus | ::String), "datastoreStatus", converter: AWS::MedicalImaging::Converters::DatastoreStatus, required: true

    # The Amazon Resource Name (ARN) assigned to the Key Management Service
    # (KMS) key for accessing encrypted data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The ARN of the authorizer's Lambda function.
    member lambda_authorizer_arn : ::String, "lambdaAuthorizerArn"

    # The datastore's lossless storage format.
    member lossless_storage_format : (AWS::MedicalImaging::LosslessStorageFormat | ::String), "losslessStorageFormat", converter: AWS::MedicalImaging::Converters::LosslessStorageFormat

    # The Amazon Resource Name (ARN) for the data store.
    member datastore_arn : ::String, "datastoreArn"

    # The timestamp when the data store was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the data store was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::DatastoreStatus, DatastoreStatus,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # List of summaries of data stores.
  class DatastoreSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The data store name.
    member datastore_name : ::String, "datastoreName", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::MedicalImaging::DatastoreStatus | ::String), "datastoreStatus", converter: AWS::MedicalImaging::Converters::DatastoreStatus, required: true

    # The Amazon Resource Name (ARN) for the data store.
    member datastore_arn : ::String, "datastoreArn"

    # The timestamp when the data store was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the data store was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    define_shape_methods
  end

  class DeleteDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The data store status.
    member datastore_status : (AWS::MedicalImaging::DatastoreStatus | ::String), "datastoreStatus", converter: AWS::MedicalImaging::Converters::DatastoreStatus, required: true

    define_shape_methods
  end

  class DeleteImageSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "imageSetId"}

    define_shape_methods
  end

  class DeleteImageSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The image set state.
    member image_set_state : (AWS::MedicalImaging::ImageSetState | ::String), "imageSetState", converter: AWS::MedicalImaging::Converters::ImageSetState, required: true

    # **Required.**
    # The image set workflow status.
    member image_set_workflow_status : (AWS::MedicalImaging::ImageSetWorkflowStatus | ::String), "imageSetWorkflowStatus", converter: AWS::MedicalImaging::Converters::ImageSetWorkflowStatus, required: true

    define_shape_methods
  end

  # The configuration parameters that are specific to DICOM JSON metadata
  # import operations.
  class DicomJsonMetadataImportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maps DCM files to their metadata.
    member dicom_metadata_mappings : ::Array(AWS::MedicalImaging::DicomMetadataMapping), "dicomMetadataMappings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dicom_metadata_mappings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Maps DCM files to their metadata.
  class DicomMetadataMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Study Instance UID that identifies the study.
    member study_instance_uid : ::String, "studyInstanceUID", required: true

    # **Required.**
    # The path to the JSON metadata file relative to inputS3Uri.
    member metadata_file_path : ::String, "metadataFilePath", required: true

    # The Series Instance UID that identifies the series. This parameter is
    # optional because the mapping might be at the study level.
    member series_instance_uid : ::String, "seriesInstanceUID"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " study_instance_uid="
      io << "[REDACTED]"
      io << ", metadata_file_path="
      @metadata_file_path.inspect(io)
      io << ", series_instance_uid="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDICOMImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetDICOMImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The properties of the import job.
    member job_properties : AWS::MedicalImaging::DICOMImportJobProperties, "jobProperties", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDatastoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    define_shape_methods
  end

  class GetDatastoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store properties.
    member datastore_properties : AWS::MedicalImaging::DatastoreProperties, "datastoreProperties", required: true

    define_shape_methods
  end

  class GetImageFrameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "imageSetId"}

    # **Required.**
    # Information about the image frame (pixel data) identifier.
    member image_frame_information : AWS::MedicalImaging::ImageFrameInformation, "imageFrameInformation", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetImageFrameResponse
    include ::JSON::Serializable

    # **Required.**
    # The blob containing the aggregated image frame information.
    @[::JSON::Field(key: "imageFrameBlob", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @image_frame_blob : ::IO? = nil
    define_field_accessors(image_frame_blob, ::IO)

    # The format in which the image frame information is returned to the
    # customer. Default is `application/octet-stream`.
    #
    # **Note:**
    #
    # - If the stored transfer syntax is `1.2.840.10008.1.2.1`, the returned
    #   `contentType` is `application/octet-stream`.
    #
    # - If the stored transfer syntax is `1.2.840.10008.1.2.4.50`, the
    #   returned `contentType` is `image/jpeg`.
    #
    # - If the stored transfer syntax is `1.2.840.10008.1.2.4.91`, the
    #   returned `contentType` is `image/j2c`.
    #
    # - If the stored transfer syntax is MPEG2, `1.2.840.10008.1.2.4.100`,
    #   `1.2.840.10008.1.2.4.100.1`, `1.2.840.10008.1.2.4.101`, or
    #   `1.2.840.10008.1.2.4.101.1`, the returned `contentType` is
    #   `video/mpeg`.
    #
    # - If the stored transfer syntax is MPEG-4 AVC/H.264, UID
    #   `1.2.840.10008.1.2.4.102`, `1.2.840.10008.1.2.4.102.1`,
    #   `1.2.840.10008.1.2.4.103`, `1.2.840.10008.1.2.4.103.1`,
    #   `1.2.840.10008.1.2.4.104`, `1.2.840.10008.1.2.4.104.1`,
    #   `1.2.840.10008.1.2.4.105`, `1.2.840.10008.1.2.4.105.1`,
    #   `1.2.840.10008.1.2.4.106`, or `1.2.840.10008.1.2.4.106.1`, the
    #   returned `contentType` is `video/mp4`.
    #
    # - If the stored transfer syntax is HEVC/H.265, UID
    #   `1.2.840.10008.1.2.4.107` or `1.2.840.10008.1.2.4.108`, the returned
    #   `contentType` is `video/H256`.
    #
    # - If the stored transfer syntax is `1.2.840.10008.1.2.4.202` or if the
    #   stored transfer syntax is *missing*, the returned `contentType` is
    #   `image/jph`.
    #
    # - If the stored transfer syntax is `1.2.840.10008.1.2.4.203`, the
    #   returned contentType is `image/jphc`.
    # - If the stored transfer syntax is `1.2.840.10008.1.2.4.112` the
    #   returned `contentType` is `image/jxl`.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    def initialize(
      @image_frame_blob : ::IO? = nil,
      @content_type : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.image_frame_blob = ::IO::Memory.new(response.body.to_slice.dup)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.image_frame_blob = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end
  end

  class GetImageSetMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "imageSetId"}

    # The image set version identifier.
    member version_id : ::String, "versionId", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetImageSetMetadataResponse
    include ::JSON::Serializable

    # **Required.**
    # The blob containing the aggregated metadata information for the image
    # set.
    @[::JSON::Field(key: "imageSetMetadataBlob", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @image_set_metadata_blob : ::IO? = nil
    define_field_accessors(image_set_metadata_blob, ::IO)

    # The format in which the study metadata is returned to the customer.
    # Default is `text/plain`.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The compression format in which image set metadata attributes are
    # returned.
    @[::JSON::Field(key: "contentEncoding", ignore_serialize: true)]
    @content_encoding : ::String? = nil
    define_field_accessors(content_encoding, ::String)

    def initialize(
      @image_set_metadata_blob : ::IO? = nil,
      @content_type : ::String? = nil,
      @content_encoding : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.image_set_metadata_blob = ::IO::Memory.new(response.body.to_slice.dup)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.content_encoding = AWS::Core::HttpField.from_header(response.headers["Content-Encoding"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.image_set_metadata_blob = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.content_encoding = AWS::Core::HttpField.from_header(response.headers["Content-Encoding"]?, ::String)
      result
    end
  end

  class GetImageSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "imageSetId"}

    # The image set version identifier.
    member version_id : ::String, "versionId", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetImageSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The image set version identifier.
    member version_id : ::String, "versionId", required: true

    # **Required.**
    # The image set state.
    member image_set_state : (AWS::MedicalImaging::ImageSetState | ::String), "imageSetState", converter: AWS::MedicalImaging::Converters::ImageSetState, required: true

    # The image set workflow status.
    member image_set_workflow_status : (AWS::MedicalImaging::ImageSetWorkflowStatus | ::String), "imageSetWorkflowStatus", converter: AWS::MedicalImaging::Converters::ImageSetWorkflowStatus

    # The timestamp when image set properties were created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when image set properties were updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the image set properties were deleted.
    member deleted_at : ::Time, "deletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error message thrown if an image set action fails.
    member message : ::String, "message"

    # The Amazon Resource Name (ARN) assigned to the image set.
    member image_set_arn : ::String, "imageSetArn"

    # This object contains the details of any overrides used while creating
    # a specific image set version. If an image set was copied or updated
    # using the `force` flag, this object will contain the `forced` flag.
    member overrides : AWS::MedicalImaging::Overrides, "overrides"

    # The flag to determine whether the image set is primary or not.
    member is_primary : ::Bool, "isPrimary"

    # When the image set was last accessed.
    member last_accessed_at : ::Time, "lastAccessedAt", converter: AWS::JSON::EpochSecondsConverter

    # The storage tier of the image set.
    member storage_tier : (AWS::MedicalImaging::StorageTier | ::String), "storageTier", converter: AWS::MedicalImaging::Converters::StorageTier

    define_shape_methods
  end

  # Information about the image frame (pixel data) identifier.
  class ImageFrameInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The image frame (pixel data) identifier.
    member image_frame_id : ::String, "imageFrameId", required: true

    define_shape_methods
  end

  # The image set properties.
  class ImageSetProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The image set version identifier.
    member version_id : ::String, "versionId", required: true

    # **Required.**
    # The image set state.
    member image_set_state : (AWS::MedicalImaging::ImageSetState | ::String), "imageSetState", converter: AWS::MedicalImaging::Converters::ImageSetState, required: true

    # The image set workflow status.
    member image_set_workflow_status : (AWS::MedicalImaging::ImageSetWorkflowStatus | ::String), "ImageSetWorkflowStatus", converter: AWS::MedicalImaging::Converters::ImageSetWorkflowStatus

    # The timestamp when the image set properties were created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the image set properties were updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the image set properties were deleted.
    member deleted_at : ::Time, "deletedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error message thrown if an image set action fails.
    member message : ::String, "message"

    # Contains details on overrides used when creating the returned version
    # of an image set. For example, if `forced` exists, the `forced` flag
    # was used when creating the image set.
    member overrides : AWS::MedicalImaging::Overrides, "overrides"

    # The flag to determine whether the image set is primary or not.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::ImageSetState, ImageSetState,
    {Active, "ACTIVE", ""},
    {Locked, "LOCKED", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::ImageSetWorkflowStatus, ImageSetWorkflowStatus,
    {Created, "CREATED", ""},
    {Copied, "COPIED", ""},
    {Copying, "COPYING", ""},
    {CopyingWithReadOnlyAccess, "COPYING_WITH_READ_ONLY_ACCESS", ""},
    {CopyFailed, "COPY_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdatingForStudyConsistency, "UPDATING_FOR_STUDY_CONSISTENCY", ""},
    {Updated, "UPDATED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Importing, "IMPORTING", ""},
    {Imported, "IMPORTED", ""},
    {ImportFailed, "IMPORT_FAILED", ""},
  )

  # Summary of the image set metadata.
  class ImageSetsMetadataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", required: true

    # The image set version.
    member version : ::Int32, "version"

    # The time an image set is created. Sample creation date is provided in
    # `1985-04-12T23:20:50.52Z` format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time an image set was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the image set was last accessed.
    member last_accessed_at : ::Time, "lastAccessedAt", converter: AWS::JSON::EpochSecondsConverter

    # The image set's storage tier.
    member storage_tier : (AWS::MedicalImaging::StorageTier | ::String), "storageTier", converter: AWS::MedicalImaging::Converters::StorageTier

    # The DICOM tags associated with the image set.
    member dicom_tags : AWS::MedicalImaging::DICOMTags, "DICOMTags"

    # The flag to determine whether the image set is primary or not.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image_set_id="
      @image_set_id.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", last_accessed_at="
      @last_accessed_at.inspect(io)
      io << ", storage_tier="
      @storage_tier.inspect(io)
      io << ", dicom_tags="
      io << "[REDACTED]"
      io << ", is_primary="
      @is_primary.inspect(io)
      io << ">"
    end
  end

  # The configuration options for different types of import operations.
  module ImportConfiguration
    module Readers
      define_variant_readers(
        {as_dicom_json_metadata_import_configuration, Variants::DicomJsonMetadataImportConfiguration, AWS::MedicalImaging::DicomJsonMetadataImportConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class DicomJsonMetadataImportConfiguration
        getter value : AWS::MedicalImaging::DicomJsonMetadataImportConfiguration

        def initialize(@value : AWS::MedicalImaging::DicomJsonMetadataImportConfiguration)
        end

        include Readers
        override_variant_reader(as_dicom_json_metadata_import_configuration, AWS::MedicalImaging::DicomJsonMetadataImportConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MedicalImaging::DicomJsonMetadataImportConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DicomJsonMetadataImportConfiguration | Unknown

    define_variant_factories(
      {dicom_json_metadata_import_configuration, DicomJsonMetadataImportConfiguration, AWS::MedicalImaging::DicomJsonMetadataImportConfiguration},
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
                 when "dicomJsonMetadataImportConfiguration" then Variants::DicomJsonMetadataImportConfiguration.new(pull)
                 else                                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ImportConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ImportConfiguration",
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
              in Variants::DicomJsonMetadataImportConfiguration then "dicomJsonMetadataImportConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MedicalImaging::ImportConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::MedicalImaging::ImportConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MedicalImaging::ImportConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MedicalImaging::ImportConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MedicalImaging::ImportConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred during processing of the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  class ListDICOMImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # The filters for listing import jobs based on status.
    member job_status : (AWS::MedicalImaging::JobStatus | ::String), "jobStatus", converter: AWS::MedicalImaging::Converters::JobStatus, ignore_serialize: true, http: {location: :query, wire: "jobStatus"}

    # The pagination token used to request the list of import jobs on the
    # next page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The max results count. The upper bound is determined by load testing.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDICOMImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of job summaries.
    member job_summaries : ::Array(AWS::MedicalImaging::DICOMImportJobSummary), "jobSummaries", required: true

    # The pagination token used to retrieve the list of import jobs on the
    # next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDatastoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The data store status.
    member datastore_status : (AWS::MedicalImaging::DatastoreStatus | ::String), "datastoreStatus", converter: AWS::MedicalImaging::Converters::DatastoreStatus, ignore_serialize: true, http: {location: :query, wire: "datastoreStatus"}

    # The pagination token used to request the list of data stores on the
    # next page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Valid Range: Minimum value of 1. Maximum value of 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDatastoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of summaries of data stores.
    member datastore_summaries : ::Array(AWS::MedicalImaging::DatastoreSummary), "datastoreSummaries"

    # The pagination token used to retrieve the list of data stores on the
    # next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageSetVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "imageSetId"}

    # The pagination token used to request the list of image set versions on
    # the next page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The max results count.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListImageSetVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists all properties associated with an image set.
    member image_set_properties_list : ::Array(AWS::MedicalImaging::ImageSetProperties), "imageSetPropertiesList", required: true

    # The pagination token used to retrieve the list of image set versions
    # on the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the medical imaging resource to list
    # tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of all tags associated with a medical imaging resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::LosslessStorageFormat, LosslessStorageFormat,
    {Htj2K, "HTJ2K", ""},
    {Jpeg2000Lossless, "JPEG_2000_LOSSLESS", ""},
  )

  # Contains copiable `Attributes` structure and wraps information related
  # to specific copy use cases. For example, when copying subsets.
  class MetadataCopies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON string used to specify a subset of SOP Instances to copy from
    # source to destination image set.
    member copiable_attributes : ::String, "copiableAttributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " copiable_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains DICOMUpdates.
  module MetadataUpdates
    module Readers
      define_variant_readers(
        {as_dicom_updates, Variants::DICOMUpdates, AWS::MedicalImaging::DICOMUpdates},
        {as_revert_to_version_id, Variants::RevertToVersionId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The object containing `removableAttributes` and `updatableAttributes`.
      class DICOMUpdates
        getter value : AWS::MedicalImaging::DICOMUpdates

        def initialize(@value : AWS::MedicalImaging::DICOMUpdates)
        end

        include Readers
        override_variant_reader(as_dicom_updates, AWS::MedicalImaging::DICOMUpdates)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MedicalImaging::DICOMUpdates.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the previous image set version ID to revert the current
      # image set back to.
      #
      # **Note:**
      #
      # You must provide either `revertToVersionId` or `DICOMUpdates` in your
      # request. A `ValidationException` error is thrown if both parameters
      # are provided at the same time.
      class RevertToVersionId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_revert_to_version_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DICOMUpdates | Variants::RevertToVersionId | Unknown

    define_variant_factories(
      {dicom_updates, DICOMUpdates, AWS::MedicalImaging::DICOMUpdates},
      {revert_to_version_id, RevertToVersionId, ::String},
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
                 when "DICOMUpdates"      then Variants::DICOMUpdates.new(pull)
                 when "revertToVersionId" then Variants::RevertToVersionId.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MetadataUpdates",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MetadataUpdates",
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
              in Variants::DICOMUpdates      then "DICOMUpdates"
              in Variants::RevertToVersionId then "revertToVersionId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MedicalImaging::MetadataUpdates::Unknown"))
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
        pull.read_array { arr << ::AWS::MedicalImaging::MetadataUpdates.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MedicalImaging::MetadataUpdates.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MedicalImaging::MetadataUpdates.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MedicalImaging::MetadataUpdates.to_json(__v, json) } }
        end
      end
    end
  end

  struct NotAcceptableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request content type or accept header is not supported.
  class NotAcceptableException < ServiceError
    json_error NotAcceptableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::Operator, Operator,
    {Equal, "EQUAL", ""},
    {Between, "BETWEEN", ""},
  )

  # Specifies the overrides used in image set modification calls to
  # `CopyImageSet` and `UpdateImageSetMetadata`.
  class Overrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Providing this parameter will force completion of the `CopyImageSet`
    # and `UpdateImageSetMetadata` actions, even if metadata is inconsistent
    # at the Patient, Study, and/or Series levels.
    member forced : ::Bool, "forced"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The search input attribute value.
  module SearchByAttributeValue
    module Readers
      define_variant_readers(
        {as_dicom_patient_id, Variants::DICOMPatientId, ::String},
        {as_dicom_accession_number, Variants::DICOMAccessionNumber, ::String},
        {as_dicom_study_id, Variants::DICOMStudyId, ::String},
        {as_dicom_study_instance_uid, Variants::DICOMStudyInstanceUID, ::String},
        {as_dicom_series_instance_uid, Variants::DICOMSeriesInstanceUID, ::String},
        {as_created_at, Variants::CreatedAt, ::Time},
        {as_updated_at, Variants::UpdatedAt, ::Time},
        {as_dicom_study_date_and_time, Variants::DICOMStudyDateAndTime, AWS::MedicalImaging::DICOMStudyDateAndTime},
        {as_is_primary, Variants::IsPrimary, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The patient ID input for search.
      class DICOMPatientId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dicom_patient_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DICOM accession number for search.
      class DICOMAccessionNumber
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dicom_accession_number, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DICOM study ID for search.
      class DICOMStudyId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dicom_study_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DICOM study instance UID for search.
      class DICOMStudyInstanceUID
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dicom_study_instance_uid, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Series Instance UID input for search.
      class DICOMSeriesInstanceUID
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dicom_series_instance_uid, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The created at time of the image set provided for search.
      class CreatedAt
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_created_at, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # The timestamp input for search.
      class UpdatedAt
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_updated_at, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # The aggregated structure containing DICOM study date and study time
      # for search.
      class DICOMStudyDateAndTime
        getter value : AWS::MedicalImaging::DICOMStudyDateAndTime

        def initialize(@value : AWS::MedicalImaging::DICOMStudyDateAndTime)
        end

        include Readers
        override_variant_reader(as_dicom_study_date_and_time, AWS::MedicalImaging::DICOMStudyDateAndTime)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MedicalImaging::DICOMStudyDateAndTime.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The primary image set flag provided for search.
      class IsPrimary
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_is_primary, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DICOMPatientId | Variants::DICOMAccessionNumber | Variants::DICOMStudyId | Variants::DICOMStudyInstanceUID | Variants::DICOMSeriesInstanceUID | Variants::CreatedAt | Variants::UpdatedAt | Variants::DICOMStudyDateAndTime | Variants::IsPrimary | Unknown

    define_variant_factories(
      {dicom_patient_id, DICOMPatientId, ::String},
      {dicom_accession_number, DICOMAccessionNumber, ::String},
      {dicom_study_id, DICOMStudyId, ::String},
      {dicom_study_instance_uid, DICOMStudyInstanceUID, ::String},
      {dicom_series_instance_uid, DICOMSeriesInstanceUID, ::String},
      {created_at, CreatedAt, ::Time},
      {updated_at, UpdatedAt, ::Time},
      {dicom_study_date_and_time, DICOMStudyDateAndTime, AWS::MedicalImaging::DICOMStudyDateAndTime},
      {is_primary, IsPrimary, ::Bool},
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
                 when "DICOMPatientId"         then Variants::DICOMPatientId.new(pull)
                 when "DICOMAccessionNumber"   then Variants::DICOMAccessionNumber.new(pull)
                 when "DICOMStudyId"           then Variants::DICOMStudyId.new(pull)
                 when "DICOMStudyInstanceUID"  then Variants::DICOMStudyInstanceUID.new(pull)
                 when "DICOMSeriesInstanceUID" then Variants::DICOMSeriesInstanceUID.new(pull)
                 when "createdAt"              then Variants::CreatedAt.new(pull)
                 when "updatedAt"              then Variants::UpdatedAt.new(pull)
                 when "DICOMStudyDateAndTime"  then Variants::DICOMStudyDateAndTime.new(pull)
                 when "isPrimary"              then Variants::IsPrimary.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SearchByAttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SearchByAttributeValue",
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
              in Variants::DICOMPatientId         then "DICOMPatientId"
              in Variants::DICOMAccessionNumber   then "DICOMAccessionNumber"
              in Variants::DICOMStudyId           then "DICOMStudyId"
              in Variants::DICOMStudyInstanceUID  then "DICOMStudyInstanceUID"
              in Variants::DICOMSeriesInstanceUID then "DICOMSeriesInstanceUID"
              in Variants::CreatedAt              then "createdAt"
              in Variants::UpdatedAt              then "updatedAt"
              in Variants::DICOMStudyDateAndTime  then "DICOMStudyDateAndTime"
              in Variants::IsPrimary              then "isPrimary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MedicalImaging::SearchByAttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::MedicalImaging::SearchByAttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MedicalImaging::SearchByAttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MedicalImaging::SearchByAttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MedicalImaging::SearchByAttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The search criteria.
  class SearchCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filters for the search criteria.
    member filters : ::Array(AWS::MedicalImaging::SearchFilter), "filters"

    # The sort input for search criteria.
    member sort : AWS::MedicalImaging::Sort, "sort"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ", sort="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The search filter.
  class SearchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search filter values.
    member values : ::Array(AWS::MedicalImaging::SearchByAttributeValue::Type), "values", converter: AWS::MedicalImaging::SearchByAttributeValue::JSONArrayConverter, required: true

    # **Required.**
    # The search filter operator for `imageSetDateTime`.
    member operator : (AWS::MedicalImaging::Operator | ::String), "operator", converter: AWS::MedicalImaging::Converters::Operator, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " values="
      io << "[REDACTED]"
      io << ", operator="
      @operator.inspect(io)
      io << ">"
    end
  end

  class SearchImageSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the data store where the image sets reside.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # The search criteria that filters by applying a maximum of 1 item to
    # `SearchByAttribute`.
    member search_criteria : AWS::MedicalImaging::SearchCriteria, "searchCriteria", ignore_serialize: true, http: {location: :payload, payload: :structure}

    # The maximum number of results that can be returned in a search.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token used for pagination of results returned in the response. Use
    # the token returned from the previous request to continue results where
    # the previous request ended.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " datastore_id="
      @datastore_id.inspect(io)
      io << ", search_criteria="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchImageSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model containing the image set results.
    member image_sets_metadata_summaries : ::Array(AWS::MedicalImaging::ImageSetsMetadataSummary), "imageSetsMetadataSummaries", required: true

    # The sort order for image set search results.
    member sort : AWS::MedicalImaging::Sort, "sort"

    # The token for pagination results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " image_sets_metadata_summaries="
      io << "[REDACTED]"
      io << ", sort="
      @sort.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request caused a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Sort search results.
  class Sort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sort order for search criteria.
    member sort_order : (AWS::MedicalImaging::SortOrder | ::String), "sortOrder", converter: AWS::MedicalImaging::Converters::SortOrder, required: true

    # **Required.**
    # The sort field for search criteria.
    member sort_field : (AWS::MedicalImaging::SortField | ::String), "sortField", converter: AWS::MedicalImaging::Converters::SortField, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::SortField, SortField,
    {UpdatedAt, "updatedAt", ""},
    {CreatedAt, "createdAt", ""},
    {DicomStudyDateAndTime, "DICOMStudyDateAndTime", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  class StartDICOMImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The import job name.
    member job_name : ::String, "jobName"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants permission
    # to access medical imaging resources.
    member data_access_role_arn : ::String, "dataAccessRoleArn", required: true

    # **Required.**
    # A unique identifier for API idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The input prefix path for the S3 bucket that contains the DICOM files
    # to be imported.
    member input_s3_uri : ::String, "inputS3Uri", required: true

    # **Required.**
    # The output prefix of the S3 bucket to upload the results of the DICOM
    # import job.
    member output_s3_uri : ::String, "outputS3Uri", required: true

    # The account ID of the source S3 bucket owner.
    member input_owner_account_id : ::String, "inputOwnerAccountId"

    # The import configuration for the import job.
    member import_configuration : AWS::MedicalImaging::ImportConfiguration::Type, "importConfiguration", converter: AWS::MedicalImaging::ImportConfiguration

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      @job_name.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", datastore_id="
      @datastore_id.inspect(io)
      io << ", input_s3_uri="
      @input_s3_uri.inspect(io)
      io << ", output_s3_uri="
      @output_s3_uri.inspect(io)
      io << ", input_owner_account_id="
      @input_owner_account_id.inspect(io)
      io << ", import_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartDICOMImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The import job identifier.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The import job status.
    member job_status : (AWS::MedicalImaging::JobStatus | ::String), "jobStatus", converter: AWS::MedicalImaging::Converters::JobStatus, required: true

    # **Required.**
    # The timestamp when the import job was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Storage tier for image sets
  ::AWS::Core.define_aws_enum(::AWS::MedicalImaging::StorageTier, StorageTier,
    {FrequentAccess, "FREQUENT_ACCESS", "Frequent access storage tier for image sets that are accessed regularly"},
    {ArchiveInstantAccess, "ARCHIVE_INSTANT_ACCESS", "Archive instant access storage tier for image sets that are accessed\ninfrequently"},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the medical imaging resource that
    # tags are being added to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The user-specified key and value tag pairs added to a medical imaging
    # resource.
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

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the medical imaging resource that
    # tags are being removed from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys for the tags to be removed from the medical imaging resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateImageSetMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", ignore_serialize: true, required: true, http: {location: :label, wire: "datastoreId"}

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "imageSetId"}

    # **Required.**
    # The latest image set version identifier.
    member latest_version_id : ::String, "latestVersionId", ignore_serialize: true, required: true, http: {location: :query, wire: "latestVersion"}

    # Setting this flag will force the `UpdateImageSetMetadata` operation
    # for the following attributes:
    #
    # - `Tag.StudyInstanceUID`, `Tag.SeriesInstanceUID`,
    #   `Tag.SOPInstanceUID`, and `Tag.StudyID`
    # - Adding, removing, or updating private tags for an individual SOP
    #   Instance
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    # Flag to apply the metadata updates to all image sets in the same Study
    # as the requested image set ID.
    member include_study_image_sets : ::Bool, "includeStudyImageSets", ignore_serialize: true, http: {location: :query, wire: "includeStudyImageSets"}

    # **Required.**
    # Update image set metadata updates.
    member update_image_set_metadata_updates : AWS::MedicalImaging::MetadataUpdates::Type, "updateImageSetMetadataUpdates", converter: AWS::MedicalImaging::MetadataUpdates, ignore_serialize: true, required: true, http: {location: :payload, payload: :union, union_module: "AWS::MedicalImaging::MetadataUpdates"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " datastore_id="
      @datastore_id.inspect(io)
      io << ", image_set_id="
      @image_set_id.inspect(io)
      io << ", latest_version_id="
      @latest_version_id.inspect(io)
      io << ", force="
      @force.inspect(io)
      io << ", include_study_image_sets="
      @include_study_image_sets.inspect(io)
      io << ", update_image_set_metadata_updates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateImageSetMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data store identifier.
    member datastore_id : ::String, "datastoreId", required: true

    # **Required.**
    # The image set identifier.
    member image_set_id : ::String, "imageSetId", required: true

    # **Required.**
    # The latest image set version identifier.
    member latest_version_id : ::String, "latestVersionId", required: true

    # **Required.**
    # The image set state.
    member image_set_state : (AWS::MedicalImaging::ImageSetState | ::String), "imageSetState", converter: AWS::MedicalImaging::Converters::ImageSetState, required: true

    # The image set workflow status.
    member image_set_workflow_status : (AWS::MedicalImaging::ImageSetWorkflowStatus | ::String), "imageSetWorkflowStatus", converter: AWS::MedicalImaging::Converters::ImageSetWorkflowStatus

    # The timestamp when image set metadata was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when image set metadata was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error message thrown if an update image set metadata action fails.
    member message : ::String, "message"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints set by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
