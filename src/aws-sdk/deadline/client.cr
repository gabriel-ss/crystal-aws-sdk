require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Deadline
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "deadline", sdk_id: "deadline")
    end

    private RETRYABLE_ERRORS_BATCHGETJOB                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETJOB                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETSESSION                     = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETSESSION                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETSESSIONACTION               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETSESSIONACTION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETSTEP                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETSTEP                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETTASK                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETTASK                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETWORKER                      = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETWORKER                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATEJOB                      = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATEJOB                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATETASK                     = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHUPDATETASK                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEQUEUEFLEETASSOCIATION         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEQUEUEFLEETASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEQUEUELIMITASSOCIATION         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEQUEUELIMITASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEQUEUEFLEETASSOCIATION         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEQUEUEFLEETASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEQUEUELIMITASSOCIATION         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEQUEUELIMITASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUEUEFLEETASSOCIATION            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUEUEFLEETASSOCIATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUEUELIMITASSOCIATION            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUEUELIMITASSOCIATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSESSIONSSTATISTICSAGGREGATION    = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSESSIONSSTATISTICSAGGREGATION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAVAILABLEMETEREDPRODUCTS        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAVAILABLEMETEREDPRODUCTS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMEMBERSHIPS                     = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMEMBERSHIPS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUEUEFLEETASSOCIATIONS          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQUEUEFLEETASSOCIATIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUEUELIMITASSOCIATIONS          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQUEUELIMITASSOCIATIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                 = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHJOBS                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHJOBS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHSTEPS                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHSTEPS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHTASKS                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHTASKS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHWORKERS                       = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHWORKERS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTSESSIONSSTATISTICSAGGREGATION  = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTSESSIONSSTATISTICSAGGREGATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                       = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQUEUEFLEETASSOCIATION         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQUEUEFLEETASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQUEUELIMITASSOCIATION         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQUEUELIMITASSOCIATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFARM                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEFARM                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFARM                             = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFARM                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFARM                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEFARM                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFARM                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEFARM                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFARMS                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFARMS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEMEMBERTOFARM               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMEMBERTOFARM              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELIMIT                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATELIMIT                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESTORAGEPROFILE                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESTORAGEPROFILE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELIMIT                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETELIMIT                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESTORAGEPROFILE                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESTORAGEPROFILE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMFARM          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMFARM         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLIMIT                            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLIMIT                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTORAGEPROFILE                   = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTORAGEPROFILE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFARMMEMBERS                     = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFARMMEMBERS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLIMITS                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLIMITS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTORAGEPROFILES                 = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTORAGEPROFILES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELIMIT                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELIMIT                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESTORAGEPROFILE                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESTORAGEPROFILE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBUDGET                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEBUDGET                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUDGET                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBUDGET                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBUDGET                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEBUDGET                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBUDGET                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEBUDGET                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUDGETS                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBUDGETS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFLEET                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEFLEET                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFLEET                            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFLEET                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFLEET                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEFLEET                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFLEET                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEFLEET                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFLEETS                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFLEETS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEMEMBERTOFLEET              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMEMBERTOFLEET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSUMEFLEETROLEFORREAD              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSUMEFLEETROLEFORREAD             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMFLEET         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMFLEET        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFLEETMEMBERS                    = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFLEETMEMBERS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETVOLUME                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETVOLUME                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEVOLUME                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEVOLUME                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTVOLUMES                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTVOLUMES                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKER                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWORKER                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWORKER                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWORKER                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKER                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWORKER                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKER                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWORKER                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKERS                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWORKERS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSUMEFLEETROLEFORWORKER            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSUMEFLEETROLEFORWORKER           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSUMEQUEUEROLEFORWORKER            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSUMEQUEUEROLEFORWORKER           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETJOBENTITY                   = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETJOBENTITY                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSESSIONSFORWORKER               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSESSIONSFORWORKER              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKERSCHEDULE                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWORKERSCHEDULE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEQUEUE                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEQUEUE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUEUE                            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUEUE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQUEUE                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQUEUE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEQUEUE                         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEQUEUE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUEUES                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQUEUES                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEMEMBERTOQUEUE              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMEMBERTOQUEUE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSUMEQUEUEROLEFORREAD              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSUMEQUEUEROLEFORREAD             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSUMEQUEUEROLEFORUSER              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSUMEQUEUEROLEFORUSER             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEQUEUEENVIRONMENT              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEQUEUEENVIRONMENT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEQUEUEENVIRONMENT              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEQUEUEENVIRONMENT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMQUEUE         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMQUEUE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUEUEENVIRONMENT                 = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUEUEENVIRONMENT                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTORAGEPROFILEFORQUEUE           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTORAGEPROFILEFORQUEUE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUEUEENVIRONMENTS               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQUEUEENVIRONMENTS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUEUEMEMBERS                    = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQUEUEMEMBERS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTORAGEPROFILESFORQUEUE         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTORAGEPROFILESFORQUEUE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEQUEUEENVIRONMENT              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEQUEUEENVIRONMENT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEJOB                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEJOB                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETJOB                              = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETJOB                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEJOB                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEJOB                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOBS                            = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTJOBS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEMEMBERTOJOB                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMEMBERTOJOB               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_COPYJOBTEMPLATE                     = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_COPYJOBTEMPLATE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMJOB           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSESSION                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSESSION                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSESSIONACTION                    = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSESSIONACTION                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSTEP                             = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSTEP                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTASK                             = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTASK                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOBMEMBERS                      = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTJOBMEMBERS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOBPARAMETERDEFINITIONS         = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTJOBPARAMETERDEFINITIONS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSESSIONACTIONS                  = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSESSIONACTIONS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSESSIONS                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSESSIONS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTEPCONSUMERS                   = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTEPCONSUMERS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTEPDEPENDENCIES                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTEPDEPENDENCIES               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSTEPS                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSTEPS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTASKS                           = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTASKS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESESSION                       = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESESSION                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESTEP                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESTEP                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETASK                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETASK                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELICENSEENDPOINT               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATELICENSEENDPOINT              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLICENSEENDPOINT                  = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLICENSEENDPOINT                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELICENSEENDPOINT               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETELICENSEENDPOINT              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLICENSEENDPOINTS                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLICENSEENDPOINTS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMETEREDPRODUCT                = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMETEREDPRODUCT               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMETEREDPRODUCTS                 = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMETEREDPRODUCTS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTMETEREDPRODUCT                   = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTMETEREDPRODUCT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMONITOR                       = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMONITOR                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMONITOR                          = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMONITOR                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMONITOR                       = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMONITOR                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMONITOR                       = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEMONITOR                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMONITORS                        = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMONITORS                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMONITORSETTINGS                  = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMONITORSETTINGS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMONITORSETTINGS               = ::Set(::String){"InternalServerErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMONITORSETTINGS              = ::Set(::String){"ThrottlingException"}
    # Retrieves multiple jobs in a single request. This is a batch version
    # of the `GetJob` API.
    #
    # The result of getting each job is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_get_job, "BatchGetJob", ::AWS::Deadline::BatchGetJobRequest, ::AWS::Deadline::BatchGetJobResponse, "POST", "/2023-10-12/batch-get-job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETJOB, throttling_error_codes: THROTTLING_ERRORS_BATCHGETJOB},
      host_prefix: "management."

    # Retrieves multiple sessions in a single request. This is a batch
    # version of the `GetSession` API.
    #
    # The result of getting each session is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_get_session, "BatchGetSession", ::AWS::Deadline::BatchGetSessionRequest, ::AWS::Deadline::BatchGetSessionResponse, "POST", "/2023-10-12/batch-get-session",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETSESSION, throttling_error_codes: THROTTLING_ERRORS_BATCHGETSESSION},
      host_prefix: "management."

    # Retrieves multiple session actions in a single request. This is a
    # batch version of the `GetSessionAction` API.
    #
    # The result of getting each session action is reported individually in
    # the response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_get_session_action, "BatchGetSessionAction", ::AWS::Deadline::BatchGetSessionActionRequest, ::AWS::Deadline::BatchGetSessionActionResponse, "POST", "/2023-10-12/batch-get-session-action",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETSESSIONACTION, throttling_error_codes: THROTTLING_ERRORS_BATCHGETSESSIONACTION},
      host_prefix: "management."

    # Retrieves multiple steps in a single request. This is a batch version
    # of the `GetStep` API.
    #
    # The result of getting each step is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_get_step, "BatchGetStep", ::AWS::Deadline::BatchGetStepRequest, ::AWS::Deadline::BatchGetStepResponse, "POST", "/2023-10-12/batch-get-step",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETSTEP, throttling_error_codes: THROTTLING_ERRORS_BATCHGETSTEP},
      host_prefix: "management."

    # Retrieves multiple tasks in a single request. This is a batch version
    # of the `GetTask` API.
    #
    # The result of getting each task is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_get_task, "BatchGetTask", ::AWS::Deadline::BatchGetTaskRequest, ::AWS::Deadline::BatchGetTaskResponse, "POST", "/2023-10-12/batch-get-task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETTASK, throttling_error_codes: THROTTLING_ERRORS_BATCHGETTASK},
      host_prefix: "management."

    # Retrieves multiple workers in a single request. This is a batch
    # version of the `GetWorker` API.
    #
    # The result of getting each worker is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_get_worker, "BatchGetWorker", ::AWS::Deadline::BatchGetWorkerRequest, ::AWS::Deadline::BatchGetWorkerResponse, "POST", "/2023-10-12/batch-get-worker",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETWORKER, throttling_error_codes: THROTTLING_ERRORS_BATCHGETWORKER},
      host_prefix: "management."

    # Updates multiple jobs in a single request. This is a batch version of
    # the `UpdateJob` API.
    #
    # The result of updating each job is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    #
    # When you change the status of a job to `ARCHIVED`, the job can't be
    # scheduled or archived.
    #
    # **Important:**
    #
    # An archived job and its steps and tasks are deleted after 120 days.
    # The job can't be recovered.
    rest_operation batch_update_job, "BatchUpdateJob", ::AWS::Deadline::BatchUpdateJobRequest, ::AWS::Deadline::BatchUpdateJobResponse, "PATCH", "/2023-10-12/batch-update-job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATEJOB, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATEJOB},
      host_prefix: "management.",
      idempotency_token: true

    # Updates multiple tasks in a single request. This is a batch version of
    # the `UpdateTask` API.
    #
    # The result of updating each task is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    rest_operation batch_update_task, "BatchUpdateTask", ::AWS::Deadline::BatchUpdateTaskRequest, ::AWS::Deadline::BatchUpdateTaskResponse, "PATCH", "/2023-10-12/batch-update-task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATETASK, throttling_error_codes: THROTTLING_ERRORS_BATCHUPDATETASK},
      host_prefix: "management.",
      idempotency_token: true

    # Creates an association between a queue and a fleet.
    rest_operation create_queue_fleet_association, "CreateQueueFleetAssociation", ::AWS::Deadline::CreateQueueFleetAssociationRequest, ::AWS::Deadline::CreateQueueFleetAssociationResponse, "PUT", "/2023-10-12/farms/{farmId}/queue-fleet-associations", path_shape: "CreateQueueFleetAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUEUEFLEETASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATEQUEUEFLEETASSOCIATION},
      host_prefix: "management."

    # Associates a limit with a particular queue. After the limit is
    # associated, all workers for jobs that specify the limit associated
    # with the queue are subject to the limit. You can't associate two
    # limits with the same `amountRequirementName` to the same queue.
    rest_operation create_queue_limit_association, "CreateQueueLimitAssociation", ::AWS::Deadline::CreateQueueLimitAssociationRequest, ::AWS::Deadline::CreateQueueLimitAssociationResponse, "PUT", "/2023-10-12/farms/{farmId}/queue-limit-associations", path_shape: "CreateQueueLimitAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUEUELIMITASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATEQUEUELIMITASSOCIATION},
      host_prefix: "management."

    # Deletes a queue-fleet association.
    rest_operation delete_queue_fleet_association, "DeleteQueueFleetAssociation", ::AWS::Deadline::DeleteQueueFleetAssociationRequest, ::AWS::Deadline::DeleteQueueFleetAssociationResponse, "DELETE", "/2023-10-12/farms/{farmId}/queue-fleet-associations/{queueId}/{fleetId}", path_shape: "DeleteQueueFleetAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUEUEFLEETASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETEQUEUEFLEETASSOCIATION},
      host_prefix: "management."

    # Removes the association between a queue and a limit. You must use the
    # `UpdateQueueLimitAssociation` operation to set the status to
    # `STOP_LIMIT_USAGE_AND_COMPLETE_TASKS` or
    # `STOP_LIMIT_USAGE_AND_CANCEL_TASKS`. The status does not change
    # immediately. Use the `GetQueueLimitAssociation` operation to see if
    # the status changed to `STOPPED` before deleting the association.
    rest_operation delete_queue_limit_association, "DeleteQueueLimitAssociation", ::AWS::Deadline::DeleteQueueLimitAssociationRequest, ::AWS::Deadline::DeleteQueueLimitAssociationResponse, "DELETE", "/2023-10-12/farms/{farmId}/queue-limit-associations/{queueId}/{limitId}", path_shape: "DeleteQueueLimitAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUEUELIMITASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETEQUEUELIMITASSOCIATION},
      host_prefix: "management."

    # Gets a queue-fleet association.
    rest_operation get_queue_fleet_association, "GetQueueFleetAssociation", ::AWS::Deadline::GetQueueFleetAssociationRequest, ::AWS::Deadline::GetQueueFleetAssociationResponse, "GET", "/2023-10-12/farms/{farmId}/queue-fleet-associations/{queueId}/{fleetId}", path_shape: "GetQueueFleetAssociationRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUEUEFLEETASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETQUEUEFLEETASSOCIATION},
      host_prefix: "management."

    # Gets information about a specific association between a queue and a
    # limit.
    rest_operation get_queue_limit_association, "GetQueueLimitAssociation", ::AWS::Deadline::GetQueueLimitAssociationRequest, ::AWS::Deadline::GetQueueLimitAssociationResponse, "GET", "/2023-10-12/farms/{farmId}/queue-limit-associations/{queueId}/{limitId}", path_shape: "GetQueueLimitAssociationRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUEUELIMITASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETQUEUELIMITASSOCIATION},
      host_prefix: "management."

    # Gets a set of statistics for queues or farms. Before you can call the
    # `GetSessionStatisticsAggregation` operation, you must first call the
    # `StartSessionsStatisticsAggregation` operation. Statistics are
    # available for 1 hour after you call the
    # `StartSessionsStatisticsAggregation` operation.
    rest_operation get_sessions_statistics_aggregation, "GetSessionsStatisticsAggregation", ::AWS::Deadline::GetSessionsStatisticsAggregationRequest, ::AWS::Deadline::GetSessionsStatisticsAggregationResponse, "GET", "/2023-10-12/farms/{farmId}/sessions-statistics-aggregation", path_shape: "GetSessionsStatisticsAggregationRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSESSIONSSTATISTICSAGGREGATION, throttling_error_codes: THROTTLING_ERRORS_GETSESSIONSSTATISTICSAGGREGATION},
      host_prefix: "management."

    # A list of the available metered products.
    rest_operation list_available_metered_products, "ListAvailableMeteredProducts", ::AWS::Deadline::ListAvailableMeteredProductsRequest, ::AWS::Deadline::ListAvailableMeteredProductsResponse, "GET", "/2023-10-12/metered-products",
      errors: [InternalServerErrorException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAVAILABLEMETEREDPRODUCTS, throttling_error_codes: THROTTLING_ERRORS_LISTAVAILABLEMETEREDPRODUCTS},
      host_prefix: "management."

    # Lists the Deadline Cloud resource memberships associated with a
    # specified IAM Identity Center principal, optionally filtered by the
    # requested resource types.
    rest_operation list_memberships, "ListMemberships", ::AWS::Deadline::ListMembershipsRequest, ::AWS::Deadline::ListMembershipsResponse, "GET", "/2023-10-12/memberships",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMEMBERSHIPS, throttling_error_codes: THROTTLING_ERRORS_LISTMEMBERSHIPS},
      host_prefix: "management."

    # Lists queue-fleet associations.
    rest_operation list_queue_fleet_associations, "ListQueueFleetAssociations", ::AWS::Deadline::ListQueueFleetAssociationsRequest, ::AWS::Deadline::ListQueueFleetAssociationsResponse, "GET", "/2023-10-12/farms/{farmId}/queue-fleet-associations", path_shape: "ListQueueFleetAssociationsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUEUEFLEETASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTQUEUEFLEETASSOCIATIONS},
      host_prefix: "management."

    # Gets a list of the associations between queues and limits defined in a
    # farm.
    rest_operation list_queue_limit_associations, "ListQueueLimitAssociations", ::AWS::Deadline::ListQueueLimitAssociationsRequest, ::AWS::Deadline::ListQueueLimitAssociationsResponse, "GET", "/2023-10-12/farms/{farmId}/queue-limit-associations", path_shape: "ListQueueLimitAssociationsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUEUELIMITASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTQUEUELIMITASSOCIATIONS},
      host_prefix: "management."

    # Lists tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Deadline::ListTagsForResourceRequest, ::AWS::Deadline::ListTagsForResourceResponse, "GET", "/2023-10-12/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE},
      host_prefix: "management."

    # Searches for jobs.
    rest_operation search_jobs, "SearchJobs", ::AWS::Deadline::SearchJobsRequest, ::AWS::Deadline::SearchJobsResponse, "POST", "/2023-10-12/farms/{farmId}/search/jobs", path_shape: "SearchJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHJOBS, throttling_error_codes: THROTTLING_ERRORS_SEARCHJOBS},
      host_prefix: "management."

    # Searches for steps.
    rest_operation search_steps, "SearchSteps", ::AWS::Deadline::SearchStepsRequest, ::AWS::Deadline::SearchStepsResponse, "POST", "/2023-10-12/farms/{farmId}/search/steps", path_shape: "SearchStepsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHSTEPS, throttling_error_codes: THROTTLING_ERRORS_SEARCHSTEPS},
      host_prefix: "management."

    # Searches for tasks.
    rest_operation search_tasks, "SearchTasks", ::AWS::Deadline::SearchTasksRequest, ::AWS::Deadline::SearchTasksResponse, "POST", "/2023-10-12/farms/{farmId}/search/tasks", path_shape: "SearchTasksRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHTASKS, throttling_error_codes: THROTTLING_ERRORS_SEARCHTASKS},
      host_prefix: "management."

    # Searches for workers.
    rest_operation search_workers, "SearchWorkers", ::AWS::Deadline::SearchWorkersRequest, ::AWS::Deadline::SearchWorkersResponse, "POST", "/2023-10-12/farms/{farmId}/search/workers", path_shape: "SearchWorkersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHWORKERS, throttling_error_codes: THROTTLING_ERRORS_SEARCHWORKERS},
      host_prefix: "management."

    # Starts an asynchronous request for getting aggregated statistics about
    # queues and farms. Get the statistics using the
    # `GetSessionsStatisticsAggregation` operation. You can only have one
    # running aggregation for your Deadline Cloud farm. Call the
    # `GetSessionsStatisticsAggregation` operation and check the `status`
    # field to see if an aggregation is running. Statistics are available
    # for 1 hour after you call the `StartSessionsStatisticsAggregation`
    # operation.
    rest_operation start_sessions_statistics_aggregation, "StartSessionsStatisticsAggregation", ::AWS::Deadline::StartSessionsStatisticsAggregationRequest, ::AWS::Deadline::StartSessionsStatisticsAggregationResponse, "POST", "/2023-10-12/farms/{farmId}/sessions-statistics-aggregation", path_shape: "StartSessionsStatisticsAggregationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTSESSIONSSTATISTICSAGGREGATION, throttling_error_codes: THROTTLING_ERRORS_STARTSESSIONSSTATISTICSAGGREGATION},
      host_prefix: "management."

    # Tags a resource using the resource's ARN and desired tags.
    rest_operation tag_resource, "TagResource", ::AWS::Deadline::TagResourceRequest, ::AWS::Deadline::TagResourceResponse, "POST", "/2023-10-12/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE},
      host_prefix: "management."

    # Removes a tag from a resource using the resource's ARN and tag to
    # remove.
    rest_operation untag_resource, "UntagResource", ::AWS::Deadline::UntagResourceRequest, ::AWS::Deadline::UntagResourceResponse, "DELETE", "/2023-10-12/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE},
      host_prefix: "management."

    # Updates a queue-fleet association.
    rest_operation update_queue_fleet_association, "UpdateQueueFleetAssociation", ::AWS::Deadline::UpdateQueueFleetAssociationRequest, ::AWS::Deadline::UpdateQueueFleetAssociationResponse, "PATCH", "/2023-10-12/farms/{farmId}/queue-fleet-associations/{queueId}/{fleetId}", path_shape: "UpdateQueueFleetAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUEUEFLEETASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEQUEUEFLEETASSOCIATION},
      host_prefix: "management."

    # Updates the status of the queue. If you set the status to one of the
    # `STOP_LIMIT_USAGE*` values, there will be a delay before the status
    # transitions to the `STOPPED` state.
    rest_operation update_queue_limit_association, "UpdateQueueLimitAssociation", ::AWS::Deadline::UpdateQueueLimitAssociationRequest, ::AWS::Deadline::UpdateQueueLimitAssociationResponse, "PATCH", "/2023-10-12/farms/{farmId}/queue-limit-associations/{queueId}/{limitId}", path_shape: "UpdateQueueLimitAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUEUELIMITASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEQUEUELIMITASSOCIATION},
      host_prefix: "management."

    # Creates a farm to allow space for queues and fleets. Farms are the
    # space where the components of your renders gather and are pieced
    # together in the cloud. Farms contain budgets and allow you to enforce
    # permissions. Deadline Cloud farms are a useful container for large
    # projects.
    rest_operation create_farm, "CreateFarm", ::AWS::Deadline::CreateFarmRequest, ::AWS::Deadline::CreateFarmResponse, "POST", "/2023-10-12/farms",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFARM, throttling_error_codes: THROTTLING_ERRORS_CREATEFARM},
      host_prefix: "management.",
      idempotency_token: true

    # Get a farm.
    rest_operation get_farm, "GetFarm", ::AWS::Deadline::GetFarmRequest, ::AWS::Deadline::GetFarmResponse, "GET", "/2023-10-12/farms/{farmId}", path_shape: "GetFarmRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETFARM, throttling_error_codes: THROTTLING_ERRORS_GETFARM},
      host_prefix: "management."

    # Updates a farm.
    rest_operation update_farm, "UpdateFarm", ::AWS::Deadline::UpdateFarmRequest, ::AWS::Deadline::UpdateFarmResponse, "PATCH", "/2023-10-12/farms/{farmId}", path_shape: "UpdateFarmRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFARM, throttling_error_codes: THROTTLING_ERRORS_UPDATEFARM},
      host_prefix: "management."

    # Deletes a farm.
    rest_operation delete_farm, "DeleteFarm", ::AWS::Deadline::DeleteFarmRequest, ::AWS::Deadline::DeleteFarmResponse, "DELETE", "/2023-10-12/farms/{farmId}", path_shape: "DeleteFarmRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFARM, throttling_error_codes: THROTTLING_ERRORS_DELETEFARM},
      host_prefix: "management."

    # Lists farms.
    rest_operation list_farms, "ListFarms", ::AWS::Deadline::ListFarmsRequest, ::AWS::Deadline::ListFarmsResponse, "GET", "/2023-10-12/farms",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFARMS, throttling_error_codes: THROTTLING_ERRORS_LISTFARMS},
      host_prefix: "management."

    # Assigns a farm membership level to a member.
    rest_operation associate_member_to_farm, "AssociateMemberToFarm", ::AWS::Deadline::AssociateMemberToFarmRequest, ::AWS::Deadline::AssociateMemberToFarmResponse, "PUT", "/2023-10-12/farms/{farmId}/members/{principalId}", path_shape: "AssociateMemberToFarmRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMEMBERTOFARM, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMEMBERTOFARM},
      host_prefix: "management."

    # Creates a limit that manages the distribution of shared resources,
    # such as floating licenses. A limit can throttle work assignments, help
    # manage workloads, and track current usage. Before you use a limit, you
    # must associate the limit with one or more queues.
    #
    # You must add the `amountRequirementName` to a step in a job template
    # to declare the limit requirement.
    rest_operation create_limit, "CreateLimit", ::AWS::Deadline::CreateLimitRequest, ::AWS::Deadline::CreateLimitResponse, "POST", "/2023-10-12/farms/{farmId}/limits", path_shape: "CreateLimitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELIMIT, throttling_error_codes: THROTTLING_ERRORS_CREATELIMIT},
      host_prefix: "management.",
      idempotency_token: true

    # Creates a storage profile that specifies the operating system, file
    # type, and file location of resources used on a farm.
    rest_operation create_storage_profile, "CreateStorageProfile", ::AWS::Deadline::CreateStorageProfileRequest, ::AWS::Deadline::CreateStorageProfileResponse, "POST", "/2023-10-12/farms/{farmId}/storage-profiles", path_shape: "CreateStorageProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESTORAGEPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATESTORAGEPROFILE},
      host_prefix: "management.",
      idempotency_token: true

    # Removes a limit from the specified farm. Before you delete a limit you
    # must use the `DeleteQueueLimitAssociation` operation to remove the
    # association with any queues.
    rest_operation delete_limit, "DeleteLimit", ::AWS::Deadline::DeleteLimitRequest, ::AWS::Deadline::DeleteLimitResponse, "DELETE", "/2023-10-12/farms/{farmId}/limits/{limitId}", path_shape: "DeleteLimitRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELIMIT, throttling_error_codes: THROTTLING_ERRORS_DELETELIMIT},
      host_prefix: "management."

    # Deletes a storage profile.
    rest_operation delete_storage_profile, "DeleteStorageProfile", ::AWS::Deadline::DeleteStorageProfileRequest, ::AWS::Deadline::DeleteStorageProfileResponse, "DELETE", "/2023-10-12/farms/{farmId}/storage-profiles/{storageProfileId}", path_shape: "DeleteStorageProfileRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESTORAGEPROFILE, throttling_error_codes: THROTTLING_ERRORS_DELETESTORAGEPROFILE},
      host_prefix: "management."

    # Disassociates a member from a farm.
    rest_operation disassociate_member_from_farm, "DisassociateMemberFromFarm", ::AWS::Deadline::DisassociateMemberFromFarmRequest, ::AWS::Deadline::DisassociateMemberFromFarmResponse, "DELETE", "/2023-10-12/farms/{farmId}/members/{principalId}", path_shape: "DisassociateMemberFromFarmRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMFARM, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMFARM},
      host_prefix: "management."

    # Gets information about a specific limit.
    rest_operation get_limit, "GetLimit", ::AWS::Deadline::GetLimitRequest, ::AWS::Deadline::GetLimitResponse, "GET", "/2023-10-12/farms/{farmId}/limits/{limitId}", path_shape: "GetLimitRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETLIMIT, throttling_error_codes: THROTTLING_ERRORS_GETLIMIT},
      host_prefix: "management."

    # Gets a storage profile.
    rest_operation get_storage_profile, "GetStorageProfile", ::AWS::Deadline::GetStorageProfileRequest, ::AWS::Deadline::GetStorageProfileResponse, "GET", "/2023-10-12/farms/{farmId}/storage-profiles/{storageProfileId}", path_shape: "GetStorageProfileRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSTORAGEPROFILE, throttling_error_codes: THROTTLING_ERRORS_GETSTORAGEPROFILE},
      host_prefix: "management."

    # Lists the members of a farm.
    rest_operation list_farm_members, "ListFarmMembers", ::AWS::Deadline::ListFarmMembersRequest, ::AWS::Deadline::ListFarmMembersResponse, "GET", "/2023-10-12/farms/{farmId}/members", path_shape: "ListFarmMembersRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFARMMEMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTFARMMEMBERS},
      host_prefix: "management."

    # Gets a list of limits defined in the specified farm.
    rest_operation list_limits, "ListLimits", ::AWS::Deadline::ListLimitsRequest, ::AWS::Deadline::ListLimitsResponse, "GET", "/2023-10-12/farms/{farmId}/limits", path_shape: "ListLimitsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLIMITS, throttling_error_codes: THROTTLING_ERRORS_LISTLIMITS},
      host_prefix: "management."

    # Lists storage profiles.
    rest_operation list_storage_profiles, "ListStorageProfiles", ::AWS::Deadline::ListStorageProfilesRequest, ::AWS::Deadline::ListStorageProfilesResponse, "GET", "/2023-10-12/farms/{farmId}/storage-profiles", path_shape: "ListStorageProfilesRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTORAGEPROFILES, throttling_error_codes: THROTTLING_ERRORS_LISTSTORAGEPROFILES},
      host_prefix: "management."

    # Updates the properties of the specified limit.
    rest_operation update_limit, "UpdateLimit", ::AWS::Deadline::UpdateLimitRequest, ::AWS::Deadline::UpdateLimitResponse, "PATCH", "/2023-10-12/farms/{farmId}/limits/{limitId}", path_shape: "UpdateLimitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELIMIT, throttling_error_codes: THROTTLING_ERRORS_UPDATELIMIT},
      host_prefix: "management."

    # Updates a storage profile.
    rest_operation update_storage_profile, "UpdateStorageProfile", ::AWS::Deadline::UpdateStorageProfileRequest, ::AWS::Deadline::UpdateStorageProfileResponse, "PATCH", "/2023-10-12/farms/{farmId}/storage-profiles/{storageProfileId}", path_shape: "UpdateStorageProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESTORAGEPROFILE, throttling_error_codes: THROTTLING_ERRORS_UPDATESTORAGEPROFILE},
      host_prefix: "management.",
      idempotency_token: true

    # Creates a budget to set spending thresholds for your rendering
    # activity.
    rest_operation create_budget, "CreateBudget", ::AWS::Deadline::CreateBudgetRequest, ::AWS::Deadline::CreateBudgetResponse, "POST", "/2023-10-12/farms/{farmId}/budgets", path_shape: "CreateBudgetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEBUDGET, throttling_error_codes: THROTTLING_ERRORS_CREATEBUDGET},
      host_prefix: "management.",
      idempotency_token: true

    # Get a budget.
    rest_operation get_budget, "GetBudget", ::AWS::Deadline::GetBudgetRequest, ::AWS::Deadline::GetBudgetResponse, "GET", "/2023-10-12/farms/{farmId}/budgets/{budgetId}", path_shape: "GetBudgetRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETBUDGET, throttling_error_codes: THROTTLING_ERRORS_GETBUDGET},
      host_prefix: "management."

    # Updates a budget that sets spending thresholds for rendering activity.
    rest_operation update_budget, "UpdateBudget", ::AWS::Deadline::UpdateBudgetRequest, ::AWS::Deadline::UpdateBudgetResponse, "PATCH", "/2023-10-12/farms/{farmId}/budgets/{budgetId}", path_shape: "UpdateBudgetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBUDGET, throttling_error_codes: THROTTLING_ERRORS_UPDATEBUDGET},
      host_prefix: "management.",
      idempotency_token: true

    # Deletes a budget.
    rest_operation delete_budget, "DeleteBudget", ::AWS::Deadline::DeleteBudgetRequest, ::AWS::Deadline::DeleteBudgetResponse, "DELETE", "/2023-10-12/farms/{farmId}/budgets/{budgetId}", path_shape: "DeleteBudgetRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBUDGET, throttling_error_codes: THROTTLING_ERRORS_DELETEBUDGET},
      host_prefix: "management."

    # A list of budgets in a farm.
    rest_operation list_budgets, "ListBudgets", ::AWS::Deadline::ListBudgetsRequest, ::AWS::Deadline::ListBudgetsResponse, "GET", "/2023-10-12/farms/{farmId}/budgets", path_shape: "ListBudgetsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTBUDGETS, throttling_error_codes: THROTTLING_ERRORS_LISTBUDGETS},
      host_prefix: "management."

    # Creates a fleet. Fleets gather information relating to compute, or
    # capacity, for renders within your farms. You can choose to manage your
    # own capacity or opt to have fleets fully managed by Deadline Cloud.
    rest_operation create_fleet, "CreateFleet", ::AWS::Deadline::CreateFleetRequest, ::AWS::Deadline::CreateFleetResponse, "POST", "/2023-10-12/farms/{farmId}/fleets", path_shape: "CreateFleetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFLEET, throttling_error_codes: THROTTLING_ERRORS_CREATEFLEET},
      host_prefix: "management.",
      idempotency_token: true

    # Get a fleet.
    rest_operation get_fleet, "GetFleet", ::AWS::Deadline::GetFleetRequest, ::AWS::Deadline::GetFleetResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}", path_shape: "GetFleetRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETFLEET, throttling_error_codes: THROTTLING_ERRORS_GETFLEET},
      host_prefix: "management."

    # Updates a fleet.
    #
    # **Note:**
    #
    # Workers that are running when you call `UpdateFleet` keep the instance
    # type and capabilities that they launched with until they scale in.
    # Deadline Cloud can schedule jobs that you submit after the update on
    # these existing workers, so the new configuration might not take effect
    # immediately. To make sure that all workers use the new configuration,
    # set `maxWorkerCount` to 0, use the `ListWorkers` operation to confirm
    # that the fleet has no workers, and then restore `maxWorkerCount`.
    rest_operation update_fleet, "UpdateFleet", ::AWS::Deadline::UpdateFleetRequest, ::AWS::Deadline::UpdateFleetResponse, "PATCH", "/2023-10-12/farms/{farmId}/fleets/{fleetId}", path_shape: "UpdateFleetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFLEET, throttling_error_codes: THROTTLING_ERRORS_UPDATEFLEET},
      host_prefix: "management.",
      idempotency_token: true

    # Deletes a fleet.
    rest_operation delete_fleet, "DeleteFleet", ::AWS::Deadline::DeleteFleetRequest, ::AWS::Deadline::DeleteFleetResponse, "DELETE", "/2023-10-12/farms/{farmId}/fleets/{fleetId}", path_shape: "DeleteFleetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFLEET, throttling_error_codes: THROTTLING_ERRORS_DELETEFLEET},
      host_prefix: "management.",
      idempotency_token: true

    # Lists fleets.
    rest_operation list_fleets, "ListFleets", ::AWS::Deadline::ListFleetsRequest, ::AWS::Deadline::ListFleetsResponse, "GET", "/2023-10-12/farms/{farmId}/fleets", path_shape: "ListFleetsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFLEETS, throttling_error_codes: THROTTLING_ERRORS_LISTFLEETS},
      host_prefix: "management."

    # Assigns a fleet membership level to a member.
    rest_operation associate_member_to_fleet, "AssociateMemberToFleet", ::AWS::Deadline::AssociateMemberToFleetRequest, ::AWS::Deadline::AssociateMemberToFleetResponse, "PUT", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/members/{principalId}", path_shape: "AssociateMemberToFleetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMEMBERTOFLEET, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMEMBERTOFLEET},
      host_prefix: "management."

    # Get Amazon Web Services credentials from the fleet role. The IAM
    # permissions of the credentials are scoped down to have read-only
    # access.
    rest_operation assume_fleet_role_for_read, "AssumeFleetRoleForRead", ::AWS::Deadline::AssumeFleetRoleForReadRequest, ::AWS::Deadline::AssumeFleetRoleForReadResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/read-roles", path_shape: "AssumeFleetRoleForReadRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSUMEFLEETROLEFORREAD, throttling_error_codes: THROTTLING_ERRORS_ASSUMEFLEETROLEFORREAD},
      host_prefix: "management."

    # Disassociates a member from a fleet.
    rest_operation disassociate_member_from_fleet, "DisassociateMemberFromFleet", ::AWS::Deadline::DisassociateMemberFromFleetRequest, ::AWS::Deadline::DisassociateMemberFromFleetResponse, "DELETE", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/members/{principalId}", path_shape: "DisassociateMemberFromFleetRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMFLEET, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMFLEET},
      host_prefix: "management."

    # Lists fleet members.
    rest_operation list_fleet_members, "ListFleetMembers", ::AWS::Deadline::ListFleetMembersRequest, ::AWS::Deadline::ListFleetMembersResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/members", path_shape: "ListFleetMembersRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFLEETMEMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTFLEETMEMBERS},
      host_prefix: "management."

    # Gets a persistent volume.
    rest_operation get_volume, "GetVolume", ::AWS::Deadline::GetVolumeRequest, ::AWS::Deadline::GetVolumeResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/volumes/{volumeId}", path_shape: "GetVolumeRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETVOLUME, throttling_error_codes: THROTTLING_ERRORS_GETVOLUME},
      host_prefix: "management."

    # Deletes a persistent volume.
    rest_operation delete_volume, "DeleteVolume", ::AWS::Deadline::DeleteVolumeRequest, ::AWS::Deadline::DeleteVolumeResponse, "DELETE", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/volumes/{volumeId}", path_shape: "DeleteVolumeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEVOLUME, throttling_error_codes: THROTTLING_ERRORS_DELETEVOLUME},
      host_prefix: "management."

    # Lists the persistent volumes in a fleet.
    rest_operation list_volumes, "ListVolumes", ::AWS::Deadline::ListVolumesRequest, ::AWS::Deadline::ListVolumesResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/volumes", path_shape: "ListVolumesRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVOLUMES, throttling_error_codes: THROTTLING_ERRORS_LISTVOLUMES},
      host_prefix: "management."

    # Creates a worker. A worker tells your instance how much processing
    # power (vCPU), and memory (GiB) you'll need to assemble the digital
    # assets held within a particular instance. You can specify certain
    # instance types to use, or let the worker know which instances types to
    # exclude.
    #
    # Deadline Cloud limits the number of workers to less than or equal to
    # the fleet's maximum worker count. The service maintains eventual
    # consistency for the worker count. If you make multiple rapid calls to
    # `CreateWorker` before the field updates, you might exceed your fleet's
    # maximum worker count. For example, if your `maxWorkerCount` is 10 and
    # you currently have 9 workers, making two quick `CreateWorker` calls
    # might successfully create 2 workers instead of 1, resulting in 11
    # total workers.
    rest_operation create_worker, "CreateWorker", ::AWS::Deadline::CreateWorkerRequest, ::AWS::Deadline::CreateWorkerResponse, "POST", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers", path_shape: "CreateWorkerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKER, throttling_error_codes: THROTTLING_ERRORS_CREATEWORKER},
      host_prefix: "scheduling.",
      idempotency_token: true

    # Gets a worker.
    rest_operation get_worker, "GetWorker", ::AWS::Deadline::GetWorkerRequest, ::AWS::Deadline::GetWorkerResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}", path_shape: "GetWorkerRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKER, throttling_error_codes: THROTTLING_ERRORS_GETWORKER},
      host_prefix: "management."

    # Updates a worker.
    rest_operation update_worker, "UpdateWorker", ::AWS::Deadline::UpdateWorkerRequest, ::AWS::Deadline::UpdateWorkerResponse, "PATCH", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}", path_shape: "UpdateWorkerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKER, throttling_error_codes: THROTTLING_ERRORS_UPDATEWORKER},
      host_prefix: "scheduling."

    # Deletes a worker.
    rest_operation delete_worker, "DeleteWorker", ::AWS::Deadline::DeleteWorkerRequest, ::AWS::Deadline::DeleteWorkerResponse, "DELETE", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}", path_shape: "DeleteWorkerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKER, throttling_error_codes: THROTTLING_ERRORS_DELETEWORKER},
      host_prefix: "management."

    # Lists workers.
    rest_operation list_workers, "ListWorkers", ::AWS::Deadline::ListWorkersRequest, ::AWS::Deadline::ListWorkersResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers", path_shape: "ListWorkersRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKERS, throttling_error_codes: THROTTLING_ERRORS_LISTWORKERS},
      host_prefix: "management."

    # Get credentials from the fleet role for a worker.
    rest_operation assume_fleet_role_for_worker, "AssumeFleetRoleForWorker", ::AWS::Deadline::AssumeFleetRoleForWorkerRequest, ::AWS::Deadline::AssumeFleetRoleForWorkerResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}/fleet-roles", path_shape: "AssumeFleetRoleForWorkerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSUMEFLEETROLEFORWORKER, throttling_error_codes: THROTTLING_ERRORS_ASSUMEFLEETROLEFORWORKER},
      host_prefix: "scheduling."

    # Allows a worker to assume a queue role.
    rest_operation assume_queue_role_for_worker, "AssumeQueueRoleForWorker", ::AWS::Deadline::AssumeQueueRoleForWorkerRequest, ::AWS::Deadline::AssumeQueueRoleForWorkerResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}/queue-roles", path_shape: "AssumeQueueRoleForWorkerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSUMEQUEUEROLEFORWORKER, throttling_error_codes: THROTTLING_ERRORS_ASSUMEQUEUEROLEFORWORKER},
      host_prefix: "scheduling."

    # Get batched job details for a worker.
    rest_operation batch_get_job_entity, "BatchGetJobEntity", ::AWS::Deadline::BatchGetJobEntityRequest, ::AWS::Deadline::BatchGetJobEntityResponse, "POST", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}/batchGetJobEntity", path_shape: "BatchGetJobEntityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETJOBENTITY, throttling_error_codes: THROTTLING_ERRORS_BATCHGETJOBENTITY},
      host_prefix: "scheduling."

    # Lists sessions for a worker.
    rest_operation list_sessions_for_worker, "ListSessionsForWorker", ::AWS::Deadline::ListSessionsForWorkerRequest, ::AWS::Deadline::ListSessionsForWorkerResponse, "GET", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}/sessions", path_shape: "ListSessionsForWorkerRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSESSIONSFORWORKER, throttling_error_codes: THROTTLING_ERRORS_LISTSESSIONSFORWORKER},
      host_prefix: "management."

    # Updates the schedule for a worker.
    rest_operation update_worker_schedule, "UpdateWorkerSchedule", ::AWS::Deadline::UpdateWorkerScheduleRequest, ::AWS::Deadline::UpdateWorkerScheduleResponse, "PATCH", "/2023-10-12/farms/{farmId}/fleets/{fleetId}/workers/{workerId}/schedule", path_shape: "UpdateWorkerScheduleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKERSCHEDULE, throttling_error_codes: THROTTLING_ERRORS_UPDATEWORKERSCHEDULE},
      host_prefix: "scheduling."

    # Creates a queue to coordinate the order in which jobs run on a farm. A
    # queue can also specify where to pull resources and indicate where to
    # output completed jobs.
    rest_operation create_queue, "CreateQueue", ::AWS::Deadline::CreateQueueRequest, ::AWS::Deadline::CreateQueueResponse, "POST", "/2023-10-12/farms/{farmId}/queues", path_shape: "CreateQueueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUEUE, throttling_error_codes: THROTTLING_ERRORS_CREATEQUEUE},
      host_prefix: "management.",
      idempotency_token: true

    # Gets a queue.
    rest_operation get_queue, "GetQueue", ::AWS::Deadline::GetQueueRequest, ::AWS::Deadline::GetQueueResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}", path_shape: "GetQueueRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETQUEUE, throttling_error_codes: THROTTLING_ERRORS_GETQUEUE},
      host_prefix: "management."

    # Updates a queue.
    rest_operation update_queue, "UpdateQueue", ::AWS::Deadline::UpdateQueueRequest, ::AWS::Deadline::UpdateQueueResponse, "PATCH", "/2023-10-12/farms/{farmId}/queues/{queueId}", path_shape: "UpdateQueueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUEUE, throttling_error_codes: THROTTLING_ERRORS_UPDATEQUEUE},
      host_prefix: "management.",
      idempotency_token: true

    # Deletes a queue.
    #
    # **Important:**
    #
    # You can't recover the jobs in a queue if you delete the queue.
    # Deleting the queue also deletes the jobs in that queue.
    rest_operation delete_queue, "DeleteQueue", ::AWS::Deadline::DeleteQueueRequest, ::AWS::Deadline::DeleteQueueResponse, "DELETE", "/2023-10-12/farms/{farmId}/queues/{queueId}", path_shape: "DeleteQueueRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUEUE, throttling_error_codes: THROTTLING_ERRORS_DELETEQUEUE},
      host_prefix: "management."

    # Lists queues.
    rest_operation list_queues, "ListQueues", ::AWS::Deadline::ListQueuesRequest, ::AWS::Deadline::ListQueuesResponse, "GET", "/2023-10-12/farms/{farmId}/queues", path_shape: "ListQueuesRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUEUES, throttling_error_codes: THROTTLING_ERRORS_LISTQUEUES},
      host_prefix: "management."

    # Assigns a queue membership level to a member
    rest_operation associate_member_to_queue, "AssociateMemberToQueue", ::AWS::Deadline::AssociateMemberToQueueRequest, ::AWS::Deadline::AssociateMemberToQueueResponse, "PUT", "/2023-10-12/farms/{farmId}/queues/{queueId}/members/{principalId}", path_shape: "AssociateMemberToQueueRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMEMBERTOQUEUE, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMEMBERTOQUEUE},
      host_prefix: "management."

    # Gets Amazon Web Services credentials from the queue role. The IAM
    # permissions of the credentials are scoped down to have read-only
    # access.
    rest_operation assume_queue_role_for_read, "AssumeQueueRoleForRead", ::AWS::Deadline::AssumeQueueRoleForReadRequest, ::AWS::Deadline::AssumeQueueRoleForReadResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/read-roles", path_shape: "AssumeQueueRoleForReadRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSUMEQUEUEROLEFORREAD, throttling_error_codes: THROTTLING_ERRORS_ASSUMEQUEUEROLEFORREAD},
      host_prefix: "management."

    # Allows a user to assume a role for a queue.
    rest_operation assume_queue_role_for_user, "AssumeQueueRoleForUser", ::AWS::Deadline::AssumeQueueRoleForUserRequest, ::AWS::Deadline::AssumeQueueRoleForUserResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/user-roles", path_shape: "AssumeQueueRoleForUserRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSUMEQUEUEROLEFORUSER, throttling_error_codes: THROTTLING_ERRORS_ASSUMEQUEUEROLEFORUSER},
      host_prefix: "management."

    # Creates an environment for a queue that defines how jobs in the queue
    # run.
    rest_operation create_queue_environment, "CreateQueueEnvironment", ::AWS::Deadline::CreateQueueEnvironmentRequest, ::AWS::Deadline::CreateQueueEnvironmentResponse, "POST", "/2023-10-12/farms/{farmId}/queues/{queueId}/environments", path_shape: "CreateQueueEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUEUEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEQUEUEENVIRONMENT},
      host_prefix: "management.",
      idempotency_token: true

    # Deletes a queue environment.
    rest_operation delete_queue_environment, "DeleteQueueEnvironment", ::AWS::Deadline::DeleteQueueEnvironmentRequest, ::AWS::Deadline::DeleteQueueEnvironmentResponse, "DELETE", "/2023-10-12/farms/{farmId}/queues/{queueId}/environments/{queueEnvironmentId}", path_shape: "DeleteQueueEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUEUEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEQUEUEENVIRONMENT},
      host_prefix: "management."

    # Disassociates a member from a queue.
    rest_operation disassociate_member_from_queue, "DisassociateMemberFromQueue", ::AWS::Deadline::DisassociateMemberFromQueueRequest, ::AWS::Deadline::DisassociateMemberFromQueueResponse, "DELETE", "/2023-10-12/farms/{farmId}/queues/{queueId}/members/{principalId}", path_shape: "DisassociateMemberFromQueueRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMQUEUE, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMQUEUE},
      host_prefix: "management."

    # Gets a queue environment.
    rest_operation get_queue_environment, "GetQueueEnvironment", ::AWS::Deadline::GetQueueEnvironmentRequest, ::AWS::Deadline::GetQueueEnvironmentResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/environments/{queueEnvironmentId}", path_shape: "GetQueueEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETQUEUEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_GETQUEUEENVIRONMENT},
      host_prefix: "management."

    # Gets a storage profile for a queue.
    rest_operation get_storage_profile_for_queue, "GetStorageProfileForQueue", ::AWS::Deadline::GetStorageProfileForQueueRequest, ::AWS::Deadline::GetStorageProfileForQueueResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/storage-profiles/{storageProfileId}", path_shape: "GetStorageProfileForQueueRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSTORAGEPROFILEFORQUEUE, throttling_error_codes: THROTTLING_ERRORS_GETSTORAGEPROFILEFORQUEUE},
      host_prefix: "management."

    # Lists queue environments.
    rest_operation list_queue_environments, "ListQueueEnvironments", ::AWS::Deadline::ListQueueEnvironmentsRequest, ::AWS::Deadline::ListQueueEnvironmentsResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/environments", path_shape: "ListQueueEnvironmentsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUEUEENVIRONMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTQUEUEENVIRONMENTS},
      host_prefix: "management."

    # Lists the members in a queue.
    rest_operation list_queue_members, "ListQueueMembers", ::AWS::Deadline::ListQueueMembersRequest, ::AWS::Deadline::ListQueueMembersResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/members", path_shape: "ListQueueMembersRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUEUEMEMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTQUEUEMEMBERS},
      host_prefix: "management."

    # Lists storage profiles for a queue.
    rest_operation list_storage_profiles_for_queue, "ListStorageProfilesForQueue", ::AWS::Deadline::ListStorageProfilesForQueueRequest, ::AWS::Deadline::ListStorageProfilesForQueueResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/storage-profiles", path_shape: "ListStorageProfilesForQueueRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTORAGEPROFILESFORQUEUE, throttling_error_codes: THROTTLING_ERRORS_LISTSTORAGEPROFILESFORQUEUE},
      host_prefix: "management."

    # Updates the queue environment.
    rest_operation update_queue_environment, "UpdateQueueEnvironment", ::AWS::Deadline::UpdateQueueEnvironmentRequest, ::AWS::Deadline::UpdateQueueEnvironmentResponse, "PATCH", "/2023-10-12/farms/{farmId}/queues/{queueId}/environments/{queueEnvironmentId}", path_shape: "UpdateQueueEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUEUEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEQUEUEENVIRONMENT},
      host_prefix: "management.",
      idempotency_token: true

    # Creates a job. A job is a set of instructions that Deadline Cloud uses
    # to schedule and run work on available workers. For more information,
    # see [Deadline Cloud
    # jobs](https://docs.aws.amazon.com/deadline-cloud/latest/userguide/deadline-cloud-jobs.html).
    rest_operation create_job, "CreateJob", ::AWS::Deadline::CreateJobRequest, ::AWS::Deadline::CreateJobResponse, "POST", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs", path_shape: "CreateJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEJOB, throttling_error_codes: THROTTLING_ERRORS_CREATEJOB},
      host_prefix: "management.",
      idempotency_token: true

    # Gets a Deadline Cloud job.
    rest_operation get_job, "GetJob", ::AWS::Deadline::GetJobRequest, ::AWS::Deadline::GetJobResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}", path_shape: "GetJobRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETJOB, throttling_error_codes: THROTTLING_ERRORS_GETJOB},
      host_prefix: "management."

    # Updates a job.
    #
    # When you change the status of the job to `ARCHIVED`, the job can't be
    # scheduled or archived.
    #
    # **Important:**
    #
    # An archived jobs and its steps and tasks are deleted after 120 days.
    # The job can't be recovered.
    rest_operation update_job, "UpdateJob", ::AWS::Deadline::UpdateJobRequest, ::AWS::Deadline::UpdateJobResponse, "PATCH", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}", path_shape: "UpdateJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEJOB, throttling_error_codes: THROTTLING_ERRORS_UPDATEJOB},
      host_prefix: "management.",
      idempotency_token: true

    # Lists jobs.
    rest_operation list_jobs, "ListJobs", ::AWS::Deadline::ListJobsRequest, ::AWS::Deadline::ListJobsResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs", path_shape: "ListJobsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTJOBS},
      host_prefix: "management."

    # Assigns a job membership level to a member
    rest_operation associate_member_to_job, "AssociateMemberToJob", ::AWS::Deadline::AssociateMemberToJobRequest, ::AWS::Deadline::AssociateMemberToJobResponse, "PUT", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/members/{principalId}", path_shape: "AssociateMemberToJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMEMBERTOJOB, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMEMBERTOJOB},
      host_prefix: "management."

    # Copies a job template to an Amazon S3 bucket.
    rest_operation copy_job_template, "CopyJobTemplate", ::AWS::Deadline::CopyJobTemplateRequest, ::AWS::Deadline::CopyJobTemplateResponse, "POST", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/template", path_shape: "CopyJobTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_COPYJOBTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_COPYJOBTEMPLATE},
      host_prefix: "management."

    # Disassociates a member from a job.
    rest_operation disassociate_member_from_job, "DisassociateMemberFromJob", ::AWS::Deadline::DisassociateMemberFromJobRequest, ::AWS::Deadline::DisassociateMemberFromJobResponse, "DELETE", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/members/{principalId}", path_shape: "DisassociateMemberFromJobRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMEMBERFROMJOB, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMEMBERFROMJOB},
      host_prefix: "management."

    # Gets a session.
    rest_operation get_session, "GetSession", ::AWS::Deadline::GetSessionRequest, ::AWS::Deadline::GetSessionResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/sessions/{sessionId}", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSESSION, throttling_error_codes: THROTTLING_ERRORS_GETSESSION},
      host_prefix: "management."

    # Gets a session action for the job.
    rest_operation get_session_action, "GetSessionAction", ::AWS::Deadline::GetSessionActionRequest, ::AWS::Deadline::GetSessionActionResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/session-actions/{sessionActionId}", path_shape: "GetSessionActionRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSESSIONACTION, throttling_error_codes: THROTTLING_ERRORS_GETSESSIONACTION},
      host_prefix: "management."

    # Gets a step.
    rest_operation get_step, "GetStep", ::AWS::Deadline::GetStepRequest, ::AWS::Deadline::GetStepResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}", path_shape: "GetStepRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSTEP, throttling_error_codes: THROTTLING_ERRORS_GETSTEP},
      host_prefix: "management."

    # Gets a task.
    rest_operation get_task, "GetTask", ::AWS::Deadline::GetTaskRequest, ::AWS::Deadline::GetTaskResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}/tasks/{taskId}", path_shape: "GetTaskRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETTASK, throttling_error_codes: THROTTLING_ERRORS_GETTASK},
      host_prefix: "management."

    # Lists members on a job.
    rest_operation list_job_members, "ListJobMembers", ::AWS::Deadline::ListJobMembersRequest, ::AWS::Deadline::ListJobMembersResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/members", path_shape: "ListJobMembersRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTJOBMEMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTJOBMEMBERS},
      host_prefix: "management."

    # Lists parameter definitions of a job.
    rest_operation list_job_parameter_definitions, "ListJobParameterDefinitions", ::AWS::Deadline::ListJobParameterDefinitionsRequest, ::AWS::Deadline::ListJobParameterDefinitionsResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/parameter-definitions", path_shape: "ListJobParameterDefinitionsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTJOBPARAMETERDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_LISTJOBPARAMETERDEFINITIONS},
      host_prefix: "management."

    # Lists session actions.
    rest_operation list_session_actions, "ListSessionActions", ::AWS::Deadline::ListSessionActionsRequest, ::AWS::Deadline::ListSessionActionsResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/session-actions", path_shape: "ListSessionActionsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSESSIONACTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSESSIONACTIONS},
      host_prefix: "management."

    # Lists sessions.
    rest_operation list_sessions, "ListSessions", ::AWS::Deadline::ListSessionsRequest, ::AWS::Deadline::ListSessionsResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/sessions", path_shape: "ListSessionsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSESSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSESSIONS},
      host_prefix: "management."

    # Lists step consumers.
    rest_operation list_step_consumers, "ListStepConsumers", ::AWS::Deadline::ListStepConsumersRequest, ::AWS::Deadline::ListStepConsumersResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}/consumers", path_shape: "ListStepConsumersRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTEPCONSUMERS, throttling_error_codes: THROTTLING_ERRORS_LISTSTEPCONSUMERS},
      host_prefix: "management."

    # Lists the dependencies for a step.
    rest_operation list_step_dependencies, "ListStepDependencies", ::AWS::Deadline::ListStepDependenciesRequest, ::AWS::Deadline::ListStepDependenciesResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}/dependencies", path_shape: "ListStepDependenciesRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTEPDEPENDENCIES, throttling_error_codes: THROTTLING_ERRORS_LISTSTEPDEPENDENCIES},
      host_prefix: "management."

    # Lists steps for a job.
    rest_operation list_steps, "ListSteps", ::AWS::Deadline::ListStepsRequest, ::AWS::Deadline::ListStepsResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps", path_shape: "ListStepsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSTEPS, throttling_error_codes: THROTTLING_ERRORS_LISTSTEPS},
      host_prefix: "management."

    # Lists tasks for a job.
    rest_operation list_tasks, "ListTasks", ::AWS::Deadline::ListTasksRequest, ::AWS::Deadline::ListTasksResponse, "GET", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}/tasks", path_shape: "ListTasksRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTTASKS},
      host_prefix: "management."

    # Updates a session.
    rest_operation update_session, "UpdateSession", ::AWS::Deadline::UpdateSessionRequest, ::AWS::Deadline::UpdateSessionResponse, "PATCH", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/sessions/{sessionId}", path_shape: "UpdateSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESESSION, throttling_error_codes: THROTTLING_ERRORS_UPDATESESSION},
      host_prefix: "management.",
      idempotency_token: true

    # Updates a step.
    rest_operation update_step, "UpdateStep", ::AWS::Deadline::UpdateStepRequest, ::AWS::Deadline::UpdateStepResponse, "PATCH", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}", path_shape: "UpdateStepRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESTEP, throttling_error_codes: THROTTLING_ERRORS_UPDATESTEP},
      host_prefix: "management.",
      idempotency_token: true

    # Updates a task.
    rest_operation update_task, "UpdateTask", ::AWS::Deadline::UpdateTaskRequest, ::AWS::Deadline::UpdateTaskResponse, "PATCH", "/2023-10-12/farms/{farmId}/queues/{queueId}/jobs/{jobId}/steps/{stepId}/tasks/{taskId}", path_shape: "UpdateTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETASK, throttling_error_codes: THROTTLING_ERRORS_UPDATETASK},
      host_prefix: "management.",
      idempotency_token: true

    # Creates a license endpoint to integrate your various licensed software
    # used for rendering on Deadline Cloud.
    rest_operation create_license_endpoint, "CreateLicenseEndpoint", ::AWS::Deadline::CreateLicenseEndpointRequest, ::AWS::Deadline::CreateLicenseEndpointResponse, "POST", "/2023-10-12/license-endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELICENSEENDPOINT, throttling_error_codes: THROTTLING_ERRORS_CREATELICENSEENDPOINT},
      host_prefix: "management.",
      idempotency_token: true

    # Gets a licence endpoint.
    rest_operation get_license_endpoint, "GetLicenseEndpoint", ::AWS::Deadline::GetLicenseEndpointRequest, ::AWS::Deadline::GetLicenseEndpointResponse, "GET", "/2023-10-12/license-endpoints/{licenseEndpointId}", path_shape: "GetLicenseEndpointRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLICENSEENDPOINT, throttling_error_codes: THROTTLING_ERRORS_GETLICENSEENDPOINT},
      host_prefix: "management."

    # Deletes a license endpoint.
    rest_operation delete_license_endpoint, "DeleteLicenseEndpoint", ::AWS::Deadline::DeleteLicenseEndpointRequest, ::AWS::Deadline::DeleteLicenseEndpointResponse, "DELETE", "/2023-10-12/license-endpoints/{licenseEndpointId}", path_shape: "DeleteLicenseEndpointRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELICENSEENDPOINT, throttling_error_codes: THROTTLING_ERRORS_DELETELICENSEENDPOINT},
      host_prefix: "management."

    # Lists license endpoints.
    rest_operation list_license_endpoints, "ListLicenseEndpoints", ::AWS::Deadline::ListLicenseEndpointsRequest, ::AWS::Deadline::ListLicenseEndpointsResponse, "GET", "/2023-10-12/license-endpoints",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLICENSEENDPOINTS, throttling_error_codes: THROTTLING_ERRORS_LISTLICENSEENDPOINTS},
      host_prefix: "management."

    # Deletes a metered product.
    rest_operation delete_metered_product, "DeleteMeteredProduct", ::AWS::Deadline::DeleteMeteredProductRequest, ::AWS::Deadline::DeleteMeteredProductResponse, "DELETE", "/2023-10-12/license-endpoints/{licenseEndpointId}/metered-products/{productId}", path_shape: "DeleteMeteredProductRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMETEREDPRODUCT, throttling_error_codes: THROTTLING_ERRORS_DELETEMETEREDPRODUCT},
      host_prefix: "management."

    # Lists metered products.
    rest_operation list_metered_products, "ListMeteredProducts", ::AWS::Deadline::ListMeteredProductsRequest, ::AWS::Deadline::ListMeteredProductsResponse, "GET", "/2023-10-12/license-endpoints/{licenseEndpointId}/metered-products", path_shape: "ListMeteredProductsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMETEREDPRODUCTS, throttling_error_codes: THROTTLING_ERRORS_LISTMETEREDPRODUCTS},
      host_prefix: "management."

    # Adds a metered product.
    rest_operation put_metered_product, "PutMeteredProduct", ::AWS::Deadline::PutMeteredProductRequest, ::AWS::Deadline::PutMeteredProductResponse, "PUT", "/2023-10-12/license-endpoints/{licenseEndpointId}/metered-products/{productId}", path_shape: "PutMeteredProductRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTMETEREDPRODUCT, throttling_error_codes: THROTTLING_ERRORS_PUTMETEREDPRODUCT},
      host_prefix: "management."

    # Creates an Amazon Web Services Deadline Cloud monitor that you can use
    # to view your farms, queues, and fleets. After you submit a job, you
    # can track the progress of the tasks and steps that make up the job,
    # and then download the job's results.
    rest_operation create_monitor, "CreateMonitor", ::AWS::Deadline::CreateMonitorRequest, ::AWS::Deadline::CreateMonitorResponse, "POST", "/2023-10-12/monitors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_CREATEMONITOR},
      host_prefix: "management.",
      idempotency_token: true

    # Gets information about the specified monitor.
    rest_operation get_monitor, "GetMonitor", ::AWS::Deadline::GetMonitorRequest, ::AWS::Deadline::GetMonitorResponse, "GET", "/2023-10-12/monitors/{monitorId}", path_shape: "GetMonitorRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMONITOR, throttling_error_codes: THROTTLING_ERRORS_GETMONITOR},
      host_prefix: "management."

    # Modifies the settings for a Deadline Cloud monitor. You can modify one
    # or all of the settings when you call `UpdateMonitor`.
    rest_operation update_monitor, "UpdateMonitor", ::AWS::Deadline::UpdateMonitorRequest, ::AWS::Deadline::UpdateMonitorResponse, "PATCH", "/2023-10-12/monitors/{monitorId}", path_shape: "UpdateMonitorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMONITOR, throttling_error_codes: THROTTLING_ERRORS_UPDATEMONITOR},
      host_prefix: "management."

    # Removes a Deadline Cloud monitor. After you delete a monitor, you can
    # create a new one and attach farms to the monitor.
    rest_operation delete_monitor, "DeleteMonitor", ::AWS::Deadline::DeleteMonitorRequest, ::AWS::Deadline::DeleteMonitorResponse, "DELETE", "/2023-10-12/monitors/{monitorId}", path_shape: "DeleteMonitorRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMONITOR, throttling_error_codes: THROTTLING_ERRORS_DELETEMONITOR},
      host_prefix: "management."

    # Gets a list of your monitors in Deadline Cloud.
    rest_operation list_monitors, "ListMonitors", ::AWS::Deadline::ListMonitorsRequest, ::AWS::Deadline::ListMonitorsResponse, "GET", "/2023-10-12/monitors",
      errors: [AccessDeniedException, InternalServerErrorException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMONITORS, throttling_error_codes: THROTTLING_ERRORS_LISTMONITORS},
      host_prefix: "management."

    # Gets the settings for a Deadline Cloud monitor.
    rest_operation get_monitor_settings, "GetMonitorSettings", ::AWS::Deadline::GetMonitorSettingsRequest, ::AWS::Deadline::GetMonitorSettingsResponse, "GET", "/2023-10-12/monitors/{monitorId}/settings", path_shape: "GetMonitorSettingsRequest",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMONITORSETTINGS, throttling_error_codes: THROTTLING_ERRORS_GETMONITORSETTINGS},
      host_prefix: "management."

    # Updates the settings for a Deadline Cloud monitor. Keys present in the
    # request are upserted; keys absent are left unchanged. Send an empty
    # string value to delete a key.
    rest_operation update_monitor_settings, "UpdateMonitorSettings", ::AWS::Deadline::UpdateMonitorSettingsRequest, ::AWS::Deadline::UpdateMonitorSettingsResponse, "PATCH", "/2023-10-12/monitors/{monitorId}/settings", path_shape: "UpdateMonitorSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerErrorException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMONITORSETTINGS, throttling_error_codes: THROTTLING_ERRORS_UPDATEMONITORSETTINGS},
      host_prefix: "management."

    def get_sessions_statistics_aggregation_pages(input : GetSessionsStatisticsAggregationRequest) : ::Iterator(GetSessionsStatisticsAggregationResponse)
      Paginators::GetSessionsStatisticsAggregation.new(self, input)
    end

    define_kwargs_overload(:get_sessions_statistics_aggregation_pages, GetSessionsStatisticsAggregationRequest, ::Iterator(GetSessionsStatisticsAggregationResponse))

    def get_sessions_statistics_aggregation_each_item(input : GetSessionsStatisticsAggregationRequest) : ::Iterator(Statistics)
      get_sessions_statistics_aggregation_pages(input).flat_map do |page|
        page.statistics || ::Array(Statistics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_sessions_statistics_aggregation_each_item, GetSessionsStatisticsAggregationRequest, ::Iterator(Statistics))

    def list_available_metered_products_pages(input : ListAvailableMeteredProductsRequest) : ::Iterator(ListAvailableMeteredProductsResponse)
      Paginators::ListAvailableMeteredProducts.new(self, input)
    end

    define_kwargs_overload(:list_available_metered_products_pages, ListAvailableMeteredProductsRequest, ::Iterator(ListAvailableMeteredProductsResponse))

    def list_available_metered_products_each_item(input : ListAvailableMeteredProductsRequest) : ::Iterator(MeteredProductSummary)
      list_available_metered_products_pages(input).flat_map do |page|
        page.metered_products || ::Array(MeteredProductSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_available_metered_products_each_item, ListAvailableMeteredProductsRequest, ::Iterator(MeteredProductSummary))

    def list_memberships_pages(input : ListMembershipsRequest) : ::Iterator(ListMembershipsResponse)
      Paginators::ListMemberships.new(self, input)
    end

    define_kwargs_overload(:list_memberships_pages, ListMembershipsRequest, ::Iterator(ListMembershipsResponse))

    def list_memberships_each_item(input : ListMembershipsRequest) : ::Iterator(MembershipSummary::Type)
      list_memberships_pages(input).flat_map do |page|
        page.memberships || ::Array(MembershipSummary::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memberships_each_item, ListMembershipsRequest, ::Iterator(MembershipSummary::Type))

    def list_queue_fleet_associations_pages(input : ListQueueFleetAssociationsRequest) : ::Iterator(ListQueueFleetAssociationsResponse)
      Paginators::ListQueueFleetAssociations.new(self, input)
    end

    define_kwargs_overload(:list_queue_fleet_associations_pages, ListQueueFleetAssociationsRequest, ::Iterator(ListQueueFleetAssociationsResponse))

    def list_queue_fleet_associations_each_item(input : ListQueueFleetAssociationsRequest) : ::Iterator(QueueFleetAssociationSummary)
      list_queue_fleet_associations_pages(input).flat_map do |page|
        page.queue_fleet_associations || ::Array(QueueFleetAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queue_fleet_associations_each_item, ListQueueFleetAssociationsRequest, ::Iterator(QueueFleetAssociationSummary))

    def list_queue_limit_associations_pages(input : ListQueueLimitAssociationsRequest) : ::Iterator(ListQueueLimitAssociationsResponse)
      Paginators::ListQueueLimitAssociations.new(self, input)
    end

    define_kwargs_overload(:list_queue_limit_associations_pages, ListQueueLimitAssociationsRequest, ::Iterator(ListQueueLimitAssociationsResponse))

    def list_queue_limit_associations_each_item(input : ListQueueLimitAssociationsRequest) : ::Iterator(QueueLimitAssociationSummary)
      list_queue_limit_associations_pages(input).flat_map do |page|
        page.queue_limit_associations || ::Array(QueueLimitAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queue_limit_associations_each_item, ListQueueLimitAssociationsRequest, ::Iterator(QueueLimitAssociationSummary))

    def list_farms_pages(input : ListFarmsRequest) : ::Iterator(ListFarmsResponse)
      Paginators::ListFarms.new(self, input)
    end

    define_kwargs_overload(:list_farms_pages, ListFarmsRequest, ::Iterator(ListFarmsResponse))

    def list_farms_each_item(input : ListFarmsRequest) : ::Iterator(FarmSummary)
      list_farms_pages(input).flat_map do |page|
        page.farms || ::Array(FarmSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_farms_each_item, ListFarmsRequest, ::Iterator(FarmSummary))

    def list_farm_members_pages(input : ListFarmMembersRequest) : ::Iterator(ListFarmMembersResponse)
      Paginators::ListFarmMembers.new(self, input)
    end

    define_kwargs_overload(:list_farm_members_pages, ListFarmMembersRequest, ::Iterator(ListFarmMembersResponse))

    def list_farm_members_each_item(input : ListFarmMembersRequest) : ::Iterator(FarmMember)
      list_farm_members_pages(input).flat_map do |page|
        page.members || ::Array(FarmMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_farm_members_each_item, ListFarmMembersRequest, ::Iterator(FarmMember))

    def list_limits_pages(input : ListLimitsRequest) : ::Iterator(ListLimitsResponse)
      Paginators::ListLimits.new(self, input)
    end

    define_kwargs_overload(:list_limits_pages, ListLimitsRequest, ::Iterator(ListLimitsResponse))

    def list_limits_each_item(input : ListLimitsRequest) : ::Iterator(LimitSummary)
      list_limits_pages(input).flat_map do |page|
        page.limits || ::Array(LimitSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_limits_each_item, ListLimitsRequest, ::Iterator(LimitSummary))

    def list_storage_profiles_pages(input : ListStorageProfilesRequest) : ::Iterator(ListStorageProfilesResponse)
      Paginators::ListStorageProfiles.new(self, input)
    end

    define_kwargs_overload(:list_storage_profiles_pages, ListStorageProfilesRequest, ::Iterator(ListStorageProfilesResponse))

    def list_storage_profiles_each_item(input : ListStorageProfilesRequest) : ::Iterator(StorageProfileSummary)
      list_storage_profiles_pages(input).flat_map do |page|
        page.storage_profiles || ::Array(StorageProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_storage_profiles_each_item, ListStorageProfilesRequest, ::Iterator(StorageProfileSummary))

    def list_budgets_pages(input : ListBudgetsRequest) : ::Iterator(ListBudgetsResponse)
      Paginators::ListBudgets.new(self, input)
    end

    define_kwargs_overload(:list_budgets_pages, ListBudgetsRequest, ::Iterator(ListBudgetsResponse))

    def list_budgets_each_item(input : ListBudgetsRequest) : ::Iterator(BudgetSummary)
      list_budgets_pages(input).flat_map do |page|
        page.budgets || ::Array(BudgetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_budgets_each_item, ListBudgetsRequest, ::Iterator(BudgetSummary))

    def list_fleets_pages(input : ListFleetsRequest) : ::Iterator(ListFleetsResponse)
      Paginators::ListFleets.new(self, input)
    end

    define_kwargs_overload(:list_fleets_pages, ListFleetsRequest, ::Iterator(ListFleetsResponse))

    def list_fleets_each_item(input : ListFleetsRequest) : ::Iterator(FleetSummary)
      list_fleets_pages(input).flat_map do |page|
        page.fleets || ::Array(FleetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fleets_each_item, ListFleetsRequest, ::Iterator(FleetSummary))

    def list_fleet_members_pages(input : ListFleetMembersRequest) : ::Iterator(ListFleetMembersResponse)
      Paginators::ListFleetMembers.new(self, input)
    end

    define_kwargs_overload(:list_fleet_members_pages, ListFleetMembersRequest, ::Iterator(ListFleetMembersResponse))

    def list_fleet_members_each_item(input : ListFleetMembersRequest) : ::Iterator(FleetMember)
      list_fleet_members_pages(input).flat_map do |page|
        page.members || ::Array(FleetMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fleet_members_each_item, ListFleetMembersRequest, ::Iterator(FleetMember))

    def list_volumes_pages(input : ListVolumesRequest) : ::Iterator(ListVolumesResponse)
      Paginators::ListVolumes.new(self, input)
    end

    define_kwargs_overload(:list_volumes_pages, ListVolumesRequest, ::Iterator(ListVolumesResponse))

    def list_volumes_each_item(input : ListVolumesRequest) : ::Iterator(VolumeSummary)
      list_volumes_pages(input).flat_map do |page|
        page.volumes || ::Array(VolumeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_volumes_each_item, ListVolumesRequest, ::Iterator(VolumeSummary))

    def list_workers_pages(input : ListWorkersRequest) : ::Iterator(ListWorkersResponse)
      Paginators::ListWorkers.new(self, input)
    end

    define_kwargs_overload(:list_workers_pages, ListWorkersRequest, ::Iterator(ListWorkersResponse))

    def list_workers_each_item(input : ListWorkersRequest) : ::Iterator(WorkerSummary)
      list_workers_pages(input).flat_map do |page|
        page.workers || ::Array(WorkerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workers_each_item, ListWorkersRequest, ::Iterator(WorkerSummary))

    def list_sessions_for_worker_pages(input : ListSessionsForWorkerRequest) : ::Iterator(ListSessionsForWorkerResponse)
      Paginators::ListSessionsForWorker.new(self, input)
    end

    define_kwargs_overload(:list_sessions_for_worker_pages, ListSessionsForWorkerRequest, ::Iterator(ListSessionsForWorkerResponse))

    def list_sessions_for_worker_each_item(input : ListSessionsForWorkerRequest) : ::Iterator(WorkerSessionSummary)
      list_sessions_for_worker_pages(input).flat_map do |page|
        page.sessions || ::Array(WorkerSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_for_worker_each_item, ListSessionsForWorkerRequest, ::Iterator(WorkerSessionSummary))

    def list_queues_pages(input : ListQueuesRequest) : ::Iterator(ListQueuesResponse)
      Paginators::ListQueues.new(self, input)
    end

    define_kwargs_overload(:list_queues_pages, ListQueuesRequest, ::Iterator(ListQueuesResponse))

    def list_queues_each_item(input : ListQueuesRequest) : ::Iterator(QueueSummary)
      list_queues_pages(input).flat_map do |page|
        page.queues || ::Array(QueueSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queues_each_item, ListQueuesRequest, ::Iterator(QueueSummary))

    def list_queue_environments_pages(input : ListQueueEnvironmentsRequest) : ::Iterator(ListQueueEnvironmentsResponse)
      Paginators::ListQueueEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_queue_environments_pages, ListQueueEnvironmentsRequest, ::Iterator(ListQueueEnvironmentsResponse))

    def list_queue_environments_each_item(input : ListQueueEnvironmentsRequest) : ::Iterator(QueueEnvironmentSummary)
      list_queue_environments_pages(input).flat_map do |page|
        page.environments || ::Array(QueueEnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queue_environments_each_item, ListQueueEnvironmentsRequest, ::Iterator(QueueEnvironmentSummary))

    def list_queue_members_pages(input : ListQueueMembersRequest) : ::Iterator(ListQueueMembersResponse)
      Paginators::ListQueueMembers.new(self, input)
    end

    define_kwargs_overload(:list_queue_members_pages, ListQueueMembersRequest, ::Iterator(ListQueueMembersResponse))

    def list_queue_members_each_item(input : ListQueueMembersRequest) : ::Iterator(QueueMember)
      list_queue_members_pages(input).flat_map do |page|
        page.members || ::Array(QueueMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queue_members_each_item, ListQueueMembersRequest, ::Iterator(QueueMember))

    def list_storage_profiles_for_queue_pages(input : ListStorageProfilesForQueueRequest) : ::Iterator(ListStorageProfilesForQueueResponse)
      Paginators::ListStorageProfilesForQueue.new(self, input)
    end

    define_kwargs_overload(:list_storage_profiles_for_queue_pages, ListStorageProfilesForQueueRequest, ::Iterator(ListStorageProfilesForQueueResponse))

    def list_storage_profiles_for_queue_each_item(input : ListStorageProfilesForQueueRequest) : ::Iterator(StorageProfileSummary)
      list_storage_profiles_for_queue_pages(input).flat_map do |page|
        page.storage_profiles || ::Array(StorageProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_storage_profiles_for_queue_each_item, ListStorageProfilesForQueueRequest, ::Iterator(StorageProfileSummary))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobSummary)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobSummary))

    def list_job_members_pages(input : ListJobMembersRequest) : ::Iterator(ListJobMembersResponse)
      Paginators::ListJobMembers.new(self, input)
    end

    define_kwargs_overload(:list_job_members_pages, ListJobMembersRequest, ::Iterator(ListJobMembersResponse))

    def list_job_members_each_item(input : ListJobMembersRequest) : ::Iterator(JobMember)
      list_job_members_pages(input).flat_map do |page|
        page.members || ::Array(JobMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_members_each_item, ListJobMembersRequest, ::Iterator(JobMember))

    def list_job_parameter_definitions_pages(input : ListJobParameterDefinitionsRequest) : ::Iterator(ListJobParameterDefinitionsResponse)
      Paginators::ListJobParameterDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_job_parameter_definitions_pages, ListJobParameterDefinitionsRequest, ::Iterator(ListJobParameterDefinitionsResponse))

    def list_job_parameter_definitions_each_item(input : ListJobParameterDefinitionsRequest) : ::Iterator(::AWS::Document)
      list_job_parameter_definitions_pages(input).flat_map do |page|
        page.job_parameter_definitions || ::Array(::AWS::Document?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_parameter_definitions_each_item, ListJobParameterDefinitionsRequest, ::Iterator(::AWS::Document))

    def list_session_actions_pages(input : ListSessionActionsRequest) : ::Iterator(ListSessionActionsResponse)
      Paginators::ListSessionActions.new(self, input)
    end

    define_kwargs_overload(:list_session_actions_pages, ListSessionActionsRequest, ::Iterator(ListSessionActionsResponse))

    def list_session_actions_each_item(input : ListSessionActionsRequest) : ::Iterator(SessionActionSummary)
      list_session_actions_pages(input).flat_map do |page|
        page.session_actions || ::Array(SessionActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_session_actions_each_item, ListSessionActionsRequest, ::Iterator(SessionActionSummary))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionSummary)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionSummary))

    def list_step_consumers_pages(input : ListStepConsumersRequest) : ::Iterator(ListStepConsumersResponse)
      Paginators::ListStepConsumers.new(self, input)
    end

    define_kwargs_overload(:list_step_consumers_pages, ListStepConsumersRequest, ::Iterator(ListStepConsumersResponse))

    def list_step_consumers_each_item(input : ListStepConsumersRequest) : ::Iterator(StepConsumer)
      list_step_consumers_pages(input).flat_map do |page|
        page.consumers || ::Array(StepConsumer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_step_consumers_each_item, ListStepConsumersRequest, ::Iterator(StepConsumer))

    def list_step_dependencies_pages(input : ListStepDependenciesRequest) : ::Iterator(ListStepDependenciesResponse)
      Paginators::ListStepDependencies.new(self, input)
    end

    define_kwargs_overload(:list_step_dependencies_pages, ListStepDependenciesRequest, ::Iterator(ListStepDependenciesResponse))

    def list_step_dependencies_each_item(input : ListStepDependenciesRequest) : ::Iterator(StepDependency)
      list_step_dependencies_pages(input).flat_map do |page|
        page.dependencies || ::Array(StepDependency?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_step_dependencies_each_item, ListStepDependenciesRequest, ::Iterator(StepDependency))

    def list_steps_pages(input : ListStepsRequest) : ::Iterator(ListStepsResponse)
      Paginators::ListSteps.new(self, input)
    end

    define_kwargs_overload(:list_steps_pages, ListStepsRequest, ::Iterator(ListStepsResponse))

    def list_steps_each_item(input : ListStepsRequest) : ::Iterator(StepSummary)
      list_steps_pages(input).flat_map do |page|
        page.steps || ::Array(StepSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_steps_each_item, ListStepsRequest, ::Iterator(StepSummary))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(TaskSummary)
      list_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(TaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(TaskSummary))

    def list_license_endpoints_pages(input : ListLicenseEndpointsRequest) : ::Iterator(ListLicenseEndpointsResponse)
      Paginators::ListLicenseEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_license_endpoints_pages, ListLicenseEndpointsRequest, ::Iterator(ListLicenseEndpointsResponse))

    def list_license_endpoints_each_item(input : ListLicenseEndpointsRequest) : ::Iterator(LicenseEndpointSummary)
      list_license_endpoints_pages(input).flat_map do |page|
        page.license_endpoints || ::Array(LicenseEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_license_endpoints_each_item, ListLicenseEndpointsRequest, ::Iterator(LicenseEndpointSummary))

    def list_metered_products_pages(input : ListMeteredProductsRequest) : ::Iterator(ListMeteredProductsResponse)
      Paginators::ListMeteredProducts.new(self, input)
    end

    define_kwargs_overload(:list_metered_products_pages, ListMeteredProductsRequest, ::Iterator(ListMeteredProductsResponse))

    def list_metered_products_each_item(input : ListMeteredProductsRequest) : ::Iterator(MeteredProductSummary)
      list_metered_products_pages(input).flat_map do |page|
        page.metered_products || ::Array(MeteredProductSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metered_products_each_item, ListMeteredProductsRequest, ::Iterator(MeteredProductSummary))

    def list_monitors_pages(input : ListMonitorsRequest) : ::Iterator(ListMonitorsResponse)
      Paginators::ListMonitors.new(self, input)
    end

    define_kwargs_overload(:list_monitors_pages, ListMonitorsRequest, ::Iterator(ListMonitorsResponse))

    def list_monitors_each_item(input : ListMonitorsRequest) : ::Iterator(MonitorSummary)
      list_monitors_pages(input).flat_map do |page|
        page.monitors || ::Array(MonitorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitors_each_item, ListMonitorsRequest, ::Iterator(MonitorSummary))

    # Wait until a QueueFleetAssociation is stopped. Use this after setting
    # the status to STOP_SCHEDULING_AND_COMPLETE_TASKS or
    # STOP_SCHEDULING_AND_CANCEL_TASKS to wait for a QueueFleetAssociation
    # to reach STOPPED
    def wait_until_queue_fleet_association_stopped(input : GetQueueFleetAssociationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetQueueFleetAssociationResponse
      AWS::Waiters.poll(
        waiter_name: "QueueFleetAssociationStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetQueueFleetAssociationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_queue_fleet_association(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STOPPED" }))))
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
      end.as(GetQueueFleetAssociationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_queue_fleet_association_stopped, GetQueueFleetAssociationRequest, GetQueueFleetAssociationResponse)

    # Wait until a QueueLimitAssociation is stopped. Use this after setting
    # the status to STOP_LIMIT_USAGE_AND_COMPLETE_TASKS or
    # STOP_LIMIT_USAGE_AND_CANCEL_TASKS to wait for a QueueLimitAssociation
    # to reach STOPPED
    def wait_until_queue_limit_association_stopped(input : GetQueueLimitAssociationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetQueueLimitAssociationResponse
      AWS::Waiters.poll(
        waiter_name: "QueueLimitAssociationStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetQueueLimitAssociationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_queue_limit_association(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STOPPED" }))))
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
      end.as(GetQueueLimitAssociationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_queue_limit_association_stopped, GetQueueLimitAssociationRequest, GetQueueLimitAssociationResponse)

    # Wait until a Fleet is activated. Use this after invoking CreateFleet
    # or UpdateFleet.
    def wait_until_fleet_active(input : GetFleetRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetFleetResponse
      AWS::Waiters.poll(
        waiter_name: "FleetActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 900.seconds,
      ) do
        __output : GetFleetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_fleet(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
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
      end.as(GetFleetResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_fleet_active, GetFleetRequest, GetFleetResponse)

    def wait_until_queue_scheduling_blocked(input : GetQueueRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetQueueResponse
      AWS::Waiters.poll(
        waiter_name: "QueueSchedulingBlocked",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetQueueResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_queue(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SCHEDULING_BLOCKED" }))))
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
      end.as(GetQueueResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_queue_scheduling_blocked, GetQueueRequest, GetQueueResponse)

    def wait_until_queue_scheduling(input : GetQueueRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetQueueResponse
      AWS::Waiters.poll(
        waiter_name: "QueueScheduling",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 700.seconds,
      ) do
        __output : GetQueueResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_queue(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SCHEDULING" }))))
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
      end.as(GetQueueResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_queue_scheduling, GetQueueRequest, GetQueueResponse)

    # Wait until a job is created. Use this after invoking CreateJob.
    def wait_until_job_create_complete(input : GetJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetJobResponse
      AWS::Waiters.poll(
        waiter_name: "JobCreateComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "CREATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "UPDATE_IN_PROGRESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "UPDATE_SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "UPLOAD_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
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
      end.as(GetJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_job_create_complete, GetJobRequest, GetJobResponse)

    # Wait until a job reaches any terminal status. Waits up to 1 hour by
    # default.
    def wait_until_job_complete(input : GetJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetJobResponse
      AWS::Waiters.poll(
        waiter_name: "JobComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "CANCELED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "SUSPENDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "NOT_COMPATIBLE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "ARCHIVED" }))))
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
      end.as(GetJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_job_complete, GetJobRequest, GetJobResponse)

    # Wait until a job has succeeded. Fails if the job reaches a
    # non-successful terminal status. Waits up to 1 hour by default.
    def wait_until_job_succeeded(input : GetJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetJobResponse
      AWS::Waiters.poll(
        waiter_name: "JobSucceeded",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "CANCELED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "SUSPENDED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.task_run_status).try { |__v| __v.to_s == "NOT_COMPATIBLE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.lifecycle_status).try { |__v| __v.to_s == "ARCHIVED" }))))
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
      end.as(GetJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_job_succeeded, GetJobRequest, GetJobResponse)

    # Wait until a LicenseEndpoint is Ready. Use this after invoking
    # CreateLicenseEndpoint.
    def wait_until_license_endpoint_valid(input : GetLicenseEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLicenseEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "LicenseEndpointValid",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 1140.seconds,
      ) do
        __output : GetLicenseEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_license_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "NOT_READY" }))))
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
      end.as(GetLicenseEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_license_endpoint_valid, GetLicenseEndpointRequest, GetLicenseEndpointResponse)

    # Wait until a LicenseEndpoint is Deleted. Use this after invoking
    # DeleteLicenseEndpoint.
    def wait_until_license_endpoint_deleted(input : GetLicenseEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "LicenseEndpointDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 2340.seconds,
      ) do
        __output : GetLicenseEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_license_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "NOT_READY" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_license_endpoint_deleted, GetLicenseEndpointRequest, ::Nil)
    OPERATIONS = {
      {name: :batch_get_job, input: BatchGetJobRequest, output: BatchGetJobResponse, kind: :request},
      {name: :batch_get_session, input: BatchGetSessionRequest, output: BatchGetSessionResponse, kind: :request},
      {name: :batch_get_session_action, input: BatchGetSessionActionRequest, output: BatchGetSessionActionResponse, kind: :request},
      {name: :batch_get_step, input: BatchGetStepRequest, output: BatchGetStepResponse, kind: :request},
      {name: :batch_get_task, input: BatchGetTaskRequest, output: BatchGetTaskResponse, kind: :request},
      {name: :batch_get_worker, input: BatchGetWorkerRequest, output: BatchGetWorkerResponse, kind: :request},
      {name: :batch_update_job, input: BatchUpdateJobRequest, output: BatchUpdateJobResponse, kind: :request},
      {name: :batch_update_task, input: BatchUpdateTaskRequest, output: BatchUpdateTaskResponse, kind: :request},
      {name: :create_queue_fleet_association, input: CreateQueueFleetAssociationRequest, output: CreateQueueFleetAssociationResponse, kind: :request},
      {name: :create_queue_limit_association, input: CreateQueueLimitAssociationRequest, output: CreateQueueLimitAssociationResponse, kind: :request},
      {name: :delete_queue_fleet_association, input: DeleteQueueFleetAssociationRequest, output: DeleteQueueFleetAssociationResponse, kind: :request},
      {name: :delete_queue_limit_association, input: DeleteQueueLimitAssociationRequest, output: DeleteQueueLimitAssociationResponse, kind: :request},
      {name: :get_queue_fleet_association, input: GetQueueFleetAssociationRequest, output: GetQueueFleetAssociationResponse, kind: :request},
      {name: :get_queue_limit_association, input: GetQueueLimitAssociationRequest, output: GetQueueLimitAssociationResponse, kind: :request},
      {name: :get_sessions_statistics_aggregation, input: GetSessionsStatisticsAggregationRequest, output: GetSessionsStatisticsAggregationResponse, kind: :request},
      {name: :list_available_metered_products, input: ListAvailableMeteredProductsRequest, output: ListAvailableMeteredProductsResponse, kind: :request},
      {name: :list_memberships, input: ListMembershipsRequest, output: ListMembershipsResponse, kind: :request},
      {name: :list_queue_fleet_associations, input: ListQueueFleetAssociationsRequest, output: ListQueueFleetAssociationsResponse, kind: :request},
      {name: :list_queue_limit_associations, input: ListQueueLimitAssociationsRequest, output: ListQueueLimitAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :search_jobs, input: SearchJobsRequest, output: SearchJobsResponse, kind: :request},
      {name: :search_steps, input: SearchStepsRequest, output: SearchStepsResponse, kind: :request},
      {name: :search_tasks, input: SearchTasksRequest, output: SearchTasksResponse, kind: :request},
      {name: :search_workers, input: SearchWorkersRequest, output: SearchWorkersResponse, kind: :request},
      {name: :start_sessions_statistics_aggregation, input: StartSessionsStatisticsAggregationRequest, output: StartSessionsStatisticsAggregationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_queue_fleet_association, input: UpdateQueueFleetAssociationRequest, output: UpdateQueueFleetAssociationResponse, kind: :request},
      {name: :update_queue_limit_association, input: UpdateQueueLimitAssociationRequest, output: UpdateQueueLimitAssociationResponse, kind: :request},
      {name: :create_farm, input: CreateFarmRequest, output: CreateFarmResponse, kind: :request},
      {name: :get_farm, input: GetFarmRequest, output: GetFarmResponse, kind: :request},
      {name: :update_farm, input: UpdateFarmRequest, output: UpdateFarmResponse, kind: :request},
      {name: :delete_farm, input: DeleteFarmRequest, output: DeleteFarmResponse, kind: :request},
      {name: :list_farms, input: ListFarmsRequest, output: ListFarmsResponse, kind: :request},
      {name: :associate_member_to_farm, input: AssociateMemberToFarmRequest, output: AssociateMemberToFarmResponse, kind: :request},
      {name: :create_limit, input: CreateLimitRequest, output: CreateLimitResponse, kind: :request},
      {name: :create_storage_profile, input: CreateStorageProfileRequest, output: CreateStorageProfileResponse, kind: :request},
      {name: :delete_limit, input: DeleteLimitRequest, output: DeleteLimitResponse, kind: :request},
      {name: :delete_storage_profile, input: DeleteStorageProfileRequest, output: DeleteStorageProfileResponse, kind: :request},
      {name: :disassociate_member_from_farm, input: DisassociateMemberFromFarmRequest, output: DisassociateMemberFromFarmResponse, kind: :request},
      {name: :get_limit, input: GetLimitRequest, output: GetLimitResponse, kind: :request},
      {name: :get_storage_profile, input: GetStorageProfileRequest, output: GetStorageProfileResponse, kind: :request},
      {name: :list_farm_members, input: ListFarmMembersRequest, output: ListFarmMembersResponse, kind: :request},
      {name: :list_limits, input: ListLimitsRequest, output: ListLimitsResponse, kind: :request},
      {name: :list_storage_profiles, input: ListStorageProfilesRequest, output: ListStorageProfilesResponse, kind: :request},
      {name: :update_limit, input: UpdateLimitRequest, output: UpdateLimitResponse, kind: :request},
      {name: :update_storage_profile, input: UpdateStorageProfileRequest, output: UpdateStorageProfileResponse, kind: :request},
      {name: :create_budget, input: CreateBudgetRequest, output: CreateBudgetResponse, kind: :request},
      {name: :get_budget, input: GetBudgetRequest, output: GetBudgetResponse, kind: :request},
      {name: :update_budget, input: UpdateBudgetRequest, output: UpdateBudgetResponse, kind: :request},
      {name: :delete_budget, input: DeleteBudgetRequest, output: DeleteBudgetResponse, kind: :request},
      {name: :list_budgets, input: ListBudgetsRequest, output: ListBudgetsResponse, kind: :request},
      {name: :create_fleet, input: CreateFleetRequest, output: CreateFleetResponse, kind: :request},
      {name: :get_fleet, input: GetFleetRequest, output: GetFleetResponse, kind: :request},
      {name: :update_fleet, input: UpdateFleetRequest, output: UpdateFleetResponse, kind: :request},
      {name: :delete_fleet, input: DeleteFleetRequest, output: DeleteFleetResponse, kind: :request},
      {name: :list_fleets, input: ListFleetsRequest, output: ListFleetsResponse, kind: :request},
      {name: :associate_member_to_fleet, input: AssociateMemberToFleetRequest, output: AssociateMemberToFleetResponse, kind: :request},
      {name: :assume_fleet_role_for_read, input: AssumeFleetRoleForReadRequest, output: AssumeFleetRoleForReadResponse, kind: :request},
      {name: :disassociate_member_from_fleet, input: DisassociateMemberFromFleetRequest, output: DisassociateMemberFromFleetResponse, kind: :request},
      {name: :list_fleet_members, input: ListFleetMembersRequest, output: ListFleetMembersResponse, kind: :request},
      {name: :get_volume, input: GetVolumeRequest, output: GetVolumeResponse, kind: :request},
      {name: :delete_volume, input: DeleteVolumeRequest, output: DeleteVolumeResponse, kind: :request},
      {name: :list_volumes, input: ListVolumesRequest, output: ListVolumesResponse, kind: :request},
      {name: :create_worker, input: CreateWorkerRequest, output: CreateWorkerResponse, kind: :request},
      {name: :get_worker, input: GetWorkerRequest, output: GetWorkerResponse, kind: :request},
      {name: :update_worker, input: UpdateWorkerRequest, output: UpdateWorkerResponse, kind: :request},
      {name: :delete_worker, input: DeleteWorkerRequest, output: DeleteWorkerResponse, kind: :request},
      {name: :list_workers, input: ListWorkersRequest, output: ListWorkersResponse, kind: :request},
      {name: :assume_fleet_role_for_worker, input: AssumeFleetRoleForWorkerRequest, output: AssumeFleetRoleForWorkerResponse, kind: :request},
      {name: :assume_queue_role_for_worker, input: AssumeQueueRoleForWorkerRequest, output: AssumeQueueRoleForWorkerResponse, kind: :request},
      {name: :batch_get_job_entity, input: BatchGetJobEntityRequest, output: BatchGetJobEntityResponse, kind: :request},
      {name: :list_sessions_for_worker, input: ListSessionsForWorkerRequest, output: ListSessionsForWorkerResponse, kind: :request},
      {name: :update_worker_schedule, input: UpdateWorkerScheduleRequest, output: UpdateWorkerScheduleResponse, kind: :request},
      {name: :create_queue, input: CreateQueueRequest, output: CreateQueueResponse, kind: :request},
      {name: :get_queue, input: GetQueueRequest, output: GetQueueResponse, kind: :request},
      {name: :update_queue, input: UpdateQueueRequest, output: UpdateQueueResponse, kind: :request},
      {name: :delete_queue, input: DeleteQueueRequest, output: DeleteQueueResponse, kind: :request},
      {name: :list_queues, input: ListQueuesRequest, output: ListQueuesResponse, kind: :request},
      {name: :associate_member_to_queue, input: AssociateMemberToQueueRequest, output: AssociateMemberToQueueResponse, kind: :request},
      {name: :assume_queue_role_for_read, input: AssumeQueueRoleForReadRequest, output: AssumeQueueRoleForReadResponse, kind: :request},
      {name: :assume_queue_role_for_user, input: AssumeQueueRoleForUserRequest, output: AssumeQueueRoleForUserResponse, kind: :request},
      {name: :create_queue_environment, input: CreateQueueEnvironmentRequest, output: CreateQueueEnvironmentResponse, kind: :request},
      {name: :delete_queue_environment, input: DeleteQueueEnvironmentRequest, output: DeleteQueueEnvironmentResponse, kind: :request},
      {name: :disassociate_member_from_queue, input: DisassociateMemberFromQueueRequest, output: DisassociateMemberFromQueueResponse, kind: :request},
      {name: :get_queue_environment, input: GetQueueEnvironmentRequest, output: GetQueueEnvironmentResponse, kind: :request},
      {name: :get_storage_profile_for_queue, input: GetStorageProfileForQueueRequest, output: GetStorageProfileForQueueResponse, kind: :request},
      {name: :list_queue_environments, input: ListQueueEnvironmentsRequest, output: ListQueueEnvironmentsResponse, kind: :request},
      {name: :list_queue_members, input: ListQueueMembersRequest, output: ListQueueMembersResponse, kind: :request},
      {name: :list_storage_profiles_for_queue, input: ListStorageProfilesForQueueRequest, output: ListStorageProfilesForQueueResponse, kind: :request},
      {name: :update_queue_environment, input: UpdateQueueEnvironmentRequest, output: UpdateQueueEnvironmentResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :update_job, input: UpdateJobRequest, output: UpdateJobResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :associate_member_to_job, input: AssociateMemberToJobRequest, output: AssociateMemberToJobResponse, kind: :request},
      {name: :copy_job_template, input: CopyJobTemplateRequest, output: CopyJobTemplateResponse, kind: :request},
      {name: :disassociate_member_from_job, input: DisassociateMemberFromJobRequest, output: DisassociateMemberFromJobResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :get_session_action, input: GetSessionActionRequest, output: GetSessionActionResponse, kind: :request},
      {name: :get_step, input: GetStepRequest, output: GetStepResponse, kind: :request},
      {name: :get_task, input: GetTaskRequest, output: GetTaskResponse, kind: :request},
      {name: :list_job_members, input: ListJobMembersRequest, output: ListJobMembersResponse, kind: :request},
      {name: :list_job_parameter_definitions, input: ListJobParameterDefinitionsRequest, output: ListJobParameterDefinitionsResponse, kind: :request},
      {name: :list_session_actions, input: ListSessionActionsRequest, output: ListSessionActionsResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :list_step_consumers, input: ListStepConsumersRequest, output: ListStepConsumersResponse, kind: :request},
      {name: :list_step_dependencies, input: ListStepDependenciesRequest, output: ListStepDependenciesResponse, kind: :request},
      {name: :list_steps, input: ListStepsRequest, output: ListStepsResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :update_session, input: UpdateSessionRequest, output: UpdateSessionResponse, kind: :request},
      {name: :update_step, input: UpdateStepRequest, output: UpdateStepResponse, kind: :request},
      {name: :update_task, input: UpdateTaskRequest, output: UpdateTaskResponse, kind: :request},
      {name: :create_license_endpoint, input: CreateLicenseEndpointRequest, output: CreateLicenseEndpointResponse, kind: :request},
      {name: :get_license_endpoint, input: GetLicenseEndpointRequest, output: GetLicenseEndpointResponse, kind: :request},
      {name: :delete_license_endpoint, input: DeleteLicenseEndpointRequest, output: DeleteLicenseEndpointResponse, kind: :request},
      {name: :list_license_endpoints, input: ListLicenseEndpointsRequest, output: ListLicenseEndpointsResponse, kind: :request},
      {name: :delete_metered_product, input: DeleteMeteredProductRequest, output: DeleteMeteredProductResponse, kind: :request},
      {name: :list_metered_products, input: ListMeteredProductsRequest, output: ListMeteredProductsResponse, kind: :request},
      {name: :put_metered_product, input: PutMeteredProductRequest, output: PutMeteredProductResponse, kind: :request},
      {name: :create_monitor, input: CreateMonitorRequest, output: CreateMonitorResponse, kind: :request},
      {name: :get_monitor, input: GetMonitorRequest, output: GetMonitorResponse, kind: :request},
      {name: :update_monitor, input: UpdateMonitorRequest, output: UpdateMonitorResponse, kind: :request},
      {name: :delete_monitor, input: DeleteMonitorRequest, output: DeleteMonitorResponse, kind: :request},
      {name: :list_monitors, input: ListMonitorsRequest, output: ListMonitorsResponse, kind: :request},
      {name: :get_monitor_settings, input: GetMonitorSettingsRequest, output: GetMonitorSettingsResponse, kind: :request},
      {name: :update_monitor_settings, input: UpdateMonitorSettingsRequest, output: UpdateMonitorSettingsResponse, kind: :request},
    }
  end
end
