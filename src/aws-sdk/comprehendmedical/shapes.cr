require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ComprehendMedical
  # An extracted segment of the text that is an attribute of an entity, or
  # otherwise related to an entity, such as the dosage of a medication
  # taken. It contains information about the attribute such as id, begin and
  # end offset within the input text, and the segment of the input text.
  class Attribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of attribute.
    member type_ : (AWS::ComprehendMedical::EntitySubType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::EntitySubType

    # The level of confidence that Amazon Comprehend Medical has that the
    # segment of text is correctly recognized as an attribute.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend Medical has that this
    # attribute is correctly related to this entity.
    member relationship_score : ::Float32, "RelationshipScore", converter: AWS::JSON::Float32Converter

    # The type of relationship between the entity and attribute. Type for
    # the relationship is `OVERLAP`, indicating that the entity occurred at
    # the same time as the `Date_Expression`.
    member relationship_type : (AWS::ComprehendMedical::RelationshipType | ::String), "RelationshipType", converter: AWS::ComprehendMedical::Converters::RelationshipType

    # The numeric identifier for this attribute. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The 0-based character offset in the input text that shows where the
    # attribute begins. The offset returns the UTF-8 code point in the
    # string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # attribute ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The segment of input text extracted as this attribute.
    member text : ::String, "Text"

    # The category of attribute.
    member category : (AWS::ComprehendMedical::EntityType | ::String), "Category", converter: AWS::ComprehendMedical::Converters::EntityType

    # Contextual information for this attribute.
    member traits : ::Array(AWS::ComprehendMedical::Trait), "Traits"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::AttributeName, AttributeName,
    {Sign, "SIGN", ""},
    {Symptom, "SYMPTOM", ""},
    {Diagnosis, "DIAGNOSIS", ""},
    {Negation, "NEGATION", ""},
    {PertainsToFamily, "PERTAINS_TO_FAMILY", ""},
    {Hypothetical, "HYPOTHETICAL", ""},
    {LowConfidence, "LOW_CONFIDENCE", ""},
    {PastHistory, "PAST_HISTORY", ""},
    {Future, "FUTURE", ""},
  )

  # The number of characters in the input text to be analyzed.
  class Characters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of characters present in the input text document as
    # processed by Amazon Comprehend Medical.
    member original_text_characters : ::Int32, "OriginalTextCharacters"

    define_shape_methods
  end

  # Provides information for filtering a list of detection jobs.
  class ComprehendMedicalAsyncJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::ComprehendMedical::JobStatus | ::String), "JobStatus", converter: AWS::ComprehendMedical::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a detection job.
  class ComprehendMedicalAsyncJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the detection job.
    member job_id : ::String, "JobId"

    # The name that you assigned to the detection job.
    member job_name : ::String, "JobName"

    # The current status of the detection job. If the status is `FAILED`,
    # the `Message` field shows the reason for the failure.
    member job_status : (AWS::ComprehendMedical::JobStatus | ::String), "JobStatus", converter: AWS::ComprehendMedical::Converters::JobStatus

    # A description of the status of a job.
    member message : ::String, "Message"

    # The time that the detection job was submitted for processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the detection job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that job metadata is deleted from the server. Output
    # files in your S3 bucket will not be deleted. After the metadata is
    # deleted, the job will no longer appear in the results of the
    # `ListEntitiesDetectionV2Job` or the `ListPHIDetectionJobs` operation.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration that you supplied when you created the
    # detection job.
    member input_data_config : AWS::ComprehendMedical::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # detection job.
    member output_data_config : AWS::ComprehendMedical::OutputDataConfig, "OutputDataConfig"

    # The language code of the input documents.
    member language_code : (AWS::ComprehendMedical::LanguageCode | ::String), "LanguageCode", converter: AWS::ComprehendMedical::Converters::LanguageCode

    # The Amazon Resource Name (ARN) that gives Amazon Comprehend Medical
    # read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The path to the file that describes the results of a batch job.
    member manifest_file_path : ::String, "ManifestFilePath"

    # The AWS Key Management Service key, if any, used to encrypt the output
    # files.
    member kms_key : ::String, "KMSKey"

    # The version of the model used to analyze the documents. The version
    # number looks like X.X.X. You can use this information to track the
    # model used for a particular batch of documents.
    member model_version : ::String, "ModelVersion"

    define_shape_methods
  end

  class DescribeEntitiesDetectionV2JobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend Medical generated for the job.
    # The `StartEntitiesDetectionV2Job` operation returns this identifier in
    # its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeEntitiesDetectionV2JobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a detection
    # job.
    member comprehend_medical_async_job_properties : AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties, "ComprehendMedicalAsyncJobProperties"

    define_shape_methods
  end

  class DescribeICD10CMInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend Medical generated for the job.
    # `The StartICD10CMInferenceJob` operation returns this identifier in
    # its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeICD10CMInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a detection
    # job.
    member comprehend_medical_async_job_properties : AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties, "ComprehendMedicalAsyncJobProperties"

    define_shape_methods
  end

  class DescribePHIDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend Medical generated for the job.
    # The `StartPHIDetectionJob` operation returns this identifier in its
    # response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribePHIDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a detection
    # job.
    member comprehend_medical_async_job_properties : AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties, "ComprehendMedicalAsyncJobProperties"

    define_shape_methods
  end

  class DescribeRxNormInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend Medical generated for the job.
    # The StartRxNormInferenceJob operation returns this identifier in its
    # response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeRxNormInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a detection
    # job.
    member comprehend_medical_async_job_properties : AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties, "ComprehendMedicalAsyncJobProperties"

    define_shape_methods
  end

  class DescribeSNOMEDCTInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend Medical generated for the job.
    # The StartSNOMEDCTInferenceJob operation returns this identifier in its
    # response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeSNOMEDCTInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member comprehend_medical_async_job_properties : AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties, "ComprehendMedicalAsyncJobProperties"

    define_shape_methods
  end

  class DetectEntitiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string containing the clinical content being examined for
    # entities.
    member text : ::String, "Text", required: true

    define_shape_methods
  end

  class DetectEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The collection of medical entities extracted from the input text and
    # their associated information. For each entity, the response provides
    # the entity text, the entity category, where the entity text begins and
    # ends, and the level of confidence that Amazon Comprehend Medical has
    # in the detection and analysis. Attributes and traits of the entity are
    # also returned.
    member entities : ::Array(AWS::ComprehendMedical::Entity), "Entities", required: true

    # **Required.**
    # The version of the model used to analyze the documents. The version
    # number looks like X.X.X. You can use this information to track the
    # model used for a particular batch of documents.
    member model_version : ::String, "ModelVersion", required: true

    # Attributes extracted from the input text that we were unable to relate
    # to an entity.
    member unmapped_attributes : ::Array(AWS::ComprehendMedical::UnmappedAttribute), "UnmappedAttributes"

    # If the result of the previous request to `DetectEntities` was
    # truncated, include the `PaginationToken` to fetch the next page of
    # entities.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  class DetectEntitiesV2Request
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 string containing the clinical content being examined for
    # entities.
    member text : ::String, "Text", required: true

    define_shape_methods
  end

  class DetectEntitiesV2Response
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The collection of medical entities extracted from the input text and
    # their associated information. For each entity, the response provides
    # the entity text, the entity category, where the entity text begins and
    # ends, and the level of confidence in the detection and analysis.
    # Attributes and traits of the entity are also returned.
    member entities : ::Array(AWS::ComprehendMedical::Entity), "Entities", required: true

    # **Required.**
    # The version of the model used to analyze the documents. The version
    # number looks like X.X.X. You can use this information to track the
    # model used for a particular batch of documents.
    member model_version : ::String, "ModelVersion", required: true

    # Attributes extracted from the input text that couldn't be related to
    # an entity.
    member unmapped_attributes : ::Array(AWS::ComprehendMedical::UnmappedAttribute), "UnmappedAttributes"

    # If the result to the `DetectEntitiesV2` operation was truncated,
    # include the `PaginationToken` to fetch the next page of entities.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  class DetectPHIRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string containing the clinical content being examined for
    # PHI entities.
    member text : ::String, "Text", required: true

    define_shape_methods
  end

  class DetectPHIResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The collection of PHI entities extracted from the input text and their
    # associated information. For each entity, the response provides the
    # entity text, the entity category, where the entity text begins and
    # ends, and the level of confidence that Amazon Comprehend Medical has
    # in its detection.
    member entities : ::Array(AWS::ComprehendMedical::Entity), "Entities", required: true

    # **Required.**
    # The version of the model used to analyze the documents. The version
    # number looks like X.X.X. You can use this information to track the
    # model used for a particular batch of documents.
    member model_version : ::String, "ModelVersion", required: true

    # If the result of the previous request to `DetectPHI` was truncated,
    # include the `PaginationToken` to fetch the next page of PHI entities.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  # Provides information about an extracted medical entity.
  class Entity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The numeric identifier for the entity. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The 0-based character offset in the input text that shows where the
    # entity begins. The offset returns the UTF-8 code point in the string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # entity ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The segment of input text extracted as this entity.
    member text : ::String, "Text"

    # The category of the entity.
    member category : (AWS::ComprehendMedical::EntityType | ::String), "Category", converter: AWS::ComprehendMedical::Converters::EntityType

    # Describes the specific type of entity with category of entities.
    member type_ : (AWS::ComprehendMedical::EntitySubType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::EntitySubType

    # Contextual information for the entity.
    member traits : ::Array(AWS::ComprehendMedical::Trait), "Traits"

    # The extracted attributes that relate to this entity.
    member attributes : ::Array(AWS::ComprehendMedical::Attribute), "Attributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::EntitySubType, EntitySubType,
    {Name, "NAME", ""},
    {DxName, "DX_NAME", ""},
    {Dosage, "DOSAGE", ""},
    {RouteOrMode, "ROUTE_OR_MODE", ""},
    {Form, "FORM", ""},
    {Frequency, "FREQUENCY", ""},
    {Duration, "DURATION", ""},
    {GenericName, "GENERIC_NAME", ""},
    {BrandName, "BRAND_NAME", ""},
    {Strength, "STRENGTH", ""},
    {Rate, "RATE", ""},
    {Acuity, "ACUITY", ""},
    {TestName, "TEST_NAME", ""},
    {TestValue, "TEST_VALUE", ""},
    {TestUnits, "TEST_UNITS", ""},
    {TestUnit, "TEST_UNIT", ""},
    {ProcedureName, "PROCEDURE_NAME", ""},
    {TreatmentName, "TREATMENT_NAME", ""},
    {Date, "DATE", ""},
    {Age, "AGE", ""},
    {ContactPoint, "CONTACT_POINT", ""},
    {PhoneOrFax, "PHONE_OR_FAX", ""},
    {Email, "EMAIL", ""},
    {Identifier, "IDENTIFIER", ""},
    {Id, "ID", ""},
    {Url, "URL", ""},
    {Address, "ADDRESS", ""},
    {Profession, "PROFESSION", ""},
    {SystemOrganSite, "SYSTEM_ORGAN_SITE", ""},
    {Direction, "DIRECTION", ""},
    {Quality, "QUALITY", ""},
    {Quantity, "QUANTITY", ""},
    {TimeExpression, "TIME_EXPRESSION", ""},
    {TimeToMedicationName, "TIME_TO_MEDICATION_NAME", ""},
    {TimeToDxName, "TIME_TO_DX_NAME", ""},
    {TimeToTestName, "TIME_TO_TEST_NAME", ""},
    {TimeToProcedureName, "TIME_TO_PROCEDURE_NAME", ""},
    {TimeToTreatmentName, "TIME_TO_TREATMENT_NAME", ""},
    {Amount, "AMOUNT", ""},
    {Gender, "GENDER", ""},
    {RaceEthnicity, "RACE_ETHNICITY", ""},
    {Allergies, "ALLERGIES", ""},
    {TobaccoUse, "TOBACCO_USE", ""},
    {AlcoholConsumption, "ALCOHOL_CONSUMPTION", ""},
    {RecDrugUse, "REC_DRUG_USE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::EntityType, EntityType,
    {Medication, "MEDICATION", ""},
    {MedicalCondition, "MEDICAL_CONDITION", ""},
    {ProtectedHealthInformation, "PROTECTED_HEALTH_INFORMATION", ""},
    {TestTreatmentProcedure, "TEST_TREATMENT_PROCEDURE", ""},
    {Anatomy, "ANATOMY", ""},
    {TimeExpression, "TIME_EXPRESSION", ""},
    {BehavioralEnvironmentalSocial, "BEHAVIORAL_ENVIRONMENTAL_SOCIAL", ""},
  )

  # The detected attributes that relate to an entity. This includes an
  # extracted segment of the text that is an attribute of an entity, or
  # otherwise related to an entity. InferICD10CM detects the following
  # attributes: `Direction`, `System, Organ or Site`, and `Acuity`.
  class ICD10CMAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of attribute. InferICD10CM detects entities of the type
    # `DX_NAME`.
    member type_ : (AWS::ComprehendMedical::ICD10CMAttributeType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::ICD10CMAttributeType

    # The level of confidence that Amazon Comprehend Medical has that the
    # segment of text is correctly recognized as an attribute.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend Medical has that this
    # attribute is correctly related to this entity.
    member relationship_score : ::Float32, "RelationshipScore", converter: AWS::JSON::Float32Converter

    # The numeric identifier for this attribute. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The 0-based character offset in the input text that shows where the
    # attribute begins. The offset returns the UTF-8 code point in the
    # string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # attribute ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The segment of input text which contains the detected attribute.
    member text : ::String, "Text"

    # The contextual information for the attribute. The traits recognized by
    # InferICD10CM are `DIAGNOSIS`, `SIGN`, `SYMPTOM`, and `NEGATION`.
    member traits : ::Array(AWS::ComprehendMedical::ICD10CMTrait), "Traits"

    # The category of attribute. Can be either of `DX_NAME` or
    # `TIME_EXPRESSION`.
    member category : (AWS::ComprehendMedical::ICD10CMEntityType | ::String), "Category", converter: AWS::ComprehendMedical::Converters::ICD10CMEntityType

    # The type of relationship between the entity and attribute. Type for
    # the relationship can be either of `OVERLAP` or `SYSTEM_ORGAN_SITE`.
    member relationship_type : (AWS::ComprehendMedical::ICD10CMRelationshipType | ::String), "RelationshipType", converter: AWS::ComprehendMedical::Converters::ICD10CMRelationshipType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::ICD10CMAttributeType, ICD10CMAttributeType,
    {Acuity, "ACUITY", ""},
    {Direction, "DIRECTION", ""},
    {SystemOrganSite, "SYSTEM_ORGAN_SITE", ""},
    {Quality, "QUALITY", ""},
    {Quantity, "QUANTITY", ""},
    {TimeToDxName, "TIME_TO_DX_NAME", ""},
    {TimeExpression, "TIME_EXPRESSION", ""},
  )

  # The ICD-10-CM concepts that the entity could refer to, along with a
  # score indicating the likelihood of the match.
  class ICD10CMConcept
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The long description of the ICD-10-CM code in the ontology.
    member description : ::String, "Description"

    # The ICD-10-CM code that identifies the concept found in the knowledge
    # base from the Centers for Disease Control.
    member code : ::String, "Code"

    # The level of confidence that Amazon Comprehend Medical has that the
    # entity is accurately linked to an ICD-10-CM concept.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The collection of medical entities extracted from the input text and
  # their associated information. For each entity, the response provides the
  # entity text, the entity category, where the entity text begins and ends,
  # and the level of confidence that Amazon Comprehend Medical has in the
  # detection and analysis. Attributes and traits of the entity are also
  # returned.
  class ICD10CMEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The numeric identifier for the entity. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The segment of input text that is matched to the detected entity.
    member text : ::String, "Text"

    # The category of the entity. InferICD10CM detects entities in the
    # `MEDICAL_CONDITION` category.
    member category : (AWS::ComprehendMedical::ICD10CMEntityCategory | ::String), "Category", converter: AWS::ComprehendMedical::Converters::ICD10CMEntityCategory

    # Describes the specific type of entity with category of entities.
    # InferICD10CM detects entities of the type `DX_NAME` and
    # `TIME_EXPRESSION`.
    member type_ : (AWS::ComprehendMedical::ICD10CMEntityType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::ICD10CMEntityType

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The 0-based character offset in the input text that shows where the
    # entity begins. The offset returns the UTF-8 code point in the string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # entity ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The detected attributes that relate to the entity. An extracted
    # segment of the text that is an attribute of an entity, or otherwise
    # related to an entity, such as the nature of a medical condition.
    member attributes : ::Array(AWS::ComprehendMedical::ICD10CMAttribute), "Attributes"

    # Provides Contextual information for the entity. The traits recognized
    # by InferICD10CM are `DIAGNOSIS`, `SIGN`, `SYMPTOM`, and `NEGATION.`
    member traits : ::Array(AWS::ComprehendMedical::ICD10CMTrait), "Traits"

    # The ICD-10-CM concepts that the entity could refer to, along with a
    # score indicating the likelihood of the match.
    member icd10_cm_concepts : ::Array(AWS::ComprehendMedical::ICD10CMConcept), "ICD10CMConcepts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::ICD10CMEntityCategory, ICD10CMEntityCategory,
    {MedicalCondition, "MEDICAL_CONDITION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::ICD10CMEntityType, ICD10CMEntityType,
    {DxName, "DX_NAME", ""},
    {TimeExpression, "TIME_EXPRESSION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::ICD10CMRelationshipType, ICD10CMRelationshipType,
    {Overlap, "OVERLAP", ""},
    {SystemOrganSite, "SYSTEM_ORGAN_SITE", ""},
    {Quality, "QUALITY", ""},
  )

  # Contextual information for the entity. The traits recognized by
  # InferICD10CM are `DIAGNOSIS`, `SIGN`, `SYMPTOM`, and `NEGATION`.
  class ICD10CMTrait
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides a name or contextual description about the trait.
    member name : (AWS::ComprehendMedical::ICD10CMTraitName | ::String), "Name", converter: AWS::ComprehendMedical::Converters::ICD10CMTraitName

    # The level of confidence that Amazon Comprehend Medical has that the
    # segment of text is correctly recognized as a trait.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::ICD10CMTraitName, ICD10CMTraitName,
    {Negation, "NEGATION", ""},
    {Diagnosis, "DIAGNOSIS", ""},
    {Sign, "SIGN", ""},
    {Symptom, "SYMPTOM", ""},
    {PertainsToFamily, "PERTAINS_TO_FAMILY", ""},
    {Hypothetical, "HYPOTHETICAL", ""},
    {LowConfidence, "LOW_CONFIDENCE", ""},
  )

  class InferICD10CMRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input text used for analysis.
    member text : ::String, "Text", required: true

    define_shape_methods
  end

  class InferICD10CMResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The medical conditions detected in the text linked to ICD-10-CM
    # concepts. If the action is successful, the service sends back an HTTP
    # 200 response, as well as the entities detected.
    member entities : ::Array(AWS::ComprehendMedical::ICD10CMEntity), "Entities", required: true

    # If the result of the previous request to `InferICD10CM` was truncated,
    # include the `PaginationToken` to fetch the next page of medical
    # condition entities.
    member pagination_token : ::String, "PaginationToken"

    # The version of the model used to analyze the documents, in the format
    # *n*.*n*.*n* You can use this information to track the model used for a
    # particular batch of documents.
    member model_version : ::String, "ModelVersion"

    define_shape_methods
  end

  class InferRxNormRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input text used for analysis.
    member text : ::String, "Text", required: true

    define_shape_methods
  end

  class InferRxNormResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The medication entities detected in the text linked to RxNorm
    # concepts. If the action is successful, the service sends back an HTTP
    # 200 response, as well as the entities detected.
    member entities : ::Array(AWS::ComprehendMedical::RxNormEntity), "Entities", required: true

    # If the result of the previous request to `InferRxNorm` was truncated,
    # include the `PaginationToken` to fetch the next page of medication
    # entities.
    member pagination_token : ::String, "PaginationToken"

    # The version of the model used to analyze the documents, in the format
    # *n*.*n*.*n* You can use this information to track the model used for a
    # particular batch of documents.
    member model_version : ::String, "ModelVersion"

    define_shape_methods
  end

  class InferSNOMEDCTRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input text to be analyzed using InferSNOMEDCT.
    member text : ::String, "Text", required: true

    define_shape_methods
  end

  class InferSNOMEDCTResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The collection of medical concept entities extracted from the input
    # text and their associated information. For each entity, the response
    # provides the entity text, the entity category, where the entity text
    # begins and ends, and the level of confidence that Amazon Comprehend
    # Medical has in the detection and analysis. Attributes and traits of
    # the entity are also returned.
    member entities : ::Array(AWS::ComprehendMedical::SNOMEDCTEntity), "Entities", required: true

    # If the result of the request is truncated, the pagination token can be
    # used to fetch the next page of entities.
    member pagination_token : ::String, "PaginationToken"

    # The version of the model used to analyze the documents, in the format
    # n.n.n You can use this information to track the model used for a
    # particular batch of documents.
    member model_version : ::String, "ModelVersion"

    # The details of the SNOMED-CT revision, including the edition,
    # language, and version date.
    member snomedct_details : AWS::ComprehendMedical::SNOMEDCTDetails, "SNOMEDCTDetails"

    # The number of characters in the input request documentation.
    member characters : AWS::ComprehendMedical::Characters, "Characters"

    define_shape_methods
  end

  # The input properties for an entities detection job. This includes the
  # name of the S3 bucket and the path to the files to be analyzed.
  class InputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The URI of the S3 bucket that contains the input data. The bucket must
    # be in the same region as the API endpoint that you are calling.
    member s3_bucket : ::String, "S3Bucket", required: true

    # The path to the input data files in the S3 bucket.
    member s3_key : ::String, "S3Key"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  struct InvalidEncodingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input text was not in valid UTF-8 character encoding. Check your
  # text then retry your request.
  class InvalidEncodingException < ServiceError
    cbor_error InvalidEncodingExceptionPayload, message: message
  end

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request that you made is invalid. Check your request to determine
  # why it's invalid and then retry the request.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {PartialSuccess, "PARTIAL_SUCCESS", ""},
    {Failed, "FAILED", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::LanguageCode, LanguageCode,
    {En, "en", ""},
  )

  class ListEntitiesDetectionV2JobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs based on their
    # names, status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::ComprehendMedical::ComprehendMedicalAsyncJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEntitiesDetectionV2JobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job returned.
    member comprehend_medical_async_job_properties_list : ::Array(AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties), "ComprehendMedicalAsyncJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListICD10CMInferenceJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs based on their
    # names, status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::ComprehendMedical::ComprehendMedicalAsyncJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListICD10CMInferenceJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member comprehend_medical_async_job_properties_list : ::Array(AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties), "ComprehendMedicalAsyncJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPHIDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs based on their
    # names, status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::ComprehendMedical::ComprehendMedicalAsyncJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPHIDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job returned.
    member comprehend_medical_async_job_properties_list : ::Array(AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties), "ComprehendMedicalAsyncJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRxNormInferenceJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs based on their
    # names, status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::ComprehendMedical::ComprehendMedicalAsyncJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # Identifies the next page of results to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRxNormInferenceJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return in each page. The default is
    # 100.
    member comprehend_medical_async_job_properties_list : ::Array(AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties), "ComprehendMedicalAsyncJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSNOMEDCTInferenceJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member filter : AWS::ComprehendMedical::ComprehendMedicalAsyncJobFilter, "Filter"

    # Identifies the next page of InferSNOMEDCT results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListSNOMEDCTInferenceJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member comprehend_medical_async_job_properties_list : ::Array(AWS::ComprehendMedical::ComprehendMedicalAsyncJobProperties), "ComprehendMedicalAsyncJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The output properties for a detection job.
  class OutputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # When you use the `OutputDataConfig` object with asynchronous
    # operations, you specify the Amazon S3 location where you want to write
    # the output data. The URI must be in the same region as the API
    # endpoint that you are calling. The location is used as the prefix for
    # the actual location of the output.
    member s3_bucket : ::String, "S3Bucket", required: true

    # The path to the output data files in the S3 bucket. Amazon Comprehend
    # Medical creates an output directory using the job ID so that the
    # output from one job does not overwrite the output of another.
    member s3_key : ::String, "S3Key"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::RelationshipType, RelationshipType,
    {Every, "EVERY", ""},
    {WithDosage, "WITH_DOSAGE", ""},
    {AdministeredVia, "ADMINISTERED_VIA", ""},
    {For, "FOR", ""},
    {Negative, "NEGATIVE", ""},
    {Overlap, "OVERLAP", ""},
    {Dosage, "DOSAGE", ""},
    {RouteOrMode, "ROUTE_OR_MODE", ""},
    {Form, "FORM", ""},
    {Frequency, "FREQUENCY", ""},
    {Duration, "DURATION", ""},
    {Strength, "STRENGTH", ""},
    {Rate, "RATE", ""},
    {Acuity, "ACUITY", ""},
    {TestValue, "TEST_VALUE", ""},
    {TestUnits, "TEST_UNITS", ""},
    {TestUnit, "TEST_UNIT", ""},
    {Direction, "DIRECTION", ""},
    {SystemOrganSite, "SYSTEM_ORGAN_SITE", ""},
    {Amount, "AMOUNT", ""},
    {Usage, "USAGE", ""},
    {Quality, "QUALITY", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource identified by the specified Amazon Resource Name (ARN) was
  # not found. Check the ARN and try your request again.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # The extracted attributes that relate to this entity. The attributes
  # recognized by InferRxNorm are `DOSAGE`, `DURATION`, `FORM`, `FREQUENCY`,
  # `RATE`, `ROUTE_OR_MODE`.
  class RxNormAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of attribute. The types of attributes recognized by
    # InferRxNorm are `BRAND_NAME` and `GENERIC_NAME`.
    member type_ : (AWS::ComprehendMedical::RxNormAttributeType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::RxNormAttributeType

    # The level of confidence that Amazon Comprehend Medical has that the
    # segment of text is correctly recognized as an attribute.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend Medical has that the
    # attribute is accurately linked to an entity.
    member relationship_score : ::Float32, "RelationshipScore", converter: AWS::JSON::Float32Converter

    # The numeric identifier for this attribute. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The 0-based character offset in the input text that shows where the
    # attribute begins. The offset returns the UTF-8 code point in the
    # string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # attribute ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The segment of input text which corresponds to the detected attribute.
    member text : ::String, "Text"

    # Contextual information for the attribute. InferRxNorm recognizes the
    # trait `NEGATION` for attributes, i.e. that the patient is not taking a
    # specific dose or form of a medication.
    member traits : ::Array(AWS::ComprehendMedical::RxNormTrait), "Traits"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::RxNormAttributeType, RxNormAttributeType,
    {Dosage, "DOSAGE", ""},
    {Duration, "DURATION", ""},
    {Form, "FORM", ""},
    {Frequency, "FREQUENCY", ""},
    {Rate, "RATE", ""},
    {RouteOrMode, "ROUTE_OR_MODE", ""},
    {Strength, "STRENGTH", ""},
  )

  # The RxNorm concept that the entity could refer to, along with a score
  # indicating the likelihood of the match.
  class RxNormConcept
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The description of the RxNorm concept.
    member description : ::String, "Description"

    # RxNorm concept ID, also known as the RxCUI.
    member code : ::String, "Code"

    # The level of confidence that Amazon Comprehend Medical has that the
    # entity is accurately linked to the reported RxNorm concept.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The collection of medical entities extracted from the input text and
  # their associated information. For each entity, the response provides the
  # entity text, the entity category, where the entity text begins and ends,
  # and the level of confidence that Amazon Comprehend Medical has in the
  # detection and analysis. Attributes and traits of the entity are also
  # returned.
  class RxNormEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The numeric identifier for the entity. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The segment of input text extracted from which the entity was
    # detected.
    member text : ::String, "Text"

    # The category of the entity. The recognized categories are `GENERIC` or
    # `BRAND_NAME`.
    member category : (AWS::ComprehendMedical::RxNormEntityCategory | ::String), "Category", converter: AWS::ComprehendMedical::Converters::RxNormEntityCategory

    # Describes the specific type of entity. For InferRxNorm, the recognized
    # entity type is `MEDICATION`.
    member type_ : (AWS::ComprehendMedical::RxNormEntityType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::RxNormEntityType

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of the detected entity.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The 0-based character offset in the input text that shows where the
    # entity begins. The offset returns the UTF-8 code point in the string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # entity ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The extracted attributes that relate to the entity. The attributes
    # recognized by InferRxNorm are `DOSAGE`, `DURATION`, `FORM`,
    # `FREQUENCY`, `RATE`, `ROUTE_OR_MODE`, and `STRENGTH`.
    member attributes : ::Array(AWS::ComprehendMedical::RxNormAttribute), "Attributes"

    # Contextual information for the entity.
    member traits : ::Array(AWS::ComprehendMedical::RxNormTrait), "Traits"

    # The RxNorm concepts that the entity could refer to, along with a score
    # indicating the likelihood of the match.
    member rx_norm_concepts : ::Array(AWS::ComprehendMedical::RxNormConcept), "RxNormConcepts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::RxNormEntityCategory, RxNormEntityCategory,
    {Medication, "MEDICATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::RxNormEntityType, RxNormEntityType,
    {BrandName, "BRAND_NAME", ""},
    {GenericName, "GENERIC_NAME", ""},
  )

  # The contextual information for the entity. InferRxNorm recognizes the
  # trait `NEGATION`, which is any indication that the patient is not taking
  # a medication.
  class RxNormTrait
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides a name or contextual description about the trait.
    member name : (AWS::ComprehendMedical::RxNormTraitName | ::String), "Name", converter: AWS::ComprehendMedical::Converters::RxNormTraitName

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of the detected trait.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::RxNormTraitName, RxNormTraitName,
    {Negation, "NEGATION", ""},
    {PastHistory, "PAST_HISTORY", ""},
  )

  # The extracted attributes that relate to an entity. An extracted segment
  # of the text that is an attribute of an entity, or otherwise related to
  # an entity, such as the dosage of a medication taken.
  class SNOMEDCTAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The category of the detected attribute. Possible categories include
    # MEDICAL_CONDITION, ANATOMY, and TEST_TREATMENT_PROCEDURE.
    member category : (AWS::ComprehendMedical::SNOMEDCTEntityCategory | ::String), "Category", converter: AWS::ComprehendMedical::Converters::SNOMEDCTEntityCategory

    # The type of attribute. Possible types include DX_NAME, ACUITY,
    # DIRECTION, SYSTEM_ORGAN_SITE,TEST_NAME, TEST_VALUE, TEST_UNIT,
    # PROCEDURE_NAME, and TREATMENT_NAME.
    member type_ : (AWS::ComprehendMedical::SNOMEDCTAttributeType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::SNOMEDCTAttributeType

    # The level of confidence that Amazon Comprehend Medical has that the
    # segment of text is correctly recognized as an attribute.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend Medical has that this
    # attribute is correctly related to this entity.
    member relationship_score : ::Float32, "RelationshipScore", converter: AWS::JSON::Float32Converter

    # The type of relationship that exists between the entity and the
    # related attribute.
    member relationship_type : (AWS::ComprehendMedical::SNOMEDCTRelationshipType | ::String), "RelationshipType", converter: AWS::ComprehendMedical::Converters::SNOMEDCTRelationshipType

    # The numeric identifier for this attribute. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The 0-based character offset in the input text that shows where the
    # attribute begins. The offset returns the UTF-8 code point in the
    # string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # attribute ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # The segment of input text extracted as this attribute.
    member text : ::String, "Text"

    # Contextual information for an attribute. Examples include signs,
    # symptoms, diagnosis, and negation.
    member traits : ::Array(AWS::ComprehendMedical::SNOMEDCTTrait), "Traits"

    # The SNOMED-CT concepts specific to an attribute, along with a score
    # indicating the likelihood of the match.
    member snomedct_concepts : ::Array(AWS::ComprehendMedical::SNOMEDCTConcept), "SNOMEDCTConcepts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::SNOMEDCTAttributeType, SNOMEDCTAttributeType,
    {Acuity, "ACUITY", ""},
    {Quality, "QUALITY", ""},
    {Direction, "DIRECTION", ""},
    {SystemOrganSite, "SYSTEM_ORGAN_SITE", ""},
    {TestValue, "TEST_VALUE", ""},
    {TestUnit, "TEST_UNIT", ""},
  )

  # The SNOMED-CT concepts that the entity could refer to, along with a
  # score indicating the likelihood of the match.
  class SNOMEDCTConcept
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The description of the SNOMED-CT concept.
    member description : ::String, "Description"

    # The numeric ID for the SNOMED-CT concept.
    member code : ::String, "Code"

    # The level of confidence Amazon Comprehend Medical has that the entity
    # should be linked to the identified SNOMED-CT concept.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The information about the revision of the SNOMED-CT ontology in the
  # response. Specifically, the details include the SNOMED-CT edition,
  # language, and version date.
  class SNOMEDCTDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The edition of SNOMED-CT used. The edition used for the InferSNOMEDCT
    # editions is the US edition.
    member edition : ::String, "Edition"

    # The language used in the SNOMED-CT ontology. All Amazon Comprehend
    # Medical operations are US English (en).
    member language : ::String, "Language"

    # The version date of the SNOMED-CT ontology used.
    member version_date : ::String, "VersionDate"

    define_shape_methods
  end

  # The collection of medical entities extracted from the input text and
  # their associated information. For each entity, the response provides the
  # entity text, the entity category, where the entity text begins and ends,
  # and the level of confidence that Amazon Comprehend Medical has in the
  # detection and analysis. Attributes and traits of the entity are also
  # returned.
  class SNOMEDCTEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The numeric identifier for the entity. This is a monotonically
    # increasing id unique within this response rather than a global unique
    # identifier.
    member id : ::Int32, "Id"

    # The segment of input text extracted as this entity.
    member text : ::String, "Text"

    # The category of the detected entity. Possible categories are
    # MEDICAL_CONDITION, ANATOMY, or TEST_TREATMENT_PROCEDURE.
    member category : (AWS::ComprehendMedical::SNOMEDCTEntityCategory | ::String), "Category", converter: AWS::ComprehendMedical::Converters::SNOMEDCTEntityCategory

    # Describes the specific type of entity with category of entities.
    # Possible types include DX_NAME, ACUITY, DIRECTION, SYSTEM_ORGAN_SITE,
    # TEST_NAME, TEST_VALUE, TEST_UNIT, PROCEDURE_NAME, or TREATMENT_NAME.
    member type_ : (AWS::ComprehendMedical::SNOMEDCTEntityType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::SNOMEDCTEntityType

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of the detected entity.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The 0-based character offset in the input text that shows where the
    # entity begins. The offset returns the UTF-8 code point in the string.
    member begin_offset : ::Int32, "BeginOffset"

    # The 0-based character offset in the input text that shows where the
    # entity ends. The offset returns the UTF-8 code point in the string.
    member end_offset : ::Int32, "EndOffset"

    # An extracted segment of the text that is an attribute of an entity, or
    # otherwise related to an entity, such as the dosage of a medication
    # taken.
    member attributes : ::Array(AWS::ComprehendMedical::SNOMEDCTAttribute), "Attributes"

    # Contextual information for the entity.
    member traits : ::Array(AWS::ComprehendMedical::SNOMEDCTTrait), "Traits"

    # The SNOMED concepts that the entity could refer to, along with a score
    # indicating the likelihood of the match.
    member snomedct_concepts : ::Array(AWS::ComprehendMedical::SNOMEDCTConcept), "SNOMEDCTConcepts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::SNOMEDCTEntityCategory, SNOMEDCTEntityCategory,
    {MedicalCondition, "MEDICAL_CONDITION", ""},
    {Anatomy, "ANATOMY", ""},
    {TestTreatmentProcedure, "TEST_TREATMENT_PROCEDURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::SNOMEDCTEntityType, SNOMEDCTEntityType,
    {DxName, "DX_NAME", ""},
    {TestName, "TEST_NAME", ""},
    {ProcedureName, "PROCEDURE_NAME", ""},
    {TreatmentName, "TREATMENT_NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::SNOMEDCTRelationshipType, SNOMEDCTRelationshipType,
    {Acuity, "ACUITY", ""},
    {Quality, "QUALITY", ""},
    {TestValue, "TEST_VALUE", ""},
    {TestUnits, "TEST_UNITS", ""},
    {Direction, "DIRECTION", ""},
    {SystemOrganSite, "SYSTEM_ORGAN_SITE", ""},
    {TestUnit, "TEST_UNIT", ""},
  )

  # Contextual information for an entity.
  class SNOMEDCTTrait
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name or contextual description of a detected trait.
    member name : (AWS::ComprehendMedical::SNOMEDCTTraitName | ::String), "Name", converter: AWS::ComprehendMedical::Converters::SNOMEDCTTraitName

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of a detected trait.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComprehendMedical::SNOMEDCTTraitName, SNOMEDCTTraitName,
    {Negation, "NEGATION", ""},
    {Diagnosis, "DIAGNOSIS", ""},
    {Sign, "SIGN", ""},
    {Symptom, "SYMPTOM", ""},
    {PertainsToFamily, "PERTAINS_TO_FAMILY", ""},
    {Hypothetical, "HYPOTHETICAL", ""},
    {LowConfidence, "LOW_CONFIDENCE", ""},
    {PastHistory, "PAST_HISTORY", ""},
    {Future, "FUTURE", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Comprehend Medical service is temporarily unavailable. Please
  # wait and then retry your request.
  class ServiceUnavailableException < ServiceError
    cbor_error ServiceUnavailableExceptionPayload, message: message
  end

  class StartEntitiesDetectionV2JobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input configuration that specifies the format and location of the
    # input data for the job.
    member input_data_config : AWS::ComprehendMedical::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # The output configuration that specifies where to send the output
    # files.
    member output_data_config : AWS::ComprehendMedical::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that grants Amazon Comprehend Medical read
    # access to your input data. For more information, see [Role-Based
    # Permissions Required for Asynchronous
    # Operations](https://docs.aws.amazon.com/comprehend/latest/dg/access-control-managing-permissions-med.html#auth-role-permissions-med).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend Medical generates one for you.
    member client_request_token : ::String, "ClientRequestToken"

    # An AWS Key Management Service key to encrypt your output files. If you
    # do not specify a key, the files are written in plain text.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The language of the input documents. All documents must be in the same
    # language. Amazon Comprehend Medical processes files in US English
    # (en).
    member language_code : (AWS::ComprehendMedical::LanguageCode | ::String), "LanguageCode", converter: AWS::ComprehendMedical::Converters::LanguageCode, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartEntitiesDetectionV2JobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the `DescribeEntitiesDetectionV2Job` operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartICD10CMInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::ComprehendMedical::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::ComprehendMedical::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that grants Amazon Comprehend Medical read
    # access to your input data. For more information, see [Role-Based
    # Permissions Required for Asynchronous
    # Operations](https://docs.aws.amazon.com/comprehend/latest/dg/access-control-managing-permissions-med.html#auth-role-permissions-med).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend Medical generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # An AWS Key Management Service key to encrypt your output files. If you
    # do not specify a key, the files are written in plain text.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The language of the input documents. All documents must be in the same
    # language.
    member language_code : (AWS::ComprehendMedical::LanguageCode | ::String), "LanguageCode", converter: AWS::ComprehendMedical::Converters::LanguageCode, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartICD10CMInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the `StartICD10CMInferenceJob` operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartPHIDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::ComprehendMedical::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::ComprehendMedical::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that grants Amazon Comprehend Medical read
    # access to your input data. For more information, see [Role-Based
    # Permissions Required for Asynchronous
    # Operations](https://docs.aws.amazon.com/comprehend/latest/dg/access-control-managing-permissions-med.html#auth-role-permissions-med).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend Medical generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # An AWS Key Management Service key to encrypt your output files. If you
    # do not specify a key, the files are written in plain text.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The language of the input documents. All documents must be in the same
    # language.
    member language_code : (AWS::ComprehendMedical::LanguageCode | ::String), "LanguageCode", converter: AWS::ComprehendMedical::Converters::LanguageCode, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartPHIDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the `DescribePHIDetectionJob` operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartRxNormInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::ComprehendMedical::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::ComprehendMedical::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that grants Amazon Comprehend Medical read
    # access to your input data. For more information, see [Role-Based
    # Permissions Required for Asynchronous
    # Operations](https://docs.aws.amazon.com/comprehend/latest/dg/access-control-managing-permissions-med.html#auth-role-permissions-med).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend Medical generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # An AWS Key Management Service key to encrypt your output files. If you
    # do not specify a key, the files are written in plain text.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The language of the input documents. All documents must be in the same
    # language.
    member language_code : (AWS::ComprehendMedical::LanguageCode | ::String), "LanguageCode", converter: AWS::ComprehendMedical::Converters::LanguageCode, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartRxNormInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the job.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartSNOMEDCTInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member input_data_config : AWS::ComprehendMedical::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    member output_data_config : AWS::ComprehendMedical::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that grants Amazon Comprehend Medical read
    # access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The user generated name the asynchronous InferSNOMEDCT job.
    member job_name : ::String, "JobName"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend Medical generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # An AWS Key Management Service key used to encrypt your output files.
    # If you do not specify a key, the files are written in plain text.
    member kms_key : ::String, "KMSKey"

    # **Required.**
    # The language of the input documents. All documents must be in the same
    # language.
    member language_code : (AWS::ComprehendMedical::LanguageCode | ::String), "LanguageCode", converter: AWS::ComprehendMedical::Converters::LanguageCode, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartSNOMEDCTInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the StartSNOMEDCTInferenceJob operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StopEntitiesDetectionV2JobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the medical entities job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopEntitiesDetectionV2JobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the medical entities detection job that was stopped.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StopICD10CMInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopICD10CMInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of job, use
    # this identifier with the `DescribeICD10CMInferenceJob` operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StopPHIDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the PHI detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopPHIDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the PHI detection job that was stopped.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StopRxNormInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopRxNormInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of job, use
    # this identifier with the `DescribeRxNormInferenceJob` operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StopSNOMEDCTInferenceJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The job id of the asynchronous InferSNOMEDCT job to be stopped.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopSNOMEDCTInferenceJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of job, use
    # this identifier with the DescribeSNOMEDCTInferenceJob operation.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  struct TextSizeLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The size of the text you submitted exceeds the size limit. Reduce the
  # size of the text or use a smaller document and then retry your request.
  class TextSizeLimitExceededException < ServiceError
    cbor_error TextSizeLimitExceededExceptionPayload, message: message
  end

  struct TooManyRequestsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have made too many requests within a short period of time. Wait for
  # a short time and then try your request again. Contact customer support
  # for more information about a service limit increase.
  class TooManyRequestsException < ServiceError
    cbor_error TooManyRequestsExceptionPayload, message: message
  end

  # Provides contextual information about the extracted entity.
  class Trait
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides a name or contextual description about the trait.
    member name : (AWS::ComprehendMedical::AttributeName | ::String), "Name", converter: AWS::ComprehendMedical::Converters::AttributeName

    # The level of confidence that Amazon Comprehend Medical has in the
    # accuracy of this trait.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # An attribute that was extracted, but Amazon Comprehend Medical was
  # unable to relate to an entity.
  class UnmappedAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of the unmapped attribute, could be one of the following
    # values: "MEDICATION", "MEDICAL_CONDITION", "ANATOMY",
    # "TEST_AND_TREATMENT_PROCEDURE" or "PROTECTED_HEALTH_INFORMATION".
    member type_ : (AWS::ComprehendMedical::EntityType | ::String), "Type", converter: AWS::ComprehendMedical::Converters::EntityType

    # The specific attribute that has been extracted but not mapped to an
    # entity.
    member attribute : AWS::ComprehendMedical::Attribute, "Attribute"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The filter that you specified for the operation is invalid. Check the
  # filter values that you entered and try your request again.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end
end
