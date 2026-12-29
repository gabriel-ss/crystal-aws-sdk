require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Proton
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AwsProton20200720", "proton", "1.0", config, sdk_id: "Proton")
    end

    private RETRYABLE_ERRORS_CANCELCOMPONENTDEPLOYMENT                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELCOMPONENTDEPLOYMENT               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELENVIRONMENTDEPLOYMENT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELENVIRONMENTDEPLOYMENT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELSERVICEINSTANCEDEPLOYMENT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELSERVICEINSTANCEDEPLOYMENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELSERVICEPIPELINEDEPLOYMENT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELSERVICEPIPELINEDEPLOYMENT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREPOSITORYSYNCSTATUS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREPOSITORYSYNCSTATUS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCESSUMMARY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCESSUMMARY                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICEINSTANCESYNCSTATUS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICEINSTANCESYNCSTATUS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTEMPLATESYNCSTATUS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTEMPLATESYNCSTATUS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREPOSITORYSYNCDEFINITIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREPOSITORYSYNCDEFINITIONS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_NOTIFYRESOURCEDEPLOYMENTSTATUSCHANGE     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_NOTIFYRESOURCEDEPLOYMENTSTATUSCHANGE    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCOUNTSETTINGS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCOUNTSETTINGS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCOUNTSETTINGS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCOUNTSETTINGS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMPONENTOUTPUTS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMPONENTOUTPUTS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMPONENTPROVISIONEDRESOURCES        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMPONENTPROVISIONEDRESOURCES       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCOMPONENT                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCOMPONENT                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECOMPONENT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECOMPONENT                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECOMPONENT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECOMPONENT                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECOMPONENT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECOMPONENT                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMPONENTS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMPONENTS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEPLOYMENT                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDEPLOYMENT                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDEPLOYMENT                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDEPLOYMENT                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTACCOUNTCONNECTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENTACCOUNTCONNECTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTACCOUNTCONNECTION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENTACCOUNTCONNECTION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTACCOUNTCONNECTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENTACCOUNTCONNECTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTACCOUNTCONNECTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENTACCOUNTCONNECTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTACCOUNTCONNECTIONS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTACCOUNTCONNECTIONS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTENVIRONMENTACCOUNTCONNECTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTENVIRONMENTACCOUNTCONNECTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTENVIRONMENTACCOUNTCONNECTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTENVIRONMENTACCOUNTCONNECTION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTOUTPUTS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTOUTPUTS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTPROVISIONEDRESOURCES      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTPROVISIONEDRESOURCES     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENT                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENT                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENT                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENT                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTTEMPLATE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENTTEMPLATE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTTEMPLATE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENTTEMPLATE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTTEMPLATE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENTTEMPLATE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTTEMPLATE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENTTEMPLATE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTTEMPLATES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTTEMPLATES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENTTEMPLATEVERSION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENTTEMPLATEVERSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTTEMPLATEVERSION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENTTEMPLATEVERSION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENTTEMPLATEVERSION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENTTEMPLATEVERSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTTEMPLATEVERSION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENTTEMPLATEVERSION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTTEMPLATEVERSIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTTEMPLATEVERSIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREPOSITORY                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREPOSITORY                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEREPOSITORY                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEREPOSITORY                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREPOSITORY                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREPOSITORY                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREPOSITORIES                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREPOSITORIES                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICEINSTANCEOUTPUTS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICEINSTANCEOUTPUTS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICEINSTANCEPROVISIONEDRESOURCES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICEINSTANCEPROVISIONEDRESOURCES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICEINSTANCE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICEINSTANCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICEINSTANCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICEINSTANCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICEINSTANCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICEINSTANCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICEINSTANCES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICEINSTANCES                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICEPIPELINEOUTPUTS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICEPIPELINEOUTPUTS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICEPIPELINEPROVISIONEDRESOURCES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICEPIPELINEPROVISIONEDRESOURCES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICEPIPELINE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICEPIPELINE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICE                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICE                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICES                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICES                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICESYNCBLOCKERSUMMARY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICESYNCBLOCKERSUMMARY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICESYNCBLOCKER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICESYNCBLOCKER                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICESYNCCONFIG                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICESYNCCONFIG                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICESYNCCONFIG                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICESYNCCONFIG                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICESYNCCONFIG                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICESYNCCONFIG                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICESYNCCONFIG                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICESYNCCONFIG                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICETEMPLATE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICETEMPLATE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICETEMPLATE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICETEMPLATE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICETEMPLATE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICETEMPLATE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICETEMPLATE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICETEMPLATE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICETEMPLATES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICETEMPLATES                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICETEMPLATEVERSION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICETEMPLATEVERSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICETEMPLATEVERSION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICETEMPLATEVERSION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICETEMPLATEVERSION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESERVICETEMPLATEVERSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICETEMPLATEVERSION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICETEMPLATEVERSION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICETEMPLATEVERSIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICETEMPLATEVERSIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTEMPLATESYNCCONFIG                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTEMPLATESYNCCONFIG                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETEMPLATESYNCCONFIG                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETEMPLATESYNCCONFIG                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETEMPLATESYNCCONFIG                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETEMPLATESYNCCONFIG                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETEMPLATESYNCCONFIG                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETEMPLATESYNCCONFIG                = ::Set(::String){"ThrottlingException"}
    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Attempts to cancel a component deployment (for a component that is in
    # the `IN_PROGRESS` deployment status).
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation cancel_component_deployment, "CancelComponentDeployment", ::AWS::Proton::CancelComponentDeploymentRequest, ::AWS::Proton::CancelComponentDeploymentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELCOMPONENTDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CANCELCOMPONENTDEPLOYMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Attempts to cancel an environment deployment on an UpdateEnvironment
    # action, if the deployment is `IN_PROGRESS`. For more information, see
    # [Update an
    # environment](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-update.html)
    # in the *Proton User guide*.
    #
    # The following list includes potential cancellation scenarios.
    #
    # - If the cancellation attempt succeeds, the resulting deployment state
    #   is `CANCELLED`.
    # - If the cancellation attempt fails, the resulting deployment state is
    #   `FAILED`.
    # - If the current UpdateEnvironment action succeeds before the
    #   cancellation attempt starts, the resulting deployment state is
    #   `SUCCEEDED` and the cancellation attempt has no effect.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation cancel_environment_deployment, "CancelEnvironmentDeployment", ::AWS::Proton::CancelEnvironmentDeploymentRequest, ::AWS::Proton::CancelEnvironmentDeploymentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELENVIRONMENTDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CANCELENVIRONMENTDEPLOYMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Attempts to cancel a service instance deployment on an
    # UpdateServiceInstance action, if the deployment is `IN_PROGRESS`. For
    # more information, see [Update a service
    # instance](https://docs.aws.amazon.com/proton/latest/userguide/ag-svc-instance-update.html)
    # in the *Proton User guide*.
    #
    # The following list includes potential cancellation scenarios.
    #
    # - If the cancellation attempt succeeds, the resulting deployment state
    #   is `CANCELLED`.
    # - If the cancellation attempt fails, the resulting deployment state is
    #   `FAILED`.
    # - If the current UpdateServiceInstance action succeeds before the
    #   cancellation attempt starts, the resulting deployment state is
    #   `SUCCEEDED` and the cancellation attempt has no effect.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation cancel_service_instance_deployment, "CancelServiceInstanceDeployment", ::AWS::Proton::CancelServiceInstanceDeploymentRequest, ::AWS::Proton::CancelServiceInstanceDeploymentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELSERVICEINSTANCEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CANCELSERVICEINSTANCEDEPLOYMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Attempts to cancel a service pipeline deployment on an
    # UpdateServicePipeline action, if the deployment is `IN_PROGRESS`. For
    # more information, see [Update a service
    # pipeline](https://docs.aws.amazon.com/proton/latest/userguide/ag-svc-pipeline-update.html)
    # in the *Proton User guide*.
    #
    # The following list includes potential cancellation scenarios.
    #
    # - If the cancellation attempt succeeds, the resulting deployment state
    #   is `CANCELLED`.
    # - If the cancellation attempt fails, the resulting deployment state is
    #   `FAILED`.
    # - If the current UpdateServicePipeline action succeeds before the
    #   cancellation attempt starts, the resulting deployment state is
    #   `SUCCEEDED` and the cancellation attempt has no effect.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation cancel_service_pipeline_deployment, "CancelServicePipelineDeployment", ::AWS::Proton::CancelServicePipelineDeploymentRequest, ::AWS::Proton::CancelServicePipelineDeploymentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELSERVICEPIPELINEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CANCELSERVICEPIPELINEDEPLOYMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get the sync status of a repository used for Proton template sync. For
    # more information about template sync, see .
    #
    # **Note:**
    #
    # A repository sync status isn't tied to the Proton Repository resource
    # (or any other Proton resource). Therefore, tags on an Proton
    # Repository resource have no effect on this action. Specifically, you
    # can't use these tags to control access to this action using
    # Attribute-based access control (ABAC).
    #
    # For more information about ABAC, see
    # [ABAC](https://docs.aws.amazon.com/proton/latest/userguide/security_iam_service-with-iam.html#security_iam_service-with-iam-tags)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_repository_sync_status, "GetRepositorySyncStatus", ::AWS::Proton::GetRepositorySyncStatusRequest, ::AWS::Proton::GetRepositorySyncStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETREPOSITORYSYNCSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETREPOSITORYSYNCSTATUS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get counts of Proton resources.
    #
    # For infrastructure-provisioning resources (environments, services,
    # service instances, pipelines), the action returns staleness counts. A
    # resource is stale when it's behind the recommended version of the
    # Proton template that it uses and it needs an update to become current.
    #
    # The action returns staleness counts (counts of resources that are
    # up-to-date, behind a template major version, or behind a template
    # minor version), the total number of resources, and the number of
    # resources that are in a failed state, grouped by resource type.
    # Components, environments, and service templates return less
    # information - see the `components`, `environments`, and
    # `serviceTemplates` field descriptions.
    #
    # For context, the action also returns the total number of each type of
    # Proton template in the Amazon Web Services account.
    #
    # For more information, see [Proton
    # dashboard](https://docs.aws.amazon.com/proton/latest/userguide/monitoring-dashboard.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_resources_summary, "GetResourcesSummary", ::AWS::Proton::GetResourcesSummaryRequest, ::AWS::Proton::GetResourcesSummaryResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCESSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCESSUMMARY}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get the status of the synced service instance.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service_instance_sync_status, "GetServiceInstanceSyncStatus", ::AWS::Proton::GetServiceInstanceSyncStatusRequest, ::AWS::Proton::GetServiceInstanceSyncStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICEINSTANCESYNCSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETSERVICEINSTANCESYNCSTATUS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get the status of a template sync.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_template_sync_status, "GetTemplateSyncStatus", ::AWS::Proton::GetTemplateSyncStatusRequest, ::AWS::Proton::GetTemplateSyncStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATESYNCSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETTEMPLATESYNCSTATUS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List repository sync definitions with detail data.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_repository_sync_definitions, "ListRepositorySyncDefinitions", ::AWS::Proton::ListRepositorySyncDefinitionsRequest, ::AWS::Proton::ListRepositorySyncDefinitionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTREPOSITORYSYNCDEFINITIONS, throttling_error_codes: THROTTLING_ERRORS_LISTREPOSITORYSYNCDEFINITIONS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List tags for a resource. For more information, see [Proton resources
    # and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Proton::ListTagsForResourceRequest, ::AWS::Proton::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Notify Proton of status changes to a provisioned resource when you use
    # self-managed provisioning.
    #
    # For more information, see [Self-managed
    # provisioning](https://docs.aws.amazon.com/proton/latest/userguide/ag-works-prov-methods.html#ag-works-prov-methods-self)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation notify_resource_deployment_status_change, "NotifyResourceDeploymentStatusChange", ::AWS::Proton::NotifyResourceDeploymentStatusChangeRequest, ::AWS::Proton::NotifyResourceDeploymentStatusChangeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_NOTIFYRESOURCEDEPLOYMENTSTATUSCHANGE, throttling_error_codes: THROTTLING_ERRORS_NOTIFYRESOURCEDEPLOYMENTSTATUSCHANGE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Tag a resource. A tag is a key-value pair of metadata that you
    # associate with an Proton resource.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation tag_resource, "TagResource", ::AWS::Proton::TagResourceRequest, ::AWS::Proton::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Remove a customer tag from a resource. A tag is a key-value pair of
    # metadata associated with an Proton resource.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation untag_resource, "UntagResource", ::AWS::Proton::UntagResourceRequest, ::AWS::Proton::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detail data for Proton account-wide settings.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_account_settings, "GetAccountSettings", ::AWS::Proton::GetAccountSettingsRequest, ::AWS::Proton::GetAccountSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTSETTINGS, throttling_error_codes: THROTTLING_ERRORS_GETACCOUNTSETTINGS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update Proton settings that are used for multiple services in the
    # Amazon Web Services account.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_account_settings, "UpdateAccountSettings", ::AWS::Proton::UpdateAccountSettingsRequest, ::AWS::Proton::UpdateAccountSettingsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCOUNTSETTINGS, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCOUNTSETTINGS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get a list of component Infrastructure as Code (IaC) outputs.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_component_outputs, "ListComponentOutputs", ::AWS::Proton::ListComponentOutputsRequest, ::AWS::Proton::ListComponentOutputsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCOMPONENTOUTPUTS, throttling_error_codes: THROTTLING_ERRORS_LISTCOMPONENTOUTPUTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List provisioned resources for a component with details.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_component_provisioned_resources, "ListComponentProvisionedResources", ::AWS::Proton::ListComponentProvisionedResourcesRequest, ::AWS::Proton::ListComponentProvisionedResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCOMPONENTPROVISIONEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTCOMPONENTPROVISIONEDRESOURCES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a component.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_component, "GetComponent", ::AWS::Proton::GetComponentRequest, ::AWS::Proton::GetComponentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCOMPONENT, throttling_error_codes: THROTTLING_ERRORS_GETCOMPONENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update a component.
    #
    # There are a few modes for updating a component. The `deploymentType`
    # field defines the mode.
    #
    # **Note:**
    #
    # You can't update a component while its deployment status, or the
    # deployment status of a service instance attached to it, is
    # `IN_PROGRESS`.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_component, "UpdateComponent", ::AWS::Proton::UpdateComponentRequest, ::AWS::Proton::UpdateComponentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATECOMPONENT, throttling_error_codes: THROTTLING_ERRORS_UPDATECOMPONENT},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Delete an Proton component resource.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_component, "DeleteComponent", ::AWS::Proton::DeleteComponentRequest, ::AWS::Proton::DeleteComponentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETECOMPONENT, throttling_error_codes: THROTTLING_ERRORS_DELETECOMPONENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create an Proton component. A component is an infrastructure extension
    # for a service instance.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_component, "CreateComponent", ::AWS::Proton::CreateComponentRequest, ::AWS::Proton::CreateComponentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATECOMPONENT, throttling_error_codes: THROTTLING_ERRORS_CREATECOMPONENT},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List components with summary data. You can filter the result list by
    # environment, service, or a single service instance.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_components, "ListComponents", ::AWS::Proton::ListComponentsRequest, ::AWS::Proton::ListComponentsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCOMPONENTS, throttling_error_codes: THROTTLING_ERRORS_LISTCOMPONENTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a deployment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_deployment, "GetDeployment", ::AWS::Proton::GetDeploymentRequest, ::AWS::Proton::GetDeploymentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_GETDEPLOYMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Delete the deployment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_deployment, "DeleteDeployment", ::AWS::Proton::DeleteDeploymentRequest, ::AWS::Proton::DeleteDeploymentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEDEPLOYMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List deployments. You can filter the result list by environment,
    # service, or a single service instance.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_deployments, "ListDeployments", ::AWS::Proton::ListDeploymentsRequest, ::AWS::Proton::ListDeploymentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create an environment account connection in an environment account so
    # that environment infrastructure resources can be provisioned in the
    # environment account from a management account.
    #
    # An environment account connection is a secure bi-directional
    # connection between a *management account* and an *environment account*
    # that maintains authorization and permissions. For more information,
    # see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_environment_account_connection, "CreateEnvironmentAccountConnection", ::AWS::Proton::CreateEnvironmentAccountConnectionRequest, ::AWS::Proton::CreateEnvironmentAccountConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTACCOUNTCONNECTION, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENTACCOUNTCONNECTION},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # In an environment account, get the detailed data for an environment
    # account connection.
    #
    # For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_environment_account_connection, "GetEnvironmentAccountConnection", ::AWS::Proton::GetEnvironmentAccountConnectionRequest, ::AWS::Proton::GetEnvironmentAccountConnectionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTACCOUNTCONNECTION, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENTACCOUNTCONNECTION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # In an environment account, update an environment account connection to
    # use a new IAM role.
    #
    # For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_environment_account_connection, "UpdateEnvironmentAccountConnection", ::AWS::Proton::UpdateEnvironmentAccountConnectionRequest, ::AWS::Proton::UpdateEnvironmentAccountConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTACCOUNTCONNECTION, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENTACCOUNTCONNECTION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # In an environment account, delete an environment account connection.
    #
    # After you delete an environment account connection that’s in use by
    # an Proton environment, Proton *can’t* manage the environment
    # infrastructure resources until a new environment account connection is
    # accepted for the environment account and associated environment.
    # You're responsible for cleaning up provisioned resources that remain
    # without an environment connection.
    #
    # For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_environment_account_connection, "DeleteEnvironmentAccountConnection", ::AWS::Proton::DeleteEnvironmentAccountConnectionRequest, ::AWS::Proton::DeleteEnvironmentAccountConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTACCOUNTCONNECTION, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENTACCOUNTCONNECTION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # View a list of environment account connections.
    #
    # For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_environment_account_connections, "ListEnvironmentAccountConnections", ::AWS::Proton::ListEnvironmentAccountConnectionsRequest, ::AWS::Proton::ListEnvironmentAccountConnectionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTACCOUNTCONNECTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTACCOUNTCONNECTIONS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # In a management account, an environment account connection request is
    # accepted. When the environment account connection request is accepted,
    # Proton can use the associated IAM role to provision environment
    # infrastructure resources in the associated environment account.
    #
    # For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation accept_environment_account_connection, "AcceptEnvironmentAccountConnection", ::AWS::Proton::AcceptEnvironmentAccountConnectionRequest, ::AWS::Proton::AcceptEnvironmentAccountConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ACCEPTENVIRONMENTACCOUNTCONNECTION, throttling_error_codes: THROTTLING_ERRORS_ACCEPTENVIRONMENTACCOUNTCONNECTION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # In a management account, reject an environment account connection from
    # another environment account.
    #
    # After you reject an environment account connection request, you
    # *can't* accept or use the rejected environment account connection.
    #
    # You *can’t* reject an environment account connection that's
    # connected to an environment.
    #
    # For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation reject_environment_account_connection, "RejectEnvironmentAccountConnection", ::AWS::Proton::RejectEnvironmentAccountConnectionRequest, ::AWS::Proton::RejectEnvironmentAccountConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REJECTENVIRONMENTACCOUNTCONNECTION, throttling_error_codes: THROTTLING_ERRORS_REJECTENVIRONMENTACCOUNTCONNECTION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List the infrastructure as code outputs for your environment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_environment_outputs, "ListEnvironmentOutputs", ::AWS::Proton::ListEnvironmentOutputsRequest, ::AWS::Proton::ListEnvironmentOutputsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTOUTPUTS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTOUTPUTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List the provisioned resources for your environment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_environment_provisioned_resources, "ListEnvironmentProvisionedResources", ::AWS::Proton::ListEnvironmentProvisionedResourcesRequest, ::AWS::Proton::ListEnvironmentProvisionedResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTPROVISIONEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTPROVISIONEDRESOURCES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for an environment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_environment, "GetEnvironment", ::AWS::Proton::GetEnvironmentRequest, ::AWS::Proton::GetEnvironmentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update an environment.
    #
    # If the environment is associated with an environment account
    # connection, *don't* update or include the `protonServiceRoleArn` and
    # `provisioningRepository` parameter to update or connect to an
    # environment account connection.
    #
    # You can only update to a new environment account connection if that
    # connection was created in the same environment account that the
    # current environment account connection was created in. The account
    # connection must also be associated with the current environment.
    #
    # If the environment *isn't* associated with an environment account
    # connection, *don't* update or include the
    # `environmentAccountConnectionId` parameter. You *can't* update or
    # connect the environment to an environment account connection if it
    # *isn't* already associated with an environment connection.
    #
    # You can update either the `environmentAccountConnectionId` or
    # `protonServiceRoleArn` parameter and value. You can’t update both.
    #
    # If the environment was configured for Amazon Web Services-managed
    # provisioning, omit the `provisioningRepository` parameter.
    #
    # If the environment was configured for self-managed provisioning,
    # specify the `provisioningRepository` parameter and omit the
    # `protonServiceRoleArn` and `environmentAccountConnectionId`
    # parameters.
    #
    # For more information, see
    # [Environments](https://docs.aws.amazon.com/proton/latest/userguide/ag-environments.html)
    # and [Provisioning
    # methods](https://docs.aws.amazon.com/proton/latest/userguide/ag-works-prov-methods.html)
    # in the *Proton User Guide*.
    #
    # There are four modes for updating an environment. The `deploymentType`
    # field defines the mode.
    #
    # `NONE`
    #
    # In this mode, a deployment *doesn't* occur. Only the requested
    # metadata parameters are updated.
    #
    # `CURRENT_VERSION`
    #
    # In this mode, the environment is deployed and updated with the new
    # spec that you provide. Only requested parameters are updated.
    # *Don’t* include minor or major version parameters when you use this
    # `deployment-type`.
    #
    # `MINOR_VERSION`
    #
    # In this mode, the environment is deployed and updated with the
    # published, recommended (latest) minor version of the current major
    # version in use, by default. You can also specify a different minor
    # version of the current major version in use.
    #
    # `MAJOR_VERSION`
    #
    # In this mode, the environment is deployed and updated with the
    # published, recommended (latest) major and minor version of the current
    # template, by default. You can also specify a different major version
    # that's higher than the major version in use and a minor version.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_environment, "UpdateEnvironment", ::AWS::Proton::UpdateEnvironmentRequest, ::AWS::Proton::UpdateEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Delete an environment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_environment, "DeleteEnvironment", ::AWS::Proton::DeleteEnvironmentRequest, ::AWS::Proton::DeleteEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Deploy a new environment. An Proton environment is created from an
    # environment template that defines infrastructure and resources that
    # can be shared across services.
    #
    # **You can provision environments using the following methods:**
    #
    # - Amazon Web Services-managed provisioning: Proton makes direct calls
    #   to provision your resources.
    # - Self-managed provisioning: Proton makes pull requests on your
    #   repository to provide compiled infrastructure as code (IaC) files
    #   that your IaC engine uses to provision resources.
    #
    # For more information, see
    # [Environments](https://docs.aws.amazon.com/proton/latest/userguide/ag-environments.html)
    # and [Provisioning
    # methods](https://docs.aws.amazon.com/proton/latest/userguide/ag-works-prov-methods.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_environment, "CreateEnvironment", ::AWS::Proton::CreateEnvironmentRequest, ::AWS::Proton::CreateEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENT}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List environments with detail data summaries.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_environments, "ListEnvironments", ::AWS::Proton::ListEnvironmentsRequest, ::AWS::Proton::ListEnvironmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for an environment template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_environment_template, "GetEnvironmentTemplate", ::AWS::Proton::GetEnvironmentTemplateRequest, ::AWS::Proton::GetEnvironmentTemplateResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENTTEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update an environment template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_environment_template, "UpdateEnvironmentTemplate", ::AWS::Proton::UpdateEnvironmentTemplateRequest, ::AWS::Proton::UpdateEnvironmentTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENTTEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # If no other major or minor versions of an environment template exist,
    # delete the environment template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_environment_template, "DeleteEnvironmentTemplate", ::AWS::Proton::DeleteEnvironmentTemplateRequest, ::AWS::Proton::DeleteEnvironmentTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENTTEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create an environment template for Proton. For more information, see
    # [Environment
    # Templates](https://docs.aws.amazon.com/proton/latest/userguide/ag-templates.html)
    # in the *Proton User Guide*.
    #
    # You can create an environment template in one of the two following
    # ways:
    #
    # - Register and publish a *standard* environment template that
    #   instructs Proton to deploy and manage environment infrastructure.
    # - Register and publish a *customer managed* environment template that
    #   connects Proton to your existing provisioned infrastructure that you
    #   manage. Proton *doesn't* manage your existing provisioned
    #   infrastructure. To create an environment template for customer
    #   provisioned and managed infrastructure, include the `provisioning`
    #   parameter and set the value to `CUSTOMER_MANAGED`. For more
    #   information, see [Register and publish an environment
    #   template](https://docs.aws.amazon.com/proton/latest/userguide/template-create.html)
    #   in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_environment_template, "CreateEnvironmentTemplate", ::AWS::Proton::CreateEnvironmentTemplateRequest, ::AWS::Proton::CreateEnvironmentTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENTTEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List environment templates.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_environment_templates, "ListEnvironmentTemplates", ::AWS::Proton::ListEnvironmentTemplatesRequest, ::AWS::Proton::ListEnvironmentTemplatesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTTEMPLATES, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTTEMPLATES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create a new major or minor version of an environment template. A
    # major version of an environment template is a version that *isn't*
    # backwards compatible. A minor version of an environment template is a
    # version that's backwards compatible within its major version.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_environment_template_version, "CreateEnvironmentTemplateVersion", ::AWS::Proton::CreateEnvironmentTemplateVersionRequest, ::AWS::Proton::CreateEnvironmentTemplateVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENTTEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENTTEMPLATEVERSION},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a major or minor version of an environment
    # template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_environment_template_version, "GetEnvironmentTemplateVersion", ::AWS::Proton::GetEnvironmentTemplateVersionRequest, ::AWS::Proton::GetEnvironmentTemplateVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTTEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENTTEMPLATEVERSION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update a major or minor version of an environment template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_environment_template_version, "UpdateEnvironmentTemplateVersion", ::AWS::Proton::UpdateEnvironmentTemplateVersionRequest, ::AWS::Proton::UpdateEnvironmentTemplateVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENTTEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENTTEMPLATEVERSION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # If no other minor versions of an environment template exist, delete a
    # major version of the environment template if it's not the
    # `Recommended` version. Delete the `Recommended` version of the
    # environment template if no other major versions or minor versions of
    # the environment template exist. A major version of an environment
    # template is a version that's not backward compatible.
    #
    # Delete a minor version of an environment template if it *isn't* the
    # `Recommended` version. Delete a `Recommended` minor version of the
    # environment template if no other minor versions of the environment
    # template exist. A minor version of an environment template is a
    # version that's backward compatible.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_environment_template_version, "DeleteEnvironmentTemplateVersion", ::AWS::Proton::DeleteEnvironmentTemplateVersionRequest, ::AWS::Proton::DeleteEnvironmentTemplateVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTTEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENTTEMPLATEVERSION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List major or minor versions of an environment template with detail
    # data.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_environment_template_versions, "ListEnvironmentTemplateVersions", ::AWS::Proton::ListEnvironmentTemplateVersionsRequest, ::AWS::Proton::ListEnvironmentTemplateVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTTEMPLATEVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTTEMPLATEVERSIONS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detail data for a linked repository.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_repository, "GetRepository", ::AWS::Proton::GetRepositoryRequest, ::AWS::Proton::GetRepositoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETREPOSITORY, throttling_error_codes: THROTTLING_ERRORS_GETREPOSITORY}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # De-register and unlink your repository.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_repository, "DeleteRepository", ::AWS::Proton::DeleteRepositoryRequest, ::AWS::Proton::DeleteRepositoryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEREPOSITORY, throttling_error_codes: THROTTLING_ERRORS_DELETEREPOSITORY}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create and register a link to a repository. Proton uses the link to
    # repeatedly access the repository, to either push to it (self-managed
    # provisioning) or pull from it (template sync). You can share a linked
    # repository across multiple resources (like environments using
    # self-managed provisioning, or synced templates). When you create a
    # repository link, Proton creates a [service-linked
    # role](https://docs.aws.amazon.com/proton/latest/userguide/using-service-linked-roles.html)
    # for you.
    #
    # For more information, see [Self-managed
    # provisioning](https://docs.aws.amazon.com/proton/latest/userguide/ag-works-prov-methods.html#ag-works-prov-methods-self),
    # [Template
    # bundles](https://docs.aws.amazon.com/proton/latest/userguide/ag-template-authoring.html#ag-template-bundles),
    # and [Template sync
    # configurations](https://docs.aws.amazon.com/proton/latest/userguide/ag-template-sync-configs.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_repository, "CreateRepository", ::AWS::Proton::CreateRepositoryRequest, ::AWS::Proton::CreateRepositoryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEREPOSITORY, throttling_error_codes: THROTTLING_ERRORS_CREATEREPOSITORY}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List linked repositories with detail data.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_repositories, "ListRepositories", ::AWS::Proton::ListRepositoriesRequest, ::AWS::Proton::ListRepositoriesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTREPOSITORIES, throttling_error_codes: THROTTLING_ERRORS_LISTREPOSITORIES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get a list service of instance Infrastructure as Code (IaC) outputs.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_instance_outputs, "ListServiceInstanceOutputs", ::AWS::Proton::ListServiceInstanceOutputsRequest, ::AWS::Proton::ListServiceInstanceOutputsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICEINSTANCEOUTPUTS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICEINSTANCEOUTPUTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List provisioned resources for a service instance with details.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_instance_provisioned_resources, "ListServiceInstanceProvisionedResources", ::AWS::Proton::ListServiceInstanceProvisionedResourcesRequest, ::AWS::Proton::ListServiceInstanceProvisionedResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICEINSTANCEPROVISIONEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICEINSTANCEPROVISIONEDRESOURCES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a service instance. A service instance is an
    # instantiation of service template and it runs in a specific
    # environment.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service_instance, "GetServiceInstance", ::AWS::Proton::GetServiceInstanceRequest, ::AWS::Proton::GetServiceInstanceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_GETSERVICEINSTANCE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update a service instance.
    #
    # There are a few modes for updating a service instance. The
    # `deploymentType` field defines the mode.
    #
    # **Note:**
    #
    # You can't update a service instance while its deployment status, or
    # the deployment status of a component attached to it, is `IN_PROGRESS`.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service_instance, "UpdateServiceInstance", ::AWS::Proton::UpdateServiceInstanceRequest, ::AWS::Proton::UpdateServiceInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICEINSTANCE},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create a service instance.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_service_instance, "CreateServiceInstance", ::AWS::Proton::CreateServiceInstanceRequest, ::AWS::Proton::CreateServiceInstanceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICEINSTANCE},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List service instances with summary data. This action lists service
    # instances of all services in the Amazon Web Services account.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_instances, "ListServiceInstances", ::AWS::Proton::ListServiceInstancesRequest, ::AWS::Proton::ListServiceInstancesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICEINSTANCES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICEINSTANCES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get a list of service pipeline Infrastructure as Code (IaC) outputs.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_pipeline_outputs, "ListServicePipelineOutputs", ::AWS::Proton::ListServicePipelineOutputsRequest, ::AWS::Proton::ListServicePipelineOutputsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICEPIPELINEOUTPUTS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICEPIPELINEOUTPUTS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List provisioned resources for a service and pipeline with details.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_pipeline_provisioned_resources, "ListServicePipelineProvisionedResources", ::AWS::Proton::ListServicePipelineProvisionedResourcesRequest, ::AWS::Proton::ListServicePipelineProvisionedResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICEPIPELINEPROVISIONEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICEPIPELINEPROVISIONEDRESOURCES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update the service pipeline.
    #
    # There are four modes for updating a service pipeline. The
    # `deploymentType` field defines the mode.
    #
    # `NONE`
    #
    # In this mode, a deployment *doesn't* occur. Only the requested
    # metadata parameters are updated.
    #
    # `CURRENT_VERSION`
    #
    # In this mode, the service pipeline is deployed and updated with the
    # new spec that you provide. Only requested parameters are updated.
    # *Don’t* include major or minor version parameters when you use this
    # `deployment-type`.
    #
    # `MINOR_VERSION`
    #
    # In this mode, the service pipeline is deployed and updated with the
    # published, recommended (latest) minor version of the current major
    # version in use, by default. You can specify a different minor version
    # of the current major version in use.
    #
    # `MAJOR_VERSION`
    #
    # In this mode, the service pipeline is deployed and updated with the
    # published, recommended (latest) major and minor version of the current
    # template by default. You can specify a different major version that's
    # higher than the major version in use and a minor version.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service_pipeline, "UpdateServicePipeline", ::AWS::Proton::UpdateServicePipelineRequest, ::AWS::Proton::UpdateServicePipelineResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICEPIPELINE, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICEPIPELINE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a service.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service, "GetService", ::AWS::Proton::GetServiceRequest, ::AWS::Proton::GetServiceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICE, throttling_error_codes: THROTTLING_ERRORS_GETSERVICE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Edit a service description or use a spec to add and delete service
    # instances.
    #
    # **Note:**
    #
    # Existing service instances and the service pipeline *can't* be edited
    # using this API. They can only be deleted.
    #
    # Use the `description` parameter to modify the description.
    #
    # Edit the `spec` parameter to add or delete instances.
    #
    # **Note:**
    #
    # You can't delete a service instance (remove it from the spec) if it
    # has an attached component.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service, "UpdateService", ::AWS::Proton::UpdateServiceRequest, ::AWS::Proton::UpdateServiceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICE, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Delete a service, with its instances and pipeline.
    #
    # **Note:**
    #
    # You can't delete a service if it has any service instances that have
    # components attached to them.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_service, "DeleteService", ::AWS::Proton::DeleteServiceRequest, ::AWS::Proton::DeleteServiceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICE, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create an Proton service. An Proton service is an instantiation of a
    # service template and often includes several service instances and
    # pipeline. For more information, see
    # [Services](https://docs.aws.amazon.com/proton/latest/userguide/ag-services.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_service, "CreateService", ::AWS::Proton::CreateServiceRequest, ::AWS::Proton::CreateServiceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICE, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List services with summaries of detail data.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_services, "ListServices", ::AWS::Proton::ListServicesRequest, ::AWS::Proton::ListServicesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for the service sync blocker summary.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service_sync_blocker_summary, "GetServiceSyncBlockerSummary", ::AWS::Proton::GetServiceSyncBlockerSummaryRequest, ::AWS::Proton::GetServiceSyncBlockerSummaryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICESYNCBLOCKERSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETSERVICESYNCBLOCKERSUMMARY}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update the service sync blocker by resolving it.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service_sync_blocker, "UpdateServiceSyncBlocker", ::AWS::Proton::UpdateServiceSyncBlockerRequest, ::AWS::Proton::UpdateServiceSyncBlockerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICESYNCBLOCKER, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICESYNCBLOCKER}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed information for the service sync configuration.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service_sync_config, "GetServiceSyncConfig", ::AWS::Proton::GetServiceSyncConfigRequest, ::AWS::Proton::GetServiceSyncConfigResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_GETSERVICESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update the Proton Ops config file.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service_sync_config, "UpdateServiceSyncConfig", ::AWS::Proton::UpdateServiceSyncConfigRequest, ::AWS::Proton::UpdateServiceSyncConfigResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Delete the Proton Ops file.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_service_sync_config, "DeleteServiceSyncConfig", ::AWS::Proton::DeleteServiceSyncConfigRequest, ::AWS::Proton::DeleteServiceSyncConfigResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create the Proton Ops configuration file.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_service_sync_config, "CreateServiceSyncConfig", ::AWS::Proton::CreateServiceSyncConfigRequest, ::AWS::Proton::CreateServiceSyncConfigResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a service template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service_template, "GetServiceTemplate", ::AWS::Proton::GetServiceTemplateRequest, ::AWS::Proton::GetServiceTemplateResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_GETSERVICETEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update a service template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service_template, "UpdateServiceTemplate", ::AWS::Proton::UpdateServiceTemplateRequest, ::AWS::Proton::UpdateServiceTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICETEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # If no other major or minor versions of the service template exist,
    # delete the service template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_service_template, "DeleteServiceTemplate", ::AWS::Proton::DeleteServiceTemplateRequest, ::AWS::Proton::DeleteServiceTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICETEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create a service template. The administrator creates a service
    # template to define standardized infrastructure and an optional CI/CD
    # service pipeline. Developers, in turn, select the service template
    # from Proton. If the selected service template includes a service
    # pipeline definition, they provide a link to their source code
    # repository. Proton then deploys and manages the infrastructure defined
    # by the selected service template. For more information, see [Proton
    # templates](https://docs.aws.amazon.com/proton/latest/userguide/ag-templates.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_service_template, "CreateServiceTemplate", ::AWS::Proton::CreateServiceTemplateRequest, ::AWS::Proton::CreateServiceTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICETEMPLATE}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List service templates with detail data.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_templates, "ListServiceTemplates", ::AWS::Proton::ListServiceTemplatesRequest, ::AWS::Proton::ListServiceTemplatesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICETEMPLATES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICETEMPLATES}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Create a new major or minor version of a service template. A major
    # version of a service template is a version that *isn't* backward
    # compatible. A minor version of a service template is a version that's
    # backward compatible within its major version.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_service_template_version, "CreateServiceTemplateVersion", ::AWS::Proton::CreateServiceTemplateVersionRequest, ::AWS::Proton::CreateServiceTemplateVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICETEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICETEMPLATEVERSION},
      idempotency_token: true

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detailed data for a major or minor version of a service template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_service_template_version, "GetServiceTemplateVersion", ::AWS::Proton::GetServiceTemplateVersionRequest, ::AWS::Proton::GetServiceTemplateVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSERVICETEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_GETSERVICETEMPLATEVERSION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update a major or minor version of a service template.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_service_template_version, "UpdateServiceTemplateVersion", ::AWS::Proton::UpdateServiceTemplateVersionRequest, ::AWS::Proton::UpdateServiceTemplateVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICETEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_UPDATESERVICETEMPLATEVERSION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # If no other minor versions of a service template exist, delete a major
    # version of the service template if it's not the `Recommended` version.
    # Delete the `Recommended` version of the service template if no other
    # major versions or minor versions of the service template exist. A
    # major version of a service template is a version that *isn't*
    # backwards compatible.
    #
    # Delete a minor version of a service template if it's not the
    # `Recommended` version. Delete a `Recommended` minor version of the
    # service template if no other minor versions of the service template
    # exist. A minor version of a service template is a version that's
    # backwards compatible.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_service_template_version, "DeleteServiceTemplateVersion", ::AWS::Proton::DeleteServiceTemplateVersionRequest, ::AWS::Proton::DeleteServiceTemplateVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICETEMPLATEVERSION, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICETEMPLATEVERSION}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # List major or minor versions of a service template with detail data.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation list_service_template_versions, "ListServiceTemplateVersions", ::AWS::Proton::ListServiceTemplateVersionsRequest, ::AWS::Proton::ListServiceTemplateVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICETEMPLATEVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICETEMPLATEVERSIONS}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Get detail data for a template sync configuration.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation get_template_sync_config, "GetTemplateSyncConfig", ::AWS::Proton::GetTemplateSyncConfigRequest, ::AWS::Proton::GetTemplateSyncConfigResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_GETTEMPLATESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Update template sync configuration parameters, except for the
    # `templateName` and `templateType`. Repository details (branch, name,
    # and provider) should be of a linked repository. A linked repository is
    # a repository that has been registered with Proton. For more
    # information, see CreateRepository.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation update_template_sync_config, "UpdateTemplateSyncConfig", ::AWS::Proton::UpdateTemplateSyncConfigRequest, ::AWS::Proton::UpdateTemplateSyncConfigResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATETEMPLATESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_UPDATETEMPLATESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Delete a template sync configuration.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation delete_template_sync_config, "DeleteTemplateSyncConfig", ::AWS::Proton::DeleteTemplateSyncConfigRequest, ::AWS::Proton::DeleteTemplateSyncConfigResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETETEMPLATESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_DELETETEMPLATESYNCCONFIG}

    # **Deprecated since 10/07/2025.** AWS Proton is not accepting new
    # customers.
    #
    # Set up a template to create new template versions automatically by
    # tracking a linked repository. A linked repository is a repository that
    # has been registered with Proton. For more information, see
    # CreateRepository.
    #
    # When a commit is pushed to your linked repository, Proton checks for
    # changes to your repository template bundles. If it detects a template
    # bundle change, a new major or minor version of its template is
    # created, if the version doesn’t already exist. For more information,
    # see [Template sync
    # configurations](https://docs.aws.amazon.com/proton/latest/userguide/ag-template-sync-configs.html)
    # in the *Proton User Guide*.
    @[Deprecated("AWS Proton is not accepting new customers. (since 10/07/2025)")]
    json_operation create_template_sync_config, "CreateTemplateSyncConfig", ::AWS::Proton::CreateTemplateSyncConfigRequest, ::AWS::Proton::CreateTemplateSyncConfigResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATESYNCCONFIG, throttling_error_codes: THROTTLING_ERRORS_CREATETEMPLATESYNCCONFIG}

    def list_repository_sync_definitions_pages(input : ListRepositorySyncDefinitionsRequest) : ::Iterator(ListRepositorySyncDefinitionsResponse)
      Paginators::ListRepositorySyncDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_repository_sync_definitions_pages, ListRepositorySyncDefinitionsRequest, ::Iterator(ListRepositorySyncDefinitionsResponse))

    def list_repository_sync_definitions_each_item(input : ListRepositorySyncDefinitionsRequest) : ::Iterator(RepositorySyncDefinition)
      list_repository_sync_definitions_pages(input).flat_map do |page|
        page.sync_definitions || ::Array(RepositorySyncDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repository_sync_definitions_each_item, ListRepositorySyncDefinitionsRequest, ::Iterator(RepositorySyncDefinition))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_component_outputs_pages(input : ListComponentOutputsRequest) : ::Iterator(ListComponentOutputsResponse)
      Paginators::ListComponentOutputs.new(self, input)
    end

    define_kwargs_overload(:list_component_outputs_pages, ListComponentOutputsRequest, ::Iterator(ListComponentOutputsResponse))

    def list_component_outputs_each_item(input : ListComponentOutputsRequest) : ::Iterator(Output)
      list_component_outputs_pages(input).flat_map do |page|
        page.outputs || ::Array(Output?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_component_outputs_each_item, ListComponentOutputsRequest, ::Iterator(Output))

    def list_component_provisioned_resources_pages(input : ListComponentProvisionedResourcesRequest) : ::Iterator(ListComponentProvisionedResourcesResponse)
      Paginators::ListComponentProvisionedResources.new(self, input)
    end

    define_kwargs_overload(:list_component_provisioned_resources_pages, ListComponentProvisionedResourcesRequest, ::Iterator(ListComponentProvisionedResourcesResponse))

    def list_component_provisioned_resources_each_item(input : ListComponentProvisionedResourcesRequest) : ::Iterator(ProvisionedResource)
      list_component_provisioned_resources_pages(input).flat_map do |page|
        page.provisioned_resources || ::Array(ProvisionedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_component_provisioned_resources_each_item, ListComponentProvisionedResourcesRequest, ::Iterator(ProvisionedResource))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(ComponentSummary)
      list_components_pages(input).flat_map do |page|
        page.components || ::Array(ComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(ComponentSummary))

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(ListDeploymentsResponse)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(ListDeploymentsResponse))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(DeploymentSummary)
      list_deployments_pages(input).flat_map do |page|
        page.deployments || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(DeploymentSummary))

    def list_environment_account_connections_pages(input : ListEnvironmentAccountConnectionsRequest) : ::Iterator(ListEnvironmentAccountConnectionsResponse)
      Paginators::ListEnvironmentAccountConnections.new(self, input)
    end

    define_kwargs_overload(:list_environment_account_connections_pages, ListEnvironmentAccountConnectionsRequest, ::Iterator(ListEnvironmentAccountConnectionsResponse))

    def list_environment_account_connections_each_item(input : ListEnvironmentAccountConnectionsRequest) : ::Iterator(EnvironmentAccountConnectionSummary)
      list_environment_account_connections_pages(input).flat_map do |page|
        page.environment_account_connections || ::Array(EnvironmentAccountConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_account_connections_each_item, ListEnvironmentAccountConnectionsRequest, ::Iterator(EnvironmentAccountConnectionSummary))

    def list_environment_outputs_pages(input : ListEnvironmentOutputsRequest) : ::Iterator(ListEnvironmentOutputsResponse)
      Paginators::ListEnvironmentOutputs.new(self, input)
    end

    define_kwargs_overload(:list_environment_outputs_pages, ListEnvironmentOutputsRequest, ::Iterator(ListEnvironmentOutputsResponse))

    def list_environment_outputs_each_item(input : ListEnvironmentOutputsRequest) : ::Iterator(Output)
      list_environment_outputs_pages(input).flat_map do |page|
        page.outputs || ::Array(Output?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_outputs_each_item, ListEnvironmentOutputsRequest, ::Iterator(Output))

    def list_environment_provisioned_resources_pages(input : ListEnvironmentProvisionedResourcesRequest) : ::Iterator(ListEnvironmentProvisionedResourcesResponse)
      Paginators::ListEnvironmentProvisionedResources.new(self, input)
    end

    define_kwargs_overload(:list_environment_provisioned_resources_pages, ListEnvironmentProvisionedResourcesRequest, ::Iterator(ListEnvironmentProvisionedResourcesResponse))

    def list_environment_provisioned_resources_each_item(input : ListEnvironmentProvisionedResourcesRequest) : ::Iterator(ProvisionedResource)
      list_environment_provisioned_resources_pages(input).flat_map do |page|
        page.provisioned_resources || ::Array(ProvisionedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_provisioned_resources_each_item, ListEnvironmentProvisionedResourcesRequest, ::Iterator(ProvisionedResource))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_environment_templates_pages(input : ListEnvironmentTemplatesRequest) : ::Iterator(ListEnvironmentTemplatesResponse)
      Paginators::ListEnvironmentTemplates.new(self, input)
    end

    define_kwargs_overload(:list_environment_templates_pages, ListEnvironmentTemplatesRequest, ::Iterator(ListEnvironmentTemplatesResponse))

    def list_environment_templates_each_item(input : ListEnvironmentTemplatesRequest) : ::Iterator(EnvironmentTemplateSummary)
      list_environment_templates_pages(input).flat_map do |page|
        page.templates || ::Array(EnvironmentTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_templates_each_item, ListEnvironmentTemplatesRequest, ::Iterator(EnvironmentTemplateSummary))

    def list_environment_template_versions_pages(input : ListEnvironmentTemplateVersionsRequest) : ::Iterator(ListEnvironmentTemplateVersionsResponse)
      Paginators::ListEnvironmentTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:list_environment_template_versions_pages, ListEnvironmentTemplateVersionsRequest, ::Iterator(ListEnvironmentTemplateVersionsResponse))

    def list_environment_template_versions_each_item(input : ListEnvironmentTemplateVersionsRequest) : ::Iterator(EnvironmentTemplateVersionSummary)
      list_environment_template_versions_pages(input).flat_map do |page|
        page.template_versions || ::Array(EnvironmentTemplateVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_template_versions_each_item, ListEnvironmentTemplateVersionsRequest, ::Iterator(EnvironmentTemplateVersionSummary))

    def list_repositories_pages(input : ListRepositoriesRequest) : ::Iterator(ListRepositoriesResponse)
      Paginators::ListRepositories.new(self, input)
    end

    define_kwargs_overload(:list_repositories_pages, ListRepositoriesRequest, ::Iterator(ListRepositoriesResponse))

    def list_repositories_each_item(input : ListRepositoriesRequest) : ::Iterator(RepositorySummary)
      list_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(RepositorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repositories_each_item, ListRepositoriesRequest, ::Iterator(RepositorySummary))

    def list_service_instance_outputs_pages(input : ListServiceInstanceOutputsRequest) : ::Iterator(ListServiceInstanceOutputsResponse)
      Paginators::ListServiceInstanceOutputs.new(self, input)
    end

    define_kwargs_overload(:list_service_instance_outputs_pages, ListServiceInstanceOutputsRequest, ::Iterator(ListServiceInstanceOutputsResponse))

    def list_service_instance_outputs_each_item(input : ListServiceInstanceOutputsRequest) : ::Iterator(Output)
      list_service_instance_outputs_pages(input).flat_map do |page|
        page.outputs || ::Array(Output?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_instance_outputs_each_item, ListServiceInstanceOutputsRequest, ::Iterator(Output))

    def list_service_instance_provisioned_resources_pages(input : ListServiceInstanceProvisionedResourcesRequest) : ::Iterator(ListServiceInstanceProvisionedResourcesResponse)
      Paginators::ListServiceInstanceProvisionedResources.new(self, input)
    end

    define_kwargs_overload(:list_service_instance_provisioned_resources_pages, ListServiceInstanceProvisionedResourcesRequest, ::Iterator(ListServiceInstanceProvisionedResourcesResponse))

    def list_service_instance_provisioned_resources_each_item(input : ListServiceInstanceProvisionedResourcesRequest) : ::Iterator(ProvisionedResource)
      list_service_instance_provisioned_resources_pages(input).flat_map do |page|
        page.provisioned_resources || ::Array(ProvisionedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_instance_provisioned_resources_each_item, ListServiceInstanceProvisionedResourcesRequest, ::Iterator(ProvisionedResource))

    def list_service_instances_pages(input : ListServiceInstancesRequest) : ::Iterator(ListServiceInstancesResponse)
      Paginators::ListServiceInstances.new(self, input)
    end

    define_kwargs_overload(:list_service_instances_pages, ListServiceInstancesRequest, ::Iterator(ListServiceInstancesResponse))

    def list_service_instances_each_item(input : ListServiceInstancesRequest) : ::Iterator(ServiceInstanceSummary)
      list_service_instances_pages(input).flat_map do |page|
        page.service_instances || ::Array(ServiceInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_instances_each_item, ListServiceInstancesRequest, ::Iterator(ServiceInstanceSummary))

    def list_service_pipeline_outputs_pages(input : ListServicePipelineOutputsRequest) : ::Iterator(ListServicePipelineOutputsResponse)
      Paginators::ListServicePipelineOutputs.new(self, input)
    end

    define_kwargs_overload(:list_service_pipeline_outputs_pages, ListServicePipelineOutputsRequest, ::Iterator(ListServicePipelineOutputsResponse))

    def list_service_pipeline_outputs_each_item(input : ListServicePipelineOutputsRequest) : ::Iterator(Output)
      list_service_pipeline_outputs_pages(input).flat_map do |page|
        page.outputs || ::Array(Output?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_pipeline_outputs_each_item, ListServicePipelineOutputsRequest, ::Iterator(Output))

    def list_service_pipeline_provisioned_resources_pages(input : ListServicePipelineProvisionedResourcesRequest) : ::Iterator(ListServicePipelineProvisionedResourcesResponse)
      Paginators::ListServicePipelineProvisionedResources.new(self, input)
    end

    define_kwargs_overload(:list_service_pipeline_provisioned_resources_pages, ListServicePipelineProvisionedResourcesRequest, ::Iterator(ListServicePipelineProvisionedResourcesResponse))

    def list_service_pipeline_provisioned_resources_each_item(input : ListServicePipelineProvisionedResourcesRequest) : ::Iterator(ProvisionedResource)
      list_service_pipeline_provisioned_resources_pages(input).flat_map do |page|
        page.provisioned_resources || ::Array(ProvisionedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_pipeline_provisioned_resources_each_item, ListServicePipelineProvisionedResourcesRequest, ::Iterator(ProvisionedResource))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceSummary)
      list_services_pages(input).flat_map do |page|
        page.services || ::Array(ServiceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceSummary))

    def list_service_templates_pages(input : ListServiceTemplatesRequest) : ::Iterator(ListServiceTemplatesResponse)
      Paginators::ListServiceTemplates.new(self, input)
    end

    define_kwargs_overload(:list_service_templates_pages, ListServiceTemplatesRequest, ::Iterator(ListServiceTemplatesResponse))

    def list_service_templates_each_item(input : ListServiceTemplatesRequest) : ::Iterator(ServiceTemplateSummary)
      list_service_templates_pages(input).flat_map do |page|
        page.templates || ::Array(ServiceTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_templates_each_item, ListServiceTemplatesRequest, ::Iterator(ServiceTemplateSummary))

    def list_service_template_versions_pages(input : ListServiceTemplateVersionsRequest) : ::Iterator(ListServiceTemplateVersionsResponse)
      Paginators::ListServiceTemplateVersions.new(self, input)
    end

    define_kwargs_overload(:list_service_template_versions_pages, ListServiceTemplateVersionsRequest, ::Iterator(ListServiceTemplateVersionsResponse))

    def list_service_template_versions_each_item(input : ListServiceTemplateVersionsRequest) : ::Iterator(ServiceTemplateVersionSummary)
      list_service_template_versions_pages(input).flat_map do |page|
        page.template_versions || ::Array(ServiceTemplateVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_template_versions_each_item, ListServiceTemplateVersionsRequest, ::Iterator(ServiceTemplateVersionSummary))

    # Wait until a Component is deployed. Use this after invoking
    # CreateComponent or UpdateComponent
    def wait_until_component_deployed(input : GetComponentRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetComponentResponse
      AWS::Waiters.poll(
        waiter_name: "ComponentDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetComponentResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_component(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.component).try(&.deployment_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.component).try(&.deployment_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetComponentResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_component_deployed, GetComponentRequest, GetComponentResponse)

    # Wait until a Component is deleted. Use this after invoking
    # DeleteComponent
    def wait_until_component_deleted(input : GetComponentRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ComponentDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetComponentResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_component(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.component).try(&.deployment_status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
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

    define_kwargs_overload_for_waiter(:wait_until_component_deleted, GetComponentRequest, ::Nil)

    # Wait until an Environment is deployed. Use this after invoking
    # CreateEnvironment or UpdateEnvironment
    def wait_until_environment_deployed(input : GetEnvironmentRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetEnvironmentResponse
      AWS::Waiters.poll(
        waiter_name: "EnvironmentDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetEnvironmentResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_environment(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.environment).try(&.deployment_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.environment).try(&.deployment_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetEnvironmentResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_environment_deployed, GetEnvironmentRequest, GetEnvironmentResponse)

    # Wait until an EnvironmentTemplateVersion is registered. Use this after
    # invoking CreateEnvironmentTemplateVersion
    def wait_until_environment_template_version_registered(input : GetEnvironmentTemplateVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetEnvironmentTemplateVersionResponse
      AWS::Waiters.poll(
        waiter_name: "EnvironmentTemplateVersionRegistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetEnvironmentTemplateVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_environment_template_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.environment_template_version).try(&.status).try { |__v| __v.to_s == "DRAFT" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.environment_template_version).try(&.status).try { |__v| __v.to_s == "PUBLISHED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.environment_template_version).try(&.status).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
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
      end.as(GetEnvironmentTemplateVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_environment_template_version_registered, GetEnvironmentTemplateVersionRequest, GetEnvironmentTemplateVersionResponse)

    # Wait until a ServiceInstance is deployed. Use this after invoking
    # CreateService or UpdateServiceInstance
    def wait_until_service_instance_deployed(input : GetServiceInstanceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceInstanceResponse
      AWS::Waiters.poll(
        waiter_name: "ServiceInstanceDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetServiceInstanceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service_instance(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service_instance).try(&.deployment_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service_instance).try(&.deployment_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetServiceInstanceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_instance_deployed, GetServiceInstanceRequest, GetServiceInstanceResponse)

    # Wait until an Service has deployed its instances and possibly
    # pipeline. Use this after invoking CreateService
    def wait_until_service_created(input : GetServiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceResponse
      AWS::Waiters.poll(
        waiter_name: "ServiceCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetServiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "CREATE_FAILED_CLEANUP_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "CREATE_FAILED_CLEANUP_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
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
      end.as(GetServiceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_created, GetServiceRequest, GetServiceResponse)

    # Wait until a Service, its instances, and possibly pipeline have been
    # deployed after UpdateService is invoked
    def wait_until_service_updated(input : GetServiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceResponse
      AWS::Waiters.poll(
        waiter_name: "ServiceUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetServiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED_CLEANUP_COMPLETE" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED_CLEANUP_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "UPDATE_COMPLETE_CLEANUP_FAILED" }))))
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
      end.as(GetServiceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_updated, GetServiceRequest, GetServiceResponse)

    # Wait until a Service, its instances, and possibly pipeline have been
    # deleted after DeleteService is invoked
    def wait_until_service_deleted(input : GetServiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ServiceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 4999.seconds,
      ) do
        __output : GetServiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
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

    define_kwargs_overload_for_waiter(:wait_until_service_deleted, GetServiceRequest, ::Nil)

    # Wait until an ServicePipeline is deployed. Use this after invoking
    # CreateService or UpdateServicePipeline
    def wait_until_service_pipeline_deployed(input : GetServiceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceResponse
      AWS::Waiters.poll(
        waiter_name: "ServicePipelineDeployed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetServiceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.pipeline).try(&.deployment_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service).try(&.pipeline).try(&.deployment_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetServiceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_pipeline_deployed, GetServiceRequest, GetServiceResponse)

    # Wait until a ServiceTemplateVersion is registered. Use this after
    # invoking CreateServiceTemplateVersion
    def wait_until_service_template_version_registered(input : GetServiceTemplateVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetServiceTemplateVersionResponse
      AWS::Waiters.poll(
        waiter_name: "ServiceTemplateVersionRegistered",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetServiceTemplateVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_service_template_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service_template_version).try(&.status).try { |__v| __v.to_s == "DRAFT" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service_template_version).try(&.status).try { |__v| __v.to_s == "PUBLISHED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.service_template_version).try(&.status).try { |__v| __v.to_s == "REGISTRATION_FAILED" }))))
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
      end.as(GetServiceTemplateVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_service_template_version_registered, GetServiceTemplateVersionRequest, GetServiceTemplateVersionResponse)
    OPERATIONS = {
      {name: :cancel_component_deployment, input: CancelComponentDeploymentRequest, output: CancelComponentDeploymentResponse, kind: :request},
      {name: :cancel_environment_deployment, input: CancelEnvironmentDeploymentRequest, output: CancelEnvironmentDeploymentResponse, kind: :request},
      {name: :cancel_service_instance_deployment, input: CancelServiceInstanceDeploymentRequest, output: CancelServiceInstanceDeploymentResponse, kind: :request},
      {name: :cancel_service_pipeline_deployment, input: CancelServicePipelineDeploymentRequest, output: CancelServicePipelineDeploymentResponse, kind: :request},
      {name: :get_repository_sync_status, input: GetRepositorySyncStatusRequest, output: GetRepositorySyncStatusResponse, kind: :request},
      {name: :get_resources_summary, input: GetResourcesSummaryRequest, output: GetResourcesSummaryResponse, kind: :request},
      {name: :get_service_instance_sync_status, input: GetServiceInstanceSyncStatusRequest, output: GetServiceInstanceSyncStatusResponse, kind: :request},
      {name: :get_template_sync_status, input: GetTemplateSyncStatusRequest, output: GetTemplateSyncStatusResponse, kind: :request},
      {name: :list_repository_sync_definitions, input: ListRepositorySyncDefinitionsRequest, output: ListRepositorySyncDefinitionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :notify_resource_deployment_status_change, input: NotifyResourceDeploymentStatusChangeRequest, output: NotifyResourceDeploymentStatusChangeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: UpdateAccountSettingsResponse, kind: :request},
      {name: :list_component_outputs, input: ListComponentOutputsRequest, output: ListComponentOutputsResponse, kind: :request},
      {name: :list_component_provisioned_resources, input: ListComponentProvisionedResourcesRequest, output: ListComponentProvisionedResourcesResponse, kind: :request},
      {name: :get_component, input: GetComponentRequest, output: GetComponentResponse, kind: :request},
      {name: :update_component, input: UpdateComponentRequest, output: UpdateComponentResponse, kind: :request},
      {name: :delete_component, input: DeleteComponentRequest, output: DeleteComponentResponse, kind: :request},
      {name: :create_component, input: CreateComponentRequest, output: CreateComponentResponse, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: DeleteDeploymentResponse, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :create_environment_account_connection, input: CreateEnvironmentAccountConnectionRequest, output: CreateEnvironmentAccountConnectionResponse, kind: :request},
      {name: :get_environment_account_connection, input: GetEnvironmentAccountConnectionRequest, output: GetEnvironmentAccountConnectionResponse, kind: :request},
      {name: :update_environment_account_connection, input: UpdateEnvironmentAccountConnectionRequest, output: UpdateEnvironmentAccountConnectionResponse, kind: :request},
      {name: :delete_environment_account_connection, input: DeleteEnvironmentAccountConnectionRequest, output: DeleteEnvironmentAccountConnectionResponse, kind: :request},
      {name: :list_environment_account_connections, input: ListEnvironmentAccountConnectionsRequest, output: ListEnvironmentAccountConnectionsResponse, kind: :request},
      {name: :accept_environment_account_connection, input: AcceptEnvironmentAccountConnectionRequest, output: AcceptEnvironmentAccountConnectionResponse, kind: :request},
      {name: :reject_environment_account_connection, input: RejectEnvironmentAccountConnectionRequest, output: RejectEnvironmentAccountConnectionResponse, kind: :request},
      {name: :list_environment_outputs, input: ListEnvironmentOutputsRequest, output: ListEnvironmentOutputsResponse, kind: :request},
      {name: :list_environment_provisioned_resources, input: ListEnvironmentProvisionedResourcesRequest, output: ListEnvironmentProvisionedResourcesResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :get_environment_template, input: GetEnvironmentTemplateRequest, output: GetEnvironmentTemplateResponse, kind: :request},
      {name: :update_environment_template, input: UpdateEnvironmentTemplateRequest, output: UpdateEnvironmentTemplateResponse, kind: :request},
      {name: :delete_environment_template, input: DeleteEnvironmentTemplateRequest, output: DeleteEnvironmentTemplateResponse, kind: :request},
      {name: :create_environment_template, input: CreateEnvironmentTemplateRequest, output: CreateEnvironmentTemplateResponse, kind: :request},
      {name: :list_environment_templates, input: ListEnvironmentTemplatesRequest, output: ListEnvironmentTemplatesResponse, kind: :request},
      {name: :create_environment_template_version, input: CreateEnvironmentTemplateVersionRequest, output: CreateEnvironmentTemplateVersionResponse, kind: :request},
      {name: :get_environment_template_version, input: GetEnvironmentTemplateVersionRequest, output: GetEnvironmentTemplateVersionResponse, kind: :request},
      {name: :update_environment_template_version, input: UpdateEnvironmentTemplateVersionRequest, output: UpdateEnvironmentTemplateVersionResponse, kind: :request},
      {name: :delete_environment_template_version, input: DeleteEnvironmentTemplateVersionRequest, output: DeleteEnvironmentTemplateVersionResponse, kind: :request},
      {name: :list_environment_template_versions, input: ListEnvironmentTemplateVersionsRequest, output: ListEnvironmentTemplateVersionsResponse, kind: :request},
      {name: :get_repository, input: GetRepositoryRequest, output: GetRepositoryResponse, kind: :request},
      {name: :delete_repository, input: DeleteRepositoryRequest, output: DeleteRepositoryResponse, kind: :request},
      {name: :create_repository, input: CreateRepositoryRequest, output: CreateRepositoryResponse, kind: :request},
      {name: :list_repositories, input: ListRepositoriesRequest, output: ListRepositoriesResponse, kind: :request},
      {name: :list_service_instance_outputs, input: ListServiceInstanceOutputsRequest, output: ListServiceInstanceOutputsResponse, kind: :request},
      {name: :list_service_instance_provisioned_resources, input: ListServiceInstanceProvisionedResourcesRequest, output: ListServiceInstanceProvisionedResourcesResponse, kind: :request},
      {name: :get_service_instance, input: GetServiceInstanceRequest, output: GetServiceInstanceResponse, kind: :request},
      {name: :update_service_instance, input: UpdateServiceInstanceRequest, output: UpdateServiceInstanceResponse, kind: :request},
      {name: :create_service_instance, input: CreateServiceInstanceRequest, output: CreateServiceInstanceResponse, kind: :request},
      {name: :list_service_instances, input: ListServiceInstancesRequest, output: ListServiceInstancesResponse, kind: :request},
      {name: :list_service_pipeline_outputs, input: ListServicePipelineOutputsRequest, output: ListServicePipelineOutputsResponse, kind: :request},
      {name: :list_service_pipeline_provisioned_resources, input: ListServicePipelineProvisionedResourcesRequest, output: ListServicePipelineProvisionedResourcesResponse, kind: :request},
      {name: :update_service_pipeline, input: UpdateServicePipelineRequest, output: UpdateServicePipelineResponse, kind: :request},
      {name: :get_service, input: GetServiceRequest, output: GetServiceResponse, kind: :request},
      {name: :update_service, input: UpdateServiceRequest, output: UpdateServiceResponse, kind: :request},
      {name: :delete_service, input: DeleteServiceRequest, output: DeleteServiceResponse, kind: :request},
      {name: :create_service, input: CreateServiceRequest, output: CreateServiceResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :get_service_sync_blocker_summary, input: GetServiceSyncBlockerSummaryRequest, output: GetServiceSyncBlockerSummaryResponse, kind: :request},
      {name: :update_service_sync_blocker, input: UpdateServiceSyncBlockerRequest, output: UpdateServiceSyncBlockerResponse, kind: :request},
      {name: :get_service_sync_config, input: GetServiceSyncConfigRequest, output: GetServiceSyncConfigResponse, kind: :request},
      {name: :update_service_sync_config, input: UpdateServiceSyncConfigRequest, output: UpdateServiceSyncConfigResponse, kind: :request},
      {name: :delete_service_sync_config, input: DeleteServiceSyncConfigRequest, output: DeleteServiceSyncConfigResponse, kind: :request},
      {name: :create_service_sync_config, input: CreateServiceSyncConfigRequest, output: CreateServiceSyncConfigResponse, kind: :request},
      {name: :get_service_template, input: GetServiceTemplateRequest, output: GetServiceTemplateResponse, kind: :request},
      {name: :update_service_template, input: UpdateServiceTemplateRequest, output: UpdateServiceTemplateResponse, kind: :request},
      {name: :delete_service_template, input: DeleteServiceTemplateRequest, output: DeleteServiceTemplateResponse, kind: :request},
      {name: :create_service_template, input: CreateServiceTemplateRequest, output: CreateServiceTemplateResponse, kind: :request},
      {name: :list_service_templates, input: ListServiceTemplatesRequest, output: ListServiceTemplatesResponse, kind: :request},
      {name: :create_service_template_version, input: CreateServiceTemplateVersionRequest, output: CreateServiceTemplateVersionResponse, kind: :request},
      {name: :get_service_template_version, input: GetServiceTemplateVersionRequest, output: GetServiceTemplateVersionResponse, kind: :request},
      {name: :update_service_template_version, input: UpdateServiceTemplateVersionRequest, output: UpdateServiceTemplateVersionResponse, kind: :request},
      {name: :delete_service_template_version, input: DeleteServiceTemplateVersionRequest, output: DeleteServiceTemplateVersionResponse, kind: :request},
      {name: :list_service_template_versions, input: ListServiceTemplateVersionsRequest, output: ListServiceTemplateVersionsResponse, kind: :request},
      {name: :get_template_sync_config, input: GetTemplateSyncConfigRequest, output: GetTemplateSyncConfigResponse, kind: :request},
      {name: :update_template_sync_config, input: UpdateTemplateSyncConfigRequest, output: UpdateTemplateSyncConfigResponse, kind: :request},
      {name: :delete_template_sync_config, input: DeleteTemplateSyncConfigRequest, output: DeleteTemplateSyncConfigResponse, kind: :request},
      {name: :create_template_sync_config, input: CreateTemplateSyncConfigRequest, output: CreateTemplateSyncConfigResponse, kind: :request},
    }
  end
end
