require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Omics
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "omics", sdk_id: "Omics")
    end

    private RETRYABLE_ERRORS_DELETES3ACCESSPOLICY            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETES3ACCESSPOLICY           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETS3ACCESSPOLICY               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETS3ACCESSPOLICY              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTS3ACCESSPOLICY               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTS3ACCESSPOLICY              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTANNOTATIONIMPORTJOB        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTANNOTATIONIMPORTJOB       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETANNOTATIONIMPORTJOB          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETANNOTATIONIMPORTJOB         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELANNOTATIONIMPORTJOB       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELANNOTATIONIMPORTJOB      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANNOTATIONIMPORTJOBS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTANNOTATIONIMPORTJOBS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEANNOTATIONSTORE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEANNOTATIONSTORE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETANNOTATIONSTORE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETANNOTATIONSTORE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEANNOTATIONSTORE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEANNOTATIONSTORE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEANNOTATIONSTORE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEANNOTATIONSTORE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANNOTATIONSTORES            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTANNOTATIONSTORES           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEANNOTATIONSTOREVERSION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEANNOTATIONSTOREVERSION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETANNOTATIONSTOREVERSION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETANNOTATIONSTOREVERSION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEANNOTATIONSTOREVERSION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEANNOTATIONSTOREVERSION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANNOTATIONSTOREVERSIONS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTANNOTATIONSTOREVERSIONS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEANNOTATIONSTOREVERSIONS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEANNOTATIONSTOREVERSIONS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONFIGURATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONFIGURATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONFIGURATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECONFIGURATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONFIGURATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECONFIGURATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONFIGURATIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONFIGURATIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREFERENCESTORE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREFERENCESTORE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREFERENCESTORE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREFERENCESTORE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREFERENCESTORE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEREFERENCESTORE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREFERENCESTORES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREFERENCESTORES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREFERENCEIMPORTJOB           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREFERENCEIMPORTJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREFERENCEIMPORTJOBS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREFERENCEIMPORTJOBS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTREFERENCEIMPORTJOB         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTREFERENCEIMPORTJOB        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREFERENCEMETADATA            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREFERENCEMETADATA           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREFERENCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEREFERENCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREFERENCES                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREFERENCES                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREFERENCE                    = ::Set(::String){"InternalServerException", "RangeNotSatisfiableException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREFERENCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTRUNBATCH                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTRUNBATCH                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBATCH                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBATCH                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBATCH                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEBATCH                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBATCH                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBATCH                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELRUNBATCH                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELRUNBATCH                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERUNBATCH                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERUNBATCH                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRUNSINBATCH                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRUNSINBATCH                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERUNCACHE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERUNCACHE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRUNCACHE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRUNCACHE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERUNCACHE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERUNCACHE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERUNCACHE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERUNCACHE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRUNCACHES                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRUNCACHES                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERUNGROUP                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERUNGROUP                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRUNGROUP                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRUNGROUP                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERUNGROUP                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERUNGROUP                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERUNGROUP                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERUNGROUP                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRUNGROUPS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRUNGROUPS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTRUN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTRUN                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRUN                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRUN                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERUN                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERUN                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRUNS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRUNS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELRUN                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELRUN                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRUNTASK                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRUNTASK                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRUNTASKS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRUNTASKS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESEQUENCESTORE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESEQUENCESTORE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSEQUENCESTORE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSEQUENCESTORE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESEQUENCESTORE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESEQUENCESTORE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESEQUENCESTORE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESEQUENCESTORE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSEQUENCESTORES              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSEQUENCESTORES             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ABORTMULTIPARTREADSETUPLOAD     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ABORTMULTIPARTREADSETUPLOAD    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_COMPLETEMULTIPARTREADSETUPLOAD  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_COMPLETEMULTIPARTREADSETUPLOAD = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMULTIPARTREADSETUPLOAD    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMULTIPARTREADSETUPLOAD   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREADSETACTIVATIONJOB         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREADSETACTIVATIONJOB        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREADSETEXPORTJOB             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREADSETEXPORTJOB            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREADSETIMPORTJOB             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREADSETIMPORTJOB            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMULTIPARTREADSETUPLOADS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMULTIPARTREADSETUPLOADS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREADSETACTIVATIONJOBS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREADSETACTIVATIONJOBS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREADSETEXPORTJOBS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREADSETEXPORTJOBS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREADSETIMPORTJOBS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREADSETIMPORTJOBS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREADSETUPLOADPARTS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREADSETUPLOADPARTS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTREADSETACTIVATIONJOB       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTREADSETACTIVATIONJOB      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTREADSETEXPORTJOB           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTREADSETEXPORTJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTREADSETIMPORTJOB           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTREADSETIMPORTJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPLOADREADSETPART               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPLOADREADSETPART              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREADSETMETADATA              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREADSETMETADATA             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREADSETS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREADSETS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREADSET                      = ::Set(::String){"InternalServerException", "RangeNotSatisfiableException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREADSET                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETEREADSET              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDELETEREADSET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESHARE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESHARE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSHARE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSHARE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTSHARE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTSHARE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESHARE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESHARE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSHARES                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSHARES                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTVARIANTIMPORTJOB           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTVARIANTIMPORTJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETVARIANTIMPORTJOB             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETVARIANTIMPORTJOB            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELVARIANTIMPORTJOB          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELVARIANTIMPORTJOB         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTVARIANTIMPORTJOBS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTVARIANTIMPORTJOBS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEVARIANTSTORE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEVARIANTSTORE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETVARIANTSTORE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETVARIANTSTORE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEVARIANTSTORE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEVARIANTSTORE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEVARIANTSTORE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEVARIANTSTORE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTVARIANTSTORES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTVARIANTSTORES              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOW                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKFLOW                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOW                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKFLOW                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOW                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWORKFLOW                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOW                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKFLOW                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKFLOWVERSION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKFLOWVERSION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKFLOWVERSION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWORKFLOWVERSION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKFLOWVERSION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKFLOWVERSION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKFLOWVERSION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKFLOWVERSION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKFLOWVERSIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKFLOWVERSIONS           = ::Set(::String){"ThrottlingException"}
    # Deletes an access policy for the specified store.
    rest_operation delete_s3_access_policy, "DeleteS3AccessPolicy", ::AWS::Omics::DeleteS3AccessPolicyRequest, ::AWS::Omics::DeleteS3AccessPolicyResponse, "DELETE", "/s3accesspolicy/{s3AccessPointArn}", path_shape: "DeleteS3AccessPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETES3ACCESSPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETES3ACCESSPOLICY},
      host_prefix: "control-storage-"

    # Retrieves details about an access policy on a given store.
    rest_operation get_s3_access_policy, "GetS3AccessPolicy", ::AWS::Omics::GetS3AccessPolicyRequest, ::AWS::Omics::GetS3AccessPolicyResponse, "GET", "/s3accesspolicy/{s3AccessPointArn}", path_shape: "GetS3AccessPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETS3ACCESSPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETS3ACCESSPOLICY},
      host_prefix: "control-storage-"

    # Adds an access policy to the specified store.
    rest_operation put_s3_access_policy, "PutS3AccessPolicy", ::AWS::Omics::PutS3AccessPolicyRequest, ::AWS::Omics::PutS3AccessPolicyResponse, "PUT", "/s3accesspolicy/{s3AccessPointArn}", path_shape: "PutS3AccessPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTS3ACCESSPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTS3ACCESSPOLICY},
      host_prefix: "control-storage-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Starts an annotation import job.
    rest_operation start_annotation_import_job, "StartAnnotationImportJob", ::AWS::Omics::StartAnnotationImportRequest, ::AWS::Omics::StartAnnotationImportResponse, "POST", "/import/annotation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTANNOTATIONIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTANNOTATIONIMPORTJOB},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Gets information about an annotation import job.
    rest_operation get_annotation_import_job, "GetAnnotationImportJob", ::AWS::Omics::GetAnnotationImportRequest, ::AWS::Omics::GetAnnotationImportResponse, "GET", "/import/annotation/{jobId}", path_shape: "GetAnnotationImportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETANNOTATIONIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETANNOTATIONIMPORTJOB},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Cancels an annotation import job.
    rest_operation cancel_annotation_import_job, "CancelAnnotationImportJob", ::AWS::Omics::CancelAnnotationImportRequest, ::AWS::Omics::CancelAnnotationImportResponse, "DELETE", "/import/annotation/{jobId}", path_shape: "CancelAnnotationImportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELANNOTATIONIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_CANCELANNOTATIONIMPORTJOB},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Retrieves a list of annotation import jobs.
    rest_operation list_annotation_import_jobs, "ListAnnotationImportJobs", ::AWS::Omics::ListAnnotationImportJobsRequest, ::AWS::Omics::ListAnnotationImportJobsResponse, "POST", "/import/annotations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTANNOTATIONIMPORTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTANNOTATIONIMPORTJOBS},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Creates an annotation store.
    rest_operation create_annotation_store, "CreateAnnotationStore", ::AWS::Omics::CreateAnnotationStoreRequest, ::AWS::Omics::CreateAnnotationStoreResponse, "POST", "/annotationStore",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEANNOTATIONSTORE, throttling_error_codes: THROTTLING_ERRORS_CREATEANNOTATIONSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Gets information about an annotation store.
    rest_operation get_annotation_store, "GetAnnotationStore", ::AWS::Omics::GetAnnotationStoreRequest, ::AWS::Omics::GetAnnotationStoreResponse, "GET", "/annotationStore/{name}", path_shape: "GetAnnotationStoreRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETANNOTATIONSTORE, throttling_error_codes: THROTTLING_ERRORS_GETANNOTATIONSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Updates an annotation store.
    rest_operation update_annotation_store, "UpdateAnnotationStore", ::AWS::Omics::UpdateAnnotationStoreRequest, ::AWS::Omics::UpdateAnnotationStoreResponse, "POST", "/annotationStore/{name}", path_shape: "UpdateAnnotationStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEANNOTATIONSTORE, throttling_error_codes: THROTTLING_ERRORS_UPDATEANNOTATIONSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Deletes an annotation store.
    rest_operation delete_annotation_store, "DeleteAnnotationStore", ::AWS::Omics::DeleteAnnotationStoreRequest, ::AWS::Omics::DeleteAnnotationStoreResponse, "DELETE", "/annotationStore/{name}", path_shape: "DeleteAnnotationStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEANNOTATIONSTORE, throttling_error_codes: THROTTLING_ERRORS_DELETEANNOTATIONSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Retrieves a list of annotation stores.
    rest_operation list_annotation_stores, "ListAnnotationStores", ::AWS::Omics::ListAnnotationStoresRequest, ::AWS::Omics::ListAnnotationStoresResponse, "POST", "/annotationStores",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTANNOTATIONSTORES, throttling_error_codes: THROTTLING_ERRORS_LISTANNOTATIONSTORES},
      host_prefix: "analytics-"

    # Creates a new version of an annotation store.
    rest_operation create_annotation_store_version, "CreateAnnotationStoreVersion", ::AWS::Omics::CreateAnnotationStoreVersionRequest, ::AWS::Omics::CreateAnnotationStoreVersionResponse, "POST", "/annotationStore/{name}/version", path_shape: "CreateAnnotationStoreVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEANNOTATIONSTOREVERSION, throttling_error_codes: THROTTLING_ERRORS_CREATEANNOTATIONSTOREVERSION},
      host_prefix: "analytics-"

    # Retrieves the metadata for an annotation store version.
    rest_operation get_annotation_store_version, "GetAnnotationStoreVersion", ::AWS::Omics::GetAnnotationStoreVersionRequest, ::AWS::Omics::GetAnnotationStoreVersionResponse, "GET", "/annotationStore/{name}/version/{versionName}", path_shape: "GetAnnotationStoreVersionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETANNOTATIONSTOREVERSION, throttling_error_codes: THROTTLING_ERRORS_GETANNOTATIONSTOREVERSION},
      host_prefix: "analytics-"

    # Updates the description of an annotation store version.
    rest_operation update_annotation_store_version, "UpdateAnnotationStoreVersion", ::AWS::Omics::UpdateAnnotationStoreVersionRequest, ::AWS::Omics::UpdateAnnotationStoreVersionResponse, "POST", "/annotationStore/{name}/version/{versionName}", path_shape: "UpdateAnnotationStoreVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEANNOTATIONSTOREVERSION, throttling_error_codes: THROTTLING_ERRORS_UPDATEANNOTATIONSTOREVERSION},
      host_prefix: "analytics-"

    # Lists the versions of an annotation store.
    rest_operation list_annotation_store_versions, "ListAnnotationStoreVersions", ::AWS::Omics::ListAnnotationStoreVersionsRequest, ::AWS::Omics::ListAnnotationStoreVersionsResponse, "POST", "/annotationStore/{name}/versions", path_shape: "ListAnnotationStoreVersionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTANNOTATIONSTOREVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTANNOTATIONSTOREVERSIONS},
      host_prefix: "analytics-"

    # Deletes one or multiple versions of an annotation store.
    rest_operation delete_annotation_store_versions, "DeleteAnnotationStoreVersions", ::AWS::Omics::DeleteAnnotationStoreVersionsRequest, ::AWS::Omics::DeleteAnnotationStoreVersionsResponse, "POST", "/annotationStore/{name}/versions/delete", path_shape: "DeleteAnnotationStoreVersionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEANNOTATIONSTOREVERSIONS, throttling_error_codes: THROTTLING_ERRORS_DELETEANNOTATIONSTOREVERSIONS},
      host_prefix: "analytics-"

    # Retrieve configuration details for specified name.
    rest_operation get_configuration, "GetConfiguration", ::AWS::Omics::GetConfigurationRequest, ::AWS::Omics::GetConfigurationResponse, "GET", "/configuration/{name}", path_shape: "GetConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETCONFIGURATION},
      host_prefix: "workflows-"

    # Delete an existing configuration.
    rest_operation delete_configuration, "DeleteConfiguration", ::AWS::Omics::DeleteConfigurationRequest, nil, "DELETE", "/configuration/{name}", return_type: Nil, path_shape: "DeleteConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETECONFIGURATION},
      host_prefix: "workflows-"

    # Create a new configuration.
    rest_operation create_configuration, "CreateConfiguration", ::AWS::Omics::CreateConfigurationRequest, ::AWS::Omics::CreateConfigurationResponse, "POST", "/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATECONFIGURATION},
      host_prefix: "workflows-",
      idempotency_token: true

    # List all configurations for the account.
    rest_operation list_configurations, "ListConfigurations", ::AWS::Omics::ListConfigurationsRequest, ::AWS::Omics::ListConfigurationsResponse, "GET", "/configuration",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCONFIGURATIONS},
      host_prefix: "workflows-"

    # Creates a reference store and returns metadata in JSON format.
    # Reference stores are used to store reference genomes in FASTA format.
    # A reference store is created when the first reference genome is
    # imported. To import additional reference genomes from an Amazon S3
    # bucket, use the `StartReferenceImportJob` API operation.
    #
    # For more information, see [Creating a HealthOmics reference
    # store](https://docs.aws.amazon.com/omics/latest/dev/create-reference-store.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation create_reference_store, "CreateReferenceStore", ::AWS::Omics::CreateReferenceStoreRequest, ::AWS::Omics::CreateReferenceStoreResponse, "POST", "/referencestore",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREFERENCESTORE, throttling_error_codes: THROTTLING_ERRORS_CREATEREFERENCESTORE},
      host_prefix: "control-storage-"

    # Gets information about a reference store.
    rest_operation get_reference_store, "GetReferenceStore", ::AWS::Omics::GetReferenceStoreRequest, ::AWS::Omics::GetReferenceStoreResponse, "GET", "/referencestore/{id}", path_shape: "GetReferenceStoreRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREFERENCESTORE, throttling_error_codes: THROTTLING_ERRORS_GETREFERENCESTORE},
      host_prefix: "control-storage-"

    # Deletes a reference store and returns a response with no body if the
    # operation is successful. You can only delete a reference store when it
    # does not contain any reference genomes. To empty a reference store,
    # use `DeleteReference`.
    #
    # For more information about your workflow status, see [Deleting
    # HealthOmics reference and sequence
    # stores](https://docs.aws.amazon.com/omics/latest/dev/deleting-reference-and-sequence-stores.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation delete_reference_store, "DeleteReferenceStore", ::AWS::Omics::DeleteReferenceStoreRequest, ::AWS::Omics::DeleteReferenceStoreResponse, "DELETE", "/referencestore/{id}", path_shape: "DeleteReferenceStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEREFERENCESTORE, throttling_error_codes: THROTTLING_ERRORS_DELETEREFERENCESTORE},
      host_prefix: "control-storage-"

    # Retrieves a list of reference stores linked to your account and
    # returns their metadata in JSON format.
    #
    # For more information, see [Creating a reference
    # store](https://docs.aws.amazon.com/omics/latest/dev/create-reference-store.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation list_reference_stores, "ListReferenceStores", ::AWS::Omics::ListReferenceStoresRequest, ::AWS::Omics::ListReferenceStoresResponse, "POST", "/referencestores",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREFERENCESTORES, throttling_error_codes: THROTTLING_ERRORS_LISTREFERENCESTORES},
      host_prefix: "control-storage-"

    # Monitors the status of a reference import job. This operation can be
    # called after calling the `StartReferenceImportJob` operation.
    rest_operation get_reference_import_job, "GetReferenceImportJob", ::AWS::Omics::GetReferenceImportJobRequest, ::AWS::Omics::GetReferenceImportJobResponse, "GET", "/referencestore/{referenceStoreId}/importjob/{id}", path_shape: "GetReferenceImportJobRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREFERENCEIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETREFERENCEIMPORTJOB},
      host_prefix: "control-storage-"

    # Retrieves the metadata of one or more reference import jobs for a
    # reference store.
    rest_operation list_reference_import_jobs, "ListReferenceImportJobs", ::AWS::Omics::ListReferenceImportJobsRequest, ::AWS::Omics::ListReferenceImportJobsResponse, "POST", "/referencestore/{referenceStoreId}/importjobs", path_shape: "ListReferenceImportJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREFERENCEIMPORTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTREFERENCEIMPORTJOBS},
      host_prefix: "control-storage-"

    # Imports a reference genome from Amazon S3 into a specified reference
    # store. You can have multiple reference genomes in a reference store.
    # You can only import reference genomes one at a time into each
    # reference store. Monitor the status of your reference import job by
    # using the `GetReferenceImportJob` API operation.
    rest_operation start_reference_import_job, "StartReferenceImportJob", ::AWS::Omics::StartReferenceImportJobRequest, ::AWS::Omics::StartReferenceImportJobResponse, "POST", "/referencestore/{referenceStoreId}/importjob", path_shape: "StartReferenceImportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTREFERENCEIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTREFERENCEIMPORTJOB},
      host_prefix: "control-storage-"

    # Retrieves metadata for a reference genome. This operation returns the
    # number of parts, part size, and MD5 of an entire file. This operation
    # does not return tags. To retrieve the list of tags for a read set, use
    # the `ListTagsForResource` API operation.
    rest_operation get_reference_metadata, "GetReferenceMetadata", ::AWS::Omics::GetReferenceMetadataRequest, ::AWS::Omics::GetReferenceMetadataResponse, "GET", "/referencestore/{referenceStoreId}/reference/{id}/metadata", path_shape: "GetReferenceMetadataRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREFERENCEMETADATA, throttling_error_codes: THROTTLING_ERRORS_GETREFERENCEMETADATA},
      host_prefix: "control-storage-"

    # Deletes a reference genome and returns a response with no body if the
    # operation is successful. The read set associated with the reference
    # genome must first be deleted before deleting the reference genome.
    # After the reference genome is deleted, you can delete the reference
    # store using the `DeleteReferenceStore` API operation.
    #
    # For more information, see [Deleting HealthOmics reference and sequence
    # stores](https://docs.aws.amazon.com/omics/latest/dev/deleting-reference-and-sequence-stores.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation delete_reference, "DeleteReference", ::AWS::Omics::DeleteReferenceRequest, ::AWS::Omics::DeleteReferenceResponse, "DELETE", "/referencestore/{referenceStoreId}/reference/{id}", path_shape: "DeleteReferenceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEREFERENCE, throttling_error_codes: THROTTLING_ERRORS_DELETEREFERENCE},
      host_prefix: "control-storage-"

    # Retrieves the metadata of one or more reference genomes in a reference
    # store.
    #
    # For more information, see [Creating a reference
    # store](https://docs.aws.amazon.com/omics/latest/dev/create-reference-store.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation list_references, "ListReferences", ::AWS::Omics::ListReferencesRequest, ::AWS::Omics::ListReferencesResponse, "POST", "/referencestore/{referenceStoreId}/references", path_shape: "ListReferencesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREFERENCES, throttling_error_codes: THROTTLING_ERRORS_LISTREFERENCES},
      host_prefix: "control-storage-"

    # Downloads parts of data from a reference genome and returns the
    # reference file in the same format that it was uploaded.
    #
    # For more information, see [Creating a HealthOmics reference
    # store](https://docs.aws.amazon.com/omics/latest/dev/create-reference-store.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    def get_reference(input : GetReferenceRequest, &__user_block : GetReferenceResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/referencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.reference_store_id, "GetReferenceRequest", "reference_store_id"))), "/reference/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReferenceRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetReference", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_GETREFERENCE, throttling_error_codes: THROTTLING_ERRORS_GETREFERENCE), endpoint_params: ::AWS::Omics::Client::EndpointParams.new, static_endpoint_params: ::AWS::Omics::Client::EndpointParams.new, host_prefix: "storage-") do |__response|
        if __response.success?
          __user_block.call(GetReferenceResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"        then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"      then raise InternalServerException.from_response(__response, __err_body)
          when "RangeNotSatisfiableException" then raise RangeNotSatisfiableException.from_response(__response, __err_body)
          when "RequestTimeoutException"      then raise RequestTimeoutException.from_response(__response, __err_body)
          when "ResourceNotFoundException"    then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"          then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"          then raise ValidationException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_reference, ::AWS::Omics::GetReferenceRequest, ::AWS::Omics::GetReferenceResponse)

    def get_reference(input : GetReferenceRequest) : GetReferenceResponse
      input.validate! if @config.validate_input?
      path = {"/referencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.reference_store_id, "GetReferenceRequest", "reference_store_id"))), "/reference/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReferenceRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetReferenceResponse? = nil
      stream_exec("GET", path, "GetReference", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_GETREFERENCE, throttling_error_codes: THROTTLING_ERRORS_GETREFERENCE), endpoint_params: ::AWS::Omics::Client::EndpointParams.new, static_endpoint_params: ::AWS::Omics::Client::EndpointParams.new, host_prefix: "storage-") do |__response|
        if __response.success?
          __resp = GetReferenceResponse.from_streaming_response(__response)
          if __body = __resp.payload
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.payload = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"        then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"      then raise InternalServerException.from_response(__response, __err_body)
          when "RangeNotSatisfiableException" then raise RangeNotSatisfiableException.from_response(__response, __err_body)
          when "RequestTimeoutException"      then raise RequestTimeoutException.from_response(__response, __err_body)
          when "ResourceNotFoundException"    then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"          then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"          then raise ValidationException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_reference, ::AWS::Omics::GetReferenceRequest, ::AWS::Omics::GetReferenceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_reference_request_parts(input : GetReferenceRequest) : ::AWS::PreparedRequest(::AWS::Omics::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/referencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.reference_store_id, "GetReferenceRequest", "reference_store_id"))), "/reference/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReferenceRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Omics::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetReference",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Omics::Client::EndpointParams.new,
        host_prefix: "storage-",
        body: nil,
      )
    end

    # Starts a batch of workflow runs. You can group up to 100,000 runs into
    # a single batch that share a common configuration defined in
    # `defaultRunSetting`. Per-run overrides can be provided either inline
    # via `inlineSettings` (up to 100 runs) or via a JSON file stored in
    # Amazon S3 via `s3UriSettings` (up to 100,000 runs).
    #
    # `StartRunBatch` validates common fields synchronously and returns
    # immediately with a batch ID and status `CREATING`. The batch
    # transitions to `PENDING` once initial setup completes. Runs are then
    # submitted gradually and asynchronously at a rate governed by your
    # `StartRun` throughput quota.
    rest_operation start_run_batch, "StartRunBatch", ::AWS::Omics::StartRunBatchRequest, ::AWS::Omics::StartRunBatchResponse, "POST", "/runBatch",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTRUNBATCH, throttling_error_codes: THROTTLING_ERRORS_STARTRUNBATCH},
      host_prefix: "workflows-",
      idempotency_token: true

    # Retrieves details and current status for a specific run batch,
    # including submission progress and run execution counts.
    rest_operation get_batch, "GetBatch", ::AWS::Omics::GetBatchRequest, ::AWS::Omics::GetBatchResponse, "GET", "/runBatch/{batchId}", path_shape: "GetBatchRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBATCH, throttling_error_codes: THROTTLING_ERRORS_GETBATCH},
      host_prefix: "workflows-"

    # Deletes a run batch resource and its associated metadata. This
    # operation does not delete the individual workflow runs. To delete the
    # runs, call `DeleteRunBatch` before calling `DeleteBatch`.
    #
    # `DeleteBatch` requires the batch to be in a terminal state:
    # `PROCESSED`, `FAILED`, `CANCELLED`, `RUNS_DELETE_FAILED`, or
    # `RUNS_DELETED`. After `DeleteBatch` completes, the batch metadata is
    # no longer accessible. You cannot call `GetBatch`, `ListRunsInBatch`,
    # `DeleteRunBatch`, or `CancelRunBatch` on a deleted batch.
    rest_operation delete_batch, "DeleteBatch", ::AWS::Omics::DeleteBatchRequest, nil, "DELETE", "/runBatch/{batchId}", return_type: Nil, path_shape: "DeleteBatchRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBATCH, throttling_error_codes: THROTTLING_ERRORS_DELETEBATCH},
      host_prefix: "workflows-"

    # Returns a list of run batches in your account, with optional filtering
    # by status, name, or run group. Results are paginated. Only one filter
    # per call is supported.
    rest_operation list_batch, "ListBatch", ::AWS::Omics::ListBatchRequest, ::AWS::Omics::ListBatchResponse, "GET", "/runBatch",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBATCH, throttling_error_codes: THROTTLING_ERRORS_LISTBATCH},
      host_prefix: "workflows-"

    # Cancels all runs within a specified batch. This operation prevents
    # not-yet-submitted runs from starting and submits `CancelRun` requests
    # for runs that have already started.
    #
    # Cancel is only allowed on batches in `PENDING`, `SUBMITTING`, or
    # `INPROGRESS` state. Cancel operations are non-atomic and may be
    # partially successful. Use `GetBatch` to review
    # `successfulCancelSubmissionCount` and `failedCancelSubmissionCount` in
    # the `submissionSummary`. Only one cancel or delete operation per batch
    # is allowed at a time.
    rest_operation cancel_run_batch, "CancelRunBatch", ::AWS::Omics::CancelRunBatchRequest, ::AWS::Omics::CancelRunBatchResponse, "POST", "/runBatch/cancel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELRUNBATCH, throttling_error_codes: THROTTLING_ERRORS_CANCELRUNBATCH},
      host_prefix: "workflows-"

    # Deletes the individual workflow runs within a batch. This operation is
    # separate from `DeleteBatch`, which removes the batch metadata.
    #
    # Delete is only allowed on batches in `PROCESSED` or `CANCELLED` state.
    # Delete operations are non-atomic and may be partially successful. Use
    # `GetBatch` to review `successfulDeleteSubmissionCount` and
    # `failedDeleteSubmissionCount` in the `submissionSummary`. Only one
    # cancel or delete operation per batch is allowed at a time.
    rest_operation delete_run_batch, "DeleteRunBatch", ::AWS::Omics::DeleteRunBatchRequest, ::AWS::Omics::DeleteRunBatchResponse, "POST", "/runBatch/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERUNBATCH, throttling_error_codes: THROTTLING_ERRORS_DELETERUNBATCH},
      host_prefix: "workflows-"

    # Returns a paginated list of individual workflow runs within a specific
    # batch. Use this operation to map each `runSettingId` to its
    # HealthOmics-generated `runId`, and to check the submission status of
    # each run. Only one filter per call is supported.
    rest_operation list_runs_in_batch, "ListRunsInBatch", ::AWS::Omics::ListRunsInBatchRequest, ::AWS::Omics::ListRunsInBatchResponse, "GET", "/runBatch/{batchId}/run", path_shape: "ListRunsInBatchRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRUNSINBATCH, throttling_error_codes: THROTTLING_ERRORS_LISTRUNSINBATCH},
      host_prefix: "workflows-"

    # Creates a run cache to store and reference task outputs from completed
    # private runs. Specify an Amazon S3 location where Amazon Web Services
    # HealthOmics saves the cached data. This data must be immediately
    # accessible and not in an archived state. You can save intermediate
    # task files to a run cache if they are declared as task outputs in the
    # workflow definition file.
    #
    # For more information, see [Call
    # caching](https://docs.aws.amazon.com/omics/latest/dev/workflows-call-caching.html)
    # and [Creating a run
    # cache](https://docs.aws.amazon.com/omics/latest/dev/workflow-cache-create.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation create_run_cache, "CreateRunCache", ::AWS::Omics::CreateRunCacheRequest, ::AWS::Omics::CreateRunCacheResponse, "POST", "/runCache",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERUNCACHE, throttling_error_codes: THROTTLING_ERRORS_CREATERUNCACHE},
      host_prefix: "workflows-",
      idempotency_token: true

    # Retrieves detailed information about the specified run cache using its
    # ID.
    #
    # For more information, see [Call caching for Amazon Web Services
    # HealthOmics
    # runs](https://docs.aws.amazon.com/omics/latest/dev/workflows-call-caching.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation get_run_cache, "GetRunCache", ::AWS::Omics::GetRunCacheRequest, ::AWS::Omics::GetRunCacheResponse, "GET", "/runCache/{id}", path_shape: "GetRunCacheRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRUNCACHE, throttling_error_codes: THROTTLING_ERRORS_GETRUNCACHE},
      host_prefix: "workflows-"

    # Updates a run cache using its ID and returns a response with no body
    # if the operation is successful. You can update the run cache
    # description, name, or the default run cache behavior with
    # `CACHE_ON_FAILURE` or `CACHE_ALWAYS`. To confirm that your run cache
    # settings have been properly updated, use the `GetRunCache` API
    # operation.
    #
    # For more information, see [How call caching
    # works](https://docs.aws.amazon.com/omics/latest/dev/how-run-cache.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation update_run_cache, "UpdateRunCache", ::AWS::Omics::UpdateRunCacheRequest, nil, "POST", "/runCache/{id}", return_type: Nil, path_shape: "UpdateRunCacheRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERUNCACHE, throttling_error_codes: THROTTLING_ERRORS_UPDATERUNCACHE},
      host_prefix: "workflows-"

    # Deletes a run cache and returns a response with no body if the
    # operation is successful. This action removes the cache metadata stored
    # in the service account, but does not delete the data in Amazon S3. You
    # can access the cache data in Amazon S3, for inspection or to
    # troubleshoot issues. You can remove old cache data using standard S3
    # `Delete` operations.
    #
    # For more information, see [Deleting a run
    # cache](https://docs.aws.amazon.com/omics/latest/dev/workflow-cache-delete.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation delete_run_cache, "DeleteRunCache", ::AWS::Omics::DeleteRunCacheRequest, nil, "DELETE", "/runCache/{id}", return_type: Nil, path_shape: "DeleteRunCacheRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERUNCACHE, throttling_error_codes: THROTTLING_ERRORS_DELETERUNCACHE},
      host_prefix: "workflows-"

    # Retrieves a list of your run caches and the metadata for each cache.
    rest_operation list_run_caches, "ListRunCaches", ::AWS::Omics::ListRunCachesRequest, ::AWS::Omics::ListRunCachesResponse, "GET", "/runCache",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRUNCACHES, throttling_error_codes: THROTTLING_ERRORS_LISTRUNCACHES},
      host_prefix: "workflows-"

    # Creates a run group to limit the compute resources for the runs that
    # are added to the group. Returns an ARN, ID, and tags for the run
    # group.
    rest_operation create_run_group, "CreateRunGroup", ::AWS::Omics::CreateRunGroupRequest, ::AWS::Omics::CreateRunGroupResponse, "POST", "/runGroup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERUNGROUP, throttling_error_codes: THROTTLING_ERRORS_CREATERUNGROUP},
      host_prefix: "workflows-",
      idempotency_token: true

    # Gets information about a run group and returns its metadata.
    rest_operation get_run_group, "GetRunGroup", ::AWS::Omics::GetRunGroupRequest, ::AWS::Omics::GetRunGroupResponse, "GET", "/runGroup/{id}", path_shape: "GetRunGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRUNGROUP, throttling_error_codes: THROTTLING_ERRORS_GETRUNGROUP},
      host_prefix: "workflows-"

    # Updates the settings of a run group and returns a response with no
    # body if the operation is successful.
    #
    # You can update the following settings with `UpdateRunGroup`:
    #
    # - Maximum number of CPUs
    # - Run time (measured in minutes)
    # - Number of GPUs
    # - Number of concurrent runs
    # - Group name
    #
    # To confirm that the settings have been successfully updated, use the
    # `ListRunGroups` or `GetRunGroup` API operations to verify that the
    # desired changes have been made.
    rest_operation update_run_group, "UpdateRunGroup", ::AWS::Omics::UpdateRunGroupRequest, nil, "POST", "/runGroup/{id}", return_type: Nil, path_shape: "UpdateRunGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERUNGROUP, throttling_error_codes: THROTTLING_ERRORS_UPDATERUNGROUP},
      host_prefix: "workflows-"

    # Deletes a run group and returns a response with no body if the
    # operation is successful.
    #
    # To verify that the run group is deleted:
    #
    # - Use `ListRunGroups` to confirm the workflow no longer appears in the
    #   list.
    # - Use `GetRunGroup` to verify the workflow cannot be found.
    rest_operation delete_run_group, "DeleteRunGroup", ::AWS::Omics::DeleteRunGroupRequest, nil, "DELETE", "/runGroup/{id}", return_type: Nil, path_shape: "DeleteRunGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERUNGROUP, throttling_error_codes: THROTTLING_ERRORS_DELETERUNGROUP},
      host_prefix: "workflows-"

    # Retrieves a list of all run groups and returns the metadata for each
    # run group.
    rest_operation list_run_groups, "ListRunGroups", ::AWS::Omics::ListRunGroupsRequest, ::AWS::Omics::ListRunGroupsResponse, "GET", "/runGroup",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRUNGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTRUNGROUPS},
      host_prefix: "workflows-"

    # Starts a new run and returns details about the run, or duplicates an
    # existing run. A run is a single invocation of a workflow. If you
    # provide request IDs, Amazon Web Services HealthOmics identifies
    # duplicate requests and starts the run only once. Monitor the progress
    # of the run by calling the `GetRun` API operation.
    #
    # To start a new run, the following inputs are required:
    #
    # - A service role ARN (`roleArn`).
    # - The run's workflow ID (`workflowId`, not the `uuid` or `runId`).
    # - An Amazon S3 location (`outputUri`) where the run outputs will be
    #   saved.
    # - All required workflow parameters (`parameter`), which can include
    #   optional parameters from the parameter template. The run cannot
    #   include any parameters that are not defined in the parameter
    #   template. To see all possible parameters, use the `GetRun` API
    #   operation.
    # - For runs with a `STATIC` (default) storage type, specify the
    #   required storage capacity (in gibibytes). A storage capacity value
    #   is not required for runs that use `DYNAMIC` storage.
    #
    # `StartRun` can also duplicate an existing run using the run's default
    # values. You can modify these default values and/or add other optional
    # inputs. To duplicate a run, the following inputs are required:
    #
    # - A service role ARN (`roleArn`).
    # - The ID of the run to duplicate (`runId`).
    # - An Amazon S3 location where the run outputs will be saved
    #   (`outputUri`).
    #
    # To learn more about the optional parameters for `StartRun`, see
    # [Starting a
    # run](https://docs.aws.amazon.com/omics/latest/dev/starting-a-run.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    #
    # Use the `retentionMode` input to control how long the metadata for
    # each run is stored in CloudWatch. There are two retention modes:
    #
    # - Specify `REMOVE` to automatically remove the oldest runs when you
    #   reach the maximum service retention limit for runs. It is
    #   recommended that you use the `REMOVE` mode to initiate major run
    #   requests so that your runs do not fail when you reach the limit.
    # - The `retentionMode` is set to the `RETAIN` mode by default, which
    #   allows you to manually remove runs after reaching the maximum
    #   service retention limit. Under this setting, you cannot create
    #   additional runs until you remove the excess runs.
    #
    # To learn more about the retention modes, see [Run retention
    # mode](https://docs.aws.amazon.com/omics/latest/dev/run-retention.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    #
    # You can use Amazon Q CLI to analyze run logs and make performance
    # optimization recommendations. To get started, see the [Amazon Web
    # Services HealthOmics MCP
    # server](https://github.com/awslabs/mcp/tree/main/src/aws-healthomics-mcp-server)
    # on GitHub.
    rest_operation start_run, "StartRun", ::AWS::Omics::StartRunRequest, ::AWS::Omics::StartRunResponse, "POST", "/run",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTRUN, throttling_error_codes: THROTTLING_ERRORS_STARTRUN},
      host_prefix: "workflows-",
      idempotency_token: true

    # Gets detailed information about a specific run using its ID.
    #
    # Amazon Web Services HealthOmics stores a configurable number of runs,
    # as determined by service limits, that are available to the console and
    # API. If `GetRun` does not return the requested run, you can find all
    # run logs in the CloudWatch logs. For more information about viewing
    # the run logs, see [CloudWatch
    # logs](https://docs.aws.amazon.com/omics/latest/dev/monitoring-cloudwatch-logs.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation get_run, "GetRun", ::AWS::Omics::GetRunRequest, ::AWS::Omics::GetRunResponse, "GET", "/run/{id}", path_shape: "GetRunRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRUN, throttling_error_codes: THROTTLING_ERRORS_GETRUN},
      host_prefix: "workflows-"

    # Deletes a run and returns a response with no body if the operation is
    # successful. You can only delete a run that has reached a `COMPLETED`,
    # `FAILED`, or `CANCELLED` stage. A completed run has delivered an
    # output, or was cancelled and resulted in no output. When you delete a
    # run, only the metadata associated with the run is deleted. The run
    # outputs remain in Amazon S3 and logs remain in CloudWatch.
    #
    # To verify that the workflow is deleted:
    #
    # - Use `ListRuns` to confirm the workflow no longer appears in the
    #   list.
    # - Use `GetRun` to verify the workflow cannot be found.
    rest_operation delete_run, "DeleteRun", ::AWS::Omics::DeleteRunRequest, nil, "DELETE", "/run/{id}", return_type: Nil, path_shape: "DeleteRunRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERUN, throttling_error_codes: THROTTLING_ERRORS_DELETERUN},
      host_prefix: "workflows-"

    # Retrieves a list of runs and returns each run's metadata and status.
    #
    # Amazon Web Services HealthOmics stores a configurable number of runs,
    # as determined by service limits, that are available to the console and
    # API. If the `ListRuns` response doesn't include specific runs that you
    # expected, you can find all run logs in the CloudWatch logs. For more
    # information about viewing the run logs, see [CloudWatch
    # logs](https://docs.aws.amazon.com/omics/latest/dev/monitoring-cloudwatch-logs.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation list_runs, "ListRuns", ::AWS::Omics::ListRunsRequest, ::AWS::Omics::ListRunsResponse, "GET", "/run",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRUNS, throttling_error_codes: THROTTLING_ERRORS_LISTRUNS},
      host_prefix: "workflows-"

    # Cancels a run using its ID and returns a response with no body if the
    # operation is successful. To confirm that the run has been cancelled,
    # use the `ListRuns` API operation to check that it is no longer listed.
    rest_operation cancel_run, "CancelRun", ::AWS::Omics::CancelRunRequest, nil, "POST", "/run/{id}/cancel", return_type: Nil, path_shape: "CancelRunRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELRUN, throttling_error_codes: THROTTLING_ERRORS_CANCELRUN},
      host_prefix: "workflows-"

    # Gets detailed information about a run task using its ID.
    rest_operation get_run_task, "GetRunTask", ::AWS::Omics::GetRunTaskRequest, ::AWS::Omics::GetRunTaskResponse, "GET", "/run/{id}/task/{taskId}", path_shape: "GetRunTaskRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRUNTASK, throttling_error_codes: THROTTLING_ERRORS_GETRUNTASK},
      host_prefix: "workflows-"

    # Returns a list of tasks and status information within their specified
    # run. Use this operation to monitor runs and to identify which specific
    # tasks have failed.
    rest_operation list_run_tasks, "ListRunTasks", ::AWS::Omics::ListRunTasksRequest, ::AWS::Omics::ListRunTasksResponse, "GET", "/run/{id}/task", path_shape: "ListRunTasksRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRUNTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTRUNTASKS},
      host_prefix: "workflows-"

    # Creates a sequence store and returns its metadata. Sequence stores are
    # used to store sequence data files called read sets that are saved in
    # FASTQ, BAM, uBAM, or CRAM formats. For aligned formats (BAM and CRAM),
    # a sequence store can only use one reference genome. For unaligned
    # formats (FASTQ and uBAM), a reference genome is not required. You can
    # create multiple sequence stores per region per account.
    #
    # The following are optional parameters you can specify for your
    # sequence store:
    #
    # - Use `s3AccessConfig` to configure your sequence store with S3 access
    #   logs (recommended).
    # - Use `sseConfig` to define your own KMS key for encryption.
    # - Use `eTagAlgorithmFamily` to define which algorithm to use for the
    #   HealthOmics eTag on objects.
    # - Use `fallbackLocation` to define a backup location for storing files
    #   that have failed a direct upload.
    # - Use `propagatedSetLevelTags` to configure tags that propagate to all
    #   objects in your store.
    #
    # For more information, see [Creating a HealthOmics sequence
    # store](https://docs.aws.amazon.com/omics/latest/dev/create-sequence-store.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation create_sequence_store, "CreateSequenceStore", ::AWS::Omics::CreateSequenceStoreRequest, ::AWS::Omics::CreateSequenceStoreResponse, "POST", "/sequencestore",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESEQUENCESTORE, throttling_error_codes: THROTTLING_ERRORS_CREATESEQUENCESTORE},
      host_prefix: "control-storage-",
      idempotency_token: true

    # Retrieves metadata for a sequence store using its ID and returns it in
    # JSON format.
    rest_operation get_sequence_store, "GetSequenceStore", ::AWS::Omics::GetSequenceStoreRequest, ::AWS::Omics::GetSequenceStoreResponse, "GET", "/sequencestore/{id}", path_shape: "GetSequenceStoreRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSEQUENCESTORE, throttling_error_codes: THROTTLING_ERRORS_GETSEQUENCESTORE},
      host_prefix: "control-storage-"

    # Update one or more parameters for the sequence store.
    rest_operation update_sequence_store, "UpdateSequenceStore", ::AWS::Omics::UpdateSequenceStoreRequest, ::AWS::Omics::UpdateSequenceStoreResponse, "PATCH", "/sequencestore/{id}", path_shape: "UpdateSequenceStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESEQUENCESTORE, throttling_error_codes: THROTTLING_ERRORS_UPDATESEQUENCESTORE},
      host_prefix: "control-storage-",
      idempotency_token: true

    # Deletes a sequence store and returns a response with no body if the
    # operation is successful. You can only delete a sequence store when it
    # does not contain any read sets.
    #
    # Use the `BatchDeleteReadSet` API operation to ensure that all read
    # sets in the sequence store are deleted. When a sequence store is
    # deleted, all tags associated with the store are also deleted.
    #
    # For more information, see [Deleting HealthOmics reference and sequence
    # stores](https://docs.aws.amazon.com/omics/latest/dev/deleting-reference-and-sequence-stores.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation delete_sequence_store, "DeleteSequenceStore", ::AWS::Omics::DeleteSequenceStoreRequest, ::AWS::Omics::DeleteSequenceStoreResponse, "DELETE", "/sequencestore/{id}", path_shape: "DeleteSequenceStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESEQUENCESTORE, throttling_error_codes: THROTTLING_ERRORS_DELETESEQUENCESTORE},
      host_prefix: "control-storage-"

    # Retrieves a list of sequence stores and returns each sequence store's
    # metadata.
    #
    # For more information, see [Creating a HealthOmics sequence
    # store](https://docs.aws.amazon.com/omics/latest/dev/create-sequence-store.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation list_sequence_stores, "ListSequenceStores", ::AWS::Omics::ListSequenceStoresRequest, ::AWS::Omics::ListSequenceStoresResponse, "POST", "/sequencestores",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSEQUENCESTORES, throttling_error_codes: THROTTLING_ERRORS_LISTSEQUENCESTORES},
      host_prefix: "control-storage-"

    # Stops a multipart read set upload into a sequence store and returns a
    # response with no body if the operation is successful. To confirm that
    # a multipart read set upload has been stopped, use the
    # `ListMultipartReadSetUploads` API operation to view all active
    # multipart read set uploads.
    rest_operation abort_multipart_read_set_upload, "AbortMultipartReadSetUpload", ::AWS::Omics::AbortMultipartReadSetUploadRequest, ::AWS::Omics::AbortMultipartReadSetUploadResponse, "DELETE", "/sequencestore/{sequenceStoreId}/upload/{uploadId}/abort", path_shape: "AbortMultipartReadSetUploadRequest",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ABORTMULTIPARTREADSETUPLOAD, throttling_error_codes: THROTTLING_ERRORS_ABORTMULTIPARTREADSETUPLOAD},
      host_prefix: "control-storage-"

    # Completes a multipart read set upload into a sequence store after you
    # have initiated the upload process with `CreateMultipartReadSetUpload`
    # and uploaded all read set parts using `UploadReadSetPart`. You must
    # specify the parts you uploaded using the parts parameter. If the
    # operation is successful, it returns the read set ID(s) of the uploaded
    # read set(s).
    #
    # For more information, see [Direct upload to a sequence
    # store](https://docs.aws.amazon.com/omics/latest/dev/synchronous-uploads.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation complete_multipart_read_set_upload, "CompleteMultipartReadSetUpload", ::AWS::Omics::CompleteMultipartReadSetUploadRequest, ::AWS::Omics::CompleteMultipartReadSetUploadResponse, "POST", "/sequencestore/{sequenceStoreId}/upload/{uploadId}/complete", path_shape: "CompleteMultipartReadSetUploadRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_COMPLETEMULTIPARTREADSETUPLOAD, throttling_error_codes: THROTTLING_ERRORS_COMPLETEMULTIPARTREADSETUPLOAD},
      host_prefix: "storage-"

    # Initiates a multipart read set upload for uploading partitioned source
    # files into a sequence store. You can directly import source files from
    # an EC2 instance and other local compute, or from an S3 bucket. To
    # separate these source files into parts, use the `split` operation.
    # Each part cannot be larger than 100 MB. If the operation is
    # successful, it provides an `uploadId` which is required by the
    # `UploadReadSetPart` API operation to upload parts into a sequence
    # store.
    #
    # To continue uploading a multipart read set into your sequence store,
    # you must use the `UploadReadSetPart` API operation to upload each part
    # individually following the steps below:
    #
    # - Specify the `uploadId` obtained from the previous call to
    #   `CreateMultipartReadSetUpload`.
    # - Upload parts for that `uploadId`.
    #
    # When you have finished uploading parts, use the
    # `CompleteMultipartReadSetUpload` API to complete the multipart read
    # set upload and to retrieve the final read set IDs in the response.
    #
    # To learn more about creating parts and the `split` operation, see
    # [Direct upload to a sequence
    # store](https://docs.aws.amazon.com/omics/latest/dev/synchronous-uploads.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation create_multipart_read_set_upload, "CreateMultipartReadSetUpload", ::AWS::Omics::CreateMultipartReadSetUploadRequest, ::AWS::Omics::CreateMultipartReadSetUploadResponse, "POST", "/sequencestore/{sequenceStoreId}/upload", path_shape: "CreateMultipartReadSetUploadRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMULTIPARTREADSETUPLOAD, throttling_error_codes: THROTTLING_ERRORS_CREATEMULTIPARTREADSETUPLOAD},
      host_prefix: "control-storage-"

    # Returns detailed information about the status of a read set activation
    # job in JSON format.
    rest_operation get_read_set_activation_job, "GetReadSetActivationJob", ::AWS::Omics::GetReadSetActivationJobRequest, ::AWS::Omics::GetReadSetActivationJobResponse, "GET", "/sequencestore/{sequenceStoreId}/activationjob/{id}", path_shape: "GetReadSetActivationJobRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREADSETACTIVATIONJOB, throttling_error_codes: THROTTLING_ERRORS_GETREADSETACTIVATIONJOB},
      host_prefix: "control-storage-"

    # Retrieves status information about a read set export job and returns
    # the data in JSON format. Use this operation to actively monitor the
    # progress of an export job.
    rest_operation get_read_set_export_job, "GetReadSetExportJob", ::AWS::Omics::GetReadSetExportJobRequest, ::AWS::Omics::GetReadSetExportJobResponse, "GET", "/sequencestore/{sequenceStoreId}/exportjob/{id}", path_shape: "GetReadSetExportJobRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREADSETEXPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETREADSETEXPORTJOB},
      host_prefix: "control-storage-"

    # Gets detailed and status information about a read set import job and
    # returns the data in JSON format.
    rest_operation get_read_set_import_job, "GetReadSetImportJob", ::AWS::Omics::GetReadSetImportJobRequest, ::AWS::Omics::GetReadSetImportJobResponse, "GET", "/sequencestore/{sequenceStoreId}/importjob/{id}", path_shape: "GetReadSetImportJobRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREADSETIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETREADSETIMPORTJOB},
      host_prefix: "control-storage-"

    # Lists in-progress multipart read set uploads for a sequence store and
    # returns it in a JSON formatted output. Multipart read set uploads are
    # initiated by the `CreateMultipartReadSetUploads` API operation. This
    # operation returns a response with no body when the upload is complete.
    rest_operation list_multipart_read_set_uploads, "ListMultipartReadSetUploads", ::AWS::Omics::ListMultipartReadSetUploadsRequest, ::AWS::Omics::ListMultipartReadSetUploadsResponse, "POST", "/sequencestore/{sequenceStoreId}/uploads", path_shape: "ListMultipartReadSetUploadsRequest",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMULTIPARTREADSETUPLOADS, throttling_error_codes: THROTTLING_ERRORS_LISTMULTIPARTREADSETUPLOADS},
      host_prefix: "control-storage-"

    # Retrieves a list of read set activation jobs and returns the metadata
    # in a JSON formatted output. To extract metadata from a read set
    # activation job, use the `GetReadSetActivationJob` API operation.
    rest_operation list_read_set_activation_jobs, "ListReadSetActivationJobs", ::AWS::Omics::ListReadSetActivationJobsRequest, ::AWS::Omics::ListReadSetActivationJobsResponse, "POST", "/sequencestore/{sequenceStoreId}/activationjobs", path_shape: "ListReadSetActivationJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREADSETACTIVATIONJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTREADSETACTIVATIONJOBS},
      host_prefix: "control-storage-"

    # Retrieves a list of read set export jobs in a JSON formatted response.
    # This API operation is used to check the status of a read set export
    # job initiated by the `StartReadSetExportJob` API operation.
    rest_operation list_read_set_export_jobs, "ListReadSetExportJobs", ::AWS::Omics::ListReadSetExportJobsRequest, ::AWS::Omics::ListReadSetExportJobsResponse, "POST", "/sequencestore/{sequenceStoreId}/exportjobs", path_shape: "ListReadSetExportJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREADSETEXPORTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTREADSETEXPORTJOBS},
      host_prefix: "control-storage-"

    # Retrieves a list of read set import jobs and returns the data in JSON
    # format.
    rest_operation list_read_set_import_jobs, "ListReadSetImportJobs", ::AWS::Omics::ListReadSetImportJobsRequest, ::AWS::Omics::ListReadSetImportJobsResponse, "POST", "/sequencestore/{sequenceStoreId}/importjobs", path_shape: "ListReadSetImportJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREADSETIMPORTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTREADSETIMPORTJOBS},
      host_prefix: "control-storage-"

    # Lists all parts in a multipart read set upload for a sequence store
    # and returns the metadata in a JSON formatted output.
    rest_operation list_read_set_upload_parts, "ListReadSetUploadParts", ::AWS::Omics::ListReadSetUploadPartsRequest, ::AWS::Omics::ListReadSetUploadPartsResponse, "POST", "/sequencestore/{sequenceStoreId}/upload/{uploadId}/parts", path_shape: "ListReadSetUploadPartsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREADSETUPLOADPARTS, throttling_error_codes: THROTTLING_ERRORS_LISTREADSETUPLOADPARTS},
      host_prefix: "control-storage-"

    # Activates an archived read set and returns its metadata in a JSON
    # formatted output. Amazon Web Services HealthOmics automatically
    # archives unused read sets after 30 days. To monitor the status of your
    # read set activation job, use the `GetReadSetActivationJob` operation.
    #
    # To learn more, see [Activating read
    # sets](https://docs.aws.amazon.com/omics/latest/dev/activating-read-sets.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation start_read_set_activation_job, "StartReadSetActivationJob", ::AWS::Omics::StartReadSetActivationJobRequest, ::AWS::Omics::StartReadSetActivationJobResponse, "POST", "/sequencestore/{sequenceStoreId}/activationjob", path_shape: "StartReadSetActivationJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTREADSETACTIVATIONJOB, throttling_error_codes: THROTTLING_ERRORS_STARTREADSETACTIVATIONJOB},
      host_prefix: "control-storage-"

    # Starts a read set export job. When the export job is finished, the
    # read set is exported to an Amazon S3 bucket which can be retrieved
    # using the `GetReadSetExportJob` API operation.
    #
    # To monitor the status of the export job, use the
    # `ListReadSetExportJobs` API operation.
    rest_operation start_read_set_export_job, "StartReadSetExportJob", ::AWS::Omics::StartReadSetExportJobRequest, ::AWS::Omics::StartReadSetExportJobResponse, "POST", "/sequencestore/{sequenceStoreId}/exportjob", path_shape: "StartReadSetExportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTREADSETEXPORTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTREADSETEXPORTJOB},
      host_prefix: "control-storage-"

    # Imports a read set from the sequence store. Read set import jobs
    # support a maximum of 100 read sets of different types. Monitor the
    # progress of your read set import job by calling the
    # `GetReadSetImportJob` API operation.
    rest_operation start_read_set_import_job, "StartReadSetImportJob", ::AWS::Omics::StartReadSetImportJobRequest, ::AWS::Omics::StartReadSetImportJobResponse, "POST", "/sequencestore/{sequenceStoreId}/importjob", path_shape: "StartReadSetImportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTREADSETIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTREADSETIMPORTJOB},
      host_prefix: "control-storage-"

    # Uploads a specific part of a read set into a sequence store. When you
    # a upload a read set part with a part number that already exists, the
    # new part replaces the existing one. This operation returns a JSON
    # formatted response containing a string identifier that is used to
    # confirm that parts are being added to the intended upload.
    #
    # For more information, see [Direct upload to a sequence
    # store](https://docs.aws.amazon.com/omics/latest/dev/synchronous-uploads.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation upload_read_set_part, "UploadReadSetPart", ::AWS::Omics::UploadReadSetPartRequest, ::AWS::Omics::UploadReadSetPartResponse, "PUT", "/sequencestore/{sequenceStoreId}/upload/{uploadId}/part",
      path: {"/sequencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.sequence_store_id, "UploadReadSetPartRequest", "sequence_store_id"))), "/upload/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.upload_id, "UploadReadSetPartRequest", "upload_id"))), "/part"}.join(""),
      body: input.payload, content_type: "application/octet-stream",
      errors: [AccessDeniedException, InternalServerException, NotSupportedOperationException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {unsigned_payload: true, request_streaming: true, requires_length: true, retryable_error_codes: RETRYABLE_ERRORS_UPLOADREADSETPART, throttling_error_codes: THROTTLING_ERRORS_UPLOADREADSETPART},
      host_prefix: "storage-"

    # Retrieves the metadata for a read set from a sequence store in JSON
    # format. This operation does not return tags. To retrieve the list of
    # tags for a read set, use the `ListTagsForResource` API operation.
    rest_operation get_read_set_metadata, "GetReadSetMetadata", ::AWS::Omics::GetReadSetMetadataRequest, ::AWS::Omics::GetReadSetMetadataResponse, "GET", "/sequencestore/{sequenceStoreId}/readset/{id}/metadata", path_shape: "GetReadSetMetadataRequest",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREADSETMETADATA, throttling_error_codes: THROTTLING_ERRORS_GETREADSETMETADATA},
      host_prefix: "control-storage-"

    # Retrieves a list of read sets from a sequence store ID and returns the
    # metadata in JSON format.
    rest_operation list_read_sets, "ListReadSets", ::AWS::Omics::ListReadSetsRequest, ::AWS::Omics::ListReadSetsResponse, "POST", "/sequencestore/{sequenceStoreId}/readsets", path_shape: "ListReadSetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREADSETS, throttling_error_codes: THROTTLING_ERRORS_LISTREADSETS},
      host_prefix: "control-storage-"

    # Retrieves detailed information from parts of a read set and returns
    # the read set in the same format that it was uploaded. You must have
    # read sets uploaded to your sequence store in order to run this
    # operation.
    def get_read_set(input : GetReadSetRequest, &__user_block : GetReadSetResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/sequencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.sequence_store_id, "GetReadSetRequest", "sequence_store_id"))), "/readset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReadSetRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetReadSet", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_GETREADSET, throttling_error_codes: THROTTLING_ERRORS_GETREADSET), endpoint_params: ::AWS::Omics::Client::EndpointParams.new, static_endpoint_params: ::AWS::Omics::Client::EndpointParams.new, host_prefix: "storage-") do |__response|
        if __response.success?
          __user_block.call(GetReadSetResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"        then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"            then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"      then raise InternalServerException.from_response(__response, __err_body)
          when "RangeNotSatisfiableException" then raise RangeNotSatisfiableException.from_response(__response, __err_body)
          when "RequestTimeoutException"      then raise RequestTimeoutException.from_response(__response, __err_body)
          when "ResourceNotFoundException"    then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"          then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"          then raise ValidationException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_read_set, ::AWS::Omics::GetReadSetRequest, ::AWS::Omics::GetReadSetResponse)

    def get_read_set(input : GetReadSetRequest) : GetReadSetResponse
      input.validate! if @config.validate_input?
      path = {"/sequencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.sequence_store_id, "GetReadSetRequest", "sequence_store_id"))), "/readset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReadSetRequest", "id")))}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetReadSetResponse? = nil
      stream_exec("GET", path, "GetReadSet", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_GETREADSET, throttling_error_codes: THROTTLING_ERRORS_GETREADSET), endpoint_params: ::AWS::Omics::Client::EndpointParams.new, static_endpoint_params: ::AWS::Omics::Client::EndpointParams.new, host_prefix: "storage-") do |__response|
        if __response.success?
          __resp = GetReadSetResponse.from_streaming_response(__response)
          if __body = __resp.payload
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.payload = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"        then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"            then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException"      then raise InternalServerException.from_response(__response, __err_body)
          when "RangeNotSatisfiableException" then raise RangeNotSatisfiableException.from_response(__response, __err_body)
          when "RequestTimeoutException"      then raise RequestTimeoutException.from_response(__response, __err_body)
          when "ResourceNotFoundException"    then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"          then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"          then raise ValidationException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_read_set, ::AWS::Omics::GetReadSetRequest, ::AWS::Omics::GetReadSetResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_read_set_request_parts(input : GetReadSetRequest) : ::AWS::PreparedRequest(::AWS::Omics::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/sequencestore/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.sequence_store_id, "GetReadSetRequest", "sequence_store_id"))), "/readset/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.id, "GetReadSetRequest", "id")))}.join("")
      ::AWS::PreparedRequest(::AWS::Omics::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetReadSet",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Omics::Client::EndpointParams.new,
        host_prefix: "storage-",
        body: nil,
      )
    end

    # Deletes one or more read sets. If the operation is successful, it
    # returns a response with no body. If there is an error with deleting
    # one of the read sets, the operation returns an error list. If the
    # operation successfully deletes only a subset of files, it will return
    # an error list for the remaining files that fail to be deleted. There
    # is a limit of 100 read sets that can be deleted in each
    # `BatchDeleteReadSet` API call.
    rest_operation batch_delete_read_set, "BatchDeleteReadSet", ::AWS::Omics::BatchDeleteReadSetRequest, ::AWS::Omics::BatchDeleteReadSetResponse, "POST", "/sequencestore/{sequenceStoreId}/readset/batch/delete", path_shape: "BatchDeleteReadSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETEREADSET, throttling_error_codes: THROTTLING_ERRORS_BATCHDELETEREADSET},
      host_prefix: "control-storage-"

    # Creates a cross-account shared resource. The resource owner makes an
    # offer to share the resource with the principal subscriber (an Amazon
    # Web Services user with a different account than the resource owner).
    #
    # The following resources support cross-account sharing:
    #
    # - HealthOmics variant stores
    # - HealthOmics annotation stores
    # - Private workflows
    rest_operation create_share, "CreateShare", ::AWS::Omics::CreateShareRequest, ::AWS::Omics::CreateShareResponse, "POST", "/share",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESHARE, throttling_error_codes: THROTTLING_ERRORS_CREATESHARE},
      host_prefix: "analytics-"

    # Retrieves the metadata for the specified resource share.
    rest_operation get_share, "GetShare", ::AWS::Omics::GetShareRequest, ::AWS::Omics::GetShareResponse, "GET", "/share/{shareId}", path_shape: "GetShareRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSHARE, throttling_error_codes: THROTTLING_ERRORS_GETSHARE},
      host_prefix: "analytics-"

    # Accept a resource share request.
    rest_operation accept_share, "AcceptShare", ::AWS::Omics::AcceptShareRequest, ::AWS::Omics::AcceptShareResponse, "POST", "/share/{shareId}", path_shape: "AcceptShareRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTSHARE, throttling_error_codes: THROTTLING_ERRORS_ACCEPTSHARE},
      host_prefix: "analytics-"

    # Deletes a resource share. If you are the resource owner, the
    # subscriber will no longer have access to the shared resource. If you
    # are the subscriber, this operation deletes your access to the share.
    rest_operation delete_share, "DeleteShare", ::AWS::Omics::DeleteShareRequest, ::AWS::Omics::DeleteShareResponse, "DELETE", "/share/{shareId}", path_shape: "DeleteShareRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESHARE, throttling_error_codes: THROTTLING_ERRORS_DELETESHARE},
      host_prefix: "analytics-"

    # Retrieves the resource shares associated with an account. Use the
    # filter parameter to retrieve a specific subset of the shares.
    rest_operation list_shares, "ListShares", ::AWS::Omics::ListSharesRequest, ::AWS::Omics::ListSharesResponse, "POST", "/shares",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSHARES, throttling_error_codes: THROTTLING_ERRORS_LISTSHARES},
      host_prefix: "analytics-"

    # Retrieves a list of tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Omics::ListTagsForResourceRequest, ::AWS::Omics::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE},
      host_prefix: "tags-"

    # Tags a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Omics::TagResourceRequest, ::AWS::Omics::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE},
      host_prefix: "tags-"

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Omics::UntagResourceRequest, ::AWS::Omics::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE},
      host_prefix: "tags-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Starts a variant import job.
    rest_operation start_variant_import_job, "StartVariantImportJob", ::AWS::Omics::StartVariantImportRequest, ::AWS::Omics::StartVariantImportResponse, "POST", "/import/variant",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTVARIANTIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_STARTVARIANTIMPORTJOB},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Gets information about a variant import job.
    rest_operation get_variant_import_job, "GetVariantImportJob", ::AWS::Omics::GetVariantImportRequest, ::AWS::Omics::GetVariantImportResponse, "GET", "/import/variant/{jobId}", path_shape: "GetVariantImportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVARIANTIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETVARIANTIMPORTJOB},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Cancels a variant import job.
    rest_operation cancel_variant_import_job, "CancelVariantImportJob", ::AWS::Omics::CancelVariantImportRequest, ::AWS::Omics::CancelVariantImportResponse, "DELETE", "/import/variant/{jobId}", path_shape: "CancelVariantImportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELVARIANTIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_CANCELVARIANTIMPORTJOB},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Retrieves a list of variant import jobs.
    rest_operation list_variant_import_jobs, "ListVariantImportJobs", ::AWS::Omics::ListVariantImportJobsRequest, ::AWS::Omics::ListVariantImportJobsResponse, "POST", "/import/variants",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVARIANTIMPORTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTVARIANTIMPORTJOBS},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Creates a variant store.
    rest_operation create_variant_store, "CreateVariantStore", ::AWS::Omics::CreateVariantStoreRequest, ::AWS::Omics::CreateVariantStoreResponse, "POST", "/variantStore",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEVARIANTSTORE, throttling_error_codes: THROTTLING_ERRORS_CREATEVARIANTSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Gets information about a variant store.
    rest_operation get_variant_store, "GetVariantStore", ::AWS::Omics::GetVariantStoreRequest, ::AWS::Omics::GetVariantStoreResponse, "GET", "/variantStore/{name}", path_shape: "GetVariantStoreRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVARIANTSTORE, throttling_error_codes: THROTTLING_ERRORS_GETVARIANTSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Updates a variant store.
    rest_operation update_variant_store, "UpdateVariantStore", ::AWS::Omics::UpdateVariantStoreRequest, ::AWS::Omics::UpdateVariantStoreResponse, "POST", "/variantStore/{name}", path_shape: "UpdateVariantStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEVARIANTSTORE, throttling_error_codes: THROTTLING_ERRORS_UPDATEVARIANTSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Deletes a variant store.
    rest_operation delete_variant_store, "DeleteVariantStore", ::AWS::Omics::DeleteVariantStoreRequest, ::AWS::Omics::DeleteVariantStoreResponse, "DELETE", "/variantStore/{name}", path_shape: "DeleteVariantStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVARIANTSTORE, throttling_error_codes: THROTTLING_ERRORS_DELETEVARIANTSTORE},
      host_prefix: "analytics-"

    # **Important:**
    #
    # Amazon Web Services HealthOmics variant stores and annotation stores
    # are no longer open to new customers. Existing customers can continue
    # to use the service as normal. For more information, see [Amazon Web
    # Services HealthOmics variant store and annotation store availability
    # change](https://docs.aws.amazon.com/omics/latest/dev/variant-store-availability-change.html).
    #
    # Retrieves a list of variant stores.
    rest_operation list_variant_stores, "ListVariantStores", ::AWS::Omics::ListVariantStoresRequest, ::AWS::Omics::ListVariantStoresResponse, "POST", "/variantStores",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVARIANTSTORES, throttling_error_codes: THROTTLING_ERRORS_LISTVARIANTSTORES},
      host_prefix: "analytics-"

    # Creates a private workflow. Before you create a private workflow, you
    # must create and configure these required resources:
    #
    # - *Workflow definition file:* A workflow definition file written in
    #   WDL, Nextflow, or CWL. The workflow definition specifies the inputs
    #   and outputs for runs that use the workflow. It also includes
    #   specifications for the runs and run tasks for your workflow,
    #   including compute and memory requirements. The workflow definition
    #   file must be in `.zip` format. For more information, see [Workflow
    #   definition
    #   files](https://docs.aws.amazon.com/omics/latest/dev/workflow-definition-files.html)
    #   in Amazon Web Services HealthOmics. You can use Amazon Q CLI to
    #   build and validate your workflow definition files in WDL, Nextflow,
    #   and CWL. For more information, see [Example prompts for Amazon Q
    #   CLI](https://docs.aws.amazon.com/omics/latest/dev/getting-started.html#omics-q-prompts)
    #   and the [Amazon Web Services HealthOmics Agentic generative AI
    #   tutorial](https://github.com/aws-samples/aws-healthomics-tutorials/tree/main/generative-ai)
    #   on GitHub.
    #
    # *(Optional) Parameter template file:* A parameter template file
    # written in JSON. Create the file to define the run parameters, or
    # Amazon Web Services HealthOmics generates the parameter template for
    # you. For more information, see [Parameter template files for
    # HealthOmics
    # workflows](https://docs.aws.amazon.com/omics/latest/dev/parameter-templates.html).
    #
    # *ECR container images:* Create container images for the workflow in a
    # private ECR repository, or synchronize images from a supported
    # upstream registry with your Amazon ECR private repository.
    #
    # *(Optional) Sentieon licenses:* Request a Sentieon license to use the
    # Sentieon software in private workflows.
    #
    # For more information, see [Creating or updating a private workflow in
    # Amazon Web Services
    # HealthOmics](https://docs.aws.amazon.com/omics/latest/dev/creating-private-workflows.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation create_workflow, "CreateWorkflow", ::AWS::Omics::CreateWorkflowRequest, ::AWS::Omics::CreateWorkflowResponse, "POST", "/workflow",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKFLOW},
      host_prefix: "workflows-",
      idempotency_token: true

    # Gets all information about a workflow using its ID.
    #
    # If a workflow is shared with you, you cannot export the workflow.
    #
    # For more information about your workflow status, see [Verify the
    # workflow
    # status](https://docs.aws.amazon.com/omics/latest/dev/using-get-workflow.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation get_workflow, "GetWorkflow", ::AWS::Omics::GetWorkflowRequest, ::AWS::Omics::GetWorkflowResponse, "GET", "/workflow/{id}", path_shape: "GetWorkflowRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_GETWORKFLOW},
      host_prefix: "workflows-"

    # Updates information about a workflow.
    #
    # You can update the following workflow information:
    #
    # - Name
    # - Description
    # - Default storage type
    # - Default storage capacity (with workflow ID)
    #
    # This operation returns a response with no body if the operation is
    # successful. You can check the workflow updates by calling the
    # `GetWorkflow` API operation.
    #
    # For more information, see [Update a private
    # workflow](https://docs.aws.amazon.com/omics/latest/dev/update-private-workflow.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation update_workflow, "UpdateWorkflow", ::AWS::Omics::UpdateWorkflowRequest, nil, "POST", "/workflow/{id}", return_type: Nil, path_shape: "UpdateWorkflowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_UPDATEWORKFLOW},
      host_prefix: "workflows-"

    # Deletes a workflow by specifying its ID. This operation returns a
    # response with no body if the deletion is successful.
    #
    # To verify that the workflow is deleted:
    #
    # - Use `ListWorkflows` to confirm the workflow no longer appears in the
    #   list.
    # - Use `GetWorkflow` to verify the workflow cannot be found.
    rest_operation delete_workflow, "DeleteWorkflow", ::AWS::Omics::DeleteWorkflowRequest, nil, "DELETE", "/workflow/{id}", return_type: Nil, path_shape: "DeleteWorkflowRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOW, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKFLOW},
      host_prefix: "workflows-"

    # Retrieves a list of existing workflows. You can filter for specific
    # workflows by their name and type. Using the type parameter, specify
    # `PRIVATE` to retrieve a list of private workflows or specify
    # `READY2RUN` for a list of all Ready2Run workflows. If you do not
    # specify the type of workflow, this operation returns a list of
    # existing workflows.
    rest_operation list_workflows, "ListWorkflows", ::AWS::Omics::ListWorkflowsRequest, ::AWS::Omics::ListWorkflowsResponse, "GET", "/workflow",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWS},
      host_prefix: "workflows-"

    # Gets information about a workflow version. For more information, see
    # [Workflow versioning in Amazon Web Services
    # HealthOmics](https://docs.aws.amazon.com/omics/latest/dev/workflow-versions.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation get_workflow_version, "GetWorkflowVersion", ::AWS::Omics::GetWorkflowVersionRequest, ::AWS::Omics::GetWorkflowVersionResponse, "GET", "/workflow/{workflowId}/version/{versionName}", path_shape: "GetWorkflowVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKFLOWVERSION, throttling_error_codes: THROTTLING_ERRORS_GETWORKFLOWVERSION},
      host_prefix: "workflows-"

    # Updates information about the workflow version. For more information,
    # see [Workflow versioning in Amazon Web Services
    # HealthOmics](https://docs.aws.amazon.com/omics/latest/dev/workflow-versions.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation update_workflow_version, "UpdateWorkflowVersion", ::AWS::Omics::UpdateWorkflowVersionRequest, nil, "POST", "/workflow/{workflowId}/version/{versionName}", return_type: Nil, path_shape: "UpdateWorkflowVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKFLOWVERSION, throttling_error_codes: THROTTLING_ERRORS_UPDATEWORKFLOWVERSION},
      host_prefix: "workflows-"

    # Deletes a workflow version. Deleting a workflow version doesn't affect
    # any ongoing runs that are using the workflow version.
    #
    # For more information, see [Workflow versioning in Amazon Web Services
    # HealthOmics](https://docs.aws.amazon.com/omics/latest/dev/workflow-versions.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation delete_workflow_version, "DeleteWorkflowVersion", ::AWS::Omics::DeleteWorkflowVersionRequest, nil, "DELETE", "/workflow/{workflowId}/version/{versionName}", return_type: Nil, path_shape: "DeleteWorkflowVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKFLOWVERSION, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKFLOWVERSION},
      host_prefix: "workflows-"

    # Creates a new workflow version for the workflow that you specify with
    # the `workflowId` parameter.
    #
    # When you create a new version of a workflow, you need to specify the
    # configuration for the new version. It doesn't inherit any
    # configuration values from the workflow.
    #
    # Provide a version name that is unique for this workflow. You cannot
    # change the name after HealthOmics creates the version.
    #
    # **Note:**
    #
    # Don't include any personally identifiable information (PII) in the
    # version name. Version names appear in the workflow version ARN.
    #
    # For more information, see [Workflow versioning in Amazon Web Services
    # HealthOmics](https://docs.aws.amazon.com/omics/latest/dev/workflow-versions.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation create_workflow_version, "CreateWorkflowVersion", ::AWS::Omics::CreateWorkflowVersionRequest, ::AWS::Omics::CreateWorkflowVersionResponse, "POST", "/workflow/{workflowId}/version", path_shape: "CreateWorkflowVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKFLOWVERSION, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKFLOWVERSION},
      host_prefix: "workflows-",
      idempotency_token: true

    # Lists the workflow versions for the specified workflow. For more
    # information, see [Workflow versioning in Amazon Web Services
    # HealthOmics](https://docs.aws.amazon.com/omics/latest/dev/workflow-versions.html)
    # in the *Amazon Web Services HealthOmics User Guide*.
    rest_operation list_workflow_versions, "ListWorkflowVersions", ::AWS::Omics::ListWorkflowVersionsRequest, ::AWS::Omics::ListWorkflowVersionsResponse, "GET", "/workflow/{workflowId}/version", path_shape: "ListWorkflowVersionsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestTimeoutException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKFLOWVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKFLOWVERSIONS},
      host_prefix: "workflows-"

    def list_annotation_import_jobs_pages(input : ListAnnotationImportJobsRequest) : ::Iterator(ListAnnotationImportJobsResponse)
      Paginators::ListAnnotationImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_annotation_import_jobs_pages, ListAnnotationImportJobsRequest, ::Iterator(ListAnnotationImportJobsResponse))

    def list_annotation_import_jobs_each_item(input : ListAnnotationImportJobsRequest) : ::Iterator(AnnotationImportJobItem)
      list_annotation_import_jobs_pages(input).flat_map do |page|
        page.annotation_import_jobs || ::Array(AnnotationImportJobItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_annotation_import_jobs_each_item, ListAnnotationImportJobsRequest, ::Iterator(AnnotationImportJobItem))

    def list_annotation_stores_pages(input : ListAnnotationStoresRequest) : ::Iterator(ListAnnotationStoresResponse)
      Paginators::ListAnnotationStores.new(self, input)
    end

    define_kwargs_overload(:list_annotation_stores_pages, ListAnnotationStoresRequest, ::Iterator(ListAnnotationStoresResponse))

    def list_annotation_stores_each_item(input : ListAnnotationStoresRequest) : ::Iterator(AnnotationStoreItem)
      list_annotation_stores_pages(input).flat_map do |page|
        page.annotation_stores || ::Array(AnnotationStoreItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_annotation_stores_each_item, ListAnnotationStoresRequest, ::Iterator(AnnotationStoreItem))

    def list_annotation_store_versions_pages(input : ListAnnotationStoreVersionsRequest) : ::Iterator(ListAnnotationStoreVersionsResponse)
      Paginators::ListAnnotationStoreVersions.new(self, input)
    end

    define_kwargs_overload(:list_annotation_store_versions_pages, ListAnnotationStoreVersionsRequest, ::Iterator(ListAnnotationStoreVersionsResponse))

    def list_annotation_store_versions_each_item(input : ListAnnotationStoreVersionsRequest) : ::Iterator(AnnotationStoreVersionItem)
      list_annotation_store_versions_pages(input).flat_map do |page|
        page.annotation_store_versions || ::Array(AnnotationStoreVersionItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_annotation_store_versions_each_item, ListAnnotationStoreVersionsRequest, ::Iterator(AnnotationStoreVersionItem))

    def list_configurations_pages(input : ListConfigurationsRequest) : ::Iterator(ListConfigurationsResponse)
      Paginators::ListConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_configurations_pages, ListConfigurationsRequest, ::Iterator(ListConfigurationsResponse))

    def list_configurations_each_item(input : ListConfigurationsRequest) : ::Iterator(ConfigurationListItem)
      list_configurations_pages(input).flat_map do |page|
        page.items || ::Array(ConfigurationListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configurations_each_item, ListConfigurationsRequest, ::Iterator(ConfigurationListItem))

    def list_reference_stores_pages(input : ListReferenceStoresRequest) : ::Iterator(ListReferenceStoresResponse)
      Paginators::ListReferenceStores.new(self, input)
    end

    define_kwargs_overload(:list_reference_stores_pages, ListReferenceStoresRequest, ::Iterator(ListReferenceStoresResponse))

    def list_reference_stores_each_item(input : ListReferenceStoresRequest) : ::Iterator(ReferenceStoreDetail)
      list_reference_stores_pages(input).flat_map do |page|
        page.reference_stores || ::Array(ReferenceStoreDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reference_stores_each_item, ListReferenceStoresRequest, ::Iterator(ReferenceStoreDetail))

    def list_reference_import_jobs_pages(input : ListReferenceImportJobsRequest) : ::Iterator(ListReferenceImportJobsResponse)
      Paginators::ListReferenceImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_reference_import_jobs_pages, ListReferenceImportJobsRequest, ::Iterator(ListReferenceImportJobsResponse))

    def list_reference_import_jobs_each_item(input : ListReferenceImportJobsRequest) : ::Iterator(ImportReferenceJobItem)
      list_reference_import_jobs_pages(input).flat_map do |page|
        page.import_jobs || ::Array(ImportReferenceJobItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reference_import_jobs_each_item, ListReferenceImportJobsRequest, ::Iterator(ImportReferenceJobItem))

    def list_references_pages(input : ListReferencesRequest) : ::Iterator(ListReferencesResponse)
      Paginators::ListReferences.new(self, input)
    end

    define_kwargs_overload(:list_references_pages, ListReferencesRequest, ::Iterator(ListReferencesResponse))

    def list_references_each_item(input : ListReferencesRequest) : ::Iterator(ReferenceListItem)
      list_references_pages(input).flat_map do |page|
        page.references || ::Array(ReferenceListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_references_each_item, ListReferencesRequest, ::Iterator(ReferenceListItem))

    def list_batch_pages(input : ListBatchRequest) : ::Iterator(ListBatchResponse)
      Paginators::ListBatch.new(self, input)
    end

    define_kwargs_overload(:list_batch_pages, ListBatchRequest, ::Iterator(ListBatchResponse))

    def list_batch_each_item(input : ListBatchRequest) : ::Iterator(BatchListItem)
      list_batch_pages(input).flat_map do |page|
        page.items || ::Array(BatchListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_each_item, ListBatchRequest, ::Iterator(BatchListItem))

    def list_runs_in_batch_pages(input : ListRunsInBatchRequest) : ::Iterator(ListRunsInBatchResponse)
      Paginators::ListRunsInBatch.new(self, input)
    end

    define_kwargs_overload(:list_runs_in_batch_pages, ListRunsInBatchRequest, ::Iterator(ListRunsInBatchResponse))

    def list_runs_in_batch_each_item(input : ListRunsInBatchRequest) : ::Iterator(RunBatchListItem)
      list_runs_in_batch_pages(input).flat_map do |page|
        page.runs || ::Array(RunBatchListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_runs_in_batch_each_item, ListRunsInBatchRequest, ::Iterator(RunBatchListItem))

    def list_run_caches_pages(input : ListRunCachesRequest) : ::Iterator(ListRunCachesResponse)
      Paginators::ListRunCaches.new(self, input)
    end

    define_kwargs_overload(:list_run_caches_pages, ListRunCachesRequest, ::Iterator(ListRunCachesResponse))

    def list_run_caches_each_item(input : ListRunCachesRequest) : ::Iterator(RunCacheListItem)
      list_run_caches_pages(input).flat_map do |page|
        page.items || ::Array(RunCacheListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_run_caches_each_item, ListRunCachesRequest, ::Iterator(RunCacheListItem))

    def list_run_groups_pages(input : ListRunGroupsRequest) : ::Iterator(ListRunGroupsResponse)
      Paginators::ListRunGroups.new(self, input)
    end

    define_kwargs_overload(:list_run_groups_pages, ListRunGroupsRequest, ::Iterator(ListRunGroupsResponse))

    def list_run_groups_each_item(input : ListRunGroupsRequest) : ::Iterator(RunGroupListItem)
      list_run_groups_pages(input).flat_map do |page|
        page.items || ::Array(RunGroupListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_run_groups_each_item, ListRunGroupsRequest, ::Iterator(RunGroupListItem))

    def list_runs_pages(input : ListRunsRequest) : ::Iterator(ListRunsResponse)
      Paginators::ListRuns.new(self, input)
    end

    define_kwargs_overload(:list_runs_pages, ListRunsRequest, ::Iterator(ListRunsResponse))

    def list_runs_each_item(input : ListRunsRequest) : ::Iterator(RunListItem)
      list_runs_pages(input).flat_map do |page|
        page.items || ::Array(RunListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_runs_each_item, ListRunsRequest, ::Iterator(RunListItem))

    def list_run_tasks_pages(input : ListRunTasksRequest) : ::Iterator(ListRunTasksResponse)
      Paginators::ListRunTasks.new(self, input)
    end

    define_kwargs_overload(:list_run_tasks_pages, ListRunTasksRequest, ::Iterator(ListRunTasksResponse))

    def list_run_tasks_each_item(input : ListRunTasksRequest) : ::Iterator(TaskListItem)
      list_run_tasks_pages(input).flat_map do |page|
        page.items || ::Array(TaskListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_run_tasks_each_item, ListRunTasksRequest, ::Iterator(TaskListItem))

    def list_sequence_stores_pages(input : ListSequenceStoresRequest) : ::Iterator(ListSequenceStoresResponse)
      Paginators::ListSequenceStores.new(self, input)
    end

    define_kwargs_overload(:list_sequence_stores_pages, ListSequenceStoresRequest, ::Iterator(ListSequenceStoresResponse))

    def list_sequence_stores_each_item(input : ListSequenceStoresRequest) : ::Iterator(SequenceStoreDetail)
      list_sequence_stores_pages(input).flat_map do |page|
        page.sequence_stores || ::Array(SequenceStoreDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sequence_stores_each_item, ListSequenceStoresRequest, ::Iterator(SequenceStoreDetail))

    def list_multipart_read_set_uploads_pages(input : ListMultipartReadSetUploadsRequest) : ::Iterator(ListMultipartReadSetUploadsResponse)
      Paginators::ListMultipartReadSetUploads.new(self, input)
    end

    define_kwargs_overload(:list_multipart_read_set_uploads_pages, ListMultipartReadSetUploadsRequest, ::Iterator(ListMultipartReadSetUploadsResponse))

    def list_multipart_read_set_uploads_each_item(input : ListMultipartReadSetUploadsRequest) : ::Iterator(MultipartReadSetUploadListItem)
      list_multipart_read_set_uploads_pages(input).flat_map do |page|
        page.uploads || ::Array(MultipartReadSetUploadListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multipart_read_set_uploads_each_item, ListMultipartReadSetUploadsRequest, ::Iterator(MultipartReadSetUploadListItem))

    def list_read_set_activation_jobs_pages(input : ListReadSetActivationJobsRequest) : ::Iterator(ListReadSetActivationJobsResponse)
      Paginators::ListReadSetActivationJobs.new(self, input)
    end

    define_kwargs_overload(:list_read_set_activation_jobs_pages, ListReadSetActivationJobsRequest, ::Iterator(ListReadSetActivationJobsResponse))

    def list_read_set_activation_jobs_each_item(input : ListReadSetActivationJobsRequest) : ::Iterator(ActivateReadSetJobItem)
      list_read_set_activation_jobs_pages(input).flat_map do |page|
        page.activation_jobs || ::Array(ActivateReadSetJobItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_read_set_activation_jobs_each_item, ListReadSetActivationJobsRequest, ::Iterator(ActivateReadSetJobItem))

    def list_read_set_export_jobs_pages(input : ListReadSetExportJobsRequest) : ::Iterator(ListReadSetExportJobsResponse)
      Paginators::ListReadSetExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_read_set_export_jobs_pages, ListReadSetExportJobsRequest, ::Iterator(ListReadSetExportJobsResponse))

    def list_read_set_export_jobs_each_item(input : ListReadSetExportJobsRequest) : ::Iterator(ExportReadSetJobDetail)
      list_read_set_export_jobs_pages(input).flat_map do |page|
        page.export_jobs || ::Array(ExportReadSetJobDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_read_set_export_jobs_each_item, ListReadSetExportJobsRequest, ::Iterator(ExportReadSetJobDetail))

    def list_read_set_import_jobs_pages(input : ListReadSetImportJobsRequest) : ::Iterator(ListReadSetImportJobsResponse)
      Paginators::ListReadSetImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_read_set_import_jobs_pages, ListReadSetImportJobsRequest, ::Iterator(ListReadSetImportJobsResponse))

    def list_read_set_import_jobs_each_item(input : ListReadSetImportJobsRequest) : ::Iterator(ImportReadSetJobItem)
      list_read_set_import_jobs_pages(input).flat_map do |page|
        page.import_jobs || ::Array(ImportReadSetJobItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_read_set_import_jobs_each_item, ListReadSetImportJobsRequest, ::Iterator(ImportReadSetJobItem))

    def list_read_set_upload_parts_pages(input : ListReadSetUploadPartsRequest) : ::Iterator(ListReadSetUploadPartsResponse)
      Paginators::ListReadSetUploadParts.new(self, input)
    end

    define_kwargs_overload(:list_read_set_upload_parts_pages, ListReadSetUploadPartsRequest, ::Iterator(ListReadSetUploadPartsResponse))

    def list_read_set_upload_parts_each_item(input : ListReadSetUploadPartsRequest) : ::Iterator(ReadSetUploadPartListItem)
      list_read_set_upload_parts_pages(input).flat_map do |page|
        page.parts || ::Array(ReadSetUploadPartListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_read_set_upload_parts_each_item, ListReadSetUploadPartsRequest, ::Iterator(ReadSetUploadPartListItem))

    def list_read_sets_pages(input : ListReadSetsRequest) : ::Iterator(ListReadSetsResponse)
      Paginators::ListReadSets.new(self, input)
    end

    define_kwargs_overload(:list_read_sets_pages, ListReadSetsRequest, ::Iterator(ListReadSetsResponse))

    def list_read_sets_each_item(input : ListReadSetsRequest) : ::Iterator(ReadSetListItem)
      list_read_sets_pages(input).flat_map do |page|
        page.read_sets || ::Array(ReadSetListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_read_sets_each_item, ListReadSetsRequest, ::Iterator(ReadSetListItem))

    def list_shares_pages(input : ListSharesRequest) : ::Iterator(ListSharesResponse)
      Paginators::ListShares.new(self, input)
    end

    define_kwargs_overload(:list_shares_pages, ListSharesRequest, ::Iterator(ListSharesResponse))

    def list_shares_each_item(input : ListSharesRequest) : ::Iterator(ShareDetails)
      list_shares_pages(input).flat_map do |page|
        page.shares || ::Array(ShareDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_shares_each_item, ListSharesRequest, ::Iterator(ShareDetails))

    def list_variant_import_jobs_pages(input : ListVariantImportJobsRequest) : ::Iterator(ListVariantImportJobsResponse)
      Paginators::ListVariantImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_variant_import_jobs_pages, ListVariantImportJobsRequest, ::Iterator(ListVariantImportJobsResponse))

    def list_variant_import_jobs_each_item(input : ListVariantImportJobsRequest) : ::Iterator(VariantImportJobItem)
      list_variant_import_jobs_pages(input).flat_map do |page|
        page.variant_import_jobs || ::Array(VariantImportJobItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_variant_import_jobs_each_item, ListVariantImportJobsRequest, ::Iterator(VariantImportJobItem))

    def list_variant_stores_pages(input : ListVariantStoresRequest) : ::Iterator(ListVariantStoresResponse)
      Paginators::ListVariantStores.new(self, input)
    end

    define_kwargs_overload(:list_variant_stores_pages, ListVariantStoresRequest, ::Iterator(ListVariantStoresResponse))

    def list_variant_stores_each_item(input : ListVariantStoresRequest) : ::Iterator(VariantStoreItem)
      list_variant_stores_pages(input).flat_map do |page|
        page.variant_stores || ::Array(VariantStoreItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_variant_stores_each_item, ListVariantStoresRequest, ::Iterator(VariantStoreItem))

    def list_workflows_pages(input : ListWorkflowsRequest) : ::Iterator(ListWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListWorkflowsRequest, ::Iterator(ListWorkflowsResponse))

    def list_workflows_each_item(input : ListWorkflowsRequest) : ::Iterator(WorkflowListItem)
      list_workflows_pages(input).flat_map do |page|
        page.items || ::Array(WorkflowListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListWorkflowsRequest, ::Iterator(WorkflowListItem))

    def list_workflow_versions_pages(input : ListWorkflowVersionsRequest) : ::Iterator(ListWorkflowVersionsResponse)
      Paginators::ListWorkflowVersions.new(self, input)
    end

    define_kwargs_overload(:list_workflow_versions_pages, ListWorkflowVersionsRequest, ::Iterator(ListWorkflowVersionsResponse))

    def list_workflow_versions_each_item(input : ListWorkflowVersionsRequest) : ::Iterator(WorkflowVersionListItem)
      list_workflow_versions_pages(input).flat_map do |page|
        page.items || ::Array(WorkflowVersionListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflow_versions_each_item, ListWorkflowVersionsRequest, ::Iterator(WorkflowVersionListItem))

    # Wait until an annotation import is completed
    def wait_until_annotation_import_job_created(input : GetAnnotationImportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAnnotationImportResponse
      AWS::Waiters.poll(
        waiter_name: "AnnotationImportJobCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetAnnotationImportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_annotation_import_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUBMITTED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAnnotationImportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_annotation_import_job_created, GetAnnotationImportRequest, GetAnnotationImportResponse)

    # Wait until an annotation store is created
    def wait_until_annotation_store_created(input : GetAnnotationStoreRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAnnotationStoreResponse
      AWS::Waiters.poll(
        waiter_name: "AnnotationStoreCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetAnnotationStoreResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_annotation_store(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAnnotationStoreResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_annotation_store_created, GetAnnotationStoreRequest, GetAnnotationStoreResponse)

    # Wait until an annotation store is deleted.
    def wait_until_annotation_store_deleted(input : GetAnnotationStoreRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAnnotationStoreResponse?
      AWS::Waiters.poll(
        waiter_name: "AnnotationStoreDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetAnnotationStoreResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_annotation_store(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAnnotationStoreResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_annotation_store_deleted, GetAnnotationStoreRequest, GetAnnotationStoreResponse?)

    # Wait until an annotation store version is created
    def wait_until_annotation_store_version_created(input : GetAnnotationStoreVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAnnotationStoreVersionResponse
      AWS::Waiters.poll(
        waiter_name: "AnnotationStoreVersionCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetAnnotationStoreVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_annotation_store_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAnnotationStoreVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_annotation_store_version_created, GetAnnotationStoreVersionRequest, GetAnnotationStoreVersionResponse)

    # Wait until an annotation store version is deleted.
    def wait_until_annotation_store_version_deleted(input : GetAnnotationStoreVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAnnotationStoreVersionResponse?
      AWS::Waiters.poll(
        waiter_name: "AnnotationStoreVersionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetAnnotationStoreVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_annotation_store_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAnnotationStoreVersionResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_annotation_store_version_deleted, GetAnnotationStoreVersionRequest, GetAnnotationStoreVersionResponse?)

    # Wait until a job is completed.
    def wait_until_reference_import_job_completed(input : GetReferenceImportJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetReferenceImportJobResponse
      AWS::Waiters.poll(
        waiter_name: "ReferenceImportJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetReferenceImportJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_reference_import_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUBMITTED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED_WITH_FAILURES" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetReferenceImportJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_reference_import_job_completed, GetReferenceImportJobRequest, GetReferenceImportJobResponse)

    # Wait until a run is running.
    def wait_until_run_running(input : GetRunRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRunResponse
      AWS::Waiters.poll(
        waiter_name: "RunRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetRunResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_run(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetRunResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_run_running, GetRunRequest, GetRunResponse)

    # Wait until a run is completed.
    def wait_until_run_completed(input : GetRunRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRunResponse
      AWS::Waiters.poll(
        waiter_name: "RunCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetRunResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_run(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetRunResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_run_completed, GetRunRequest, GetRunResponse)

    # Wait until a task is running.
    def wait_until_task_running(input : GetRunTaskRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRunTaskResponse
      AWS::Waiters.poll(
        waiter_name: "TaskRunning",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetRunTaskResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_run_task(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetRunTaskResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_task_running, GetRunTaskRequest, GetRunTaskResponse)

    # Wait until a task is completed.
    def wait_until_task_completed(input : GetRunTaskRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRunTaskResponse
      AWS::Waiters.poll(
        waiter_name: "TaskCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetRunTaskResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_run_task(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STARTING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "RUNNING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STOPPING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetRunTaskResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_task_completed, GetRunTaskRequest, GetRunTaskResponse)

    # Wait until a job is completed.
    def wait_until_read_set_activation_job_completed(input : GetReadSetActivationJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetReadSetActivationJobResponse
      AWS::Waiters.poll(
        waiter_name: "ReadSetActivationJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetReadSetActivationJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_read_set_activation_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUBMITTED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED_WITH_FAILURES" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetReadSetActivationJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_read_set_activation_job_completed, GetReadSetActivationJobRequest, GetReadSetActivationJobResponse)

    # Wait until a job is completed.
    def wait_until_read_set_export_job_completed(input : GetReadSetExportJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetReadSetExportJobResponse
      AWS::Waiters.poll(
        waiter_name: "ReadSetExportJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetReadSetExportJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_read_set_export_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUBMITTED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED_WITH_FAILURES" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetReadSetExportJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_read_set_export_job_completed, GetReadSetExportJobRequest, GetReadSetExportJobResponse)

    # Wait until a job is completed.
    def wait_until_read_set_import_job_completed(input : GetReadSetImportJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetReadSetImportJobResponse
      AWS::Waiters.poll(
        waiter_name: "ReadSetImportJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetReadSetImportJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_read_set_import_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUBMITTED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED_WITH_FAILURES" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetReadSetImportJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_read_set_import_job_completed, GetReadSetImportJobRequest, GetReadSetImportJobResponse)

    # Wait until variant import is completed
    def wait_until_variant_import_job_created(input : GetVariantImportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetVariantImportResponse
      AWS::Waiters.poll(
        waiter_name: "VariantImportJobCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetVariantImportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_variant_import_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUBMITTED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetVariantImportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_variant_import_job_created, GetVariantImportRequest, GetVariantImportResponse)

    # Wait until a variant store is created
    def wait_until_variant_store_created(input : GetVariantStoreRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetVariantStoreResponse
      AWS::Waiters.poll(
        waiter_name: "VariantStoreCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetVariantStoreResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_variant_store(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetVariantStoreResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_variant_store_created, GetVariantStoreRequest, GetVariantStoreResponse)

    # Wait until a variant store is deleted.
    def wait_until_variant_store_deleted(input : GetVariantStoreRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetVariantStoreResponse?
      AWS::Waiters.poll(
        waiter_name: "VariantStoreDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetVariantStoreResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_variant_store(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetVariantStoreResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_variant_store_deleted, GetVariantStoreRequest, GetVariantStoreResponse?)

    # Wait until a workflow is active.
    def wait_until_workflow_active(input : GetWorkflowRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetWorkflowResponse
      AWS::Waiters.poll(
        waiter_name: "WorkflowActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 30.seconds,
      ) do
        __output : GetWorkflowResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_workflow(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetWorkflowResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_workflow_active, GetWorkflowRequest, GetWorkflowResponse)

    # Wait until a workflow version is active.
    def wait_until_workflow_version_active(input : GetWorkflowVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetWorkflowVersionResponse
      AWS::Waiters.poll(
        waiter_name: "WorkflowVersionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 30.seconds,
      ) do
        __output : GetWorkflowVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_workflow_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetWorkflowVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_workflow_version_active, GetWorkflowVersionRequest, GetWorkflowVersionResponse)
    OPERATIONS = {
      {name: :delete_s3_access_policy, input: DeleteS3AccessPolicyRequest, output: DeleteS3AccessPolicyResponse, kind: :request},
      {name: :get_s3_access_policy, input: GetS3AccessPolicyRequest, output: GetS3AccessPolicyResponse, kind: :request},
      {name: :put_s3_access_policy, input: PutS3AccessPolicyRequest, output: PutS3AccessPolicyResponse, kind: :request},
      {name: :start_annotation_import_job, input: StartAnnotationImportRequest, output: StartAnnotationImportResponse, kind: :request},
      {name: :get_annotation_import_job, input: GetAnnotationImportRequest, output: GetAnnotationImportResponse, kind: :request},
      {name: :cancel_annotation_import_job, input: CancelAnnotationImportRequest, output: CancelAnnotationImportResponse, kind: :request},
      {name: :list_annotation_import_jobs, input: ListAnnotationImportJobsRequest, output: ListAnnotationImportJobsResponse, kind: :request},
      {name: :create_annotation_store, input: CreateAnnotationStoreRequest, output: CreateAnnotationStoreResponse, kind: :request},
      {name: :get_annotation_store, input: GetAnnotationStoreRequest, output: GetAnnotationStoreResponse, kind: :request},
      {name: :update_annotation_store, input: UpdateAnnotationStoreRequest, output: UpdateAnnotationStoreResponse, kind: :request},
      {name: :delete_annotation_store, input: DeleteAnnotationStoreRequest, output: DeleteAnnotationStoreResponse, kind: :request},
      {name: :list_annotation_stores, input: ListAnnotationStoresRequest, output: ListAnnotationStoresResponse, kind: :request},
      {name: :create_annotation_store_version, input: CreateAnnotationStoreVersionRequest, output: CreateAnnotationStoreVersionResponse, kind: :request},
      {name: :get_annotation_store_version, input: GetAnnotationStoreVersionRequest, output: GetAnnotationStoreVersionResponse, kind: :request},
      {name: :update_annotation_store_version, input: UpdateAnnotationStoreVersionRequest, output: UpdateAnnotationStoreVersionResponse, kind: :request},
      {name: :list_annotation_store_versions, input: ListAnnotationStoreVersionsRequest, output: ListAnnotationStoreVersionsResponse, kind: :request},
      {name: :delete_annotation_store_versions, input: DeleteAnnotationStoreVersionsRequest, output: DeleteAnnotationStoreVersionsResponse, kind: :request},
      {name: :get_configuration, input: GetConfigurationRequest, output: GetConfigurationResponse, kind: :request},
      {name: :delete_configuration, input: DeleteConfigurationRequest, output: Nil, kind: :request},
      {name: :create_configuration, input: CreateConfigurationRequest, output: CreateConfigurationResponse, kind: :request},
      {name: :list_configurations, input: ListConfigurationsRequest, output: ListConfigurationsResponse, kind: :request},
      {name: :create_reference_store, input: CreateReferenceStoreRequest, output: CreateReferenceStoreResponse, kind: :request},
      {name: :get_reference_store, input: GetReferenceStoreRequest, output: GetReferenceStoreResponse, kind: :request},
      {name: :delete_reference_store, input: DeleteReferenceStoreRequest, output: DeleteReferenceStoreResponse, kind: :request},
      {name: :list_reference_stores, input: ListReferenceStoresRequest, output: ListReferenceStoresResponse, kind: :request},
      {name: :get_reference_import_job, input: GetReferenceImportJobRequest, output: GetReferenceImportJobResponse, kind: :request},
      {name: :list_reference_import_jobs, input: ListReferenceImportJobsRequest, output: ListReferenceImportJobsResponse, kind: :request},
      {name: :start_reference_import_job, input: StartReferenceImportJobRequest, output: StartReferenceImportJobResponse, kind: :request},
      {name: :get_reference_metadata, input: GetReferenceMetadataRequest, output: GetReferenceMetadataResponse, kind: :request},
      {name: :delete_reference, input: DeleteReferenceRequest, output: DeleteReferenceResponse, kind: :request},
      {name: :list_references, input: ListReferencesRequest, output: ListReferencesResponse, kind: :request},
      {name: :get_reference, input: GetReferenceRequest, output: GetReferenceResponse, kind: :streaming},
      {name: :start_run_batch, input: StartRunBatchRequest, output: StartRunBatchResponse, kind: :request},
      {name: :get_batch, input: GetBatchRequest, output: GetBatchResponse, kind: :request},
      {name: :delete_batch, input: DeleteBatchRequest, output: Nil, kind: :request},
      {name: :list_batch, input: ListBatchRequest, output: ListBatchResponse, kind: :request},
      {name: :cancel_run_batch, input: CancelRunBatchRequest, output: CancelRunBatchResponse, kind: :request},
      {name: :delete_run_batch, input: DeleteRunBatchRequest, output: DeleteRunBatchResponse, kind: :request},
      {name: :list_runs_in_batch, input: ListRunsInBatchRequest, output: ListRunsInBatchResponse, kind: :request},
      {name: :create_run_cache, input: CreateRunCacheRequest, output: CreateRunCacheResponse, kind: :request},
      {name: :get_run_cache, input: GetRunCacheRequest, output: GetRunCacheResponse, kind: :request},
      {name: :update_run_cache, input: UpdateRunCacheRequest, output: Nil, kind: :request},
      {name: :delete_run_cache, input: DeleteRunCacheRequest, output: Nil, kind: :request},
      {name: :list_run_caches, input: ListRunCachesRequest, output: ListRunCachesResponse, kind: :request},
      {name: :create_run_group, input: CreateRunGroupRequest, output: CreateRunGroupResponse, kind: :request},
      {name: :get_run_group, input: GetRunGroupRequest, output: GetRunGroupResponse, kind: :request},
      {name: :update_run_group, input: UpdateRunGroupRequest, output: Nil, kind: :request},
      {name: :delete_run_group, input: DeleteRunGroupRequest, output: Nil, kind: :request},
      {name: :list_run_groups, input: ListRunGroupsRequest, output: ListRunGroupsResponse, kind: :request},
      {name: :start_run, input: StartRunRequest, output: StartRunResponse, kind: :request},
      {name: :get_run, input: GetRunRequest, output: GetRunResponse, kind: :request},
      {name: :delete_run, input: DeleteRunRequest, output: Nil, kind: :request},
      {name: :list_runs, input: ListRunsRequest, output: ListRunsResponse, kind: :request},
      {name: :cancel_run, input: CancelRunRequest, output: Nil, kind: :request},
      {name: :get_run_task, input: GetRunTaskRequest, output: GetRunTaskResponse, kind: :request},
      {name: :list_run_tasks, input: ListRunTasksRequest, output: ListRunTasksResponse, kind: :request},
      {name: :create_sequence_store, input: CreateSequenceStoreRequest, output: CreateSequenceStoreResponse, kind: :request},
      {name: :get_sequence_store, input: GetSequenceStoreRequest, output: GetSequenceStoreResponse, kind: :request},
      {name: :update_sequence_store, input: UpdateSequenceStoreRequest, output: UpdateSequenceStoreResponse, kind: :request},
      {name: :delete_sequence_store, input: DeleteSequenceStoreRequest, output: DeleteSequenceStoreResponse, kind: :request},
      {name: :list_sequence_stores, input: ListSequenceStoresRequest, output: ListSequenceStoresResponse, kind: :request},
      {name: :abort_multipart_read_set_upload, input: AbortMultipartReadSetUploadRequest, output: AbortMultipartReadSetUploadResponse, kind: :request},
      {name: :complete_multipart_read_set_upload, input: CompleteMultipartReadSetUploadRequest, output: CompleteMultipartReadSetUploadResponse, kind: :request},
      {name: :create_multipart_read_set_upload, input: CreateMultipartReadSetUploadRequest, output: CreateMultipartReadSetUploadResponse, kind: :request},
      {name: :get_read_set_activation_job, input: GetReadSetActivationJobRequest, output: GetReadSetActivationJobResponse, kind: :request},
      {name: :get_read_set_export_job, input: GetReadSetExportJobRequest, output: GetReadSetExportJobResponse, kind: :request},
      {name: :get_read_set_import_job, input: GetReadSetImportJobRequest, output: GetReadSetImportJobResponse, kind: :request},
      {name: :list_multipart_read_set_uploads, input: ListMultipartReadSetUploadsRequest, output: ListMultipartReadSetUploadsResponse, kind: :request},
      {name: :list_read_set_activation_jobs, input: ListReadSetActivationJobsRequest, output: ListReadSetActivationJobsResponse, kind: :request},
      {name: :list_read_set_export_jobs, input: ListReadSetExportJobsRequest, output: ListReadSetExportJobsResponse, kind: :request},
      {name: :list_read_set_import_jobs, input: ListReadSetImportJobsRequest, output: ListReadSetImportJobsResponse, kind: :request},
      {name: :list_read_set_upload_parts, input: ListReadSetUploadPartsRequest, output: ListReadSetUploadPartsResponse, kind: :request},
      {name: :start_read_set_activation_job, input: StartReadSetActivationJobRequest, output: StartReadSetActivationJobResponse, kind: :request},
      {name: :start_read_set_export_job, input: StartReadSetExportJobRequest, output: StartReadSetExportJobResponse, kind: :request},
      {name: :start_read_set_import_job, input: StartReadSetImportJobRequest, output: StartReadSetImportJobResponse, kind: :request},
      {name: :upload_read_set_part, input: UploadReadSetPartRequest, output: UploadReadSetPartResponse, kind: :request},
      {name: :get_read_set_metadata, input: GetReadSetMetadataRequest, output: GetReadSetMetadataResponse, kind: :request},
      {name: :list_read_sets, input: ListReadSetsRequest, output: ListReadSetsResponse, kind: :request},
      {name: :get_read_set, input: GetReadSetRequest, output: GetReadSetResponse, kind: :streaming},
      {name: :batch_delete_read_set, input: BatchDeleteReadSetRequest, output: BatchDeleteReadSetResponse, kind: :request},
      {name: :create_share, input: CreateShareRequest, output: CreateShareResponse, kind: :request},
      {name: :get_share, input: GetShareRequest, output: GetShareResponse, kind: :request},
      {name: :accept_share, input: AcceptShareRequest, output: AcceptShareResponse, kind: :request},
      {name: :delete_share, input: DeleteShareRequest, output: DeleteShareResponse, kind: :request},
      {name: :list_shares, input: ListSharesRequest, output: ListSharesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :start_variant_import_job, input: StartVariantImportRequest, output: StartVariantImportResponse, kind: :request},
      {name: :get_variant_import_job, input: GetVariantImportRequest, output: GetVariantImportResponse, kind: :request},
      {name: :cancel_variant_import_job, input: CancelVariantImportRequest, output: CancelVariantImportResponse, kind: :request},
      {name: :list_variant_import_jobs, input: ListVariantImportJobsRequest, output: ListVariantImportJobsResponse, kind: :request},
      {name: :create_variant_store, input: CreateVariantStoreRequest, output: CreateVariantStoreResponse, kind: :request},
      {name: :get_variant_store, input: GetVariantStoreRequest, output: GetVariantStoreResponse, kind: :request},
      {name: :update_variant_store, input: UpdateVariantStoreRequest, output: UpdateVariantStoreResponse, kind: :request},
      {name: :delete_variant_store, input: DeleteVariantStoreRequest, output: DeleteVariantStoreResponse, kind: :request},
      {name: :list_variant_stores, input: ListVariantStoresRequest, output: ListVariantStoresResponse, kind: :request},
      {name: :create_workflow, input: CreateWorkflowRequest, output: CreateWorkflowResponse, kind: :request},
      {name: :get_workflow, input: GetWorkflowRequest, output: GetWorkflowResponse, kind: :request},
      {name: :update_workflow, input: UpdateWorkflowRequest, output: Nil, kind: :request},
      {name: :delete_workflow, input: DeleteWorkflowRequest, output: Nil, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
      {name: :get_workflow_version, input: GetWorkflowVersionRequest, output: GetWorkflowVersionResponse, kind: :request},
      {name: :update_workflow_version, input: UpdateWorkflowVersionRequest, output: Nil, kind: :request},
      {name: :delete_workflow_version, input: DeleteWorkflowVersionRequest, output: Nil, kind: :request},
      {name: :create_workflow_version, input: CreateWorkflowVersionRequest, output: CreateWorkflowVersionResponse, kind: :request},
      {name: :list_workflow_versions, input: ListWorkflowVersionsRequest, output: ListWorkflowVersionsResponse, kind: :request},
    }
  end
end
